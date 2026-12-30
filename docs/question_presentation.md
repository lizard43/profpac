# Professor Pac-Man question-presentation engine

Professor Pac-Man separates question content from presentation machinery. The
fourteen `ppq` ROMs supply executable TERSE initializers, action threads, text,
graphics, and parameters. Configuration 0 of the banked program ROM supplies
the shared words that turn those records into a three-choice scene. That
interface is concentrated in `pps3` at `$8B2B-$8D01`.

The PPQ family graph is consistent across the complete question library:

```mermaid
flowchart TD
    I["PPQ initializer"] --> L["Four-action list"]
    L --> S["Scene action"]
    L --> C["Correct-answer action"]
    L --> D["Two distractor actions"]
    S --> P["Shared pps3 presentation words"]
    C --> P
    D --> P
```

All 45 families reach the scene initializer, the three slot-allocation words,
the cross-slot updater, and the completion word. Family-specific code controls
what is drawn and how it moves; the shared vocabulary controls where the three
answers live and how their tasks join the scheduler.

## Shared vocabulary

| Address | Source label | Stack effect | Operation |
| ---: | --- | --- | --- |
| `$8B2B` | `SET_QUESTION_VARIANT_BYTE` | `( variant -- )` | Stores the initializer-selected variant at `$F6E9`. |
| `$8B4F` | `PLACE_CORRECT_ANSWER_RANDOM_SLOT` | `( -- )` | Chooses slot 0-2, installs the current action task there, records the correct slot, and applies that slot's rendering descriptor. |
| `$8B7B` | `PLACE_DISTRACTOR_IN_SECOND_SLOT` | `( -- )` | Chooses a slot different from the correct slot, installs the current task, and records the remaining slot. |
| `$8BC4` | `CACHE_AND_APPLY_QUESTION_OBJECT_SETUP` | `( a b c -- )` | Applies a three-word object setup tuple and caches it for subsequent answer objects. |
| `$8BEE` | `REAPPLY_CACHED_QUESTION_OBJECT_SETUP` | `( -- )` | Applies the cached setup tuple to the current object and resets its drawing state. |
| `$8C12` | `PLACE_DISTRACTOR_IN_REMAINING_SLOT` | `( -- )` | Installs the final answer task in the only unoccupied slot. |
| `$8C37` | `CONFIGURE_QUESTION_SCENE` | `( a b c render-table -- )` | Clears presentation state, retains the slot-render table, applies the object tuple, and publishes the scene task. |
| `$8C50` | `COMPLETE_QUESTION_ACTION` | `( -- )` | Sets the shared completion flag and clears the current action task's active bit. |
| `$8C61` | `UPDATE_OTHER_SLOT_OBJECTS` | `( delta1 delta2 -- )` | Updates and draws the two answer objects not owned by the current task. |
| `$8CC5` | `OPTIONAL_OBJECT_DRAW` | `( selector -- )` | Divides the selector by two and draws the current object when the result is nonzero. |
| `$8CD0` | `RANDOMIZE_PRESENTATION_TABLE` | `( -- )` | Fills presentation-table entries 3-27 with random nibbles and marks the table ready. |
| `$8CF2` | `LOAD_PRESENTATION_TABLE` | `( source -- )` | Copies source bytes into presentation-table entries 3-26 and marks the table ready. |

`SET_QUESTION_VARIANT_BYTE` belongs to initializer setup rather than the
four-action lifecycle. `RANDOMIZE_PRESENTATION_TABLE` is a resident support
word with no direct call from the 45 rooted family graphs. The loader is used
by the line-intersection and juggler-memory families. The `$85xx` words reached
by individual families implement specialized effects and are outside this
common presentation ABI.

## Three-slot permutation

The correct-answer action selects a random index from 0 through 2. The next
action repeatedly samples the same range until it obtains a different index.
For two distinct members of `{0,1,2}`, the final index is:

$$
\mathit{remaining}=3-(\mathit{correct}\;\mathrm{OR}\;\mathit{second})
$$

| Occupied slots | Bitwise OR | Remaining slot |
| --- | ---: | ---: |
| 0 and 1 | 1 | 2 |
| 0 and 2 | 2 | 1 |
| 1 and 2 | 3 | 0 |

The three task pointers are stored at `$F6F4-$F6F9`. The selected answer is
therefore represented by slot identity, not by a permanently assigned button.
The input/evaluation path compares the selected slot at `$F726` with the
correct slot at `$F706`.

## Presentation state

