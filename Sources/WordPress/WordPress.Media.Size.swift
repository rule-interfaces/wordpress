public import Cardinal
public import Coder
public import IETF_RFC_3986
public import JSON
public import JSON_IETF_RFC_3986

extension WordPress.Media {
    @frozen public struct Size: Hashable, Sendable {
        public var width: Cardinal?
        public var height: Cardinal?
        public var source: IETF.RFC.`3986`.URI

        public init(width: Cardinal?, height: Cardinal?, source: IETF.RFC.`3986`.URI) {
            self.width = width
            self.height = height
            self.source = source
        }
    }
}

extension WordPress.Media.Size: JSON.Coded {
    public static var coder:
        Map<(Cardinal?, Cardinal?, IETF.RFC.`3986`.URI), Self, JSON.Error>.Coder<
            JSON.Object<
                Map<JSON, Cardinal?, JSON.Error>.Coder<JSON.Codec>,
                Map<JSON, Cardinal?, JSON.Error>.Coder<JSON.Codec>,
                IETF.RFC.`3986`.URI.Codec
            >
        >
    {
        let object = JSON.Object(
            JSON.Member("width", Self.length),
            JSON.Member("height", Self.length),
            JSON.Member("source_url", IETF.RFC.`3986`.URI.coder)
        )
        return Map.Coder(
            upstream: object,
            forward: { (fields: consuming (Cardinal?, Cardinal?, IETF.RFC.`3986`.URI)) throws(JSON.Error) in
                Self(width: fields.0, height: fields.1, source: fields.2)
            },
            backward: { (size: borrowing Self) throws(JSON.Error) in (size.width, size.height, size.source) }
        )
    }

    static var length: Map<JSON, Cardinal?, JSON.Error>.Coder<JSON.Codec> {
        JSON.coder.map(
            to: { (json: JSON) throws(JSON.Error) -> Cardinal? in
                switch json.value {
                case .bool, .null: return nil
                case .string(let text): return Swift.UInt(text).map { Cardinal($0) }
                default: return try Cardinal(json: json)
                }
            },
            from: { (length: borrowing Cardinal?) throws(JSON.Error) -> JSON in length.map(\.json) ?? .null }
        )
    }
}
