#if HTTPClient
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing
    import WordPress
    import WordPress_HTTP_Client

    extension WordPress.Entry.Page {
        @Suite
        struct Test {
            @Suite(.hang)
            struct Integration {}
        }
    }

    extension WordPress.Entry.Page.Test.Integration {
        @Test
        func `the client asks the given site's origin for JSON, and the router reads the request back as the same page`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let received = Mutex<[WordPress.Entry.Page]>([])
            let fake = WordPress.API(entries: { input in
                received.withLock { $0.append(input.page) }
                return WordPress.Entry.List(entries: [], total: 0, pages: 0)
            })
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await HTTP.answer(request, with: fake)
            }
            let wordpress = WordPress.API(over: WordPress.client(origin: try IETF.RFC.`3986`.URI("https://example.org"), over: network))
            let page = WordPress.Entry.Page(kind: .pages)

            let list = try await wordpress.entries(page)

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://example.org/wp-json/wp/v2/pages?page=1&per_page=100")
            #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
            #expect(received.withLock { $0 } == [page])
            #expect(list.next(after: page) == nil)
        }
    }
#endif
