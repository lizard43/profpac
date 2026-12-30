# Professor Pac-Man question-ROM architecture

The fourteen `ppq` EPROMs are executable presentation modules. Each 16 KB bank combines compiled TERSE,
byte-counted action lists, text, graphics, animation data, and parameters for
procedurally varied questions. The fixed program selects a bank and difficulty
bucket, executes one initializer in that bank, then passes the returned action
list to the task system.

## Runtime mapping

A question selector `$80-$8D` maps one `ppq` device at `$4000-$7FFF` while
retaining `pps3` at `$8000-$9FFF` and `pps4` at `$A000-$BFFF`. The fixed ROMs
remain at `$0000-$3FFF` and `$C000-$DFFF`, so a PPQ thread can call the resident
TERSE vocabulary, configuration-0 presentation words, and fixed game code.

```mermaid
flowchart TD
    Tier["Compute tier"] --> Bank["Select populated PPQ"]
    Bank --> Root["Follow root directory"]
    Root --> Bucket["Choose initializer"]
    Bucket --> Init["Execute PPQ initializer"]
    Init --> Filter["Filter action-list identity"]
    Filter --> Start["Start counted action list"]
```

`SELECT_NONREPEATING_QUESTION` performs the path from tier calculation through
the history filter. `START_COUNTED_ACTION_LIST` consumes the accepted result.

## Directory grammar

Every populated PPQ bank begins with the same three-level structure. All
addresses are little-endian CPU addresses in the active `$4000-$7FFF` window.

| Level | Encoding | Meaning |
| --- | --- | --- |
| Bank header at `$4000` | `dw root` | Address of the bank's eight-entry root directory |
| Root directory | `dw bucket[8]` | One bucket pointer for each selection tier |
| Bucket | `db count`, `dw initializer[count]` | Candidate PPQ colon definitions for that tier |
| Initializer | compiled TERSE beginning with `RST $08` | Configures a question variant and returns an action-list address |
| Action list | `db count`, `dw action[count]` | Ordered execution tokens started by the fixed program |

The shipped set contains no null root entries and every one of the 201 bucket
references points to a PPQ colon entry. Repeated initializer pointers across
buckets deliberately carry a question family into adjacent tiers.

## Tier selection

`COMPUTE_QUESTION_BUCKET_OFFSET` calculates the root-directory byte offset:

```text
offset = min(14, 2 * (question_sequence / 6) + (bonus_question ? 8 : 0))
slot   = offset / 2
```

The normal sequence therefore advances one slot every six questions and
saturates at slot 7. Bonus questions begin at slot 4 and advance through the
upper four slots.

| Root slot | Byte offset | Normal sequence | Bonus sequence |
| ---: | ---: | --- | --- |
| 0 | `$00` | 0-5 | — |
| 1 | `$02` | 6-11 | — |
| 2 | `$04` | 12-17 | — |
| 3 | `$06` | 18-23 | — |
| 4 | `$08` | 24-29 | 0-5 |
| 5 | `$0A` | 30-35 | 6-11 |
| 6 | `$0C` | 36-41 | 12-17 |
| 7 | `$0E` | 42 and later | 18 and later |

The selector computes the tier once, then tries randomly selected populated
banks at that same tier until it obtains an acceptable action list.

## Initializers and action lists

Each bucket points to executable initializer code.
That code can select a random variant, store parameters used by later actions,
construct procedural state, and return one action-list address. The list
address is both an executable presentation descriptor and the identity used by
the repeat filter.

The first `ppq1` family is a compact example. Its tier-0 bucket points to the
initializer that selects mirror/flock variants 0 and 1:

```text
MIRROR_FLOCK_V0_1_T0_2_INIT:
    LITBYTE 2
    RANDOM_BELOW
    SET_QUESTION_VARIANT_BYTE
    LIT PPQ1_MIRROR_FLOCK_ACTIONS
    RETURN
```

The initializer chooses variant 0 or 1 and returns this four-action list:

