public import IETF_RFC_5280
public import ISO_8824_1
import ISO_8825_1

extension IETF.RFC.`5758` {
    @frozen public enum Hash: Hashable, CaseIterable {
        case sha224
        case sha256
        case sha384
        case sha512
    }
}

extension IETF.RFC.`5758`.Hash {
    static let oidSha224: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 2, 4]
    static let oidSha256: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 2, 1]
    static let oidSha384: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 2, 2]
    static let oidSha512: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 4, 2, 3]

    public var objectIdentifier: ISO.`8824`.`1`.ObjectIdentifier {
        switch self {
        case .sha224: Self.oidSha224
        case .sha256: Self.oidSha256
        case .sha384: Self.oidSha384
        case .sha512: Self.oidSha512
        }
    }

    public var algorithmIdentifier: IETF.RFC.`5280`.AlgorithmIdentifier {
        IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: objectIdentifier)
    }

    public init(_ identifier: IETF.RFC.`5280`.AlgorithmIdentifier) throws(ISO.`8824`.`1`.Error) {
        guard let hash = Self.allCases.first(where: { $0.objectIdentifier == identifier.algorithm }) else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "\(identifier.algorithm) is not a hash of RFC 5758")
        }
        if let parameters = identifier.parameters {
            _ = try ISO.`8824`.`1`.Null(asn1Any: parameters)
        }
        self = hash
    }
}
