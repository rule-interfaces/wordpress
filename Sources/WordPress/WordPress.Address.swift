public import Coder
public import IETF_RFC_3986
public import JSON

extension WordPress {
    @frozen public struct Address: Hashable, Sendable {
        public let uri: IETF.RFC.`3986`.URI

        public init(_ uri: IETF.RFC.`3986`.URI) {
            self.uri = uri
        }
    }
}

extension WordPress.Address {
    public init(text: String) throws(IETF.RFC.`3986`.Error) {
        let digits = Array("0123456789ABCDEF".utf8)
        var bytes: [UInt8] = []
        for byte in text.utf8 {
            if byte < 0x80 {
                bytes.append(byte)
            } else {
                bytes += [UInt8(ascii: "%"), digits[Int(byte >> 4)], digits[Int(byte & 0x0F)]]
            }
        }
        self.init(try IETF.RFC.`3986`.URI(String(decoding: bytes, as: UTF8.self)))
    }
}

extension WordPress.Address: JSON.Coded {
    public static var coder: Map<String, Self, JSON.Error>.Coder<JSON.String> {
        JSON.String().map(
            to: { (text: String) throws(JSON.Error) -> Self in
                do throws(IETF.RFC.`3986`.Error) {
                    return try Self(text: text)
                } catch {
                    throw .typeMismatch(expected: "an address", got: "\"\(text)\" (\(error))")
                }
            },
            from: { (address: borrowing Self) throws(JSON.Error) -> String in address.uri.value }
        )
    }
}
