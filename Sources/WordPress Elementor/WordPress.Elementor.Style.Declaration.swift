#if Elementor
    public import WordPress

    extension WordPress.Elementor.Style {
        public struct Declaration: Hashable, Sendable {
            public let name: String
            public let value: String

            public init(name: String, value: String) {
                self.name = name
                self.value = value
            }
        }
    }
#endif
