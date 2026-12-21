#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5280
    import IETF_RFC_5758
    import Testing

    extension Allocations {
        static let sha256Identifier = IETF.RFC.`5758`.Hash.sha256.algorithmIdentifier

        static let ecdsaWithSHA256Identifier = IETF.RFC.`5758`.Signature.ecdsaWithSHA256.algorithmIdentifier

        @Test
        func `Hash.init(_:) reads an algorithm identifier`() {
            Self.record("IETF.RFC.`5758`.Hash.init(_:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`5758`.Hash(Self.sha256Identifier)) } catch {}
            }
        }

        @Test
        func `Signature.init(_:) reads an algorithm identifier`() {
            Self.record("IETF.RFC.`5758`.Signature.init(_:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`5758`.Signature(Self.ecdsaWithSHA256Identifier)) } catch {}
            }
        }
    }
#endif
