import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
import Product_Macro

extension WordPress {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Term: JSON.Coded, Hashable {
        public var id: Cardinal
        public var link: IETF.RFC.`3986`.URI
        public var name: String
        public var slug: String
        public var taxonomy: String
        public var description: String = ""
        public var parent: Cardinal?
        public var count: Cardinal?
    }
}
