public import IETF_RFC_3986

extension WordPress {
    @frozen public struct Image: Hashable, Sendable {
        public var source: IETF.RFC.`3986`.URI
        public var alternative: String?

        public init(source: IETF.RFC.`3986`.URI, alternative: String? = nil) {
            self.source = source
            self.alternative = alternative
        }
    }
}
