public import IETF_RFC_5280
public import ISO_8824
import ISO_8825

extension IETF.RFC.`5758`.Hash {
    public var objectIdentifier: ISO.`8824`.ObjectIdentifier {
        switch self {
        case .sha224: [2, 16, 840, 1, 101, 3, 4, 2, 4]
        case .sha256: [2, 16, 840, 1, 101, 3, 4, 2, 1]
        case .sha384: [2, 16, 840, 1, 101, 3, 4, 2, 2]
        case .sha512: [2, 16, 840, 1, 101, 3, 4, 2, 3]
        }
    }

    public var algorithmIdentifier: IETF.RFC.`5280`.AlgorithmIdentifier {
        IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: objectIdentifier)
    }

    public init(_ identifier: IETF.RFC.`5280`.AlgorithmIdentifier) throws(ISO.`8824`.Error) {
        guard let hash = Self.allCases.first(where: { $0.objectIdentifier == identifier.algorithm }) else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(identifier.algorithm) is not a hash of RFC 5758")
        }
        if let parameters = identifier.parameters {
            _ = try ISO.`8824`.Null(asn1Any: parameters)
        }
        self = hash
    }
}
