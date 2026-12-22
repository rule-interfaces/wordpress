public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension WordPress.Entry.Page {
    @frozen public struct Part {
        public init() {}
    }
}

extension WordPress.Entry.Page.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = WordPress.Entry.Page

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<WordPress.Entry.Page> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            HTTP.Segment.Value<WordPress.Entry.Kind>()
            HTTP.Query.Field<WordPress.Entry.Page.Number>("page")
            HTTP.Query.Field<WordPress.Entry.Page.Size>("per_page")
            HTTP.Query.Field<Bool>("_embed", default: false)
        }
        .map(
            to: { parts in
                WordPress.Entry.Page(kind: parts.first.first.first, number: parts.first.first.second, size: parts.first.second, embeds: parts.second)
            },
            from: { page in Pair(Pair(Pair(page.kind, page.number), page.size), page.embeds) }
        )
    }
}

extension WordPress.Entry.Page.Part: Swift.Equatable {}
extension WordPress.Entry.Page.Part: Swift.Hashable {}
