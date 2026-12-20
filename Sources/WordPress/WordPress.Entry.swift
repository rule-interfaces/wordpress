import Cardinal
import Coder_Macros
import IETF_RFC_3986
import ISO_8601
public import JSON
import JSON_IETF_RFC_3986
import JSON_ISO_8601
public import JSON_Macros

extension WordPress {
    @Coded(nulls: .omitted)
    @frozen public struct Entry: JSON.Coded, Hashable, Sendable {
        public var id: Cardinal
        public var link: IETF.RFC.`3986`.URI
        public var title: WordPress.Rendered
        @Named("modified_gmt") public var modified: ISO.`8601`.DateTime
        @Named("date_gmt") public var published: ISO.`8601`.DateTime?
        public var excerpt: WordPress.Rendered
        public var content: WordPress.Rendered?

        public init(
            id: Cardinal,
            link: IETF.RFC.`3986`.URI,
            title: WordPress.Rendered,
            modified: ISO.`8601`.DateTime,
            published: ISO.`8601`.DateTime? = nil,
            excerpt: WordPress.Rendered,
            content: WordPress.Rendered? = nil
        ) {
            self.id = id
            self.link = link
            self.title = title
            self.modified = modified
            self.published = published
            self.excerpt = excerpt
            self.content = content
        }
    }
}