```text
MIRROR_FLOCK_ACTIONS:
        db 4
        dw MIRROR_FLOCK_SETUP_ACTION
        dw MIRROR_FLOCK_CORRECT_ACTION
        dw MIRROR_FLOCK_SECOND_ACTION
        dw MIRROR_FLOCK_REMAINING_ACTION
```

`START_COUNTED_ACTION_LIST` reads the count, walks the word array, prepares
each action through the game's task machinery, and `EXECUTE`s each entry. The
actions perform the staged drawing, prompting, input, answer, and cleanup work
for the family.

The associated prompts demonstrate the text representation. Text is stored as
a one-byte character count followed by un-terminated ASCII:

```text
$5204:  db 27, "which is the mirror image ?"
$5220:  db 34, "which is the same flock of birds ?"
```

Other initializers return the same list after changing its variant state. This
is how one compiled action graph produces multiple visible questions without
duplicating the whole presentation program.

Across the complete question set, 130 rooted initializers collapse to 45
distinct action-list identities. All 45 lists contain four actions and all 45
graphs reach the shared scene, three-slot answer-placement, child-join, yield,
and completion words established by the `ppq1` family. The transitive closure
contains 401 bank-local colon definitions and 10,532 TERSE cells. All action
lists, outer actions, internal words, branches, inline operands, strings, and
case tables are represented structurally in `src/ppq1.asm` through
`src/ppq14.asm`. The initializer layer
therefore controls family selection and procedural variation; the returned
list selects the reusable presentation graph used as the repeat-filter
identity.

