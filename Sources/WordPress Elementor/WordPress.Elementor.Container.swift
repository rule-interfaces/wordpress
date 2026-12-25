#if Elementor
    import Product_Macro
    public import Ordinal
    public import WordPress

    extension WordPress.Elementor {
        @Memberwise
        public struct Container: Hashable, Sendable {
            public let id: String
            public let document: String
            @Default(nil) public let parent: Ordinal?
            public let place: Ordinal
            @Default(false) public let boxed: Bool
            @Default([]) public let hidden: Set<WordPress.Elementor.Screen>
        }
    }
#endif
