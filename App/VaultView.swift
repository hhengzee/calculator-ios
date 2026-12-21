import SwiftUI
import PhotosUI
import AVKit
import UniformTypeIdentifiers

struct SharePayload: Identifiable {
    let id = UUID()
    let urls: [URL]
}

struct VaultView: View {
    @EnvironmentObject private var store: VaultStore
    var onLock: () -> Void

    @State private var showPhotoPicker = false
    @State private var showFileImporter = false
    @State private var selectedItem: VaultItem?
    @State private var sharePayload: SharePayload?
    @State private var showChangePassword = false
    @State private var itemToDelete: VaultItem?
    @State private var selectionMode = false
    @State private var selectedIDs: Set<UUID> = []
    @State private var showDeleteSelected = false
    @State private var cellFrames: [UUID: CGRect] = [:]
    @State private var paintSelecting = true
    @State private var painting = false
    @State private var suppressTapUntil = Date.distantPast

    private let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
    ]

    var body: some View {
        NavigationStack {
            Group {
                if store.items.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "photo.on.rectangle.angled")
                            .font(.system(size: 44))
                            .foregroundStyle(.secondary)
                        Text("暂无文件")
                            .foregroundStyle(.secondary)
                        Text("点右上角 + 导入照片或视频")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 2) {
                            ForEach(store.items) { item in
                                thumbnailCell(item)
                            }
                        }
                        .coordinateSpace(name: "grid")
                        .onPreferenceChange(CellFrameKey.self) { frames in
                            cellFrames = frames
                        }
                    }
                }
            }
            .navigationTitle(selectionMode ? "已选 \(selectedIDs.count) 项" : "我的文件")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if selectionMode {
                        Button("取消") { exitSelection() }
                    } else {
                    Menu {
                        Button {
                            Task {
                                let urls = await store.exportAll()
                                if !urls.isEmpty {
                                    sharePayload = SharePayload(urls: urls)
                                }
                            }
                        } label: {
                            Label("导出全部", systemImage: "square.and.arrow.up")
                        }
                        .disabled(store.items.isEmpty)
                        Button {
                            showChangePassword = true
                        } label: {
                            Label("修改密码", systemImage: "key")
                        }
                        Button(role: .destructive) {
                            onLock()
                        } label: {
                            Label("锁定", systemImage: "lock")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if selectionMode {
                        Button(selectedIDs.count == store.items.count ? "取消全选" : "全选") {
                            if selectedIDs.count == store.items.count {
                                selectedIDs = []
                            } else {
                                selectedIDs = Set(store.items.map { $0.id })
                            }
                        }
                    } else {
                    Menu {
                        Button {
                            showPhotoPicker = true
                        } label: {
                            Label("从相册导入", systemImage: "photo.on.rectangle")
                        }
                        Button {
                            showFileImporter = true
                        } label: {
                            Label("从文件导入", systemImage: "folder")
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                if selectionMode {
                    HStack {
                        Button {
                            exportSelected()
                        } label: {
                            Label("导出", systemImage: "square.and.arrow.up")
                                .frame(maxWidth: .infinity)
                        }
                        .disabled(selectedIDs.isEmpty)
                        Button(role: .destructive) {
                            showDeleteSelected = true
                        } label: {
                            Label("删除", systemImage: "trash")
                                .frame(maxWidth: .infinity)
                        }
                        .disabled(selectedIDs.isEmpty)
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(.ultraThinMaterial)
                }
            }
            .overlay {
                if store.isBusy {
                    VStack(spacing: 10) {
                        ProgressView()
                        Text(store.busyText)
                            .font(.footnote)
                    }
                    .padding(20)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
                }
            }
            .sheet(isPresented: $showPhotoPicker) {
                PhotoPicker { urls in
                    showPhotoPicker = false
                    Task { await store.importFiles(urls) }
                }
                .ignoresSafeArea()
            }
            .fileImporter(
                isPresented: $showFileImporter,
                allowedContentTypes: [.item],
                allowsMultipleSelection: true
            ) { result in
                if case .success(let urls) = result {
                    let copies = urls.compactMap { copyToTemp($0) }
                    Task { await store.importFiles(copies) }
                }
            }
            .sheet(item: $sharePayload) { payload in
                ShareSheet(items: payload.urls)
            }
            .sheet(isPresented: $showChangePassword) {
                ChangePasswordView()
                    .environmentObject(store)
            }
            .fullScreenCover(item: $selectedItem) { item in
                ItemViewer(item: item, onClose: { selectedItem = nil })
                    .environmentObject(store)
            }
            .confirmationDialog(
                "删除这个文件？",
                isPresented: Binding(
                    get: { itemToDelete != nil },
                    set: { if !$0 { itemToDelete = nil } }
                ),
                titleVisibility: .visible
            ) {
                Button("删除", role: .destructive) {
                    if let item = itemToDelete {
                        store.delete(item)
                    }
                    itemToDelete = nil
                }
                Button("取消", role: .cancel) { itemToDelete = nil }
            }
            .confirmationDialog(
                "删除选中的 \(selectedIDs.count) 个文件？",
                isPresented: $showDeleteSelected,
                titleVisibility: .visible
            ) {
                Button("删除", role: .destructive) {
                    for item in store.items where selectedIDs.contains(item.id) {
                        store.delete(item)
                    }
                    exitSelection()
                }
                Button("取消", role: .cancel) {}
            }
        }
    }

    private func exitSelection() {
        selectionMode = false
        selectedIDs = []
    }

    private func exportSelected() {
        let selected = store.items.filter { selectedIDs.contains($0.id) }
        Task {
            let urls = await store.exportItems(selected)
            if !urls.isEmpty {
                sharePayload = SharePayload(urls: urls)
            }
        }
    }

    private func thumbnailCell(_ item: VaultItem) -> some View {
        Color(white: 0.15)
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                if let image = store.thumbnails[item.id] {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: item.isVideo ? "video" : "doc")
                        .foregroundStyle(.secondary)
                }
            }
            .overlay(alignment: .topTrailing) {
                if selectionMode {
                    Image(systemName: selectedIDs.contains(item.id)
                          ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 24))
                        .foregroundStyle(selectedIDs.contains(item.id) ? .blue : .white)
                        .background(Circle().fill(.white.opacity(
                            selectedIDs.contains(item.id) ? 1 : 0.25)))
                        .padding(6)
                }
            }
            .overlay {
                if selectionMode && selectedIDs.contains(item.id) {
                    Rectangle().strokeBorder(.blue, lineWidth: 3)
                }
            }
            .overlay(alignment: .bottomTrailing) {
                if item.isVideo {
                    Image(systemName: "play.circle.fill")
                        .foregroundStyle(.white)
                        .shadow(radius: 3)
                        .padding(6)
                }
            }
            .clipped()
            .contentShape(Rectangle())
            .background {
                GeometryReader { geo in
                    Color.clear.preference(
                        key: CellFrameKey.self,
                        value: [item.id: geo.frame(in: .named("grid"))])
                }
            }
            .onTapGesture {
                if Date() < suppressTapUntil {
                    return
                }
                if selectionMode {
                    if selectedIDs.contains(item.id) {
                        selectedIDs.remove(item.id)
                    } else {
                        selectedIDs.insert(item.id)
                    }
                } else {
                    selectedItem = item
                }
            }
            .simultaneousGesture(
                LongPressGesture(minimumDuration: 0.4)
                    .onEnded { _ in
                        if !selectionMode {
                            selectionMode = true
                            selectedIDs = [item.id]
                            paintSelecting = true
                        } else {
                            paintSelecting = !selectedIDs.contains(item.id)
                            applyPaint(item.id)
                        }
                        painting = true
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    }
            )
            .simultaneousGesture(
                DragGesture(minimumDistance: 0, coordinateSpace: .named("grid"))
                    .onChanged { drag in
                        if painting {
                            paint(at: drag.location)
                        }
                    }
                    .onEnded { _ in
                        if painting {
                            suppressTapUntil = Date().addingTimeInterval(0.6)
                        }
                        painting = false
                    }
            )
    }

    private func applyPaint(_ id: UUID) {
        if paintSelecting {
            selectedIDs.insert(id)
        } else {
            selectedIDs.remove(id)
        }
    }

    private func paint(at point: CGPoint) {
        for (id, frame) in cellFrames where frame.contains(point) {
            applyPaint(id)
        }
    }

    private func copyToTemp(_ url: URL) -> URL? {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }
        let dir = FileManager.default.temporaryDirectory
            .appendingPathComponent("import-\(UUID().uuidString)", isDirectory: true)
        let destination = dir.appendingPathComponent(url.lastPathComponent)
        do {
            try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
            try FileManager.default.copyItem(at: url, to: destination)
            return destination
        } catch {
            return nil
        }
    }
}

