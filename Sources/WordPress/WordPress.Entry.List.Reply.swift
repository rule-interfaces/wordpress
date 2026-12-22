import Cardinal
public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_9110
import JSON

extension WordPress.Entry.List {
    @frozen public struct Reply {
        public init() {}
    }
}

extension WordPress.Entry.List.Reply: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = WordPress.Entry.List

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> WordPress.Entry.List {
        let total = try Self.field(Self.total).parse(&input)
        let pages = try Self.field(Self.pages).parse(&input)
        let entries = try HTTP.Reply.JSON(JSON.Array(WordPress.Entry.coder)).parse(&input)
        return WordPress.Entry.List(entries: entries, total: total, pages: pages)
    }

    public func serialize(_ output: WordPress.Entry.List, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        try HTTP.Reply.JSON(JSON.Array(WordPress.Entry.coder)).serialize(output.entries, into: &buffer)
        buffer.headers.remove(Self.total)
        buffer.headers.remove(Self.pages)
        try Self.field(Self.total).serialize(output.total, into: &buffer)
        try Self.field(Self.pages).serialize(output.pages, into: &buffer)
    }
}

extension WordPress.Entry.List.Reply {
    public static var total: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-WP-Total") }

    public static var pages: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-WP-TotalPages") }

    static func field(_ name: IETF.RFC.`9110`.Field.Name) -> HTTP.Header.Field<HTTP.Router.Response, Cardinal>.Optional {
        .init(name)
    }
}

extension WordPress.Entry.List.Reply: Swift.Equatable {}
extension WordPress.Entry.List.Reply: Swift.Hashable {}
