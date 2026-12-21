import Foundation
import UIKit
import AVFoundation
import UniformTypeIdentifiers

struct VaultItem: Codable, Identifiable, Equatable {
    var id: UUID
    var name: String
    var kind: String // photo / video / file
    var ext: String
    var createdAt: Date
    var size: Int64

    var isVideo: Bool { kind == "video" }
    var isPhoto: Bool { kind == "photo" }
}

@MainActor
final class VaultStore: ObservableObject {
    @Published var items: [VaultItem] = []
    @Published var thumbnails: [UUID: UIImage] = [:]
    @Published var isBusy = false
    @Published var busyText = ""

    private var keyData: Data?
    private let hashKey = "calc.pwHash"

    var hasPassword: Bool {
        UserDefaults.standard.string(forKey: hashKey) != nil
    }

    func verify(_ password: String) -> Bool {
        guard let saved = UserDefaults.standard.string(forKey: hashKey) else { return false }
        return saved == VaultCrypto.verifyHash(for: password)
    }

    /// 首次使用时直接把该密码设为空间密码并进入；之后校验密码。
    func unlock(password: String) -> Bool {
        if !hasPassword {
            UserDefaults.standard.set(VaultCrypto.verifyHash(for: password), forKey: hashKey)
        } else if !verify(password) {
            return false
        }
        keyData = VaultCrypto.keyData(for: password)
        loadItems()
        loadThumbnails()
        return true
    }

    func lock() {
        keyData = nil
        items = []
        thumbnails = [:]
    }

    // MARK: - 目录

    private var baseDir: URL {
        let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return support.appendingPathComponent("CalculatorVault", isDirectory: true)
    }
    private var filesDir: URL { baseDir.appendingPathComponent("files", isDirectory: true) }
    private var thumbsDir: URL { baseDir.appendingPathComponent("thumbs", isDirectory: true) }
    private var itemsFile: URL { baseDir.appendingPathComponent("items.json") }

    private func ensureDirs() {
        try? FileManager.default.createDirectory(at: filesDir, withIntermediateDirectories: true)
        try? FileManager.default.createDirectory(at: thumbsDir, withIntermediateDirectories: true)
    }

    private func encryptedURL(for item: VaultItem) -> URL {
        filesDir.appendingPathComponent(item.id.uuidString + ".dat")
    }
    private func thumbURL(for item: VaultItem) -> URL {
        thumbsDir.appendingPathComponent(item.id.uuidString + ".dat")
    }

    // MARK: - 元数据

