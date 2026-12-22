#if Elementor
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer
    public import WordPress

    extension WordPress.Elementor {
        public struct Fragment: Hashable, Sendable {
            public var tokens: [WHATWG.HTML.Token]

            public init(tokens: [WHATWG.HTML.Token] = []) {
                self.tokens = tokens
            }
        }
    }

    extension WordPress.Elementor.Fragment {
        public var text: String {
            var words = ""
            for token in tokens {
                switch token {
                case .text(let text): words += text
                case .start(let tag), .end(let tag): if tag.display != .inline { words += " " }
                case .doctype, .comment, .instruction: break
                }
            }
            return words.split(whereSeparator: \.isWhitespace).joined(separator: " ")
        }

        public var html: String {
            tokens.reduce(into: "") { html, token in
                switch token {
                case .text(let text):
                    html += Self.escaped(text)

                case .start(let tag):
                    let attributes = tag.attributes.map { " \($0.name)=\"\(Self.escaped($0.value))\"" }.joined()
                    html += "<\(tag.name)\(attributes)>"

                case .end(let tag):
                    html += "</\(tag.name)>"

                case .doctype, .comment, .instruction:
                    break
                }
            }
        }

        public func parts(of name: String) -> [Self] {
            var parts: [Self] = []
            var open: (tag: String, depth: Int, tokens: [WHATWG.HTML.Token])?
            for token in tokens {
                guard let element = open else {
                    if case .start(let tag) = token, Self.names(of: tag).contains(Substring(name)), !Self.void(tag) { open = (tag.name, 0, []) }
                    continue
                }
                if case .end(let tag) = token, tag.name == element.tag {
                    if element.depth == 0 {
                        parts.append(Self(tokens: element.tokens))
                        open = nil
                        continue
                    }
                    open?.depth -= 1
                } else if case .start(let tag) = token, tag.name == element.tag {
                    open?.depth += 1
                }
                open?.tokens.append(token)
            }
            return parts
        }

        public func first(_ attribute: String, of name: String) -> String? {
            for case .start(let tag) in tokens where tag.name == name {
                if let value = tag[attribute: attribute], !value.isEmpty { return value }
            }
            return nil
        }

        static func names(of tag: WHATWG.HTML.Token.Tag) -> [Substring] {
            (tag[attribute: "class"] ?? "").split(whereSeparator: \.isWhitespace)
        }

        static func void(_ tag: WHATWG.HTML.Token.Tag) -> Bool {
            tag.selfClosing
                || ["area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr"].contains(tag.name)
        }

        static func escaped(_ text: String) -> String {
            text.replacing("&", with: "&amp;").replacing("<", with: "&lt;").replacing(">", with: "&gt;").replacing("\"", with: "&quot;")
        }
    }
#endif
