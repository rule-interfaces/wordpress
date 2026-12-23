#if Elementor
    import Ordinal
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WordPress

    extension WordPress.Elementor.Widget {
        struct Element {
            let name: String
            let document: String
            let widget: Int?
            let holder: Int?
            let container: Ordinal?
            let hidden: Set<WordPress.Elementor.Screen>
        }
    }

    extension WordPress.Elementor.Widget.Element {
        init(_ tag: WHATWG.HTML.Token.Tag, in parent: Self?, next: Int, container: Ordinal) {
            let document = tag[attribute: "data-elementor-type"]
            let starts = tag[attribute: "data-widget_type"] != nil
            let classes = WordPress.Elementor.Fragment.names(of: tag)
            let hidden = WordPress.Elementor.Screen.allCases.filter { screen in classes.contains { $0 == "elementor-hidden-\(screen.rawValue)" } }
            self.init(
                name: tag.name,
                document: document ?? parent?.document ?? "",
                widget: starts ? next : document != nil ? nil : parent?.widget,
                holder: starts ? next : parent?.holder,
                container: tag[attribute: "data-element_type"] == "container" ? container : parent?.container,
                hidden: (parent?.hidden ?? []).union(hidden)
            )
        }
    }
#endif
