#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        public struct Style: Hashable, Sendable {
            public var variables: [String: String]
            public var rules: [Rule]

            public init(variables: [String: String] = [:], rules: [Rule] = []) {
                self.variables = variables
                self.rules = rules
            }
        }
    }

    extension WordPress.Elementor.Style {
        public init(_ css: String) {
            self.init()
            for block in Block.all(in: Array(css.utf8)) {
                let declarations = block.declarations
                for selector in block.selectors {
                    if let (element, part) = Self.element(in: selector) {
                        rules.append(Rule(element: element, part: part, minimum: block.minimum, maximum: block.maximum, declarations: declarations))
                    } else if block.minimum == nil, block.maximum == nil {
                        for declaration in declarations where declaration.name.hasPrefix("--") { variables[declaration.name] = declaration.value }
                    }
                }
            }
        }

        public static func + (lhs: Self, rhs: Self) -> Self {
            Self(variables: lhs.variables.merging(rhs.variables) { _, last in last }, rules: lhs.rules + rhs.rules)
        }

        public func resolved(_ value: String) -> String {
            var value = value
            for _ in 0..<8 {
                guard let start = value.firstRange(of: "var("), let end = Self.closing(value[start.upperBound...]) else { break }
                let parts = value[start.upperBound..<end].split(separator: ",", maxSplits: 1)
                let name = parts.first.map { String($0.filter { !$0.isWhitespace }) } ?? ""
                let other = parts.dropFirst().first.map { $0.trimming(while: \.isWhitespace) } ?? ""
                value.replaceSubrange(start.lowerBound...end, with: variables[name] ?? other)
            }
            return value
        }

        static func closing(_ text: Substring) -> String.Index? {
            var depth = 0
            for index in text.indices {
                if text[index] == "(" {
                    depth += 1
                } else if text[index] == ")" {
                    if depth == 0 { return index }
                    depth -= 1
                }
            }
            return nil
        }

        static func element(in selector: String) -> (element: String, part: String)? {
            let page = "page-"
            for (mark, kind) in [(".elementor-element-", ""), (".elementor-page-", page)] {
                guard let range = selector.ranges(of: mark).last else { continue }
                let element = selector[range.upperBound...].prefix { $0.isLetter || $0.isNumber }
                return (kind + element, selector[element.endIndex...].trimming(while: \.isWhitespace))
            }
            return nil
        }
    }

    extension Substring {
        func trimming(while drops: (Character) -> Bool) -> String {
            guard let last = lastIndex(where: { !drops($0) }) else { return "" }
            return String(self[...last].drop(while: drops))
        }
    }
#endif