| Address | Source symbol | Contents |
| ---: | --- | --- |
| `$F6E9` | `QUESTION_VARIANT_ADDR` | Initializer-selected family variant |
| `$F6EC-$F6ED` | `QUESTION_OBJECT_VALUE_2_CACHE_ADDR` | Cached object value 2 |
| `$F6EE-$F6EF` | `QUESTION_OBJECT_VALUE_1_CACHE_ADDR` | Cached object value 1 |
| `$F6F0-$F6F1` | `QUESTION_OBJECT_WORD_1D_CACHE_ADDR` | Cached task/object word at offset `$1D` |
| `$F6F4-$F6F9` | `QUESTION_SLOT_TASK_TABLE_ADDR` | Task pointer for slots 0, 1, and 2 |
| `$F6FA` | `QUESTION_ACTION_COMPLETE_ADDR` | Shared action-completion flag |
| `$F6FB-$F6FC` | `QUESTION_SCENE_TASK_ADDR` | Scene action task pointer |
| `$F706` | `QUESTION_CORRECT_SLOT_ADDR` | Correct-answer slot index |
| `$F707-$F70C` | `QUESTION_SLOT_VALUE_2_TABLE_ADDR` | Derived object value 2 for each slot |
| `$F70D-$F712` | `QUESTION_SLOT_VALUE_1_TABLE_ADDR` | Derived object value 1 for each slot |
| `$F713-$F714` | `QUESTION_SLOT_RENDER_TABLE_ADDR` | Family-supplied rendering table |
| `$F715` | `QUESTION_REMAINING_SLOT_ADDR` | Third unoccupied slot index |
| `$F726` | `QUESTION_SELECTED_SLOT_ADDR` | Player-selected slot index |

`UPDATE_OTHER_SLOT_OBJECTS` iterates the three slot task pointers, skips the
current task, derives two per-slot values from the current object's state and
the supplied deltas, applies the fixed position descriptor for that slot, and
draws the object. The position descriptors are `$31AA`, `$322F`, and `$329A`.
This is the mechanism that lets one answer action update its two peers without
hard-coding family data into the fixed ROM.

## Action lifecycle

Each counted family list contains four action execution tokens. The first
action calls `CONFIGURE_QUESTION_SCENE`; the remaining three claim the correct,
second, and remaining slots. Family code can launch child actions, yield while
animation proceeds, draw through fixed object primitives, and synchronize on
those children. Each finished outer action calls `COMPLETE_QUESTION_ACTION`,
which publishes completion and releases the scheduler bit for that task.

The renderer consumes a four-byte object-relative image header followed by
native packed 2-bpp rows. Direct, variant-table, and animation-selected images
share that representation; [graphics_animation.md](graphics_animation.md)
documents the format and decoded PPQ inventory.

