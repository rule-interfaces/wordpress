import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress.Entry.Embedded {
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        @Named("source_url") public var source: IETF.RFC.`3986`.URI?
        @Named("alt_text") public var alternative: String?

        public init(source: IETF.RFC.`3986`.URI? = nil, alternative: String? = nil) {
            self.source = source
            self.alternative = alternative
        }
    }
}
