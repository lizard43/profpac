# DNA Design Reference — Professor Pac-Man

A practical index of original DNA software techniques to reuse when designing
TERSE libraries, games and bank-aware development tools. The source
addresses provide a starting point for verifying each observation. Modern
applications are design implications; they are separate from original DNA
hardware behavior.

## PP-D01 — Glyph Records

The 96-entry glyph pointer table shares 71 distinct records. A glyph pointer
addresses the four-byte native image header; the advance byte is at pointer
minus one. The glyph renderer uses the character-code index and advances
the current object according to the glyph metric.

**TERSE application:** design a small shared text library that accepts a
counted string and a font table. Keep the original record convention explicit
when teaching and tooling the library. For a new design, choose and document
a character coverage policy and active-bank lifetime separately.

Reference: [Graphics, Text and Animation](ARCHITECTURE.md#graphics-and-sound).

## PP-D02 — Shared Image and Animation Interface

The direct image uses four header bytes (X reference, Y reference, row width
in bytes, height), followed by 2-bpp pixels. Extended descriptors share the
installer and select a variable control payload through bit 7 of byte +2.
TERSE tasks select data and supply object state; native code handles drawing.

**TERSE application:** consider a shared object descriptor vocabulary for
game objects, with clear record offsets and native drawing
callbacks. Document the control flags and payload consumers before adopting an
extended descriptor format.

Reference: [Graphics and animation](ARCHITECTURE.md#graphics-and-sound).

## PP-D03 — Logical Records Across Physical Banks

The original 2,076-byte image at $9D7F crosses the PPS7/PPS8 physical boundary;
both devices are mapped simultaneously in configuration 1. The source passed
to the renderer is one contiguous CPU address region.

**Bank-aware application:** model a logical image as an address extent
with physical segments, rather than assuming one ROM file per logical record.
A modern single 8 KiB bank window cannot expose two successive banks at the
same CPU addresses simultaneously. A cartridge design can either keep each
direct-draw record within a window, stage the record in RAM, or implement a
bank-aware reader. Choose according to the actual hardware and transfer engine.

Reference: [Bank-scoped image records](ARCHITECTURE.md#graphics-and-sound).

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

**TERSE application:** keep scheduler services native where appropriate and the game-specific
orchestration in readable TERSE words.

Reference: [Question-round controller](ARCHITECTURE.md#software).

## PP-D06 and PP-D07 — Records and Diagnostics

The score and initials arrays keep their corresponding records synchronized
during insertion. The ROM diagnostics pair bank selectors with checksum
complements, independently checking populated devices.

**TERSE application:** publish record shapes and deployment identity in
machine-readable mappings; use modern host-side hashes alongside the distinct
historical checksum mechanism.

References: [Main game progression](ARCHITECTURE.md#software)
and [Hardware](ARCHITECTURE.md#diagnostics).

## PP-D08 — Timed Frame Lists

Original $81 object descriptors point to three-byte duration/image-pointer
records. A zero duration redirects through the pointer, enabling loops
without a separate per-animation execution thread. The native selector
maintains frame index, remaining duration and current image pointer.

**TERSE application:** use a compact, data-driven animation vocabulary
for original games, with native frame advancement and a deliberate
bank-lifetime contract for every image pointer. Keep game-specific scheduling
in TERSE and document any additional record flags separately.

Reference: [Timed frame lists](ARCHITECTURE.md#graphics-and-sound).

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

Reference: [Vector motion components](ARCHITECTURE.md#graphics-and-sound).

## PP-D10 — Dual-plane Graphics and Shared Presentation

The $AF image format stores geometry and the plane byte count followed by
two packed 2-bpp planes. The native transfer uses complementary write masks
and advances through sequential planes. Thirteen question banks share a
four-frame animation, two sound-channel setup words and a presentation task;
only the bank-local pointers change. Three banks also share a larger sequence.

**TERSE application:** keep image layout independent of the presentation
task. Use a timed frame list and a common task interface; keep pixel transfer
and write-mask selection in native code.

Reference: [Graphics and Sound](ARCHITECTURE.md#graphics-and-sound).
