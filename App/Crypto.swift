import Foundation
import CryptoKit

/// 简单加密层：密钥由密码 SHA256 派生，文件用 AES-GCM 分块加密。
/// 文件格式为一串记录：[4 字节大端长度][AES-GCM sealed box combined 数据]，
/// 每块明文最多 8MB，大视频不会整文件进内存。
enum VaultCrypto {
    static let chunkSize = 8 * 1024 * 1024

    static func keyData(for password: String) -> Data {
        Data(SHA256.hash(data: Data(("calc-vault-v1:" + password).utf8)))
    }

    static func verifyHash(for password: String) -> String {
        SHA256.hash(data: Data(("calc-vault-verify:" + password).utf8))
            .map { String(format: "%02x", $0) }
            .joined()
    }

    private static func key(_ keyData: Data) -> SymmetricKey {
        SymmetricKey(data: keyData)
    }

    // MARK: - 小数据（缩略图）

    static func encrypt(data: Data, keyData: Data) throws -> Data {
        var out = Data()
        var offset = 0
        if data.isEmpty {
            let sealed = try AES.GCM.seal(Data(), using: key(keyData))
            appendRecord(sealed.combined ?? Data(), to: &out)
            return out
        }
        while offset < data.count {
            let end = min(offset + chunkSize, data.count)
            let sealed = try AES.GCM.seal(data.subdata(in: offset..<end), using: key(keyData))
            guard let combined = sealed.combined else { throw CryptoError.sealFailed }
            appendRecord(combined, to: &out)
            offset = end
        }
        return out
    }

    static func decrypt(data: Data, keyData: Data) throws -> Data {
        var out = Data()
        var offset = 0
        while offset < data.count {
            guard offset + 4 <= data.count else { throw CryptoError.corrupt }
            let length = Int(readUInt32BE(data, at: offset))
            offset += 4
            guard length >= 0, offset + length <= data.count else { throw CryptoError.corrupt }
            let box = try AES.GCM.SealedBox(combined: data.subdata(in: offset..<(offset + length)))
            out.append(try AES.GCM.open(box, using: key(keyData)))
            offset += length
        }
        return out
    }

    // MARK: - 文件（分块流式）

    static func encryptFile(at source: URL, to destination: URL, keyData: Data) throws {
        let input = try FileHandle(forReadingFrom: source)
        defer { try? input.close() }
        FileManager.default.createFile(atPath: destination.path, contents: nil)
        let output = try FileHandle(forWritingTo: destination)
        defer { try? output.close() }
        var wroteAny = false
        while let chunk = try input.read(upToCount: chunkSize), !chunk.isEmpty {
            let sealed = try AES.GCM.seal(chunk, using: key(keyData))
            guard let combined = sealed.combined else { throw CryptoError.sealFailed }
            var record = Data()
            appendRecord(combined, to: &record)
            try output.write(contentsOf: record)
            wroteAny = true
        }
        if !wroteAny {
            let sealed = try AES.GCM.seal(Data(), using: key(keyData))
            var record = Data()
            appendRecord(sealed.combined ?? Data(), to: &record)
            try output.write(contentsOf: record)
        }
    }

    static func decryptFile(at source: URL, to destination: URL, keyData: Data) throws {
        let input = try FileHandle(forReadingFrom: source)
        defer { try? input.close() }
        FileManager.default.createFile(atPath: destination.path, contents: nil)
        let output = try FileHandle(forWritingTo: destination)
        defer { try? output.close() }
        while true {
            guard let header = try input.read(upToCount: 4), !header.isEmpty else { break }
            guard header.count == 4 else { throw CryptoError.corrupt }
            let length = Int(readUInt32BE(header, at: 0))
            guard length >= 0 else { throw CryptoError.corrupt }
            var combined = Data()
            while combined.count < length {
                guard let part = try input.read(upToCount: length - combined.count), !part.isEmpty else {
                    throw CryptoError.corrupt
                }
                combined.append(part)
            }
            let box = try AES.GCM.SealedBox(combined: combined)
            try output.write(contentsOf: AES.GCM.open(box, using: key(keyData)))
        }
    }

    // MARK: - 工具

    private static func appendRecord(_ combined: Data, to out: inout Data) {
        var length = UInt32(combined.count).bigEndian
        withUnsafeBytes(of: &length) { out.append(contentsOf: $0) }
        out.append(combined)
    }

    private static func readUInt32BE(_ data: Data, at offset: Int) -> UInt32 {
        var value: UInt32 = 0
        for i in 0..<4 {
            value = (value << 8) | UInt32(data[data.startIndex + offset + i])
        }
        return value
    }

    enum CryptoError: Error {
        case sealFailed
        case corrupt
    }
}
