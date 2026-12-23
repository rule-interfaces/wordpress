#if Elementor
    import Cardinal
    import WordPress

    extension WordPress.Elementor.Style {
        struct Block {
            let prelude: ArraySlice<UInt8>
            let body: ArraySlice<UInt8>
            let minimum: Cardinal?
            let maximum: Cardinal?
        }
    }

    extension WordPress.Elementor.Style.Block {
        var selectors: [String] {
            Self.parts(of: prelude, at: UInt8(ascii: ",")).map { Self.text($0) }
        }

        var declarations: [WordPress.Elementor.Style.Declaration] {
            Self.parts(of: body, at: UInt8(ascii: ";")).compactMap { part in
                guard let colon = part.firstIndex(of: UInt8(ascii: ":")) else { return nil }
                let name = Self.text(part[..<colon]).lowercased()
                let value = Self.text(part[(colon + 1)...])
                return name.isEmpty || value.isEmpty ? nil : WordPress.Elementor.Style.Declaration(name: name, value: value)
            }
        }

        static func all(in css: [UInt8]) -> [Self] {
            blocks(in: ArraySlice(uncommented(css)), minimum: nil, maximum: nil)
        }

        static func blocks(in css: ArraySlice<UInt8>, minimum: Cardinal?, maximum: Cardinal?) -> [Self] {
            var blocks: [Self] = []
            var start = css.startIndex
            while let open = first([UInt8(ascii: "{"), UInt8(ascii: ";")], in: css[start...]) {
                guard css[open] == UInt8(ascii: "{") else {
                    start = open + 1
                    continue
                }
                let prelude = css[start..<open]
                let close = closing(css[(open + 1)...])
                let body = css[(open + 1)..<close]
                let text = text(prelude)
                if text.hasPrefix("@media") {
                    blocks += Self.blocks(in: body, minimum: width("min-width", in: text) ?? minimum, maximum: width("max-width", in: text) ?? maximum)
                } else if !text.hasPrefix("@") {
                    blocks.append(Self(prelude: prelude, body: body, minimum: minimum, maximum: maximum))
                }
                start = Swift.min(close + 1, css.endIndex)
            }
            return blocks
        }

        static func width(_ name: String, in query: String) -> Cardinal? {
            guard let range = query.firstRange(of: name) else { return nil }
            return Cardinal(String(query[range.upperBound...].drop { !$0.isNumber }.prefix { $0.isNumber }))
        }

        static func text(_ bytes: ArraySlice<UInt8>) -> String {
            String(decoding: bytes, as: UTF8.self).split(whereSeparator: \.isWhitespace).joined(separator: " ")
        }

        static func uncommented(_ css: [UInt8]) -> [UInt8] {
            var kept: [UInt8] = []
            kept.reserveCapacity(css.count)
            var index = 0
            while index < css.count {
                if css[index] == UInt8(ascii: "/"), index + 1 < css.count, css[index + 1] == UInt8(ascii: "*") {
                    index += 2
                    while index + 1 < css.count, !(css[index] == UInt8(ascii: "*") && css[index + 1] == UInt8(ascii: "/")) { index += 1 }
                    index += 2
                } else {
                    kept.append(css[index])
                    index += 1
                }
            }
            return kept
        }

        static func closing(_ css: ArraySlice<UInt8>) -> Int {
            var depth = 0
            var start = css.startIndex
            while let mark = first([UInt8(ascii: "{"), UInt8(ascii: "}")], in: css[start...]) {
                if css[mark] == UInt8(ascii: "{") {
                    depth += 1
                } else if depth == 0 {
                    return mark
                } else {
                    depth -= 1
                }
                start = mark + 1
            }
            return css.endIndex
        }

        static func first(_ marks: [UInt8], in css: ArraySlice<UInt8>) -> Int? {
            var quote: UInt8?
            var depth = 0
            for index in css.indices {
                let byte = css[index]
                if let open = quote {
                    if byte == open { quote = nil }
                } else if byte == UInt8(ascii: "\"") || byte == UInt8(ascii: "'") {
                    quote = byte
                } else if byte == UInt8(ascii: "(") {
                    depth += 1
                } else if byte == UInt8(ascii: ")") {
                    depth = Swift.max(0, depth - 1)
                } else if depth == 0, marks.contains(byte) {
                    return index
                }
            }
            return nil
        }

        static func parts(of css: ArraySlice<UInt8>, at mark: UInt8) -> [ArraySlice<UInt8>] {
            var parts: [ArraySlice<UInt8>] = []
            var start = css.startIndex
            while let end = first([mark], in: css[start...]) {
                parts.append(css[start..<end])
                start = end + 1
            }
            parts.append(css[start...])
            return parts
        }
    }
#endif
