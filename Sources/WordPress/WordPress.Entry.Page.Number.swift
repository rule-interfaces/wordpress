import Cardinal

extension WordPress.Entry.Page {
    @frozen public struct Number: Hashable, Comparable, Sendable {
        public let rawValue: UInt

        public init?(rawValue: UInt) {
            guard rawValue > 0 else { return nil }
            self.rawValue = rawValue
        }

        private init(validated rawValue: UInt) {
            self.rawValue = rawValue
        }
    }
}

extension WordPress.Entry.Page.Number {
    public static let first = Self(validated: 1)

    public var successor: Self {
        Self(validated: rawValue + 1)
    }

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    func reaches(_ pages: Cardinal) -> Bool {
        Cardinal(rawValue) >= pages
    }

    func window(_ size: WordPress.Entry.Page.Size) -> Range<UInt> {
        let (end, overflow) = rawValue.multipliedReportingOverflow(by: size.count)
        return overflow ? UInt.max..<UInt.max : (end - size.count)..<end
    }
}

extension WordPress.Entry.Page.Number: CustomStringConvertible {
    public var description: String { "\(rawValue)" }
}

extension WordPress.Entry.Page.Number: LosslessStringConvertible {
    public init?(_ description: String) {
        guard let value = UInt(description) else { return nil }
        self.init(rawValue: value)
    }
}
