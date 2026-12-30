# Professor Pac-Man TERSE Dictionary

The dictionary describes the direct-threaded execution vocabulary of the original
Professor Pac-Man ROM set. Each execution address belongs to a physical ROM and
its applicable bank configuration or question selector.

The six JSON components originate in [dnaTERSE-WB](https://github.com/lizard43/dnaTERSE-WB/tree/main/runtime/components/profpac-current).
This repository retains the established component schemas, component version
`v20261102-0008`, compatibility identity, and original ROM checksums.
The vocabulary grows here as the disassembly establishes additional names and
stack contracts.

| Component | Contents |
| --- | --- |
| [runtime.json](runtime.json) | Original colon entry, INIT, NEXT, kernel and bank layout |
| [root-words.json](root-words.json) | 100 native root words with names, byte spans and stack contracts |
| [platform-words.json](platform-words.json) | 54 platform execution aliases |
| [game-words.json](game-words.json) | 436 program colon definitions, scoped by ROM and configuration |
| [question-words.json](question-words.json) | 130 rooted initializers, 201 tier references and 14 EPROM bank directories |
| [compatibility.json](compatibility.json) | Original program and question ROM hashes and bank layout |

Use the [TERSE glossary](../docs/terse_vocabulary.md) for human-readable word
descriptions. The assembly includes and labeled definitions are the source
references for the symbols in these components.

The next dictionary increment extends the question layer to all 401 reachable
colon definitions and reconciles the program and platform names as the remaining
execution tokens are symbolized. The existing WB and ROM viewer workflows can
consume the same bank-aware component format.

Verification: build the original ROM images with zmac, then run
`node tools/verify_dictionary.js` from the repository root.
