public import IETF_RFC_9110

extension WordPress {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