    private func loadItems() {
        ensureDirs()
        guard let data = try? Data(contentsOf: itemsFile) else {
            items = []
            return
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        items = (try? decoder.decode([VaultItem].self, from: data)) ?? []
        items.sort { $0.createdAt > $1.createdAt }
    }

    private func saveItems() {
        ensureDirs()
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        if let data = try? encoder.encode(items) {
            try? data.write(to: itemsFile, options: .atomic)
        }
    }

    private func loadThumbnails() {
        guard let keyData else { return }
        let snapshot = items
        let dir = thumbsDir
        Task.detached(priority: .userInitiated) {
            var loaded: [UUID: UIImage] = [:]
            for item in snapshot {
                let url = dir.appendingPathComponent(item.id.uuidString + ".dat")
                if let encrypted = try? Data(contentsOf: url),
                   let plain = try? VaultCrypto.decrypt(data: encrypted, keyData: keyData),
                   let image = UIImage(data: plain) {
                    loaded[item.id] = image
                }
            }
            await MainActor.run { [weak self] in
                guard let self, self.keyData != nil else { return }
                self.thumbnails = loaded
            }
        }
    }

    // MARK: - 导入

    func importFiles(_ urls: [URL]) async {
        guard let keyData, !urls.isEmpty else { return }
        ensureDirs()
        isBusy = true
        let files = filesDir
        let thumbs = thumbsDir
        for (index, url) in urls.enumerated() {
            busyText = "正在导入 \(index + 1)/\(urls.count)"
            let result = await Task.detached(priority: .userInitiated) {
                try? VaultStore.importOne(at: url, keyData: keyData, filesDir: files, thumbsDir: thumbs)
            }.value
            if let (item, thumbData) = result {
                items.insert(item, at: 0)
                if let thumbData, let image = UIImage(data: thumbData) {
                    thumbnails[item.id] = image
                }
            }
            try? FileManager.default.removeItem(at: url)
        }
        saveItems()
        isBusy = false
        busyText = ""
    }

    nonisolated private static func importOne(
        at url: URL, keyData: Data, filesDir: URL, thumbsDir: URL
    ) throws -> (VaultItem, Data?) {
        let ext = url.pathExtension.lowercased()
        let type = UTType(filenameExtension: ext)
        let kind: String
        if type?.conforms(to: .movie) == true {
            kind = "video"
        } else if type?.conforms(to: .image) == true {
            kind = "photo"
        } else {
            kind = "file"
        }
        let id = UUID()
        let thumbData = makeThumbnail(at: url, kind: kind)
        if let thumbData {
            let encryptedThumb = try VaultCrypto.encrypt(data: thumbData, keyData: keyData)
            try encryptedThumb.write(
                to: thumbsDir.appendingPathComponent(id.uuidString + ".dat"), options: .atomic)
        }
        try VaultCrypto.encryptFile(
            at: url,
            to: filesDir.appendingPathComponent(id.uuidString + ".dat"),
            keyData: keyData)
        var size: Int64 = 0
        if let attributes = try? FileManager.default.attributesOfItem(atPath: url.path),
           let number = attributes[.size] as? NSNumber {
            size = number.int64Value
        }
        let item = VaultItem(
            id: id,
            name: url.deletingPathExtension().lastPathComponent,
            kind: kind,
            ext: ext,
            createdAt: Date(),
            size: size)
        return (item, thumbData)
    }

    nonisolated private static func makeThumbnail(at url: URL, kind: String) -> Data? {
        let image: UIImage?
        if kind == "photo" {
            image = UIImage(contentsOfFile: url.path)
        } else if kind == "video" {
            let asset = AVURLAsset(url: url)
            let generator = AVAssetImageGenerator(asset: asset)
            generator.appliesPreferredTrackTransform = true
            generator.maximumSize = CGSize(width: 600, height: 600)
            let time = CMTime(seconds: 0.5, preferredTimescale: 600)
            if let cgImage = try? generator.copyCGImage(at: time, actualTime: nil) {
                image = UIImage(cgImage: cgImage)
            } else {
                image = nil
            }
        } else {
            image = nil
        }
        guard let image else { return nil }
        let maxSide: CGFloat = 360
        let scale = min(1, maxSide / max(image.size.width, image.size.height))
        let target = CGSize(width: image.size.width * scale, height: image.size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: target)
        let resized = renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: target))
        }
        return resized.jpegData(compressionQuality: 0.75)
    }

    // MARK: - 导出 / 查看

    /// 解密到临时文件，返回临时文件 URL（原文件名）。失败返回 nil。
    func decryptToTemp(_ item: VaultItem) async -> URL? {
        guard let keyData else { return nil }
        let source = encryptedURL(for: item)
        let fileName = item.ext.isEmpty ? item.name : item.name + "." + item.ext
        let dir = FileManager.default.temporaryDirectory
            .appendingPathComponent("export-\(UUID().uuidString)", isDirectory: true)
        let destination = dir.appendingPathComponent(fileName)
        return await Task.detached(priority: .userInitiated) {
            do {
                try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
                try VaultCrypto.decryptFile(at: source, to: destination, keyData: keyData)
                return destination
            } catch {
                return nil
            }
        }.value
    }

    func exportAll() async -> [URL] {
        await exportItems(items)
    }

    func exportItems(_ selected: [VaultItem]) async -> [URL] {
        guard keyData != nil, !selected.isEmpty else { return [] }
        isBusy = true
        busyText = "正在准备导出"
        var urls: [URL] = []
        for item in selected {
            if let url = await decryptToTemp(item) {
                urls.append(url)
            }
        }
        isBusy = false
        busyText = ""
        return urls
    }

    // MARK: - 删除

    func delete(_ item: VaultItem) {
        try? FileManager.default.removeItem(at: encryptedURL(for: item))
        try? FileManager.default.removeItem(at: thumbURL(for: item))
        items.removeAll { $0.id == item.id }
        thumbnails[item.id] = nil
        saveItems()
    }

    // MARK: - 修改密码

    func changePassword(to newPassword: String) async -> Bool {
        guard let oldKey = keyData else { return false }
        let newKey = VaultCrypto.keyData(for: newPassword)
        let snapshot = items
        let files = filesDir
        let thumbs = thumbsDir
        isBusy = true
        busyText = "正在重新加密"
        let ok = await Task.detached(priority: .userInitiated) {
            VaultStore.reencryptAll(
                items: snapshot, oldKey: oldKey, newKey: newKey,
                filesDir: files, thumbsDir: thumbs)
        }.value
        isBusy = false
        busyText = ""
        if ok {
            keyData = newKey
            UserDefaults.standard.set(VaultCrypto.verifyHash(for: newPassword), forKey: hashKey)
            loadThumbnails()
        }
        return ok
    }

    /// 先把全部文件用新密钥写成 .new，全部成功后再逐个替换，避免中途失败导致新旧密钥混杂。
    nonisolated private static func reencryptAll(
        items: [VaultItem], oldKey: Data, newKey: Data, filesDir: URL, thumbsDir: URL
    ) -> Bool {
        let fm = FileManager.default
        var staged: [(URL, URL)] = [] // (新文件, 目标文件)
        do {
            for item in items {
                for dir in [filesDir, thumbsDir] {
                    let target = dir.appendingPathComponent(item.id.uuidString + ".dat")
                    guard fm.fileExists(atPath: target.path) else { continue }
                    let tempPlain = fm.temporaryDirectory
                        .appendingPathComponent("reenc-\(UUID().uuidString)")
                    let stagedFile = dir.appendingPathComponent(item.id.uuidString + ".dat.new")
                    try VaultCrypto.decryptFile(at: target, to: tempPlain, keyData: oldKey)
                    try VaultCrypto.encryptFile(at: tempPlain, to: stagedFile, keyData: newKey)
                    try? fm.removeItem(at: tempPlain)
                    staged.append((stagedFile, target))
                }
            }
            for (stagedFile, target) in staged {
                try fm.removeItem(at: target)
                try fm.moveItem(at: stagedFile, to: target)
            }
            return true
        } catch {
            for (stagedFile, _) in staged {
                try? fm.removeItem(at: stagedFile)
            }
            return false
        }
    }
}
