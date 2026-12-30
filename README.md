# ietf-rfc-5758

An independent implementation of IETF RFC 5758. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you need the algorithm identifiers RFC 5758 defines for ECDSA and DSA with SHA-2, such as ecdsa-with-SHA256.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5758", branch: "main")`
- `.product(name: "IETF RFC 5758", package: "ietf-rfc-5758")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 5758` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_5758

- `IETF.RFC.5758` (enum)
- `IETF.RFC.5758.Hash` (enum)
- `IETF.RFC.5758.Signature` (enum)
