#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        public struct Testimonial: Hashable, Sendable {
            public let text: String
            public let name: String
            public let title: String
            public let image: String?

            public init(text: String, name: String, title: String, image: String? = nil) {
                self.text = text
                self.name = name
                self.title = title
                self.image = image
            }
        }
    }

    extension WordPress.Elementor.Testimonial {
        public static func all(in widget: WordPress.Elementor.Widget) -> [Self] {
            widget.content.parts(of: "elementor-testimonial").map { slide in
                func words(_ part: String) -> String { slide.parts(of: "elementor-testimonial__" + part).first?.text ?? "" }
                return Self(
                    text: words("text"),
                    name: words("name"),
                    title: words("title"),
                    image: slide.parts(of: "elementor-testimonial__image").first?.first("src", of: "img")
                )
            }
        }
    }
#endif
