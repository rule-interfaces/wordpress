# wordpress

Use this package when a program reads the entries of a WordPress site through the REST API that every WordPress site serves, and you want the call as one typed value. `WordPress.API` is the root interface, with one operation: `entries` takes a `WordPress.Entry.Page` (a type, a page number and a page size) and answers a `WordPress.Entry.List`, the entries of that page with the count of all entries and of all pages. Build the client with `WordPress.API(over: WordPress.client(origin: origin, over: transport))` from the product `WordPress HTTP Client`, with the trait `HTTPClient`; the origin is the site's, given by the caller. `WordPress Test Support` holds an implementation that holds entries, the served fake and the laws as functions.

The package follows the pattern of [lettermint](https://github.com/rule-interfaces/lettermint): one requirement in the `@Interface` protocol and one typed route per operation, the coders by macro, and the failure once for the vendor. The paged answer has the form of the lists of [github](https://github.com/rule-interfaces/github).

## Model

- `WordPress.Entry` is one entry of any type: `id`, `link` (an RFC 3986 URI), `title`, `modified`, `excerpt`, and `content`, which a custom type may lack. `title`, `excerpt` and `content` are `WordPress.Rendered`: the HTML that the site rendered, in `html`. `modified` is `modified_gmt`, an `ISO.8601.DateTime` in UTC. Every other field of an entry is skipped.
- `WordPress.Entry.Kind` is the REST base of a type: `.posts`, `.pages`, or the base of a custom type, such as `itineraries`. It is not empty and holds only lowercase ASCII letters, digits, `-` and `_`.
- `WordPress.Entry.Page.Number` starts at `.first`, 1. `WordPress.Entry.Page.Size` is from 1 to 100; the default is `.maximum`, 100.

## Laws

- `WordPress.API.router` prints `.entries(page)` as `GET /wp-json/wp/v2/{kind}?page={number}&per_page={size}`, and reads the request back as the same call.
- The answer is the JSON array of entries. The header `X-WP-Total` is read as `total` and `X-WP-TotalPages` as `pages`; a header that is absent is `nil`.
- `WordPress.Entry.List.next(after: page)` is the next page while pages are left, and `nil` after the last. It decides by `pages` when the answer has it, by `total` when only that is known, and otherwise by a page that is full. `WordPress.API.Entries.walk(on:from:limit:)` reads every page this way.
- A response with a status from 400 to 599 is `WordPress.Failure.refused` with the status; WordPress answers 400 for a page past the last. A request that throws is `unreachable`, and an answer that is not a list of entries is `unreadable`.
- `WordPress.client(origin:over:)` resolves each request against the origin and asks for JSON. The route prints an absolute path, so a path in the origin is dropped: a site in a subdirectory is not reached.
- A served answer writes `modified` with the zone `Z`. WordPress writes it without a zone; both read as the same time.
- `WordPress.Entry.List(page, of: entries)` is the answer of a site that holds `entries`: the entries of that page, with the total and the count of pages.
- In `WordPress Test Support`, `WordPress.API.holding(_:)` answers each page of the entries it holds for each kind. It refuses a kind it does not hold with `404`, and a page past the last with `400`. `WordPress.API.served(_:)` is a function from a request to a response that answers with an implementation. `WordPress.API.Laws.reads(_:)` calls http-router's law `HTTP.Law.reads` with WordPress's root, and `WordPress.API.Laws.answers(_:as:)` holds when a page asked through the served implementation ends as it does when the implementation is called directly.
