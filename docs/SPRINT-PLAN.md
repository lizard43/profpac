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

## WP1 Interim Checkpoint

- Native numeric call/jump operands: 10 → 0 (35 → 0 across the sprint).
- Explicit numeric execution-token statements: 2,924 → 619.
- Platform aliases: 54 → 116.
- Question dictionary: 130 initializers plus 401 reachable action definitions
  and four other source-labeled definitions (535 total).
- [Reference review inventory](release-reference-review.md) records the
  remaining token cells by physical ROM and target for the final review.
- Native ROM and archive qualification remains byte-exact. WP1 continued
  through the final token and RAM/I/O review.

## WP1 Final Review

The bounded symbolic review is complete. Native direct call/jump operands
remain symbolic. The final pass reconciles bank-aware platform and game
entries, established RAM fields, I/O ports and two screen-intercept wrappers.

| Metric | Final review |
| --- | ---: |
| Numeric execution-token cells | 383 (2,924 at baseline) |
| Platform aliases | 147 |
| Dictionary records | 1,218 |
| Remaining direct numeric RAM and adjacent TERSE memory operands | 866 |
| Remaining immediate numeric I/O operands | 5 |

The [reference review](release-reference-review.md) records the outstanding
cells, addresses and next steps. Semantic resolution transfers to the relevant
WP2 data and WP3 source contracts. Native ROM qualification remains byte-exact.

## WP2 Physical Inventory

The listing-derived range audit verifies all 303,104 bytes across all 23
physical ROMs and produces 5,541 contiguous source ranges. The
[ROM range inventory](rom-range-inventory.md) indexes 111,637 source-typed
bytes and 191,467 bytes in preserved declarations for format review.

The format review proceeds by ROM family and observed consumer: program
tables, native graphics and sound records, question directories and action
lists, counted text, then repeated declarations. Each reviewed block receives
a meaningful source name and format where established; remaining ranges carry
precise bounds and a follow-up. WP2 closes after the bounded family passes,
with the resulting range report and original assembly qualification.

### WP2 Program Data Increment 1

- Native glyph ABI: 96 pointer cells, 71 distinct glyph records, 938 record
  bytes and 192 table bytes, with physical ROM and character-code labels.
- Fifteen direct program images (2,655 bytes), three counted strings (52
  bytes), twelve extended descriptor prefixes (36 bytes) and two checksum
  tables (79 bytes).
- PPS6's 4,557-byte uniform FF tail has a named physical boundary and remains
  in consumer review.
- Program review bytes: 43,000 → 39,048. Overall source-typed bytes:
  111,637 → 115,589; physical inventory: all 303,104 bytes in 5,666 ranges.
- Native build and all audits pass; the original ROMs and ZIP are byte-exact.

See [program ROM data structures](program-rom-data.md). The next bounded
pass targets verified table consumers and the large banked data ranges.

### WP2 Program Data Increment 2

- Configuration-qualified round and application graph consumers establish
  28 additional single-device image records (8,676 bytes), one cross-device
  image record (2,076 bytes), one counted string (26 bytes) and three
  extended descriptor prefixes (9 bytes).
- Program review bytes: 39,048 → 28,261. Overall source-typed bytes:
  115,589 → 126,376; 5,693 physical ranges account for every ROM byte.
- Configuration-1 image at $9D7F spans PPS7/PPS8 through $A59A. Native listing
  audit qualifies both physical segments and their combined geometry.
- [DNA design reference](dna-design-reference.md) captures reusable original
  interfaces and their modern TERSE, ROMster and Dr TERSE applications.
  WP4 release review includes transferring suitable findings into the shared
  DNA reference with original source links.
- Native full build and all audits pass; original ROM and ZIP bytes match.
