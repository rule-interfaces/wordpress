public import WordPress

extension WordPress.API {
    @frozen
    public enum Laws {}
}

extension WordPress.API.Laws {
    public static func reads(_ call: WordPress.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: WordPress.API.router)
    }

    public static func answers(_ page: WordPress.Entry.Page, as implementation: WordPress.API) async -> Bool {
        let client = WordPress.API(sending: WordPress.API.served(implementation))
        return await answer(to: page, by: implementation) == answer(to: page, by: client)
    }

    private static func answer(to page: WordPress.Entry.Page, by wordpress: WordPress.API) async -> Result<WordPress.Entry.List, WordPress.Failure> {
        do throws(WordPress.Failure) {
            return .success(try await wordpress.entries(page))
        } catch {
            return .failure(error)
        }
    }
}
