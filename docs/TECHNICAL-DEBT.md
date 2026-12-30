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
| RE-003 | Symbolic reference review complete; tracked exceptions | Resolve 353 numeric token cells, 867 numeric RAM operands and five immediate ports by context or field role. See [reference review](reference/release-reference-review.md). |
| RE-004 | Physical inventory and bounded review complete | Continue semantic research on the 164,402 bytes in preserved declarations by format, consumer and bank. See [ROM range inventory](rom-range-inventory.md). |

See [Engineering Rules](../ENGINEERING-RULES.md). The host-development
research compares the original FS.XC signatures against the resident runtime
and question-ROM data. Exact-seed comparison identified the active _CASES
primitive at PPS1:$0436. Host dictionary reconstruction and operand-aware
matching remain research topics. Question-module residue is documented in
[Question ROM Architecture](question_roms.md#shared-question-rom-data).