// MARK: - 查看大图 / 播放视频

struct ItemViewer: View {
    @EnvironmentObject private var store: VaultStore
    let item: VaultItem
    var onClose: () -> Void

    @State private var image: UIImage?
    @State private var player: AVPlayer?
    @State private var tempURL: URL?
    @State private var sharePayload: SharePayload?
    @State private var loadFailed = false
    @State private var scale: CGFloat = 1
    @State private var lastScale: CGFloat = 1

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                if item.isVideo {
                    if let player {
                        VideoPlayer(player: player)
                            .ignoresSafeArea()
                    } else if loadFailed {
                        Text("无法播放").foregroundStyle(.white)
                    } else {
                        ProgressView().tint(.white)
                    }
                } else if item.isPhoto {
                    if let image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(scale)
                            .gesture(
                                MagnifyGesture()
                                    .onChanged { value in
                                        scale = max(1, min(5, lastScale * value.magnification))
                                    }
                                    .onEnded { _ in lastScale = scale }
                            )
                            .onTapGesture(count: 2) {
                                scale = scale > 1 ? 1 : 2.5
                                lastScale = scale
                            }
                    } else if loadFailed {
                        Text("无法打开").foregroundStyle(.white)
                    } else {
                        ProgressView().tint(.white)
                    }
                } else {
                    VStack(spacing: 10) {
                        Image(systemName: "doc")
                            .font(.system(size: 44))
                            .foregroundStyle(.white)
                        Text(item.ext.isEmpty ? item.name : item.name + "." + item.ext)
                            .foregroundStyle(.white)
                        Text("点右上角导出后用其他 App 打开")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("关闭") { onClose() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            var url = tempURL
                            if url == nil {
                                url = await store.decryptToTemp(item)
                            }
                            if let url {
                                sharePayload = SharePayload(urls: [url])
                            }
                        }
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
            .sheet(item: $sharePayload) { payload in
                ShareSheet(items: payload.urls)
            }
            .task {
                guard item.isPhoto || item.isVideo else { return }
                guard let url = await store.decryptToTemp(item) else {
                    loadFailed = true
                    return
                }
                tempURL = url
                if item.isVideo {
                    let avPlayer = AVPlayer(url: url)
                    player = avPlayer
                    avPlayer.play()
                } else {
                    image = UIImage(contentsOfFile: url.path)
                    if image == nil { loadFailed = true }
                }
            }
            .onDisappear {
                player?.pause()
                player = nil
            }
        }
    }
}

