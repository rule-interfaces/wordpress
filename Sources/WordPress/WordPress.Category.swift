public import Cardinal

extension WordPress {
    @frozen public struct Category: Hashable {
        public var id: Cardinal
        public var name: String

        public init(id: Cardinal, name: String) {
            self.id = id
            self.name = name
        }
    }
}
