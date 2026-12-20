public import Cardinal

extension WordPress.Entry {
    @frozen public struct List: Hashable, Sendable {
        public var entries: [WordPress.Entry]
        public var total: Cardinal?
        public var pages: Cardinal?

        public init(entries: [WordPress.Entry], total: Cardinal? = nil, pages: Cardinal? = nil) {
            self.entries = entries
            self.total = total
            self.pages = pages
        }
    }
}

extension WordPress.Entry.List {
    public init(_ page: WordPress.Entry.Page, of all: [WordPress.Entry]) {
        let window = page.number.window(page.size)
        let count = UInt(all.count)
        let entries = window.lowerBound < count ? Array(all[Int(window.lowerBound)..<Int(min(window.upperBound, count))]) : []
        let pages = count / page.size.count + (count % page.size.count == 0 ? 0 : 1)
        self.init(entries: entries, total: Cardinal(count), pages: Cardinal(pages))
    }
}
