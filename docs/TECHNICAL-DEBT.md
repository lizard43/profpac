# Technical Debt

| ID | Status | Next Step |
| --- | --- | --- |
| ENG-001 | Continuing audit | Classify host tools by orchestration, packaging and independent verification; retain native DNA execution and compiler ownership. |
| ENG-002 | Source lineage research | Recover the original host source/loading session and XC output where archival material permits. |
| ENG-003 | Target architecture established | Maintain original gameplay, data, graphics and native hardware interfaces. |
| ENG-004 | Native ROM qualification | 23 ROMs and complete archive matched on Linux; schedule MAME, Windows and physical testing separately. |
| BUILD-001 | Packaging compatibility | Retain the existing exact TorrentZip packager. A Node.js 24.24 trial produced a different archive SHA-1; qualify a Node-only packaging implementation across supported hosts before switching. Python analysis helpers remain independent RE verification. |
| RE-001 | Development environment | Continue operand-aware FS.XC and PPQ residue comparison; commit a reproducible scan when ready. |
| RE-002 | Display semantics | Map the native A/B presentation dimensions to screen axes through runtime observation. |
| RE-003 | Symbolic reference review complete; tracked exceptions | Resolve the 383 numeric token cells, 866 numeric RAM operands and five immediate ports where WP2/WP3 establishes their context or role. See [reference review](reference/release-reference-review.md). |
| RE-004 | Physical inventory complete; semantic classification active | Review the 169,627 bytes in preserved declarations by format, consumer and bank. See [ROM range inventory](rom-range-inventory.md). |

See [Engineering Rules](../ENGINEERING-RULES.md) and the
[Development Environment Archaeology](development-residue.md) research report.

The WB and ICEBOX integration qualification remains a separate release follow-up: run the WB library verifier against the original ZIP and ICEBOX extracted-runtime tests against their synchronized dictionaries. See [dictionary](../dictionary/README.md).
