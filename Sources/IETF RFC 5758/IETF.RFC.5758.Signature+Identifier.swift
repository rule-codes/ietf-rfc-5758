public import IETF_RFC_5280
public import ISO_8824

extension IETF.RFC.`5758`.Signature {
    public var objectIdentifier: ISO.`8824`.ObjectIdentifier {
        switch self {
        case .dsaWithSHA224: [2, 16, 840, 1, 101, 3, 4, 3, 1]
        case .dsaWithSHA256: [2, 16, 840, 1, 101, 3, 4, 3, 2]
        case .ecdsaWithSHA224: [1, 2, 840, 10_045, 4, 3, 1]
        case .ecdsaWithSHA256: [1, 2, 840, 10_045, 4, 3, 2]
        case .ecdsaWithSHA384: [1, 2, 840, 10_045, 4, 3, 3]
        case .ecdsaWithSHA512: [1, 2, 840, 10_045, 4, 3, 4]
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

    public init(_ identifier: IETF.RFC.`5280`.AlgorithmIdentifier) throws(ISO.`8824`.Error) {
        guard let signature = Self.allCases.first(where: { $0.objectIdentifier == identifier.algorithm }) else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(identifier.algorithm) is not a signature algorithm of RFC 5758")
        }
        guard identifier.parameters == nil else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "The AlgorithmIdentifier of \(identifier.algorithm) omits its parameters")
        }
        self = signature
    }
}
