# Physical ROM Range Inventory

The original zmac listing accounts for each byte of the 23 physical ROMs. The range audit compares emitted listing bytes against the assembled ROM images, with continuous address coverage and exact device sizes. The original ZIP comparison separately qualifies the complete ROM set.

| Metric | Result |
| --- | ---: |
| Physical ROMs | 23/23 |
| Bytes inventoried | 303,104 |
| Contiguous source ranges | 5,666 |
| Source-typed bytes | 115,589 |
| Preserved declaration / format review bytes | 187,515 |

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
| pps1 | 8192 | 564 | 1486 |
| pps2 | 8192 | 287 | 4140 |
| pps3 | 8192 | 136 | 4232 |
| pps4 | 8192 | 34 | 7327 |
| pps5 | 8192 | 1428 | 1736 |
| pps6 | 8192 | 390 | 5762 |
| pps7 | 8192 | 7 | 8021 |
| pps8 | 8192 | 155 | 5223 |
| pps9 | 8192 | 336 | 1121 |

## Source representation

| Type | Bytes |
| --- | ---: |
| Native Z80 mnemonic | 7,970 |
| Byte declaration (review) | 164,895 |
| Glyph pointer table | 192 |
| TERSE colon entry | 973 |
| Symbolic execution-address word | 8,916 |
| TERSE inline operand | 10,851 |
| Glyph record | 938 |
| Word declaration (review) | 3,034 |
| TERSE execution token | 29,648 |
| Uniform byte declaration (review) | 7,008 |
| Native 2-bpp image record | 53,586 |
| Extended descriptor prefix | 36 |
| Sound pattern data | 736 |
| Counted text | 855 |
| Directory or action-list record | 809 |
| Uniform FF tail (review) | 4,557 |
| Program data (format review) | 8,021 |
| ROM checksum table | 79 |

The image, sound, directory and text types are established by existing source annotations. TERSE token, operand and symbolic address word counts describe the explicit source representation. Uniform byte declarations describe observed contents. Format review identifies physical regions that retain their original bytes and require further semantic classification.

The [program ROM data reference](program-rom-data.md) describes the glyph dispatch table, image records, counted text, descriptor prefixes, diagnostic tables and observed fill tail.

## Range tables

Each TSV row records the physical ROM, configuration, selector, inclusive address range, size, source representation, source label or stable range identifier, first and last source line, and known consumer or annotation.

- [program-rom-ranges.tsv](reference/program-rom-ranges.tsv)
- [question-rom-ranges-1-5.tsv](reference/question-rom-ranges-1-5.tsv)
- [question-rom-ranges-6-10.tsv](reference/question-rom-ranges-6-10.tsv)
- [question-rom-ranges-11-14.tsv](reference/question-rom-ranges-11-14.tsv)

Run `./build.sh` from the repository root to regenerate the full listing-derived inventory in `build/rom-ranges.tsv` and the aggregate counts in `build/rom-range-summary.json`.
