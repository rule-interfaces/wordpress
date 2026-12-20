extension WordPress.Entry {
    @frozen public struct Page: Hashable, Sendable {
        public let kind: WordPress.Entry.Kind
        public let number: WordPress.Entry.Page.Number
        public let size: WordPress.Entry.Page.Size
        public let embeds: Bool

        public init(
            kind: WordPress.Entry.Kind,
            number: WordPress.Entry.Page.Number = .first,
            size: WordPress.Entry.Page.Size = .maximum,
            embeds: Bool = false
        ) {
            self.kind = kind
            self.number = number
            self.size = size
            self.embeds = embeds
        }
    }
}

extension WordPress.Entry.Page {
    var next: Self {
        Self(kind: kind, number: number.successor, size: size, embeds: embeds)
    }
}
