import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress.Entry {
    @Coded(nulls: .omitted)
    @frozen public struct Embedded: JSON.Coded, Hashable, Sendable {
        @Named("wp:featuredmedia") public var media: [WordPress.Entry.Embedded.Media]?
        @Named("wp:term") public var terms: [[WordPress.Entry.Embedded.Term]]?

        public init(media: [WordPress.Entry.Embedded.Media]? = nil, terms: [[WordPress.Entry.Embedded.Term]]? = nil) {
            self.media = media
            self.terms = terms
        }
    }
}
