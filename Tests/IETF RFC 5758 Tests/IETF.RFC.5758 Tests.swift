import IETF_RFC_5280
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5758

enum `IETF.RFC.5758 Tests` {}

extension `IETF.RFC.5758 Tests` {
    @Suite struct `Signature` {}
    @Suite struct `Hash` {}
}

func der(_ identifier: IETF.RFC.`5280`.AlgorithmIdentifier) throws(ISO.`8824`.`1`.Error) -> [UInt8] {
    var serializer = ISO.`8825`.`1`.DER.Serializer()
    try serializer.serialize(identifier)
    return serializer.serializedBytes
}

extension `IETF.RFC.5758 Tests`.`Signature` {
    @Test
    func `ecdsa-with-SHA256 is a SEQUENCE of its OID alone`() throws {
        let bytes = try der(IETF.RFC.`5758`.Signature.ecdsaWithSHA256.algorithmIdentifier)
        #expect(bytes == [0x30, 0x0A, 0x06, 0x08, 0x2A, 0x86, 0x48, 0xCE, 0x3D, 0x04, 0x03, 0x02])
    }

    @Test
    func `ecdsa-with-SHA384 is a SEQUENCE of its OID alone`() throws {
        let bytes = try der(IETF.RFC.`5758`.Signature.ecdsaWithSHA384.algorithmIdentifier)
        #expect(bytes == [0x30, 0x0A, 0x06, 0x08, 0x2A, 0x86, 0x48, 0xCE, 0x3D, 0x04, 0x03, 0x03])
    }

    @Test(arguments: IETF.RFC.`5758`.Signature.allCases)
    func `Each signature reads back from its AlgorithmIdentifier`(signature: IETF.RFC.`5758`.Signature) throws {
        let parsed = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: der(signature.algorithmIdentifier))
        #expect(try IETF.RFC.`5758`.Signature(parsed) == signature)
    }

    @Test
    func `A signature with parameters is refused`() throws {
        let identifier = IETF.RFC.`5280`.AlgorithmIdentifier(
            algorithm: IETF.RFC.`5758`.Signature.ecdsaWithSHA256.objectIdentifier,
            parameters: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.Null())
        )
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5758`.Signature(identifier) }
    }

    @Test
    func `An unknown algorithm is refused`() {
        let identifier = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 840, 10_045, 4, 1])
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5758`.Signature(identifier) }
    }

    @Test
    func `Each signature names its hash`() {
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA256.hash == .sha256)
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA384.hash == .sha384)
        #expect(IETF.RFC.`5758`.Signature.dsaWithSHA224.hash == .sha224)
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA512.hash == .sha512)
        #expect(IETF.RFC.`5758`.Signature.dsaWithSHA256.hash == .sha256)
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA224.hash == .sha224)
    }

    @Test
    func `Each signature has the identifier that RFC 5758 gives it`() {
        #expect(IETF.RFC.`5758`.Signature.dsaWithSHA224.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 3, 1])
        #expect(IETF.RFC.`5758`.Signature.dsaWithSHA256.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 3, 2])
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA224.objectIdentifier == [1, 2, 840, 10_045, 4, 3, 1])
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA256.objectIdentifier == [1, 2, 840, 10_045, 4, 3, 2])
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA384.objectIdentifier == [1, 2, 840, 10_045, 4, 3, 3])
        #expect(IETF.RFC.`5758`.Signature.ecdsaWithSHA512.objectIdentifier == [1, 2, 840, 10_045, 4, 3, 4])
    }
}

extension `IETF.RFC.5758 Tests`.`Hash` {
    @Test
    func `SHA-256 is accepted with absent and with NULL parameters`() throws {
        let absent = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [2, 16, 840, 1, 101, 3, 4, 2, 1])
        let null = IETF.RFC.`5280`.AlgorithmIdentifier(
            algorithm: [2, 16, 840, 1, 101, 3, 4, 2, 1],
            parameters: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.Null())
        )
        #expect(try IETF.RFC.`5758`.Hash(absent) == .sha256)
        #expect(try IETF.RFC.`5758`.Hash(null) == .sha256)
    }

    @Test
    func `A hash with other parameters is refused`() throws {
        let identifier = IETF.RFC.`5280`.AlgorithmIdentifier(
            algorithm: [2, 16, 840, 1, 101, 3, 4, 2, 2],
            parameters: try ISO.`8825`.`1`.`Any`(erasing: [1, 2, 3] as ISO.`8824`.`1`.ObjectIdentifier)
        )
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5758`.Hash(identifier) }
    }

    @Test(arguments: IETF.RFC.`5758`.Hash.allCases)
    func `Each hash reads back from its AlgorithmIdentifier`(hash: IETF.RFC.`5758`.Hash) throws {
        #expect(try IETF.RFC.`5758`.Hash(hash.algorithmIdentifier) == hash)
    }

    @Test
    func `Each hash has the identifier that RFC 5758 gives it`() {
        #expect(IETF.RFC.`5758`.Hash.sha224.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 2, 4])
        #expect(IETF.RFC.`5758`.Hash.sha256.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 2, 1])
        #expect(IETF.RFC.`5758`.Hash.sha384.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 2, 2])
        #expect(IETF.RFC.`5758`.Hash.sha512.objectIdentifier == [2, 16, 840, 1, 101, 3, 4, 2, 3])
    }

    @Test
    func `An algorithm that is not a hash of RFC 5758 is refused`() {
        let signature = IETF.RFC.`5758`.Signature.ecdsaWithSHA256.algorithmIdentifier
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5758`.Hash(signature) }
    }
}
