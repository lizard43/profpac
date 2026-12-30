# DNA Design Reference — Professor Pac-Man

A practical index of original DNA software techniques to reuse when designing
TERSE libraries, games, ROMster and bank-aware development tools. The source
addresses provide a starting point for verifying each observation. Modern
applications are design implications; they are separate from original DNA
hardware behavior.

## Reusable Patterns

| ID | Pattern | Original implementation | Reuse |
| --- | --- | --- | --- |
| PP-D01 | Indexed glyph library | PPS1:$08C0, renderer $1FC4 and advance fetch $2034 | Shared glyph table and proportional-text renderer |
| PP-D02 | Common native image ABI | Installer $1CB4, direct draw wrapper $2CF2 | Reusable object image records and native graphics callbacks |
| PP-D03 | Bank-resident data can span devices | PPS7:$9D7F–PPS8:$A59A, configuration 1, operand PPS8:$B74E | Separate logical object extent from physical ROM segments |
| PP-D04 | Fixed runtime and bank-local modules | Fixed controller $D0F9, selection $D0C9/$D0D4, PPQ entry at $4000 | Resident bank manager, stable module entry contract and returns |
| PP-D05 | Counted action lists and child tasks | Round lists $D401–$D421; PPQ initializer returns action list | Composable TERSE scheduling and high-level state machines |
| PP-D06 | Parallel score/initials records | Retained RAM $E150–$E195; insertion $DA55 | Compact persistent data layouts with synchronized record updates |
| PP-D07 | Per-bank diagnostic signatures | PPS9:$DF00 and $DF38; verifier PPS5:$499D/$49B5 | Bank qualification and a manifest for deployable ROM collections |
| PP-D08 | Timed, data-driven animation lists | PPS1:$1708/$179D; $81 descriptors with duration and frame pointer | Reusable animation vocabulary with native frame advancement |
| PP-D09 | Quarter-wave vector projection | PPS1:$17D0–$18D5; component refresh $187A | Compact directional motion lookup and native projection word |

## PP-D01 — Glyph Records

The 96-entry glyph pointer table shares 71 distinct records. A glyph pointer
addresses the four-byte native image header; the advance byte is at pointer
minus one. The glyph renderer uses the character-code index and advances
the current object according to the glyph metric.

**TERSE application:** design a small shared text library that accepts a
counted string and a font table. Keep the original record convention explicit
when teaching and tooling the library. For a new design, choose and document
a character coverage policy and active-bank lifetime separately.

Reference: [Graphics, Text and Animation](graphics_animation.md#glyph-dispatch-and-records).

## PP-D02 — Shared Image and Animation Interface

The direct image uses four header bytes (X reference, Y reference, row width
in bytes, height), followed by 2-bpp pixels. Extended descriptors share the
installer and select a variable control payload through bit 7 of byte +2.
TERSE tasks select data and supply object state; native code handles drawing.

**TERSE application:** consider a shared object descriptor vocabulary for
Wing Attack and later games, with clear record offsets and native drawing
callbacks. Document the control flags and payload consumers before adopting an
extended descriptor format.

Reference: [Graphics and animation](graphics_animation.md#object-and-animation-descriptors).

## PP-D03 — Logical Records Across Physical Banks

The original 2,076-byte image at $9D7F crosses the PPS7/PPS8 physical boundary;
both devices are mapped simultaneously in configuration 1. The source passed
to the renderer is one contiguous CPU address region.

**TERSE and ROMster application:** model a logical image as an address extent
with physical segments, rather than assuming one ROM file per logical record.
A modern single 8 KiB bank window cannot expose two successive banks at the
same CPU addresses simultaneously. A cartridge design can either keep each
direct-draw record within a window, stage the record in RAM, or implement a
bank-aware reader. Choose according to the actual hardware and transfer engine.

Reference: [Bank-scoped image records](graphics_animation.md#bank-scoped-image-records).

## PP-D04 — Resident Runtime and Bank-local Modules

The original fixed TERSE executive selects a configuration and invokes the
bank-local entry contract. The same CPU execution address can refer to
different code or data under different bank selections.

**TERSE application:** use a resident dispatcher and a bank-qualified module
directory. Record the active selector throughout a bank-local task's lifetime.
For a cartridge bank-switch implementation, qualify bank transitions, fixed
return paths and interrupt interaction on the actual hardware.

Reference: [ROM bank-switching architecture](bank_switching.md).

## PP-D05 — Composable Tasks

Counted action lists hold a count and child execution addresses. A bank-local
initializer returns its action-list pointer, and the fixed scheduler launches
those child tasks; the executive waits for completion through its normal
yield mechanism.

**TERSE application:** describe this as a reusable technique in Dr TERSE.
Keep scheduler services native where appropriate and the game-specific
orchestration in readable TERSE words.

Reference: [Question-round controller](question_round.md#counted-action-lists).

## PP-D06 and PP-D07 — Records and Diagnostics

The score and initials arrays keep their corresponding records synchronized
during insertion. The ROM diagnostics pair bank selectors with checksum
complements, independently checking populated devices.

**TERSE application:** publish record shapes and deployment identity in
machine-readable mappings; use modern host-side hashes alongside the distinct
historical checksum mechanism.

References: [Main game progression](game_progression.md#game-over-and-high-scores)
and [Hardware](hardware.md#bank-control).

## PP-D08 — Timed Frame Lists

Original $81 object descriptors point to three-byte duration/image-pointer
records. A zero duration redirects through the pointer, enabling loops
without a separate per-animation execution thread. The native selector
maintains frame index, remaining duration and current image pointer.

**TERSE application:** use a compact, data-driven animation vocabulary
for original games, with native frame advancement and a deliberate
bank-lifetime contract for every image pointer. Keep game-specific scheduling
in TERSE and document any additional record flags separately.

Reference: [Timed frame lists](graphics_animation.md#timed-frame-lists).

## PP-D09 — Quarter-Wave Vector Projection

A 65-byte magnitude table serves all four quadrants of an eight-bit phase.
The native projector reflects the index, scales a 16-bit magnitude with a
fractional coefficient and applies the appropriate sign. A phase offset of
$40 obtains the perpendicular component. The refresh routine writes four
component cells into the active object.

**TERSE application:** expose a native projection word and keep direction,
speed and game-specific movement in TERSE. A shared quarter-wave lookup can
serve many actor types; document the phase convention, scaling, register
contract and screen-axis mapping before adopting it.

Reference: [Vector motion components](graphics_animation.md#vector-motion-components).

## Discovery Capture Convention

During each release work package, add a reusable technique here when it
establishes an original interface, record ABI, scheduling mechanism, algorithm
or hardware constraint. Include the source location, reference document,
reuse implication and any bank or runtime precondition. At release review,
index the applicable findings in the shared Astrocadester DNA Design Reference and
Dr TERSE outline, then link them back to their original implementation.
