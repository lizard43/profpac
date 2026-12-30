# Professor Pac-Man 1.0 Release Sprint

Release preparation: v20261229-0001, PR #8. The release provides reproducible
original ROM assembly, readable disassembly and a technical reference for
DNA hardware, bank switching and TERSE.

## Work Packages

| Package | Deliverable | Acceptance |
| --- | --- | --- |
| WP1 | Symbolic resolution | Native calls/jumps, TERSE tokens and RAM/I/O references use established names; any remaining reference has a ROM, address, observation and follow-up. |
| WP2 | Data classification | Inventory every byte of the nine 8 KiB and fourteen 16 KiB ROMs (303,104 bytes) by range, kind, name and producer or consumer where established. |
| WP3 | Source readability | All 23 assembly units reviewed for file/block headers, routine descriptions, register contracts, TERSE stack effects, labels and comments. |
| WP4 | Technical documentation | Maintained architecture, hardware, bank switching, software control flow, native services, TERSE glossary/dictionary, gameplay, question engine, graphics/animation, sound and build references. |
| WP5 | Release qualification | All 23 ROMs and full archive byte-exact; structural and dictionary checks pass; per-ROM coverage report and documentation links reviewed; release reviewed before ownership transfer. |

## Execution and Boundaries

- Run a primary pass and one final review per physical ROM. Prioritize
  established vocabulary and active execution paths.
- Classify data ranges using demonstrated structure, consumers and producer
  relationships. Preserve bounded regions for follow-up in the coverage
  report when additional evidence is needed.
- Apply DNA terminology, consistent assembly conventions and direct factual
  documentation. Keep useful SVG diagrams with their relevant references.
- Keep each change byte-exact, using the original zmac assembler and original
  ROM archive. Complete native build and structural/dictionary checks at
  every checkpoint.
- Record exact unresolved ranges or references in technical debt. Original
  development media recovery, physical-board measurement and historical
  symbol research continue separately from the release.
- Run MAME smoke tests when available. Record the Windows, MAME and physical
  hardware qualification scope separately from native ROM qualification.
- Review the release before merge and ownership transfer.

## Current Release Status

| Work Package | Status |
| --- | --- |
| WP1 — Symbolic resolution | Bounded reference review complete; semantic exceptions tracked |
| WP2 — Data classification | Physical inventory complete; program and question format review active |
| WP3 — Source readability | Planned bounded source review |
| WP4 — Technical documentation | Maintained guides consolidated; final coverage and shared DNA reference review |
| WP5 — Release qualification | Native build passes; remaining release checks tracked |

| Metric | Sprint baseline | Current |
| --- | ---: | ---: |
| Direct numeric native calls/jumps | 35 | 0 |
| Explicit numeric execution-token cells | 2,924 | 383 |
| Platform dictionary aliases | 54 | 147 |
| Root / program / question dictionary records | 100 / 436 / 130 | 100 / 436 / 535 |
| Program ROM source-typed bytes | 30,728 | 52,884 |
| Full ROM source-typed bytes | 111,637 | 133,793 |
| Full ROM physical bytes inventoried | 303,104 | 303,104 |
| Native ROM images matching original | 23/23 | 23/23 |

The source-typed baseline is the first physical range audit, after WP1. The
[ROM inventory](rom-range-inventory.md) maintains current per-device coverage.

## Remaining Work

- WP1 reference exceptions: 383 token cells, 866 direct/explicit RAM operands
  and five immediate ports; resolve by established consumer or field role in
  WP2/WP3. Source locations are in the [reference ledger](reference/release-reference-review.md).
- WP2: 20,844 program-ROM and 148,467 question-ROM review bytes. Review the
  remaining program tables and descriptor payloads, then question families.
  Each reviewed range receives a name and structure where established.
  Remaining ranges retain precise physical bounds and follow-up.
- WP3: review 23 assembly files for block headers, routine and register
  contracts, stack effects, labels and useful comments.
- WP4: maintain one canonical guide per subject, keep machine-generated
  evidence in reference data, remove superseded documents, and index
  applicable [DNA design patterns](dna-design-reference.md) in the shared
  Astrocadester DNA Design Reference with stable IDs and source links.
- WP5: repeat native assembly and verification, review documentation and
  links, qualify additional hosts and runtime as available, review release
  before merge and ownership transfer.

The latest [build qualification](build.md) and [technical debt](TECHNICAL-DEBT.md)
define the remaining acceptance boundary. Prior checkpoints remain in the
[PR history](https://github.com/lizard43/profpac/pull/8).
