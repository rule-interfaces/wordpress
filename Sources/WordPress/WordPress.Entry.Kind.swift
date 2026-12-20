extension WordPress.Entry {
    @frozen public struct Kind: Hashable, Sendable {
        public let rawValue: String

        public init?(rawValue: String) {
            guard WordPress.Entry.Kind.valid(rawValue) else { return nil }
            self.rawValue = rawValue
        }

        private init(validated rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension WordPress.Entry.Kind {
    public static let posts = Self(validated: "posts")

    public static let pages = Self(validated: "pages")

    static func valid(_ text: String) -> Bool {
        !text.isEmpty
            && text.utf8.allSatisfy { byte in
                (byte >= 0x30 && byte <= 0x39) || (byte >= 0x61 && byte <= 0x7A) || byte == 0x2D || byte == 0x5F
            }
    }
}

extension WordPress.Entry.Kind: CustomStringConvertible {
    public var description: String { rawValue }
}

extension WordPress.Entry.Kind: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
