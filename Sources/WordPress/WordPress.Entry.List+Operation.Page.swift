import Cardinal
public import Operation
public import Operation_Walk

extension WordPress.Entry.List: Operation.Page {
    public var elements: [WordPress.Entry] { entries }

    public func next(after page: WordPress.Entry.Page) -> WordPress.Entry.Page? {
        let more =
            if let pages {
                !page.number.reaches(pages)
            } else if let total {
                Cardinal(page.number.window(page.size).upperBound) < total
            } else {
                UInt(entries.count) == page.size.count
            }
        return more ? page.next : nil
    }
}
