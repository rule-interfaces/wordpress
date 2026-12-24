import Cardinal
import Coder_Macros
import IETF_RFC_3986
import ISO_8601_1
public import JSON
import JSON_IETF_RFC_3986
import JSON_ISO_8601
public import JSON_Macros

extension WordPress {
    @Coded(nulls: .omitted)
    @frozen public struct Entry: JSON.Coded, Hashable {
        public var id: Cardinal
        public var link: IETF.RFC.`3986`.URI
        public var title: WordPress.Rendered
        @Named("modified_gmt") public var modified: ISO.`8601`.`1`.DateTime
        @Named("date_gmt") public var published: ISO.`8601`.`1`.DateTime?
        public var excerpt: WordPress.Rendered
        public var content: WordPress.Rendered?
        public var slug: String?
        public var categories: [Cardinal]?
        @Named("featured_media") public var featured: Cardinal?
        @Named("_embedded") public var embedded: WordPress.Entry.Embedded?

        public init(
            id: Cardinal,
            link: IETF.RFC.`3986`.URI,
            title: WordPress.Rendered,
            modified: ISO.`8601`.`1`.DateTime,
            published: ISO.`8601`.`1`.DateTime? = nil,
            excerpt: WordPress.Rendered,
            content: WordPress.Rendered? = nil,
            slug: String? = nil,
            categories: [Cardinal]? = nil,
            featured: Cardinal? = nil,
            embedded: WordPress.Entry.Embedded? = nil
        ) {
            self.id = id
            self.link = link
            self.title = title
            self.modified = modified
            self.published = published
            self.excerpt = excerpt
            self.content = content
            self.slug = slug
            self.categories = categories
            self.featured = featured
            self.embedded = embedded
        }
    }
}

extension WordPress.Entry {
    public var image: WordPress.Image? {
        guard let media = embedded?.media?.first, let source = media.source else { return nil }
        return WordPress.Image(source: source, alternative: media.alternative)
    }

    public var named: [WordPress.Category] {
        (embedded?.terms ?? []).joined().filter { $0.taxonomy == "category" }.map {
            WordPress.Category(id: $0.id, name: $0.name)
        }
    }
}
