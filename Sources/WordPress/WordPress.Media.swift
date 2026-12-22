import Cardinal
import Coder_Macros
public import JSON
public import JSON_Macros

extension WordPress {
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        public var id: Cardinal
        @Named("source_url") public var source: WordPress.Address
        @Named("mime_type") public var type: String
        public var title: WordPress.Rendered
        public var caption: WordPress.Rendered
        @Named("alt_text") public var alternative: String
        @Named("media_details") public var details: WordPress.Media.Details

        public init(
            id: Cardinal,
            source: WordPress.Address,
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
