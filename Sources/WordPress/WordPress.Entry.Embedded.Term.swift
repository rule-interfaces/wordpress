import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress.Entry.Embedded {
    @Coded(nulls: .omitted)
    @frozen public struct Term: JSON.Coded, Hashable, Sendable {
        public var id: Cardinal
        public var name: String
        public var taxonomy: String?

        public init(id: Cardinal, name: String, taxonomy: String? = nil) {
            self.id = id
            self.name = name
            self.taxonomy = taxonomy
        }
    }
}