The bank-by-bank family names, initializer counts, tier coverage, random
ranges, offsets, directly reached prompts, and renderer/animation features are
in the [question family inventory](#question-family-inventory).

The native 2-bpp image header, pixel order, direct and table-selected drawing
paths, animation relationship, and bank-by-bank decoded image inventory are in
[graphics_animation.md](graphics_animation.md). The PPQ assembly files render
each decoded image as one commented source line per raster row.

The complete path for this family—including its four action tasks, nested image
actions, three-slot permutation, selected-answer comparison, and scheduler
completion contract—is documented in
[the PPQ1 worked example](question_presentation.md#worked-example-ppq1-mirror-image-and-flock-matching-family).

## Repeat suppression

The fixed program retains sixteen action-list addresses in a circular history.
Because the stored identity is the returned list rather than the initializer,
multiple initializers that feed the same presentation family are treated as
one question for repetition purposes.

Selection normally rejects a candidate found anywhere in the sixteen-entry
history. Every fifth candidate uses a relaxed comparison against only the
current history entry. A second counter begins at sixteen; its final relaxed
test, the eightieth initialized candidate, is accepted unconditionally. Empty
bank probes occur before initializer execution and do not consume this budget.
This bounded policy preserves variety while guaranteeing forward progress for
sparsely populated tier/bank combinations.

## Populated-bank inventory

Bucket counts are listed in root-slot order from 0 through 7. “References”
counts every bucket entry; “Unique initializers” removes repeated pointers
within that physical bank.

| Bank | Root | Bucket counts | References | Unique initializers |
| --- | ---: | --- | ---: | ---: |
| `ppq1` | `$7B60` | `1/2/3/2/2/2/2/1` | 15 | 8 |
| `ppq2` | `$7CF7` | `3/3/2/4/2/3/3/3` | 23 | 16 |
| `ppq3` | `$79A2` | `1/2/2/1/2/1/1/1` | 11 | 8 |
| `ppq4` | `$7487` | `2/2/2/2/2/2/1/1` | 14 | 10 |
| `ppq5` | `$7EB0` | `2/2/3/3/3/2/2/2` | 19 | 14 |
| `ppq6` | `$7B76` | `1/3/2/3/2/2/2/2` | 17 | 17 |
| `ppq7` | `$7DEF` | `1/2/1/3/1/2/2/1` | 13 | 9 |
| `ppq8` | `$7E37` | `1/1/2/1/1/1/1/1` | 9 | 8 |
| `ppq9` | `$7DF5` | `5/4/2/1/1/4/4/1` | 22 | 5 |
| `ppq10` | `$781C` | `1/1/2/1/2/1/2/1` | 11 | 4 |
| `ppq11` | `$770A` | `1/1/1/1/1/2/2/2` | 11 | 9 |
| `ppq12` | `$7A2C` | `1/1/1/1/1/1/1/1` | 8 | 2 |
| `ppq13` | `$7E95` | `3/4/3/1/1/1/1/1` | 15 | 13 |
| `ppq14` | `$7211` | `2/2/2/2/1/1/1/2` | 13 | 7 |

Together the roots contain 201 references to 130 bank-local unique
initializers. Those figures are entry-point counts, not the number of visible
questions. Random variants, generated layouts, animation sequences, and shared
action graphs multiply the visible question set; this executable structure is
the technical basis for the cabinet's advertised animated question library.

## Source organization

Each physical question EPROM has an independent assembly unit,
`src/ppq1.asm` through `src/ppq14.asm`, because every device occupies the same
CPU window at `$4000-$7FFF`. Shared mapping and format constants are defined in
`src/profpac_question_common.include`.

Within each unit, the bank-header pointer, root directory, tier buckets, and
rooted initializer entry points are symbolic. Tier-bucket names record the
selected tier or shared tier set. Initializer names record family, variant
range, and tier membership. Every reachable action word is named by family,
lifecycle stage, and demonstrated execution role. Source symbols use compact
`V` (variant), `T` (tier), `INIT`, and action-stage suffixes to remain within
zmac 1.3's forty-character symbol limit. The complete payload remains
at its original CPU addresses, including action threads, strings, graphics,
tables, unused space, and erased fill. This representation assembles directly
to the physical 16 KB device image and preserves the address relationships
required by its threaded code and data.

`build.sh` assembles all fourteen units with zmac 1.3, prints the expected and
actual SHA-1 for every output, and compares each image byte-for-byte with its
MAME baseline member. The PPQ images are packaged with the nine independently
assembled program ROMs to produce the complete MAME set.

## Content classes

The PPQ payloads combine several representations under the same directory:

- compiled TERSE initializers and action bodies;
- counted action lists and pointer tables;
- counted prompt and answer strings;
- native 2-bpp image records, shape tables, and animation descriptors;
- numeric parameters and randomized layout inputs.

Examples include mirror-image comparison, flock matching, missing-sequence
completion, circle and line counting, visual memory, spatial turns, cube and
die reasoning, and procedural figure completion. A PPQ bank can emphasize
text, graphics, or generated geometry; there is no universal fixed-size
question or answer record beneath the common directory and action-list layers.

## Reproducible inspection

`tools/analyze_question_banks.py` validates all fourteen bank sizes, root and
bucket bounds, and the `RST $08` entry byte at every rooted initializer. It
also reproduces the inventory table:

```sh
python3 tools/analyze_question_banks.py roms/original/profpac.zip
python3 tools/analyze_question_banks.py --details roms/original/profpac.zip
```

The first form prints the summary. `--details` additionally prints every bucket
address and initializer pointer.

`tools/analyze_question_families.py` follows each rooted initializer to its
returned action list, groups aliases by the identity used by the repeat
filter, walks every reachable PPQ action graph, verifies the common four-stage
contract, extracts directly referenced counted prompts, and checks both the
canonical initializer source and every structured action graph:

```sh
python3 tools/analyze_question_families.py --check-sources roms/original/profpac.zip
```

## Question Family Inventory

The 130 rooted PPQ initializers resolve to 45 executable question
families. A family is identified by the counted action-list address returned
to the fixed repeat filter; initializers that choose different random ranges
or offsets but return the same list are variants of one family.

Every family has a four-action list and reaches the same shared contract:
scene setup, randomized correct-answer placement, distinct second-slot
placement, remaining-slot placement, child-action synchronization,
cooperative yield, and action completion.

The fixed-ROM words behind that contract are decoded in
[`question_presentation.md`](question_presentation.md).

| Bank | Family | Action list | Initializers | Tiers | Variant setup | Prompts reached directly |
| --- | --- | ---: | ---: | --- | --- | --- |
| `ppq1` | `MIRROR_FLOCK` | `$5395` | 1 | 0, 2 | random limits 2 | — |
| `ppq1` | `FILL_IN_THE_BLANK` | `$59B5` | 3 | 1, 2, 3, 4, 5, 6 | random limits 4/5; offsets 4/8 | `$580C` fill in the blank  |
| `ppq1` | `DIALED_NUMBER_MEMORY` | `$7AF1` | 4 | 1, 2, 3, 4, 5, 6, 7 | 4 direct/fixed | `$7571` which number was dialed ?  |
| `ppq2` | `COLORED_CIRCLE_COUNT` | `$5875` | 4 | 0, 1, 3, 5, 7 | random limits 2; offsets 2/4/6 | — |
| `ppq2` | `LINE_INTERSECTION_COUNT` | `$5C31` | 6 | 0, 1, 2, 3, 4, 5, 6, 7 | random limits 2/3/4/12; offsets 2/4/5/8/12 | — |
| `ppq2` | `FIGURE_MIRROR_MATCH` | `$67A5` | 1 | 0, 3 | random limits 2 | — |
| `ppq2` | `PICTURE_COUNT_MEMORY` | `$7A1E` | 4 | 2, 3, 5, 6, 7 | random limits 8; offsets 8/16/24 | `$7681` how many were <br>`$7690` study this picture |
| `ppq2` | `IMAGE_MIRROR_MATCH` | `$7CA6` | 1 | 1, 4, 6 | random limits 4 | — |
| `ppq3` | `COMPLETE_FIGURE_A` | `$51E2` | 1 | 0, 4 | 1 direct/fixed | `$506C` which is the completed figure  |
| `ppq3` | `IMAGE_MIRROR_MATCH_A` | `$5D5A` | 1 | 2, 6 | random limits 4 | — |
| `ppq3` | `IMAGE_MIRROR_MATCH_B` | `$6717` | 2 | 1, 2, 4 | 2 direct/fixed | `$6594` which is the mirror image  |
| `ppq3` | `JUGGLER_MEMORY` | `$7934` | 4 | 1, 3, 5, 7 | random limits 3/4/5; offsets 4/7/12 | `$761F` study this picture |
| `ppq4` | `COMPLETE_FIGURE_A` | `$4E34` | 1 | 0, 2, 4 | 1 direct/fixed | `$4C41` which is the completed figure? |
| `ppq4` | `COMPLETE_FIGURE_B` | `$5827` | 1 | 1, 3, 5 | 1 direct/fixed | `$55E4` which is the completed figure? |
| `ppq4` | `LEFT_RIGHT_TURNS` | `$73FC` | 8 | 0, 1, 2, 3, 4, 5, 6, 7 | 8 direct/fixed | `$6F79` how many left turns to the fruit ? <br>`$6F9D` how many right turns to the fruit ?  |
| `ppq5` | `VISUAL_ANALOGY` | `$5463` | 3 | 2, 3, 4 | random limits 2; offsets 2/4 | `$52D3` is to  |
| `ppq5` | `OPERATION_SEQUENCE` | `$6822` | 1 | 3, 5, 6, 7 | 1 direct/fixed | `$6552` from left to right which sequence of <br>`$6578` operations would arrive at the given result ? |
| `ppq5` | `NUMBER_TRANSFORMATION` | `$6E97` | 8 | 0, 1, 2, 3, 4, 5, 6, 7 | random limits 2/3/10; offsets 2/4/6/8/10/12 | — |
| `ppq5` | `NUMBER_PROGRESSION` | `$7996` | 1 | 1, 4 | 1 direct/fixed | `$77CC` what is next in this progression?  |
| `ppq5` | `IMAGE_MIRROR_MATCH` | `$7E6B` | 1 | 0, 2 | random limits 4 | — |
| `ppq6` | `HAND_PLACEMENT_MEMORY` | `$62F4` | 7 | 1, 2, 3, 4, 5, 6, 7 | random limits 2/3/16; offsets 2/4/7/10/13 | `$5B31` study these and remember their placement  |
| `ppq6` | `FIGURE_SERIES_MEMORY` | `$761E` | 10 | 0, 1, 2, 3, 4, 5, 6, 7 | random limits 5/6; offsets 5/10/15 | `$7266` study these figures<br>`$72E1` how many        's did you count?  |
| `ppq7` | `BOX_MEMBERSHIP` | `$6383` | 4 | 1, 3, 5, 6 | random limits 3/5; offsets 5/8/10 | `$6142` which object is in the box? <br>`$615F` which object is not in the box? |
| `ppq7` | `IMAGE_MIRROR_PAIR` | `$6E33` | 1 | 0, 3 | random limits 4 | — |
| `ppq7` | `OBJECT_COUNT_MEMORY` | `$7D6D` | 4 | 1, 2, 3, 4, 5, 6, 7 | random limits 13; offsets 13/26/39 | `$77D3` how many were <br>`$77E2` study these  |
| `ppq8` | `VISUAL_PROGRESSION` | `$6014` | 3 | 1, 3, 5 | 3 direct/fixed | `$5EF0` continue the progression |
| `ppq8` | `IMAGE_MIRROR_MATCH` | `$6ACF` | 1 | 0, 2 | random limits 2 | `$6930` which is the mirror image ? <br>`$694D` which is the same ?  |
| `ppq8` | `TABLE_SETTING_MEMORY` | `$7DCD` | 4 | 2, 4, 6, 7 | random limits 6/10/15; offsets 5/10/14 | `$78CD` look at this table setting |
| `ppq9` | `COMPLETE_FIGURE_A` | `$7307` | 1 | 0, 3, 4, 7 | 1 direct/fixed | `$7125` which is the completed figure? |
| `ppq9` | `COMPLETE_FIGURE_B` | `$7544` | 1 | 0, 1, 2, 5, 6 | 1 direct/fixed | `$73DF` which is the completed figure?  |
| `ppq9` | `COMPLETE_FIGURE_C` | `$77BB` | 1 | 0, 1, 5, 6 | 1 direct/fixed | `$7668` which is the completed figure?  |
| `ppq9` | `COMPLETE_FIGURE_D` | `$7A38` | 1 | 0, 1, 2, 5, 6 | 1 direct/fixed | `$78CA` which is the completed figure?  |
| `ppq9` | `COMPLETE_FIGURE_E` | `$7DB1` | 1 | 0, 1, 5, 6 | 1 direct/fixed | `$7B63` which is the completed figure  |
| `ppq10` | `UNFOLDED_DIE` | `$669C` | 1 | 2, 3, 4, 5, 6, 7 | 1 direct/fixed | `$62C1` this is a die unfolded<br>`$62D8` which below is a possible arrangement ?<br>`$6300` which below is an impossible arrangement ? |
| `ppq10` | `VISUAL_ANALOGY` | `$77C1` | 3 | 0, 1, 2, 4, 6 | random limits 2; offsets 2/4 | `$75D6` is to  |
| `ppq11` | `CITY_OBJECT_COUNT` | `$7091` | 4 | 2, 3, 4, 5, 6, 7 | random limits 3; offsets 3/6/9 | `$6E0D` examine this next city scene <br>`$6E2B` how many                were there ? |
| `ppq11` | `CITY_SCENE_REASONING` | `$7675` | 5 | 0, 1, 5, 6, 7 | random limits 3/4; offsets 3/6/9/12 | `$6E0D` examine this next city scene  |
| `ppq12` | `GROUP_MEMBERSHIP` | `$79F4` | 2 | 0, 1, 2, 3, 4, 5, 6, 7 | random limits 6; offsets 6 | — |
| `ppq13` | `CUBE_COUNT` | `$5101` | 7 | 1, 2, 3, 4, 5, 6, 7 | random limits 2/3; offsets 3/5/8/10/12/14 | `$4B39` how many cubes are in this structure ? |
| `ppq13` | `ODD_ONE_OUT` | `$7A92` | 5 | 0, 1, 2 | random limits 2; offsets 2/4/6/8 | `$795E` what does not belong in this group ? |
| `ppq13` | `VISUAL_PROGRESSION` | `$7E5F` | 1 | 0, 1, 2 | 1 direct/fixed | `$7CE5` complete this progression |
| `ppq14` | `VISUAL_PROGRESSION` | `$5505` | 2 | 1, 2, 3, 6, 7 | 2 direct/fixed | `$53E1` continue the progression |
| `ppq14` | `VISUAL_ANALOGY` | `$5751` | 2 | 3, 5, 7 | 2 direct/fixed | `$55B3` is to  |
| `ppq14` | `DOG_MIRROR_MATCH` | `$6373` | 1 | 0, 2, 4 | random limits 2 | `$61FD` which dog is the mirror image? |
| `ppq14` | `DEER_MIRROR_MATCH` | `$71C5` | 2 | 0, 1 | random limits 2; offsets 2 | `$6FC1` which deer is the mirror image? |

### Cross-family execution features

| Feature | XT | Families | Calls |
| --- | ---: | ---: | ---: |
| random correct slot | `$8B4F` | 45/45 | 45 |
| distinct second slot | `$8B7B` | 45/45 | 45 |
| remaining third slot | `$8C12` | 45/45 | 45 |
| scene setup | `$8C37` | 45/45 | 45 |
| action completion | `$8C50` | 45/45 | 177 |
| cross-slot object update | `$8C61` | 45/45 | 135 |
| child-action join | `$2302` | 45/45 | 177 |
| cooperative yield | `$15F7` | 45/45 | 287 |
| object renderer | `$1DF3` | 32/45 | 120 |
| object draw | `$1E0C` | 30/45 | 69 |
| descriptor draw | `$2CF2` | 37/45 | 187 |
| task-vector animation | `$1BDF` | 39/45 | 143 |

### Promoted action-graph source

The source promotion covers every outer action and every reachable
bank-local colon definition. Counts are unique within each physical PPQ
ROM; a definition reached by several families is counted once.

| Bank | Families | Definitions | TERSE cells | Executable bytes |
| --- | ---: | ---: | ---: | ---: |
| `ppq1` | 3 | 29 | 778 | 2038 |
| `ppq2` | 5 | 47 | 970 | 2458 |
| `ppq3` | 4 | 41 | 1054 | 2750 |
| `ppq4` | 3 | 33 | 847 | 2179 |
| `ppq5` | 5 | 33 | 1086 | 2813 |
| `ppq6` | 2 | 26 | 789 | 2057 |
| `ppq7` | 3 | 20 | 582 | 1494 |
| `ppq8` | 3 | 26 | 863 | 2255 |
| `ppq9` | 5 | 57 | 1246 | 3272 |
| `ppq10` | 2 | 10 | 321 | 855 |
| `ppq11` | 2 | 10 | 291 | 735 |
| `ppq12` | 1 | 8 | 185 | 505 |
| `ppq13` | 3 | 22 | 462 | 1207 |
| `ppq14` | 4 | 39 | 1058 | 2735 |
| **Total** | **45** | **401** | **10,532** | **27,353** |

### Semantic source names

All 401 reachable colon definitions, 130 rooted initializers, 45
action lists, and 106 unique tier buckets carry functional names.
Outer actions identify their lifecycle stage. Internal words identify
family ownership, reachable stage, and demonstrated execution role.
Initializer names encode family, variant range, and tier membership;
bucket names encode their root tier or shared tier set.
Compact `V`, `T`, `INIT`, and action-stage suffixes keep every
symbol within zmac 1.3's forty-character limit.

Source validation rejects address-derived PPQ execution labels.

The prompt column records strings reached through direct literals. A dash
indicates an indirect prompt or a prompt outside the direct-literal inventory.

Run `python3 tools/analyze_question_families.py roms/original/profpac.zip` to
validate the inventory and reproduce this report.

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
