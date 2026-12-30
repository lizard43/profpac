# Development Environment Archaeology

Checkpoint v20261209-0001 — December 9, 2026.

## Motivation and cross-game evidence

Revisit Professor Pac-Man with the newly established DNA host-development signatures, independently of the existing production TERSE reconstruction. Original DNA software first.

- Extra Inning: original assembly source preserved in production ROM.
- Extra Bases: surviving 1979 host disks, TERSE source screens, vocabulary and XC provide an earlier comparison baseline.
- [Ten Pin Deluxe X6 research](https://github.com/lizard43/tenpindx/commit/e8beb63a731d2c439d05a25110e34ec955f679ee): 116 host dictionary records, original TERSE source and inline assembler; 113 of 115 successor-inferred headers agree with host = offset + $1202. All 116 signatures correspond to July 1982 FS.XC saved definitions. X16 has a candidate screen, with initialization semantics remaining under study.
- [Demons & Dragons PR #1](https://github.com/lizard43/demndrgn/pull/1): X7 eleven named headers, ten exact predecessor links, host = offset + $16EA. All eleven align with original July 1982 FS.XC at +$000D in WB address space; 201 token occurrences (125 identical, 76 relocated). Seven X16 screens each consist of --> followed by 1021 spaces. X7 immediate --> implements file-aware screen continuation. See [body alignment](https://github.com/lizard43/demndrgn/blob/868613d3287873ae6ba7ea1d31b9ba323de4acd4/docs/x7-host-threads.md).
- [Original WB FS.XC reference](https://github.com/lizard43/dnaTERSE-WB/blob/main/src/xc-1982/fs-xc-1982.asm). Compare Ice Terse V.19, Gas Root and Ms. Gorf as well.

Professor Pac-Man already has an extensively reconstructed target interpreter, shared executive, scheduler and banked executable question modules. See [prior reassessment](PROFPAC-TERSE-REASSESSMENT-20261031.md). Host development remnants are a separate research question.

## Executed initial raw-ROM scan

Original roms/original/profpac.zip fetched directly from GitHub, decompressed in memory. All 33 member CRC-32 checks passed: nine 8192-byte PPS images, fourteen 16384-byte PPQ images (303104 program/question bytes total), ten 235-byte PLD images.

Every byte offset examined for little-endian predecessor in $1000–$7FFF, low-seven-bit name length 1–31, printable nonspace name and CF/CD/E1/C3 entry. Candidate triples within 512 bytes per adjacent pair checked for consistent host displacement. Also scanned literal -->, uniform runs >=64 bytes and printable runs >=16 containing three consecutive letters. The session scanner uses these bounded heuristics; a reproducible tool is planned.

The scan returned zero literal screen markers and zero coherent three-header chains. Four isolated candidates, all weak single-character names:

| ROM | Physical offset | Name | Predecessor |
| --- | --- | --- | --- |
| PPS2 | $13AD | . | $4701 |
| PPS9 | $1020 | { | $36CF |
| PPQ1 | $1804 | T | $53AC |
| PPQ2 | $2D5B | S | $5005 |

These isolated single-character matches are low-confidence; host placement remains a research question.

| Program ROM | Initial observations |
| --- | --- |
| PPS1 | No header candidates; short printable run at $17FB |
| PPS2 | Isolated candidate; graphics-like printable bytes |
| PPS3 | FF run at offset 3893 (78 bytes); zero run at 3975 (156 bytes) |
| PPS4 | Graphics-like printable patterns |
| PPS5 | Hardware diagnostic strings, including 640k memory card and super game memory card |
| PPS6 | Operator tests; FF tail begins at decimal 3633, length 4559 |
| PPS7 | No qualifying printable runs or headers |
| PPS8 | Attract/question text and graphics; FF tail 220 bytes |
| PPS9 | Isolated candidate; find initial forwards/backwards strings at decimal 5682/5704 require classification against existing RE |

## Question image construction

All fourteen question ROMs have one of three FF tail boundaries (physical offsets):

| Boundary | Tail bytes | ROMs |
| --- | ---: | --- |
| $3EAE | 338 | PPQ1,2,3,4,7,9,11,13 |
| $3EBE | 322 | PPQ6,8,10,12 |
| $3EC0 | 320 | PPQ5,14 |

Repeated question strings at identical offsets motivate cross-bank comparison. These observations alone do not establish host residue or a particular XC export mechanism. Compare common compiled code, data and image boundaries before attributing provenance.

## Next passes

1. Direct original FS.XC fragment matching, including unnamed and partially overwritten regions.
2. Operand-aware host threaded sequence matching against Gas Root, Ice Terse and earlier Extra Bases host vocabulary; separate host and target execution addresses.
3. Alternative and partial dictionary header formats; recover linked placement only from evidence.
4. Source-screen structure: 64-byte lines, 1024-byte boundaries, partial overwrites, ASCII and inline assembler.
5. Reconcile candidates and unreferenced regions against existing native/threaded/graphics classifications, including PPS5/PPS9 diagnostics.
6. Compare all PPQ banks bytewise for common suffixes, shared definitions, image placement and compiler construction.
7. Cross-game comparison with Ten Pin Deluxe, Demons & Dragons, Extra Bases and Ms. Gorf.
8. Commit a reproducible Node.js scanner, report per-chip offsets and evidence, and update existing research documentation as findings mature.

The checkpoint preserves the original ROMs, assembly, build scripts and runtime. Verification scope for this checkpoint: static ROM and source analysis. Direct host-fragment comparison is the next research step.

## Ms. Gorf cross-game evidence (final checkpoint)

[Ms. Gorf PR #1, commit 31e6127](https://github.com/lizard43/msgorf/commit/31e612783dd8a3e8805f03c38f87a930fa4c6488) establishes recovered host dictionary fragment at $AC00–$AFFF in allocation block 156 and earlier direct-pointer ANIM! remnants at physical block 163 on both pattern disks. Compare existing Professor Pac-Man [graphics and animation reconstruction](graphics_animation.md): APPLY_OBJECT_DESCRIPTOR at $1CB4 tests bit 7 of byte +2 and copies low nibble into per-object control flags. Earlier Ms. Gorf ANIM! likewise takes a direct pointer, reads third byte, masks $0F and tests bit 7 of that byte; later variant resolves index via $4000 then tests bit 7 of address high byte. This establishes an architectural correspondence. Comparing native instructions, structure offsets and flags is the next step. This checkpoint records cross-game architectural comparison.

## Direct host image comparison

Fresh original ZIP decompression and CRC verification of all 33 members. Compared all 23 program/question ROMs against MSGPATLD FS.XC (17408 bytes), FS.PAT (43008 bytes) extracted by original allocation catalog, and block 156 tail (1020 bytes). Tested every reference offset for exact 16-byte seeds with >=5 distinct byte values and extended first matching occurrence forward. Only qualifying ROM/reference match: PPS1 physical $0436 versus FS.XC and FS.PAT file $09DA, at least 19 consecutive bytes. Existing src/pps1.asm identifies $0436 as active _CASES native interpreter primitive, not an unused development region. Host name attribution not independently qualified. Expanded header scan predecessor $1000–$FFFF, length 2–31, printable nonspace name containing a letter, entry CD/CF: zero candidates across 23 ROMs. This narrower entry/name test complements prior scan and does not rule out alternative or damaged headers. The PPQ and AC00-tail exact-seed match count is zero. Container clone unavailable (DNS); scan executed in connector JS with custom DEFLATE decoder and CRC checks. No local native build, operand-aware relocated match, or cross-bank byte comparison in this pass.

## Cross-bank construction and post-root tails

Fresh ZIP decompression, all 33 CRCs passed. Compared all 91 pairs of 16 KB question banks at corresponding offsets in $0000–$3EAD inclusive (exclude common FF tail). PPQ10/12 share 8364 bytes, longest run 5437 at $0002; PPQ5/14 longest 3213 at $3221; PPQ3/4 2583 at $3497; PPQ8/13 2096 at $0001; PPQ1/3 2095 at $0002; PPQ9/11 1940 at $371A. Only universal run >=8 bytes across all 14 is FF from $3EC0 to end. PPQ10/12 prefix starts with matching bitmap-like record $2E $2E $0C $2F, followed by packed image-like bytes. PPQ1 prefix includes pointers, CF threaded code and graphics. The shared regions include compiled code, pointers and graphics; provenance is classified by region.

Existing question_roms.md establishes initial word at CPU $4000 as active eight-word root directory. Raw first word and FF boundary measured for every bank, post-root span calculated as boundary minus root minus 16. CPU addresses below, end exclusive:

| Bank | Root | Root end | FF boundary | Post-root bytes |
|---|---|---|---|---:|
| PPQ1 | $7b60 | $7b70 | $7eae | 830 |
| PPQ2 | $7cf7 | $7d07 | $7eae | 423 |
| PPQ3 | $79a2 | $79b2 | $7eae | 1276 |
| PPQ4 | $7487 | $7497 | $7eae | 2583 |
| PPQ5 | $7eb0 | $7ec0 | $7ec0 | 0 |
| PPQ6 | $7b76 | $7b86 | $7ebe | 824 |
| PPQ7 | $7def | $7dff | $7eae | 175 |
| PPQ8 | $7e37 | $7e47 | $7ebe | 119 |
| PPQ9 | $7df5 | $7e05 | $7eae | 169 |
| PPQ10 | $781c | $782c | $7ebe | 1682 |
| PPQ11 | $770a | $771a | $7eae | 1940 |
| PPQ12 | $7a2c | $7a3c | $7ebe | 1154 |
| PPQ13 | $7e95 | $7ea5 | $7eae | 9 |
| PPQ14 | $7211 | $7221 | $7ec0 | 3231 |

PPQ13 active root ends at $7EA5 exclusive (source verifies eight tier words at $7E95–$7EA4). Remaining nine bytes 4D 6F 29 68 02 6B 6F 29 68 exactly match same-address tail in PPQ1/2/3/4/7/9/11. PPQ1 raw tail at $7E80 includes eight counted pointer lists (counts 2,2,3,3,3,2,2,2); PPQ6 retains same lists followed by eight pointers to those lists ($7E80,$7E85,$7E8A,$7E91,$7E98,$7E9F,$7EA4,$7EA9). PPQ5 current root at $7EB0 points to equivalent lists shifted +2 at $7E82 etc; PPQ14 shares identical terminal bytes including directory. The matching bytes suggest an earlier compiled target image; host provenance remains a subject for comparison. PPQ1/6 sources show post-root CF threads, FD 00 returns and counted lists, whereas PPQ5 labels those final lists as active. Need check reachability and cross-bank references before calling spans unused; no original media or executable source changed. Verification scope: static ROM comparison.

## Residual question-module identification

Reopened all fourteen existing PPQ assembly reconstructions. Resolved 18 distinct addresses from the PPQ14 residual directory/buckets and image-mirror action list against active PPQ5 labels: $6EA0 NUMBER_TRANSFORM_V0_1_T0_INIT; $6EB9 NUMBER_TRANSFORM_V2_3_T1_INIT; $6ED7 NUMBER_TRANSFORM_V4_5_T2_INIT; $6EF5 NUMBER_TRANSFORM_V6_7_T3_INIT; $6F13 NUMBER_TRANSFORM_V8_9_T4_INIT; $6F31 NUMBER_TRANSFORM_V10_11_T5_INIT; $6F4F NUMBER_TRANSFORM_V12_13_T6_INIT; $6F6D NUMBER_TRANSFORM_V4_13_T7_INIT; $546C VISUAL_ANALOGY_V0_1_T2_INIT; $547E VISUAL_ANALOGY_V2_3_T3_INIT; $5495 VISUAL_ANALOGY_V4_5_T4_INIT; $682B OPERATION_SEQUENCE_T3_5_6_7_INIT; $799F NUMBER_PROGRESSION_T1_4_INIT; $7E74 IMAGE_MIRROR_V0_3_T0_2_INIT; $7D58/$7DA3/$7DED/$7E28 IMAGE_MIRROR setup/correct/second/remaining actions. These names describe the reconstructed target-module behavior. PPQ6 retains corresponding earlier-layout directory at $7EAE and buckets $7E80,$7E85,$7E8A,$7E91,$7E98,$7E9F,$7EA4,$7EA9; PPQ5 and PPQ14 retain +2 layout. Earlier chronology is hypothesis. Evidence supports residual compiled PPQ5-family image rather than distinct unknown question content at these locations. Prior exact pairwise comparison establishes PPQ14/5 match at physical $3221 length 3213, i.e. CPU $7221–$7EAD inclusive; previous terminal-byte comparison extends evidence to $7EC0 exclusive, but full uninterrupted extension not freshly tested. PPQ14 active root ends at $7221 exclusive. Across all 14 source files, simple scan of explicit numeric DW operands before active root found zero pointing into each bank's post-root span; this does not check symbolic expressions, DB-encoded pointers, indirect references or reachability. Source and build remain unchanged. Next: reconstruct older-layout image-mirror thread symbolically and validate operand-aware +2 local relocation against PPQ5, distinguish stable resident tokens from bank-local operands, and search other bank ranges for non-PPQ5 residues.

## Expanded cross-game rescan — 2026-12-09

Fresh ICEBOX original profpac.zip 33 members CRC verified; expanded opcode-independent scan across all 23 ROMs and 10 PLDs yields longest candidate chain 4, no coherent named host dictionary qualified. Existing PPQ5-family target residues remain distinct.

Method: printable nonspace names 1–31, masks $7F/$1F (Ms. Gorf anchored $7F), any native entry byte, constant inferred predecessor displacement, strictly decreasing physical links. No cross-chip or damaged-name recovery, no native runtime tracing. Original media unchanged.
