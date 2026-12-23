#if Elementor
    public import WordPress

    extension WordPress.Elementor.Style {
        public struct Rule: Hashable, Sendable {
            public let element: String
            public let part: String
            public let minimum: Int?
            public let maximum: Int?
            public let declarations: [Declaration]

            public init(element: String, part: String = "", minimum: Int? = nil, maximum: Int? = nil, declarations: [Declaration]) {
                self.element = element
                self.part = part
                self.minimum = minimum
                self.maximum = maximum
                self.declarations = declarations
            }
        }
    }
#endif
