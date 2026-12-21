#if Elementor
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WordPress

    extension WordPress.Elementor.Widget {
        struct Element {
            let name: String
            let document: String
            let widget: Int?
        }
    }

    extension WordPress.Elementor.Widget.Element {
        init(_ tag: WHATWG.HTML.Token.Tag, in parent: Self?, next: Int) {
            let document = tag[attribute: "data-elementor-type"]
            self.init(
                name: tag.name,
                document: document ?? parent?.document ?? "",
                widget: tag[attribute: "data-widget_type"] != nil ? next : document != nil ? nil : parent?.widget
            )
        }
    }
#endif
