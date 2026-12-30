# Physical ROM Range Inventory

The original zmac listing accounts for each byte of the 23 physical ROMs. The range audit compares emitted listing bytes against the assembled ROM images, with continuous address coverage and exact device sizes. The original ZIP comparison separately qualifies the complete ROM set.

| Metric | Result |
| --- | ---: |
| Physical ROMs | 23/23 |
| Bytes inventoried | 303,104 |
| Contiguous source ranges | 5,811 |
| Source-typed bytes | 133,793 |
| Preserved declaration / format review bytes | 169,311 |

## Per-ROM coverage

| Physical ROM | Bytes | Source ranges | Review bytes |
| --- | ---: | ---: | ---: |
| ppq1 | 16384 | 226 | 7197 |
| ppq2 | 16384 | 248 | 9421 |
| ppq3 | 16384 | 166 | 10349 |
| ppq4 | 16384 | 128 | 13026 |
| ppq5 | 16384 | 216 | 9905 |
| ppq6 | 16384 | 255 | 10388 |
| ppq7 | 16384 | 139 | 10973 |
| ppq8 | 16384 | 127 | 12030 |
| ppq9 | 16384 | 171 | 9439 |
| ppq10 | 16384 | 109 | 12476 |
| ppq11 | 16384 | 128 | 13569 |
| ppq12 | 16384 | 82 | 12369 |
| ppq13 | 16384 | 199 | 8047 |
| ppq14 | 16384 | 135 | 9278 |
| pps1 | 8192 | 597 | 970 |
| pps2 | 8192 | 288 | 4060 |
| pps3 | 8192 | 156 | 2486 |
| pps4 | 8192 | 113 | 438 |
| pps5 | 8192 | 1428 | 1736 |
| pps6 | 8192 | 390 | 5762 |
| pps7 | 8192 | 39 | 3747 |
| pps8 | 8192 | 130 | 729 |
| pps9 | 8192 | 341 | 916 |

## Source representation

| Type | Bytes |
| --- | ---: |
| Native Z80 mnemonic | 8,421 |
| Byte declaration (review) | 151,275 |
| Glyph pointer table | 192 |
| TERSE colon entry | 973 |
| Symbolic execution-address word | 8,916 |
| TERSE inline operand | 10,851 |
| Glyph record | 938 |
| Motion quarter-wave magnitude table | 65 |
| Word declaration (review) | 3,034 |
| TERSE execution token | 29,648 |
| Uniform byte declaration (review) | 6,698 |
| Native 2-bpp image record | 68,869 |
| Extended descriptor prefix | 45 |
| Animation frame list | 294 |
| Sound pattern data | 736 |
| Counted text | 881 |
| Directory or action-list record | 809 |
| Uniform FF tail (review) | 4,557 |
| Program data (format review) | 3,747 |
| Cross-ROM image segment | 2,076 |
| ROM checksum table | 79 |

The image, sound, directory and text types are established by existing source annotations. TERSE token, operand and symbolic address word counts describe the explicit source representation. Uniform byte declarations describe observed contents. Format review identifies physical regions that retain their original bytes and require further semantic classification.

The [graphics and animation guide](graphics_animation.md) describes the glyph dispatch table, image records, counted text and descriptor prefixes.

## Range tables

Each TSV row records the physical ROM, configuration, selector, inclusive address range, size, source representation, source label or stable range identifier, first and last source line, and known consumer or annotation.

- [program-rom-ranges.tsv](reference/program-rom-ranges.tsv)
- [question-rom-ranges-1-5.tsv](reference/question-rom-ranges-1-5.tsv)
- [question-rom-ranges-6-10.tsv](reference/question-rom-ranges-6-10.tsv)
- [question-rom-ranges-11-14.tsv](reference/question-rom-ranges-11-14.tsv)

Run `./build.sh` from the repository root to regenerate the full listing-derived inventory in `build/rom-ranges.tsv` and the aggregate counts in `build/rom-range-summary.json`.

## Diagnostic Tables

| Physical range | Structure | Native consumer |
| --- | --- | --- |
| PPS9:$DF00-$DF32 | 17 three-byte configuration/checksum records | PPS5:$499D |
| PPS9:$DF38-$DF53 | 14 little-endian question-ROM checksum complements | PPS5:$49B5 |

The diagnostics calculate the byte sum and add the stored complement and
one. The [hardware reference](hardware.md) explains the bank-selection and
diagnostic contracts.

## Uniform Tail

PPS6:$6E33-$7FFF is a contiguous 4,557-byte range of $FF values. The
source names the physical tail and the audit checks every byte. Its format
is established; the range remains in review for consumer/use classification.
