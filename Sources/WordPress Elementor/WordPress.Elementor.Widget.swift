#if Elementor
    public import JSON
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
            public var cards: Set<String>
            public var content: Fragment

            public init(id: String, type: String, document: String, settings: JSON = .null, hidden: Set<WordPress.Elementor.Screen> = [], cards: Set<String> = [], content: Fragment = Fragment()) {
                self.id = id
                self.type = type
                self.document = document
                self.settings = settings
                self.hidden = hidden
                self.cards = cards
                self.content = content
            }
        }
    }

    extension WordPress.Elementor.Widget {
        public static func all(in html: String) -> [Self] {
            var widgets: [Self] = []
            var open: [Element] = []
            var skipped: (name: String, depth: Int)?
            for token in WHATWG.HTML.Tokenizer(html) {
                if let element = skipped {
                    if case .end(let tag) = token, tag.name == element.name {
                        skipped = element.depth == 0 ? nil : (element.name, element.depth - 1)
                    } else if case .start(let tag) = token, tag.name == element.name {
                        skipped = (element.name, element.depth + 1)
                    }
                    continue
                }
                switch token {
                case .start(let tag):
                    if ["script", "style", "noscript", "template", "svg"].contains(tag.name) {
                        if !tag.selfClosing { skipped = (tag.name, 0) }
                        continue
                    }
                    let element = Element(tag, in: open.last, next: widgets.count)
                    if let widget = element.widget, widget == widgets.count {
                        widgets.append(Self(tag, document: element.document, hidden: element.hidden))
                    } else if let widget = element.widget {
                        widgets[widget].content.tokens.append(token)
                    }
                    if let holder = element.holder {
                        for name in WordPress.Elementor.Fragment.names(of: tag) where name.hasPrefix("type-") {
                            widgets[holder].cards.insert(String(name.dropFirst("type-".count)))
                        }
                    }
                    if !WordPress.Elementor.Fragment.void(tag) { open.append(element) }

                case .end(let tag):
                    guard let index = open.lastIndex(where: { $0.name == tag.name }) else { continue }
                    let widget = open[index].widget
                    open.removeSubrange(index...)
                    if let widget, open.last?.widget == widget { widgets[widget].content.tokens.append(token) }

                case .text, .comment, .doctype, .instruction:
                    if let widget = open.last?.widget { widgets[widget].content.tokens.append(token) }
                }
            }
            return widgets
        }

        init(_ tag: WHATWG.HTML.Token.Tag, document: String, hidden: Set<WordPress.Elementor.Screen>) {
            let settings: JSON
            do throws(JSON.Error) {
                settings = try JSON.parse(tag[attribute: "data-settings"] ?? "null")
            } catch {
                settings = .null
            }
            let type = tag[attribute: "data-widget_type"] ?? ""
            self.init(
                id: tag[attribute: "data-id"] ?? "",
                type: String(type.split(separator: ".", omittingEmptySubsequences: false).first ?? ""),
                document: document,
                settings: settings,
                hidden: hidden
            )
        }
    }
#endif
