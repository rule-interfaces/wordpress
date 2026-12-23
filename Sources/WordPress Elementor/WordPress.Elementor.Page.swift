#if Elementor
    internal import Ordinal
    internal import WHATWG_HTML
    internal import WHATWG_HTML_Tokenizer
    public import WordPress

    extension WordPress.Elementor {
        public struct Page: Hashable, Sendable {
            public var containers: [WordPress.Elementor.Container]
            public var widgets: [WordPress.Elementor.Widget]

            public init(containers: [WordPress.Elementor.Container] = [], widgets: [WordPress.Elementor.Widget] = []) {
                self.containers = containers
                self.widgets = widgets
            }
        }
    }

    extension WordPress.Elementor.Page {
        public init(_ html: String) {
            self.init()
            var open: [WordPress.Elementor.Widget.Element] = []
            var skipped: (name: String, depth: Int, widget: Int?, icon: Bool, box: String)?
            for token in WHATWG.HTML.Tokenizer(html) {
                if let element = skipped {
                    if case .end(let tag) = token, tag.name == element.name {
                        skipped = element.depth == 0 ? nil : (element.name, element.depth - 1, element.widget, element.icon, element.box)
                    } else if case .start(let tag) = token {
                        if tag.name == element.name, !tag.selfClosing {
                            skipped = (element.name, element.depth + 1, element.widget, element.icon, element.box)
                        }
                        if element.icon, let widget = element.widget, let icon = widgets[widget].icon, icon.outline.isEmpty || icon.name == Self.stroked, let outline = Self.outline(of: tag) {
                            widgets[widget].icon = WordPress.Elementor.Icon(name: icon.name, box: element.box, outline: icon.outline + outline)
                        }
                    }
                    continue
                }
                switch token {
                case .start(let tag):
                    if ["script", "style", "noscript", "template", "svg"].contains(tag.name) {
                        let widget = open.last?.widget
                        let icon = Self.icon(tag, first: widget.map { widgets[$0].icon == nil } ?? false)
                        if let widget, let icon { widgets[widget].icon = icon }
                        if !tag.selfClosing { skipped = (tag.name, 0, widget, icon != nil, icon?.box ?? "") }
                        continue
                    }
                    let element = WordPress.Elementor.Widget.Element(tag, in: open.last, next: widgets.count, container: Ordinal(UInt(containers.count)))
                    if let container = element.container, container == Ordinal(UInt(containers.count)) {
                        containers.append(
                            WordPress.Elementor.Container(tag, document: element.document, parent: open.last?.container, place: Ordinal(UInt(widgets.count)), hidden: element.hidden)
                        )
                    }
                    if let widget = element.widget, widget == widgets.count, let type = tag[attribute: "data-widget_type"] {
                        widgets.append(WordPress.Elementor.Widget(tag, type: type, in: element))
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
        }

        static let stroked = "stroked"

        static func outline(of tag: WHATWG.HTML.Token.Tag) -> String? {
            func number(_ name: String) -> Double { tag[attribute: name].flatMap { Double($0) } ?? 0 }
            switch tag.name {
            case "path": return tag[attribute: "d"]

            case "line": return "M\(number("x1")) \(number("y1"))L\(number("x2")) \(number("y2"))"

            case "circle":
                let radius = number("r")
                return "M\(number("cx") - radius) \(number("cy"))a\(radius) \(radius) 0 1 0 \(2 * radius) 0a\(radius) \(radius) 0 1 0 \(-2 * radius) 0"

            default: return nil
            }
        }

        static func icon(_ tag: WHATWG.HTML.Token.Tag, first: Bool) -> WordPress.Elementor.Icon? {
            guard first, tag.name == "svg" else { return nil }
            let name = WordPress.Elementor.Fragment.names(of: tag).first { $0.hasPrefix("e-fa") } ?? ""
            guard let box = tag[attribute: "viewBox"] ?? tag[attribute: "viewbox"] else { return nil }
            if tag[attribute: "fill"] == "none" { return WordPress.Elementor.Icon(name: stroked, box: box, outline: "") }
            return WordPress.Elementor.Icon(name: String(name.dropFirst("e-".count)), box: box, outline: "")
        }
    }

    extension WordPress.Elementor.Container {
        init(_ tag: WHATWG.HTML.Token.Tag, document: String, parent: Ordinal?, place: Ordinal, hidden: Set<WordPress.Elementor.Screen>) {
            self.init(
                id: tag[attribute: "data-id"] ?? "",
                document: document,
                parent: parent,
                place: place,
                boxed: WordPress.Elementor.Fragment.names(of: tag).contains("e-con-boxed"),
                hidden: hidden
            )
        }
    }
#endif
