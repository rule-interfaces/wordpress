extension WordPress.Entry.Page {
    @frozen public struct Size: Hashable, Sendable {
        public let rawValue: UInt

        public init?(rawValue: UInt) {
            guard (1...100).contains(rawValue) else { return nil }
            self.rawValue = rawValue
        }

        private init(validated rawValue: UInt) {
            self.rawValue = rawValue
        }
    }
}

extension WordPress.Entry.Page.Size {
    public static let maximum = Self(validated: 100)

    var count: UInt { rawValue }
}

extension WordPress.Entry.Page.Size: CustomStringConvertible {
    public var description: String { "\(rawValue)" }
}

extension WordPress.Entry.Page.Size: LosslessStringConvertible {
    public init?(_ description: String) {
        guard let value = UInt(description) else { return nil }
        self.init(rawValue: value)
    }
}
