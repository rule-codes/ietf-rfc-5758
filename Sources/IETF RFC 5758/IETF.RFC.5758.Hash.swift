extension IETF.RFC.`5758` {
    @frozen public enum Hash: Hashable, Sendable, CaseIterable {
        case sha224
        case sha256
        case sha384
        case sha512
    }
}
