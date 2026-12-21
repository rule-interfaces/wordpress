import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress {
    @Coded(nulls: .omitted)
    @frozen public struct Term: JSON.Coded, Hashable, Sendable {
        public var id: Cardinal
        public var link: IETF.RFC.`3986`.URI
        public var name: String
        public var slug: String
        public var taxonomy: String
        public var description: String
        public var parent: Cardinal?
        public var count: Cardinal?

        public init(
            id: Cardinal,
            link: IETF.RFC.`3986`.URI,
            name: String,
            slug: String,
            taxonomy: String,
            description: String = "",
            parent: Cardinal? = nil,
            count: Cardinal? = nil
        ) {
            self.id = id
            self.link = link
            self.name = name
            self.slug = slug
            self.taxonomy = taxonomy
            self.description = description
            self.parent = parent
            self.count = count
        }
    }
}
