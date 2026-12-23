#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        public struct Container: Hashable, Sendable {
            public let id: String
            public let document: String
            public let parent: Int?
            public let place: Int
            public let boxed: Bool
            public let hidden: Set<WordPress.Elementor.Screen>

            public init(id: String, document: String, parent: Int? = nil, place: Int, boxed: Bool = false, hidden: Set<WordPress.Elementor.Screen> = []) {
                self.id = id
                self.document = document
                self.parent = parent
                self.place = place
                self.boxed = boxed
                self.hidden = hidden
            }
        }
    }
#endif
