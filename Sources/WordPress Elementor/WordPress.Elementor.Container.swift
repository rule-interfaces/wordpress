#if Elementor
    public import Ordinal
    public import WordPress

    extension WordPress.Elementor {
        public struct Container: Hashable, Sendable {
            public let id: String
            public let document: String
            public let parent: Ordinal?
            public let place: Ordinal
            public let boxed: Bool
            public let hidden: Set<WordPress.Elementor.Screen>

            public init(id: String, document: String, parent: Ordinal? = nil, place: Ordinal, boxed: Bool = false, hidden: Set<WordPress.Elementor.Screen> = []) {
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
