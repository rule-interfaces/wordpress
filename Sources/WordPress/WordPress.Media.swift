import Cardinal
import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension WordPress {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable {
        public var id: Cardinal
        @Named("source_url") public var source: WordPress.Address
        @Named("mime_type") public var type: String
        public var title: WordPress.Rendered
        public var caption: WordPress.Rendered = ""
        @Named("alt_text") public var alternative: String = ""
        @Named("media_details") public var details: WordPress.Media.Details = WordPress.Media.Details()
    }
}
