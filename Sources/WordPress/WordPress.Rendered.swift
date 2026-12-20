import Coder_Macros
public import JSON
public import JSON_Macros

extension WordPress {
    @Coded
    @frozen public struct Rendered: JSON.Coded, Hashable, Sendable {
        @Named("rendered") public var html: String

        public init(html: String) {
            self.html = html
        }
    }
}

extension WordPress.Rendered: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(html: value)
    }
}
