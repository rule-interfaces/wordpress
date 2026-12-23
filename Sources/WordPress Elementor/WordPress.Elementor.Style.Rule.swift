#if Elementor
    public import Cardinal
    public import WordPress

    extension WordPress.Elementor.Style {
        public struct Rule: Hashable, Sendable {
            public let element: String
            public let part: String
            public let minimum: Cardinal?
            public let maximum: Cardinal?
            public let declarations: [Declaration]

            public init(element: String, part: String = "", minimum: Cardinal? = nil, maximum: Cardinal? = nil, declarations: [Declaration]) {
                self.element = element
                self.part = part
                self.minimum = minimum
                self.maximum = maximum
                self.declarations = declarations
            }
        }
    }
#endif
