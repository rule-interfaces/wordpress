public import WordPress

extension WordPress.API {
    public static func holding(_ held: [WordPress.Entry.Kind: [WordPress.Entry]]) -> Self {
        Self(
            entries: { input throws(WordPress.Failure) in
                guard let all = held[input.page.kind] else { throw .refused(.notFound) }
                let list = WordPress.Entry.List(input.page, of: all)
                guard !list.entries.isEmpty || input.page.number == .first else { throw .refused(.badRequest) }
                return list
            }
        )
    }

    public static func served(_ api: WordPress.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
