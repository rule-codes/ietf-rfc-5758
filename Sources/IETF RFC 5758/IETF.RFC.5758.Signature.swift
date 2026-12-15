extension IETF.RFC.`5758` {
    @frozen public enum Signature: Hashable, Sendable, CaseIterable {
        case dsaWithSHA224
        case dsaWithSHA256
        case ecdsaWithSHA224
        case ecdsaWithSHA256
        case ecdsaWithSHA384
        case ecdsaWithSHA512
    }
}
