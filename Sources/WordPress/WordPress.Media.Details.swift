import Cardinal
import Coder_Macros
public import JSON
public import JSON_Macros

extension WordPress.Media {
    @Coded(nulls: .omitted)
    @frozen public struct Details: JSON.Coded, Hashable, Sendable {
        public var width: Cardinal?
        public var height: Cardinal?
        public var sizes: [String: WordPress.Media.Size]?

        public init(width: Cardinal? = nil, height: Cardinal? = nil, sizes: [String: WordPress.Media.Size]? = nil) {
            self.width = width
            self.height = height
            self.sizes = sizes
        }
    }
}
