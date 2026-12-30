# Professor Pac-Man TERSE Dictionary

The six JSON components describe the direct-threaded execution vocabulary of
the original ROM set. Each execution address is qualified by its physical ROM
and applicable bank configuration or question selector.

| Component | Contents |
| --- | --- |
| [runtime.json](runtime.json) | Original colon entry, INIT, NEXT, kernel and bank layout |
| [root-words.json](root-words.json) | 100 native root words with byte spans and stack contracts |
| [platform-words.json](platform-words.json) | 149 platform execution aliases |
| [game-words.json](game-words.json) | 437 program colon definitions |
| [question-words.json](question-words.json) | 535 colon definitions, 201 tier references and 14 bank directories |
| [compatibility.json](compatibility.json) | Original ROM hashes and bank layout |

The [TERSE glossary](terse_vocabulary.md) explains word names, semantics and
stack effects. The assembly units and shared include files establish each
symbol and bank context. Paths within the JSON metadata are relative to the
repository root. The schemas and original binary compatibility identity remain
stable as semantic coverage expands.

Build the ROMs with zmac and run `node tools/verify_dictionary.js` from the
repository root to verify the dictionary against the original bytes and
source symbols.
