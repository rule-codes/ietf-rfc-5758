public import IETF_RFC_5280
public import ISO_8824_1

extension IETF.RFC.`5758` {
    @frozen public enum Signature: Hashable, CaseIterable {
        case dsaWithSHA224
        case dsaWithSHA256
        case ecdsaWithSHA224
        case ecdsaWithSHA256
        case ecdsaWithSHA384
        case ecdsaWithSHA512
    }
}

extension IETF.RFC.`5758`.Signature {
    static let oidDsaWithSHA224: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 3, 1]
    static let oidDsaWithSHA256: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 3, 2]
    static let oidEcdsaWithSHA224: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 10_045, 4, 3, 1]
    static let oidEcdsaWithSHA256: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 10_045, 4, 3, 2]
    static let oidEcdsaWithSHA384: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 10_045, 4, 3, 3]
    static let oidEcdsaWithSHA512: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 10_045, 4, 3, 4]

    public var objectIdentifier: ISO.`8824`.`1`.ObjectIdentifier {
        switch self {
        case .dsaWithSHA224: Self.oidDsaWithSHA224
        case .dsaWithSHA256: Self.oidDsaWithSHA256
        case .ecdsaWithSHA224: Self.oidEcdsaWithSHA224
        case .ecdsaWithSHA256: Self.oidEcdsaWithSHA256
        case .ecdsaWithSHA384: Self.oidEcdsaWithSHA384
        case .ecdsaWithSHA512: Self.oidEcdsaWithSHA512
        }
    }

    public var hash: IETF.RFC.`5758`.Hash {
        switch self {
        case .dsaWithSHA224, .ecdsaWithSHA224: .sha224
        case .dsaWithSHA256, .ecdsaWithSHA256: .sha256
        case .ecdsaWithSHA384: .sha384
        case .ecdsaWithSHA512: .sha512
        }
    }

    public var algorithmIdentifier: IETF.RFC.`5280`.AlgorithmIdentifier {
        IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: objectIdentifier)
    }

    public init(_ identifier: IETF.RFC.`5280`.AlgorithmIdentifier) throws(ISO.`8824`.`1`.Error) {
        guard let signature = Self.allCases.first(where: { $0.objectIdentifier == identifier.algorithm }) else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "\(identifier.algorithm) is not a signature algorithm of RFC 5758")
        }
        guard identifier.parameters == nil else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "The AlgorithmIdentifier of \(identifier.algorithm) omits its parameters")
        }
        self = signature
    }
}
