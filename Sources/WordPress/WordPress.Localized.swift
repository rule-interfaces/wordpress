public import JSON

extension WordPress {
    @frozen public struct Localized: Hashable, Sendable {
        public let name: String
        public let value: JSON

        public init(name: String, value: JSON) {
            self.name = name
            self.value = value
        }
    }
}

extension WordPress.Localized {
    public static func all(in script: String) -> [Self] {
        script.split(whereSeparator: \.isNewline).compactMap(Self.init(line:))
    }

    init?(line: Substring) {
        guard line.hasPrefix("var "), line.hasSuffix(";") else { return nil }
        let statement = line.dropFirst(4).dropLast()
        guard let equals = statement.firstRange(of: " = ") else { return nil }
        let name = statement[..<equals.lowerBound]
        guard !name.isEmpty, name.allSatisfy({ $0.isLetter || $0.isNumber || $0 == "_" || $0 == "$" }) else { return nil }
        let value: JSON
        do throws(JSON.Error) {
            value = try JSON.parse(String(statement[equals.upperBound...]))
        } catch {
            return nil
        }
        self.init(name: String(name), value: value)
    }
}
