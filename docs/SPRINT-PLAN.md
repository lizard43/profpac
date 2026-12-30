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
| WP1 — Symbolic resolution | Complete — reference ledger maintained |
| WP2 — Data classification | Complete — all physical ranges reviewed and preserved |
| WP3 — Source readability | Complete — all 23 source units reviewed for roles, headers and established symbols |
| WP4 — Technical documentation | Complete — canonical guides, dictionary and reference tables |
| WP5 — Release qualification | Native qualification complete; release review pending |

| Metric | Sprint baseline | Current |
| --- | ---: | ---: |
| Direct numeric native calls/jumps | 35 | 0 |
| Explicit numeric execution-token cells | 2,924 | 353 |
| Platform dictionary aliases | 54 | 149 |
| Root / program / question dictionary records | 100 / 436 / 130 | 100 / 437 / 535 |
| Program ROM source-typed bytes | 30,728 | 52,945 |
| Full ROM source-typed bytes | 111,637 | 138,702 |
| Full ROM physical bytes inventoried | 303,104 | 303,104 |
| Native ROM images matching original | 23/23 | 23/23 |

The source-typed baseline is the first physical range audit, after WP1. The
[ROM inventory](rom-range-inventory.md) maintains current per-device coverage.

## Release Review and Follow-Up

The two bounded source and physical reviews are complete. The final native
build qualifies the complete ROM archive; the maintained reference ledger
and physical range inventory identify the remaining semantic research.

- Review and merge PR #8 before transferring ownership.
- Runtime qualification: MAME, Windows and physical boards, plus WB and ICEBOX
  synchronization, are separate from native assembly qualification.
- Research: 353 explicit numeric token cells, 867 explicit RAM operands, five
  immediate ports, and 164,402 format/consumer review bytes remain indexed
  by physical ROM, address and source location. Continue deeper naming and
  data-format research from those exact locations.
- Shared DNA design-reference rollout is checkpointed separately from this
  release. The Professor Pac-Man reference remains in the maintained guide.

See [build qualification](build.md), [technical debt](TECHNICAL-DEBT.md),
[reference review](reference/release-reference-review.md) and the
[ROM inventory](rom-range-inventory.md).
