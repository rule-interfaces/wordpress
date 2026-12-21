import Cardinal
import Coder_Macros
import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WordPress.Media {
    @Coded
    @frozen public struct Size: JSON.Coded, Hashable, Sendable {
        public var width: Cardinal
        public var height: Cardinal
        @Named("source_url") public var source: IETF.RFC.`3986`.URI

        public init(width: Cardinal, height: Cardinal, source: IETF.RFC.`3986`.URI) {
            self.width = width
            self.height = height
            self.source = source
        }
    }
}
