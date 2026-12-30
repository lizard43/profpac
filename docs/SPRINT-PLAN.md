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

## Baseline

| Metric | Baseline |
| --- | ---: |
| Native ROM images matching original | 23/23 |
| Numeric native call/jump operands | 10 (25 resolved in prior increment) |
| Numeric execution-token DW statements with explicit execution-token comments | 2,924 |
| Address-only hexadecimal DB bytes | 186,626 |
| Native root dictionary records | 100 |
| Platform dictionary aliases | 54 |
| Game colon dictionary records | 436 |
| Question initializers indexed | 130 |
| Reachable question colon definitions | 401 |

The dictionary's established WB component format remains the common format
for the ROM viewer and workbench. The [Engineering Rules](../ENGINEERING-RULES.md)
and [Technical Debt](TECHNICAL-DEBT.md) govern the sprint.

## WP1 Checkpoint

- Native numeric call/jump operands: 10 → 0 (35 → 0 across the sprint).
- Explicit numeric execution-token statements: 2,924 → 619.
- Platform aliases: 54 → 116.
- Question dictionary: 130 initializers plus 401 reachable action definitions
  and four other source-labeled definitions (535 total).
- [Reference review inventory](release-reference-review.md) records the
  remaining token cells by physical ROM and target for the final review.
- Native ROM and archive qualification remains byte-exact. WP1 remains active
  through the final token and RAM/I/O review.
