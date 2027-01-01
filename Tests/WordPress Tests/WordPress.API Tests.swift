import Byte
import Cardinal
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import ISO_8601_1
import Interface
import Operation
import Operation_Walk
import Standard_Library_Extensions_Test_Support
import Testing
import WordPress
import WordPress_Test_Support

extension WordPress.API {
    @Suite
    struct Test {
        @Suite(.hang)
        struct Unit {}

        @Suite(.hang)
        struct Integration {}
    }
}

extension WordPress.API.Test.Unit {
    static let fixture = #"""
        [
          {
            "id": 12,
            "date_gmt": "2026-12-17T17:57:15",
            "modified_gmt": "2026-12-18T08:01:02",
            "slug": "a-first-walk",
            "status": "publish",
            "type": "post",
            "link": "https://example.org/a-first-walk/",
            "title": {"rendered": "A first walk"},
            "content": {"rendered": "<p>We walked to the lake.</p>\n", "protected": false},
            "excerpt": {"rendered": "<p>We walked.</p>\n", "protected": false},
            "author": 1,
            "categories": [3, 4]
          },
          {
            "id": 7,
            "date_gmt": "2026-11-02T10:00:00",
            "modified_gmt": "2026-11-02T10:00:00",
            "slug": "rain-and-tea",
            "status": "publish",
            "type": "post",
            "link": "https://example.org/rain-and-tea/",
            "title": {"rendered": "Rain &amp; tea"},
            "content": {"rendered": "<p>It rained.</p>\n", "protected": false},
            "excerpt": {"rendered": "<p>It rained.</p>\n", "protected": false}
          }
        ]
        """#

    static func response(_ body: String, total: String, pages: String) -> HTTP.Router.Response {
        var response = HTTP.Router.Response(status: .ok)
        response.headers.append(IETF.RFC.`9110`.Field(name: .init(unchecked: "X-WP-Total"), value: .init(unchecked: total)))
        response.headers.append(IETF.RFC.`9110`.Field(name: .init(unchecked: "X-WP-TotalPages"), value: .init(unchecked: pages)))
        response.content = Array(body.utf8).map(Byte.init(bitPattern:))
        return response
    }

    static func entry(_ id: UInt, content: WordPress.Rendered? = "<p>Text.</p>") throws -> WordPress.Entry {
        WordPress.Entry(
            id: Cardinal(id),
            link: try IETF.RFC.`3986`.URI("https://example.org/?p=\(id)"),
            title: WordPress.Rendered(html: "Entry \(id)"),
            modified: try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 17, hour: 17, minute: 57, second: 15),
            excerpt: "<p>Entry.</p>",
            content: content
        )
    }

    @Test
    func `a page of a type is a GET of its REST base with the page and its size`() throws {
        let page = WordPress.Entry.Page(kind: try #require(.init(rawValue: "itineraries")), number: .first, size: .maximum)
        let request = try WordPress.API.router.request(for: .entries(page))

        #expect(request.method == .get)
        #expect(request.target.reference == "/wp-json/wp/v2/itineraries?page=1&per_page=100")
        #expect(try WordPress.API.Laws.reads(.entries(page)))
        #expect(try WordPress.API.Laws.reads(.entries(.init(kind: .pages, number: try #require(.init(rawValue: 3)), size: try #require(.init(rawValue: 10))))))
    }

    @Test
    func `a kind is a REST base, and a page size is from 1 to 100`() {
        #expect(WordPress.Entry.Kind(rawValue: "") == nil)
        #expect(WordPress.Entry.Kind(rawValue: "a/b") == nil)
        #expect(WordPress.Entry.Kind(rawValue: "Posts") == nil)
        #expect(WordPress.Entry.Kind(rawValue: "travel_itineraries")?.description == "travel_itineraries")
        #expect(WordPress.Entry.Page.Size(rawValue: 0) == nil)
        #expect(WordPress.Entry.Page.Size(rawValue: 101) == nil)
        #expect(WordPress.Entry.Page.Number(rawValue: 0) == nil)
        #expect(WordPress.Entry.Page.Number.first < WordPress.Entry.Page.Number.first.successor)
    }

    @Test
    func `an answer is read as its entries, the total and the count of pages`() async throws {
        let wordpress = WordPress.API(sending: { _ in Self.response(Self.fixture, total: "2", pages: "1") })

        let list = try await wordpress.entries(.init(kind: .posts))

        #expect(list.total == 2)
        #expect(list.pages == 1)
        #expect(list.entries.map(\.id) == [12, 7])
        let first = try #require(list.entries.first)
        #expect(first.link == (try IETF.RFC.`3986`.URI("https://example.org/a-first-walk/")))
        #expect(first.title.html == "A first walk")
        #expect(first.excerpt.html == "<p>We walked.</p>\n")
        #expect(first.content?.html == "<p>We walked to the lake.</p>\n")
        #expect(first.modified == (try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 18, hour: 8, minute: 1, second: 2)))
        #expect(first.published == (try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 17, hour: 17, minute: 57, second: 15)))
        #expect(list.entries.last?.title.html == "Rain &amp; tea")
        #expect(list.next(after: .init(kind: .posts)) == nil)
    }

    @Test
    func `an entry of a custom type may have no content`() async throws {
        let body = #"[{"id":3,"modified_gmt":"2026-12-17T17:57:15","link":"https://example.org/itinerary/three/","title":{"rendered":"Three"},"excerpt":{"rendered":""}}]"#
        let wordpress = WordPress.API(sending: { _ in Self.response(body, total: "1", pages: "1") })

        let list = try await wordpress.entries(.init(kind: try #require(.init(rawValue: "itineraries"))))

        #expect(list.entries.first?.content == nil)
    }

    @Test
    func `an entry with embedded resources gives its slug, category ids and names, and featured image`() async throws {
        let body = #"""
            [{"id":5,"modified_gmt":"2026-12-17T17:57:15","slug":"a-day-out","link":"https://example.org/a-day-out/",
              "title":{"rendered":"A day out"},"excerpt":{"rendered":""},"categories":[3,4],"featured_media":9,
              "_embedded":{
                "wp:featuredmedia":[{"id":9,"source_url":"https://example.org/lake.jpg","alt_text":"A lake at dawn"}],
                "wp:term":[[{"id":3,"name":"Walks","taxonomy":"category"},{"id":4,"name":"Lakes","taxonomy":"category"}],[{"id":8,"name":"dawn","taxonomy":"post_tag"}]]
              }}]
            """#
        let wordpress = WordPress.API(sending: { _ in Self.response(body, total: "1", pages: "1") })

        let entry = try #require(try await wordpress.entries(.init(kind: .posts, embeds: true)).entries.first)

        #expect(entry.slug == "a-day-out")
        #expect(entry.categories == [3, 4])
        #expect(entry.featured == 9)
        #expect(entry.image == WordPress.Image(source: try IETF.RFC.`3986`.URI("https://example.org/lake.jpg"), alternative: "A lake at dawn"))
        #expect(entry.named == [WordPress.Category(id: 3, name: "Walks"), WordPress.Category(id: 4, name: "Lakes")])
    }

    @Test
    func `an entry without embedded resources, or of a type without categories and media, gives none of them`() async throws {
        let list = try await WordPress.API(sending: { _ in Self.response(Self.fixture, total: "2", pages: "1") }).entries(.init(kind: .posts))
        let first = try #require(list.entries.first)
        let last = try #require(list.entries.last)
        #expect(first.slug == "a-first-walk")
        #expect(first.categories == [3, 4])
        #expect(first.image == nil)
        #expect(first.named.isEmpty)
        #expect(last.categories == nil)
        #expect(last.featured == nil)

        let body =
            #"[{"id":3,"modified_gmt":"2026-12-17T17:57:15","link":"https://example.org/i/three/","title":{"rendered":"Three"},"excerpt":{"rendered":""},"featured_media":0,"_embedded":{"wp:featuredmedia":[{"code":"rest_post_invalid_id"}]}}]"#
        let bare = try await WordPress.API(sending: { _ in Self.response(body, total: "1", pages: "1") }).entries(.init(kind: .posts, embeds: true))
        #expect(bare.entries.first?.image == nil)
        #expect(bare.entries.first?.slug == nil)
        #expect(bare.entries.first?.named.isEmpty == true)
    }

    @Test
    func `a page that embeds asks with the embed parameter, and the router reads it back`() throws {
        let page = WordPress.Entry.Page(kind: .posts, embeds: true)
        let request = try WordPress.API.router.request(for: .entries(page))

        #expect(request.target.reference == "/wp-json/wp/v2/posts?page=1&per_page=100&_embed=true")
        #expect(try WordPress.API.Laws.reads(.entries(page)))
        #expect(WordPress.Entry.List(entries: [], total: 3, pages: 2).next(after: page)?.embeds == true)
    }

    @Test
    func `more pages are left while the page is before the count of pages`() throws {
        let size = try #require(WordPress.Entry.Page.Size(rawValue: 2))
        let first = WordPress.Entry.Page(kind: .posts, size: size)
        let second = WordPress.Entry.Page(kind: .posts, number: try #require(.init(rawValue: 2)), size: size)

        #expect(WordPress.Entry.List(entries: [], total: 3, pages: 2).next(after: first) == second)
        #expect(WordPress.Entry.List(entries: [], total: 3, pages: 2).next(after: second) == nil)
        #expect(WordPress.Entry.List(entries: [], total: 3).next(after: first) == second)
        #expect(WordPress.Entry.List(entries: [], total: 4).next(after: second) == nil)
        #expect(WordPress.Entry.List(entries: [try Self.entry(1), try Self.entry(2)]).next(after: first) == second)
        #expect(WordPress.Entry.List(entries: [try Self.entry(1)]).next(after: first) == nil)
    }

    @Test
    func `a refusal is the status WordPress answered`() async {
        let wordpress = WordPress.API(sending: { _ in HTTP.Router.Response(status: .badRequest) })

        await #expect(throws: WordPress.Failure.refused(.badRequest)) { try await wordpress.entries(.init(kind: .posts)) }
    }

    @Test
    func `an origin that does not answer is unreachable`() async {
        struct Offline: Swift.Error {}
        let wordpress = WordPress.API(sending: { _ in throw Offline() })

        await #expect(throws: WordPress.Failure.unreachable) { try await wordpress.entries(.init(kind: .posts)) }
    }

    @Test
    func `an answer that is not a list of entries is unreadable`() async {
        let wordpress = WordPress.API(sending: { _ in Self.response(#"{"id":1}"#, total: "1", pages: "1") })

        await #expect(throws: WordPress.Failure.unreadable) { try await wordpress.entries(.init(kind: .posts)) }
    }
}

extension WordPress.API.Test.Integration {
    static func held(_ count: UInt) throws -> [WordPress.Entry] {
        try (1...count).map { try WordPress.API.Test.Unit.entry($0, content: $0 == 2 ? nil : "<p>Text.</p>") }
    }

    @Test
    func `the walk over the served fake reads every held entry once, in order`() async throws {
        let entries = try Self.held(5)
        let wordpress = WordPress.API(sending: WordPress.API.served(.holding([.posts: entries])))
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
        let first = WordPress.Entry.Page(kind: .posts, size: try #require(.init(rawValue: 2)))

        let walked = try await WordPress.API.Entries.walk(on: wordpress, from: first, limit: limit)

        #expect(walked == entries)
    }

    @Test
    func `the fake refuses a page past the last and a kind it does not hold`() async throws {
        let wordpress = WordPress.API(sending: WordPress.API.served(.holding([.posts: try Self.held(2)])))
        let past = WordPress.Entry.Page(kind: .posts, number: try #require(.init(rawValue: 2)), size: .maximum)

        await #expect(throws: WordPress.Failure.refused(.badRequest)) { try await wordpress.entries(past) }
        await #expect(throws: WordPress.Failure.refused(.notFound)) { try await wordpress.entries(.init(kind: .pages)) }
        #expect(try await wordpress.entries(.init(kind: .posts)).entries.count == 2)
    }

    @Test
    func `a page asked through the answer ends as the implementation called directly`() async throws {
        let wordpress = WordPress.API.holding([.posts: try Self.held(3), .pages: []])
        let size = try #require(WordPress.Entry.Page.Size(rawValue: 2))

        #expect(await WordPress.API.Laws.answers(.init(kind: .posts, size: size), as: wordpress))
        #expect(await WordPress.API.Laws.answers(.init(kind: .posts, number: try #require(.init(rawValue: 2)), size: size), as: wordpress))
        #expect(await WordPress.API.Laws.answers(.init(kind: .posts, number: try #require(.init(rawValue: 3)), size: size), as: wordpress))
        #expect(await WordPress.API.Laws.answers(.init(kind: .pages), as: wordpress))
    }
}
