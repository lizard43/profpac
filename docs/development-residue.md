# Development Environment Archaeology

Professor Pac-Man's shipped target interpreter, executive, scheduler and
question modules provide the foundation for investigating the DNA development
environment. This reference separates established target-ROM findings from
host-development research. See [TERSE runtime](terse.md) and
[Question ROM architecture](question_roms.md).

## Original DNA Development Material

| Project | Recovered material |
| --- | --- |
| Extra Inning | Assembly source preserved in production ROM |
| Extra Bases | 1979 host disks, TERSE source screens, vocabulary and XC |
| [Ten Pin Deluxe X6](https://github.com/lizard43/tenpindx/commit/e8beb63a731d2c439d05a25110e34ec955f679ee) | 116 named host dictionary records; 113 of 115 successor-inferred headers agree with host = offset + $1202; all 116 signatures correspond to July 1982 FS.XC |
| [Demons & Dragons X7](https://github.com/lizard43/demndrgn/blob/868613d3287873ae6ba7ea1d31b9ba323de4acd4/docs/x7-host-threads.md) | Eleven named headers, ten predecessor links, host = offset + $16EA; 201 token occurrences (125 identical, 76 relocated) in comparison with original FS.XC |
| [Ms. Gorf](https://github.com/lizard43/msgorf/commit/31e612783dd8a3e8805f03c38f87a930fa4c6488) | Host dictionary fragment at $AC00–$AFFF, allocation block 156; direct-pointer ANIM! remnants in block 163 on both pattern disks |

The [July 1982 FS.XC reference](https://github.com/lizard43/dnaTERSE-WB/blob/main/src/xc-1982/fs-xc-1982.asm)
provides the host vocabulary baseline. Further comparisons include Ice Terse
V.19 and Gas Root.

Professor Pac-Man's APPLY_OBJECT_DESCRIPTOR ($1CB4) tests bit 7 of byte +2
and copies its low nibble into object flags. The earlier Ms. Gorf ANIM! uses
the same third-byte test and mask with a direct pointer. A later Ms. Gorf
variant resolves an index through $4000 and tests the address high byte.
See [Graphics and Animation](graphics_animation.md).

## Host Dictionary and XC Comparison

The original archive contains 23 program/question ROMs (303,104 bytes) and
ten PLD members. Static scans tested predecessor links, printable dictionary
names, CF/CD/E1/C3 entry bytes, consistent host-address displacement and
source-screen markers.

| Scan | Result |
| --- | --- |
| Initial header scan | Four isolated one-character matches: PPS2:$13AD, PPS9:$1020, PPQ1:$1804, PPQ2:$2D5B (physical offsets) |
| Printable names 2–31 bytes; predecessor $1000–$FFFF; CD/CF entry | Zero matching headers |
| Expanded opcode-independent scan; masks $7F/$1F | Longest inferred header chain: four |
| Literal source-screen continuation markers | Zero |
| Exact 16-byte seed comparison against MSGPATLD FS.XC (17,408 bytes), FS.PAT (43,008 bytes), and block 156 tail (1,020 bytes) | One match: PPS1:$0436 and FS.XC/FS.PAT offset $09DA, at least 19 consecutive bytes |

The matching PPS1 region is the active TERSE _CASES primitive. The current
analysis establishes this target-runtime correspondence. Recovery and naming
of host-development fragments remain research topics.

## Shared Question-ROM Data

The comparison covers all 91 pairs of question ROMs at corresponding physical
offsets $0000–$3EAD, before the common FF tail. The longest matching runs include:

| ROM pair | Physical offset | Consecutive matching bytes |
| --- | ---: | ---: |
| PPQ10 / PPQ12 | $0002 | 5,437 |
| PPQ5 / PPQ14 | $3221 | 3,213 |
| PPQ3 / PPQ4 | $3497 | 2,583 |
| PPQ8 / PPQ13 | $0001 | 2,096 |
| PPQ1 / PPQ3 | $0002 | 2,095 |
| PPQ9 / PPQ11 | $371A | 1,940 |

PPQ10/12 share 8,364 bytes in this comparison. The shared regions include
compiled threads, pointers and image storage. The
[physical ROM inventory](rom-range-inventory.md) records exact source
ranges and the [graphics guide](graphics_animation.md#replicated-question-images)
describes 28 complete replicated image records.

The fourteen devices have three FF tail boundaries (physical offsets):

| Boundary | Tail bytes | ROMs |
| --- | ---: | --- |
| $3EAE | 338 | PPQ1,2,3,4,7,9,11,13 |
| $3EBE | 322 | PPQ6,8,10,12 |
| $3EC0 | 320 | PPQ5,14 |

## Data Following the Active Root Directory

The first word at CPU $4000 points to an eight-word root directory occupying
16 bytes. End addresses in this table are exclusive.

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

PPQ13's nine post-root bytes match the same-address tail in PPQ1, PPQ2, PPQ3,
PPQ4, PPQ7, PPQ9 and PPQ11. PPQ1 and PPQ6 retain eight counted pointer lists
at $7E80, $7E85, $7E8A, $7E91, $7E98, $7E9F, $7EA4 and $7EA9.
PPQ5's active root at $7EB0 references equivalent lists shifted by two bytes;
PPQ14 retains the matching terminal data.

The PPQ14/PPQ5 continuous match from CPU $7221 through $7EAD starts immediately
after PPQ14's active directory. Eighteen addresses from PPQ14's residual
directory, buckets and image-mirror action list correspond to active PPQ5
labels for number transformation, visual analogy, operation sequence,
number progression and image mirror. These observations establish shared
target-module structure. Relative build chronology and residual reachability
remain subjects for further analysis.

## Research Topics

- Operand-aware host-thread matching against original FS.XC and related DNA
  development media.
- Alternative and partial host dictionary header formats and screen layout.
- Relative relocation and reachability of residual question-module structures.
- Reproducible scanner with per-device offsets and format classifications.

The [December 9 research checkpoint](https://github.com/lizard43/profpac/blob/892c90b4f929f19ec0655d0a059d73dc279ba2fe/docs/development-residue.md)
contains the full historical scan methods and address-level observations.
