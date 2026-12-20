public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WordPress {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func entries(_ page: WordPress.Entry.Page) async throws(WordPress.Failure) -> WordPress.Entry.List
        }
    }
}

extension WordPress.API: HTTP.Interface {}
