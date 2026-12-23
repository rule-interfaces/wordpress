#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        public struct Icon: Hashable, Sendable {
            public let name: String
            public let box: String
            public let outline: String

            public init(name: String, box: String, outline: String) {
                self.name = name
                self.box = box
                self.outline = outline
            }
        }
    }
#endif
