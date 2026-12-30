# Professor Pac-Man TERSE Dictionary

The dictionary describes the direct-threaded execution vocabulary of the original
Professor Pac-Man ROM set. Each execution address belongs to a physical ROM and
its applicable bank configuration or question selector.

The six JSON components originate in [dnaTERSE-WB](https://github.com/lizard43/dnaTERSE-WB/tree/main/runtime/components/profpac-current).
This repository retains the established component schemas, binary compatibility
identity and original ROM checksums. The dictionary revision advances from
`v20261102-0008` to `v20261229-0001`.
The vocabulary grows here as the disassembly establishes additional names and
stack contracts.

| Component | Contents |
| --- | --- |
| [runtime.json](runtime.json) | Original colon entry, INIT, NEXT, kernel and bank layout |
| [root-words.json](root-words.json) | 100 native root words with names, byte spans and stack contracts |
| [platform-words.json](platform-words.json) | 116 platform execution aliases |
| [game-words.json](game-words.json) | 436 program colon definitions, scoped by ROM and configuration |
| [question-words.json](question-words.json) | 535 colon definitions (130 initializers, 401 reachable action definitions, four additional source-labeled definitions), 201 tier references and 14 bank directories |
| [compatibility.json](compatibility.json) | Original program and question ROM hashes and bank layout |

Use the [TERSE glossary](../docs/terse_vocabulary.md) for human-readable word
descriptions. The assembly includes and labeled definitions are the source
references for the symbols in these components.

The question layer indexes all 401 reachable
colon definitions, in addition to 130 initializers and four source-labeled definitions. The next increment reconciles the remaining program and platform
execution tokens. The existing WB and ROM viewer workflows can
consume the same bank-aware component format.

Verification: build the original ROM images with zmac, then run
`node tools/verify_dictionary.js` from the repository root.

The WB Stage 5 verifier pins the previous 54-alias and 130-initializer record
counts. Synchronizing this expanded dictionary into WB includes updating
those coverage checks to distinguish initializers and action definitions.
The binary compatibility identity remains unchanged.
