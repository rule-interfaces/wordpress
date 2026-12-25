#if Elementor
    import Product_Macro
    public import Cardinal
    public import WordPress

    extension WordPress.Elementor.Style {
        @Memberwise
        public struct Rule: Hashable, Sendable {
            public let element: String
            @Default("") public let part: String
            @Default(nil) public let minimum: Cardinal?
            @Default(nil) public let maximum: Cardinal?
            public let declarations: [Declaration]
        }
    }
#endif