// MARK: - 修改密码

struct ChangePasswordView: View {
    @EnvironmentObject private var store: VaultStore
    @Environment(\.dismiss) private var dismiss

    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var message = ""
    @State private var working = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    SecureField("新密码（至少 4 位数字）", text: $newPassword)
                        .keyboardType(.numberPad)
                    SecureField("再输入一次", text: $confirmPassword)
                        .keyboardType(.numberPad)
                } footer: {
                    Text("修改后全部文件会用新密码重新加密。忘记密码无法恢复。")
                }
                if !message.isEmpty {
                    Section {
                        Text(message).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("修改密码")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    if working {
                        ProgressView()
                    } else {
                        Button("保存") { save() }
                    }
                }
            }
        }
    }

    private func save() {
        let digitsOnly = newPassword.allSatisfy { $0.isNumber }
        guard newPassword.count >= 4, digitsOnly else {
            message = "密码至少 4 位，且只能是数字"
            return
        }
        guard newPassword == confirmPassword else {
            message = "两次输入不一致"
            return
        }
        working = true
        message = ""
        Task {
            let ok = await store.changePassword(to: newPassword)
            working = false
            if ok {
                dismiss()
            } else {
                message = "修改失败，密码未变更"
            }
        }
    }
}

// MARK: - 系统相册多选

struct PhotoPicker: UIViewControllerRepresentable {
    var onFinish: ([URL]) -> Void

    func makeUIViewController(context: Context) -> PHPickerViewController {
        var configuration = PHPickerConfiguration(photoLibrary: .shared())
        configuration.filter = .any(of: [.images, .videos])
        configuration.selectionLimit = 0
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(onFinish: onFinish)
    }

    final class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let onFinish: ([URL]) -> Void

        init(onFinish: @escaping ([URL]) -> Void) {
            self.onFinish = onFinish
        }

        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            let providers = results.map { $0.itemProvider }
            guard !providers.isEmpty else {
                onFinish([])
                return
            }
            let group = DispatchGroup()
            let lock = NSLock()
            var urls: [URL] = []
            for provider in providers {
                let typeIdentifier: String
                if provider.hasItemConformingToTypeIdentifier(UTType.movie.identifier) {
                    typeIdentifier = UTType.movie.identifier
                } else {
                    typeIdentifier = UTType.image.identifier
                }
                group.enter()
                _ = provider.loadFileRepresentation(forTypeIdentifier: typeIdentifier) { url, _ in
                    defer { group.leave() }
                    guard let url else { return }
                    let name = provider.suggestedName ?? url.lastPathComponent
                    let ext = url.pathExtension
                    let fileName = (name as NSString).pathExtension.isEmpty && !ext.isEmpty
                        ? name + "." + ext
                        : name
                    let dir = FileManager.default.temporaryDirectory
                        .appendingPathComponent("import-\(UUID().uuidString)", isDirectory: true)
                    let destination = dir.appendingPathComponent(fileName)
                    do {
                        try FileManager.default.createDirectory(
                            at: dir, withIntermediateDirectories: true)
                        try FileManager.default.copyItem(at: url, to: destination)
                        lock.lock()
                        urls.append(destination)
                        lock.unlock()
                    } catch {
                        // 单个文件失败不影响其他文件
                    }
                }
            }
            group.notify(queue: .main) { [onFinish] in
                onFinish(urls)
            }
        }
    }
}

// MARK: - 分享面板

struct ShareSheet: UIViewControllerRepresentable {
    let items: [URL]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}


struct CellFrameKey: PreferenceKey {
    static var defaultValue: [UUID: CGRect] = [:]
    static func reduce(value: inout [UUID: CGRect],
                       nextValue: () -> [UUID: CGRect]) {
        value.merge(nextValue()) { _, new in new }
    }
}
