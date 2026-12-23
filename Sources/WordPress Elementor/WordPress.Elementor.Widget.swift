#if Elementor
    public import JSON
    public import Ordinal
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    public import WordPress

    extension WordPress.Elementor {
        public struct Widget: Hashable, Sendable {
            public let id: String
            public let type: String
            public let document: String
            public let settings: JSON
            public let hidden: Set<WordPress.Elementor.Screen>
            public let container: Ordinal?
            public let anchor: String?
            public let names: [String]
            public var icon: WordPress.Elementor.Icon?
            public var cards: Set<String>
            public var content: Fragment

            public init(
                id: String,
                type: String,
                document: String,
                settings: JSON = .null,
                hidden: Set<WordPress.Elementor.Screen> = [],
                container: Ordinal? = nil,
                anchor: String? = nil,
                names: [String] = [],
                icon: WordPress.Elementor.Icon? = nil,
                cards: Set<String> = [],
                content: Fragment = Fragment()
            ) {
                self.id = id
                self.type = type
                self.document = document
                self.settings = settings
                self.hidden = hidden
                self.container = container
                self.anchor = anchor
                self.names = names
                self.icon = icon
                self.cards = cards
                self.content = content
            }
        }
    }

    extension WordPress.Elementor.Widget {
        public static func all(in html: String) -> [Self] { WordPress.Elementor.Page(html).widgets }

        init(_ tag: WHATWG.HTML.Token.Tag, type: String, in element: Element) {
            let settings: JSON
            do throws(JSON.Error) {
                settings = try JSON.parse(tag[attribute: "data-settings"] ?? "null")
            } catch {
                settings = .null
            }
            self.init(
                id: tag[attribute: "data-id"] ?? "",
                type: String(type.prefix { $0 != "." }),
                document: element.document,
                settings: settings,
                hidden: element.hidden,
                container: element.container,
                anchor: tag[attribute: "id"],
                names: WordPress.Elementor.Fragment.names(of: tag).map(String.init)
            )
        }
    }
#endif
