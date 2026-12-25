#if Elementor
    import Product_Macro
    public import JSON
    public import Ordinal
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    public import WordPress

    extension WordPress.Elementor {
        @Memberwise
        public struct Widget: Hashable, Sendable {
            public let id: String
            public let type: String
            public let document: String
            @Default(JSON.null) public let settings: JSON
            @Default([]) public let hidden: Set<WordPress.Elementor.Screen>
            @Default(nil) public let container: Ordinal?
            @Default(nil) public let anchor: String?
            @Default([]) public let names: [String]
            public var icon: WordPress.Elementor.Icon?
            public var cards: Set<String> = []
            public var content: Fragment = Fragment()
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
