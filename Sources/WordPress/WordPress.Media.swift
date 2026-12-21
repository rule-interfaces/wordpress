import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress {
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        public var id: Cardinal
        @Named("source_url") public var source: IETF.RFC.`3986`.URI
        @Named("mime_type") public var type: String
        public var title: WordPress.Rendered
        public var caption: WordPress.Rendered
        @Named("alt_text") public var alternative: String
        @Named("media_details") public var details: WordPress.Media.Details

        public init(
            id: Cardinal,
            source: IETF.RFC.`3986`.URI,
            type: String,
            title: WordPress.Rendered,
            caption: WordPress.Rendered = "",
            alternative: String = "",
            details: WordPress.Media.Details = WordPress.Media.Details()
        ) {
            self.id = id
            self.source = source
            self.type = type
            self.title = title
            self.caption = caption
            self.alternative = alternative
            self.details = details
        }
    }
}