The action graph, rather than source adjacency, establishes this interface.
`tools/analyze_question_families.py` walks every action root and every reachable
bank-local colon definition. It rejects a family unless the universal scene,
slot, cross-slot, synchronization, yield, and completion words are reachable.
The [question family inventory](question_roms.md#question-family-inventory)
reports both family coverage and exact reachable call counts.

The PPQ sources contain the complete transitive closure of those graphs as
structured TERSE: 401 colon definitions and 10,532 execution cells. Each
family's outer actions are named by presentation role. Internal words are named
from their family ownership, reachable lifecycle stage, and demonstrated
operation: rendering, animation, looping, variant dispatch, randomization,
state setup, or child synchronization. Definitions shared by several families
carry a bank-local `SHARED` prefix.

## Verification

Run:

```sh
python3 tools/analyze_question_families.py roms/original/profpac.zip --check-sources --quiet
./build.sh
```

The analyzer validates all 130 rooted initializers and 45 family graphs. The
build then assembles every program and question ROM, compares every image with
the canonical MAME member, and verifies the complete archive SHA-1.

## Worked Example: PPQ1 Mirror-image and Flock-matching Family

The first rooted family in `ppq1` is a complete example of Professor Pac-Man's
executable question format. One initializer selects either a mirror-image
question or a same-flock question. Both variants reuse one four-stage TERSE
action graph, the same three randomized answer slots, and the common fixed-ROM
answer evaluator.

The following example follows one PPQ family through the fixed-ROM interface described above.

This family is available in root tiers 0 and 2 through
`MIRROR_FLOCK_V0_1_T0_2_INIT`.

### Execution path

```mermaid
flowchart TD
    Init["Choose mirror or flock variant"] --> Setup["Build prompt and scene"]
    Setup --> Correct["Place correct answer randomly"]
    Correct --> Distractors["Fill the other two slots"]
    Distractors --> Evaluate["Compare selected slot with correct slot"]
```

The PPQ initializer returns `PPQ1_MIRROR_FLOCK_ACTIONS`. The fixed
`START_COUNTED_ACTION_LIST` word creates the four action tasks in list order.
Scheduler state and explicit yields control their visible timing. Each action
terminates through `COMPLETE_QUESTION_ACTION` after its drawing or child work
has completed.

### Variant selection

The initializer is compact TERSE:

```z80
MIRROR_FLOCK_V0_1_T0_2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ1_MIRROR_FLOCK_ACTIONS
        dw      XT_RETURN
```

`RANDOM_BELOW 2` produces variant 0 or 1. The value is stored at
`QUESTION_VARIANT_ADDR` and indexes `MIRROR_FLOCK_PROMPT_TABLE`:

| Variant | Prompt |
| ---: | --- |
| 0 | `which is the mirror image ?` |
| 1 | `which is the same flock of birds ?` |

The initializer returns the same action-list address for both variants.
Consequently the recent-question filter treats the two visible forms as one
question family, while the stored variant changes the prompt and rendering
mode inside the action graph.

### Four-stage action graph

`MIRROR_FLOCK_ACTIONS` contains four TERSE execution tokens:

| Stage | Source label | Function |
| ---: | --- | --- |
| 1 | `MIRROR_FLOCK_SETUP_ACTION` | Select the prompt, install the scene tables, and draw the primary flock object. |
| 2 | `MIRROR_FLOCK_CORRECT_ACTION` | Choose the randomized correct slot, install the correct candidate, and start its three image-component actions. |
| 3 | `MIRROR_FLOCK_SECOND_ACTION` | Choose a different slot and install the first distractor with the variant-specific render mode. |
| 4 | `MIRROR_FLOCK_REMAINING_ACTION` | Use the only unoccupied slot and install the second distractor with the complementary render mode. |

The scene uses two principal bitmap payloads:

| Object | Address | Role |
| --- | ---: | --- |
| `PPQ1_PRIMARY_FLOCK_BITMAP` | `$4A72` | Primary flock image data |
| `PPQ1_MIRRORED_FLOCK_BITMAP` | `$4C98` | Mirrored flock image data |

`MIRROR_FLOCK_IMAGE_TABLE` points to three additional image descriptors at
`$517D`, `$51A8`, and `$51D3`. The child list at
`MIRROR_FLOCK_IMAGE_ACTION_LIST` starts one task for each corresponding image
descriptor at `$50AF`, `$50E5`, and `$5131`. These task-level components allow
the presentation to compose and animate the answer object without duplicating
the outer question logic.

### Slot randomization

Answer position is independent of question variant. The shared configuration-0
words implement a three-slot permutation:

1. `PLACE_CORRECT_ANSWER_RANDOM_SLOT` chooses a value from 0 through 2, stores
   the current task in `QUESTION_SLOT_TASK_TABLE_ADDR[slot]`, and records the
   slot at `QUESTION_CORRECT_SLOT_ADDR`.
2. `PLACE_DISTRACTOR_IN_SECOND_SLOT` repeatedly samples 0 through 2 until it
   differs from the correct slot.
3. The remaining slot is calculated as
   `3 - (correct_slot OR second_slot)` and stored at
   `QUESTION_REMAINING_SLOT_ADDR`.
4. `PLACE_DISTRACTOR_IN_REMAINING_SLOT` assigns the last candidate to that
   stored slot.

For the distinct values 0, 1, and 2, the OR expression identifies the missing
index without a lookup table:

| Occupied slots | OR | Remaining slot |
| --- | ---: | ---: |
| 0 and 1 | 1 | 2 |
| 0 and 2 | 2 | 1 |
| 1 and 2 | 3 | 0 |

This makes every slot eligible to hold the correct candidate and guarantees
that all three positions are occupied exactly once.

### Answer evaluation

The presentation code records slot identity; it does not embed a fixed answer
button in the PPQ record. The shared input path writes the player's chosen slot
to `QUESTION_SELECTED_SLOT_ADDR`. `IS_SELECTED_ANSWER_CORRECT` performs the
complete family-independent evaluation:

```z80
IS_SELECTED_ANSWER_CORRECT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_SELECTED_SLOT_ADDR
        dw      XT_Bat
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_Bat
        dw      XT_equal
        dw      XT_RETURN
```

The result is a canonical TERSE Boolean. Scoring, response feedback, and round
progression remain in the fixed question controller, so this PPQ family needs
only to construct the visible choices and publish the randomized correct slot.

### Task completion

Every outer action ends with `COMPLETE_QUESTION_ACTION`. That shared word sets
`QUESTION_ACTION_COMPLETE_ADDR` to one and clears the current task's active
bit. The scheduler can then release dependent work and advance the fixed
question controller. The family therefore has no private polling loop or
input handler; it uses the same action lifecycle as the rest of the PPQ
library.

### Source coverage

The byte-exact implementation is in `src/ppq1.asm`. The following objects are
now expressed structurally:

- the two counted prompt strings and their variant-indexed pointer table;
- the scene, answer, image, and style tables;
- the three child image actions and their counted action list;
- all four outer presentation actions, including branch targets and inline
  operands;
- the rooted initializer and returned action list;
- the fixed/configuration-0 task words and RAM fields required to prove slot
  assignment, answer evaluation, and completion.

All source labels preserve the original CPU addresses, and the assembled
`ppq1` image retains SHA-1
`d81caaa639f63d971a0d3199b9da6359211edf3d`.
