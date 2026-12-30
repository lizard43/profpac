# Graphics, Text and Animation

Professor Pac-Man stores question artwork as native Astrocade two-bit
pixels. Sea Wolf II uses one-bit masks and Function Generator expansion. Each PPQ image has a four-byte object-relative header followed by
row-major packed pixels:

| Offset | Field | Meaning |
| ---: | --- | --- |
| `+0` | X reference | Horizontal reference used by the object-position transform. |
| `+1` | Y reference | Vertical reference used by the object-position transform. |
| `+2` | Width | Source bytes per row; four two-bit pixels per byte. |
| `+3` | Height | Number of rows. |
| `+4` | Pixels | `width × height` bytes, top-to-bottom and left-to-right. |

Within each byte, pixels are ordered bits 7-6, 5-4, 3-2, and 1-0.
The source comments render palette indices as compact `.123` strings.
The digits represent palette indices. Astrocade color registers and object modes determine their displayed palette.

## Rendering path

```mermaid
flowchart TD
    T["PPQ TERSE action"] --> D["Apply object descriptor"]
    D --> P["Resolve object position and mode"]
    P --> H["Read image header"]
    H --> B["Pattern-board transfer"]
    B --> V["2-bpp screen RAM"]
```

`APPLY_AND_DRAW_OBJECT` combines descriptor application and the immediate
draw. Variant-indexed families select an image address from a word table
before making the same call. Animated families use an extended object
descriptor: its high flag bit selects an animation payload, and the task
update path changes the current image pointer and object coordinates before
the renderer runs. The bitmap record itself remains the same native 2-bpp
format whether selected directly, through a variant table, or by animation.

## Object and animation descriptors

The word at `$1CB4`, named `APPLY_OBJECT_DESCRIPTOR`, distinguishes a direct
image record from an extended object descriptor by bit 7 of byte `+2`.

| Offset | Direct image | Extended descriptor |
| ---: | --- | --- |
| `+0` | X reference | Auxiliary byte copied into object animation state when flag bit 1 is set |
| `+1` | Y reference | Not consumed by the descriptor installer |
| `+2` | Source-byte width | Low nibble becomes object control flags; bit 7 selects the extended form |
| `+3...` | Height and packed pixels | Variable animation/object payload retained in the task object |

For an extended descriptor, flag bit 0 resets the associated animation state;
flag bit 1 installs byte `+0` and forces the initial state to one; flag bit 3
selects the two-byte setup form. The installer retains a pointer into the
remaining payload. Per-tick object code consumes that state, updates position
and rendering controls, and publishes the image pointer later used by the same
native drawing path.

This separation is why the PPQ ROMs do not contain a single universal
“animation frame” structure. An animation is the composition of a TERSE task,
an extended object descriptor, motion/control data, and one or more ordinary
2-bpp images. The mirror-flock family demonstrates all four layers: three
child actions install separate motion descriptors, the scene owns a
three-entry motion table, and the outer answer actions draw either the primary
or mirrored 52×42 bird image. Other families use task-vector words to switch
update behavior while retaining the same image-record ABI.

## Timed Frame Lists

For the established extended descriptor flag byte $81, the payload at offset
+3 is a list of three-byte records consumed by the native selector at
PPS1:$1708–$17CF. The timed path subtracts the elapsed update amount from
the remaining duration; it advances by three bytes when selecting the next
record. A zero duration redirects the list through its following pointer.

| Offset | Field |
| ---: | --- |
| +0 | Frame duration; zero denotes a redirect |
| +1/+2 | Little-endian image pointer, or redirect pointer for zero duration |

The native routine at $179D processes these records and updates the active
object's remaining duration (+$3A), record index (+$3B), and image pointer
(+$1D/+$1E). The original $81 descriptors use a redirect to the first record
of their respective lists. The other descriptor control-bit combinations
have separate branches and remain outside this specific record contract.

Fifteen program lists contain 83 timed frames and 15 restart records
(294 bytes), with 43 newly identified distinct image records (6,607 bytes).
Twenty cross-ROM pointer aliases specify the physical frame source. The
native listing audit checks positive durations, zero-duration restart
pointers, record extents, bank context and the target image geometry. The
source retains the original records as named duration bytes and symbolic
frame-pointer words.

## Vector Motion Components

The fixed-ROM motion engine projects a 16-bit magnitude onto a signed
component using an eight-bit phase. Its 65-byte quarter-wave table at
PPS1:$17D0–$1810 is reflected across four quadrants by the native projection
routine at $1811. Coefficient $01 selects the full magnitude; other entries
use an eight-bit fractional multiplier and the quadrant sign. A second
projection with the phase offset by $40 supplies the perpendicular component.

The object refresh routine at $187A reads phase from +$42 and magnitudes from
+$3E/$3F and +$40/$41. It writes four 16-bit projected values to +$23/$24,
+$25/$26, +$27/$28 and +$29/$2A. A zero second magnitude clears its two
components. The native update at $18D6 uses +$40/$41 as an increment of the
first magnitude, updates the +$43 countdown, and can refresh the projections.
The field arithmetic is established in the source; the screen-axis convention
and full update scheduling remain in the object-engine review.

## Decoded inventory

| PPQ | Images | Direct | Table/atlas selected | Packed bytes |
| --- | ---: | ---: | ---: | ---: |
| `ppq1` | 13 | 13 | 0 | 6954 |
| `ppq2` | 18 | 5 | 13 | 4088 |
| `ppq3` | 10 | 8 | 2 | 3101 |
| `ppq4` | 7 | 7 | 0 | 1012 |
| `ppq5` | 16 | 11 | 5 | 3285 |
| `ppq6` | 19 | 0 | 19 | 3486 |
| `ppq7` | 16 | 2 | 14 | 3665 |
| `ppq8` | 8 | 2 | 6 | 1926 |
| `ppq9` | 24 | 21 | 3 | 3477 |
| `ppq10` | 16 | 4 | 12 | 2893 |
| `ppq11` | 12 | 0 | 12 | 1837 |
| `ppq12` | 7 | 0 | 7 | 3431 |
| `ppq13` | 14 | 5 | 9 | 6814 |
| `ppq14` | 13 | 3 | 10 | 4190 |
| **Total** | **193** | **81** | **112** | **50159** |

Every listed record is selected by a reachable question-family graph,
a variant image table used at a draw site, or PPQ6's pointer-addressed
hand/figure atlas. The ranges are non-overlapping and remain inside the
active `$4000-$7FFF` bank window.

Representative source records include the 52×42 bird image and its
mirror variant, telephone and dial components, maze pieces, die faces,
vehicles, table-setting objects, and mirrored dog/deer figures. Inline
rows make the exact stored image readable without assigning palette
colors that the record does not own.

Run `python3 tools/analyze_ppq_graphics.py roms/original/profpac.zip --check-sources`
to validate the record geometry, range separation, and inline source
annotations.

## Glyph Dispatch and Records

The fixed table at PPS1:$08C0-$097F holds 96 little-endian pointers indexed
by character code minus $20. The TERSE word at $0980 checks its character
range and looks up the same table. The native glyph renderer at $1FC4 uses
the table at $1FDD. Zero-valued entries are retained in the table; the TERSE
lookup examines zero entries at $09A6.

Each nonzero pointer addresses an image header. The advance byte immediately
precedes that header, as established by the native renderer at $2033-$2034.

| Offset from pointer | Field |
| ---: | --- |
| -1 | Character advance |
| 0 | X reference |
| 1 | Y reference |
| 2 | Source bytes per row |
| 3 | Height in rows |
| 4 onward | Packed 2-bpp raster, width × height bytes |

The 71 distinct nonzero targets occupy four contiguous runs:

| Physical ROM | Inclusive address range | Records | Bytes |
| --- | --- | ---: | ---: |
| PPS1, fixed | $09B6-$0C28 | 45 | 627 |
| PPS2, fixed | $3325-$3388 | 10 | 100 |
| PPS2, fixed | $3426-$349E | 10 | 121 |
| PPS5, configuration 1 | $40A3-$40FC | 6 | 90 |
| Total | | 71 | 938 |

Source labels identify individual glyph records and their character-code
references. The banked range requires configuration 1 when selected.
The native build audit verifies all 96 table cells' nonzero targets, unique
record count and geometry.

## Direct Image and Text Records

Fifteen initially identified directly referenced program images occupy 2,655 bytes across PPS2,
PPS3, PPS4, PPS7, PPS8 and PPS9. Each record has a four-byte header followed
by width-times-height packed bytes. A source label identifies each record,
and its comment records the literal operand that reaches the native
descriptor installer or draw wrapper.

Three initially identified counted glyph strings (52 bytes including length bytes) have direct
consumers: PPS3:$90DE, PPS8:$AFD2 and PPS8:$B7B5. The first byte gives
character count; the following bytes are consumed by the glyph renderer.

The extended descriptor installer at $1CB4 examines bit 7 of offset +2.
Twelve initially identified directly referenced extended prefixes are named in source (36 bytes).
Their variable payloads remain separate format-review ranges. The descriptor installer and renderer are described above.

## Bank-Scoped Image Records

The configuration-0 question-round graph establishes the callers of an
additional 21 direct images in PPS3 and PPS4. The round-status task and the
response-display task use fixed-ROM execution words with data residing in the
configuration-0 upper banked window. Seven additional direct images reside in
configuration 1 (PPS7 and PPS8), selected by the attract and game-over tasks.
Together these 28 records add 8,676 bytes to the image inventory. The source
comments identify the fixed or bank-local consumer and literal cell.

### Image spanning two physical ROMs

The configuration-1 attract task passes address $9D7F at PPS8:$B74E to the
descriptor-and-position helper at $B750 and draws at $B752. Its native image
header specifies 56 source bytes per row and 37 rows. The resulting 2,076-byte
record (4 header bytes and 2,072 raster bytes) crosses the $A000 device boundary.

| Physical segment | CPU range | Bytes |
| --- | --- | ---: |
| PPS7, header and initial raster | $9D7F-$9FFF | 641 |
| PPS8, remaining raster | $A000-$A59A | 1,435 |
| Total | $9D7F-$A59A | 2,076 |

Both ROMs are simultaneously mapped in configuration 1. The native renderer
can traverse the contiguous CPU address range with a single image pointer.
The leaf physical segments retain distinct labels and the listing audit
checks that their concatenated length equals the original image geometry.

This record demonstrates why the data object boundary and physical device
boundary are separate concepts. See [DNA design reference](dna-design-reference.md)
for application to future banked TERSE systems.

The pass also identifies a counted string at PPS8:$B5B6 (26 bytes) and three
extended descriptor prefixes (9 bytes). Their exact source and consumer
locations remain in the inventory.

## Animation Axes and Display Hardware

Four original PPS1 native routines operate on two presentation-axis words in the active object record:

| Native XT | Data stack | Object offset | Mechanism |
| --- | --- | --- | --- |
| `$1C5F` `XT_SET_CURRENT_OBJECT_AXIS_A` | `( axisA -- )` | `+$34/+$35` | Convert via `$1B3C` then store |
| `$1C71` `XT_SET_CURRENT_OBJECT_AXIS_B` | `( axisB -- )` | `+$36/+$37` | Convert via `$1B9E` then store |
| `$1C96` `XT_GET_OBJECT_AXIS_A` | `( object-record -- axisA )` | `+$34/+$35` | Read and convert via `$1B60` |
| `$1CA5` `XT_GET_OBJECT_AXIS_B` | `( object-record -- axisB )` | `+$36/+$37` | Read and convert via `$1BB3` |

The two true PPS8 root words compare object axes with these work-RAM targets and use per-axis steps to interpolate their presentation state:

| RAM | Established role | Evidence |
| --- | --- | --- |
| `$F716` | Axis-B terminal target | Compared with `XT_GET_OBJECT_AXIS_B` at `$BA81/$BC3F` |
| `$F718` | Axis-A terminal target | Compared with `XT_GET_OBJECT_AXIS_A` at `$BABD/$BC7B` |
| `$F71A` | Feedback axis-B motion step | Read at `$BA91`, doubled and applied by `XT_SET_CURRENT_OBJECT_AXIS_B` |
| `$F71C` | Feedback axis-A step and application shared step | Read at `$BAAA/$BC4F/$BC68`, doubled before corresponding axis setters |
| `$F6EB` | Feedback animation phase counter | Zeroed at `$BA51`, incremented at `$BAE7`, checked against 1, 2, 3, and terminal 4 |

The A/B axes correspond to two native presentation dimensions. Mapping these axes to horizontal and vertical screen coordinates is a remaining runtime observation.

**Graphics I/O:** PPS1 `XT_OUTP` (`$02D8`) pops the port into BC and value into HL before `OUT (C),L`. Thus `$BBC2` outputs `$15` to `PORT_SCREEN_PAGE $BF`, `$BBF2` outputs `$2A` to the same port, and `$BCD3` outputs `$00`. These operations select the screen page. The normal application calls the genuine PPS2 `SCREEN_INTERCEPT_ACTION_2D2B` (`$BBF4`), whose native `$2D08` implementation writes `PORT_SCREEN_INTERCEPT $C3` and `PORT_SCREEN_WRITE_MASK $C5`. The tail calls the PPS2 glyph-refresh native XT `$2083`, which delegates to the fixed-ROM glyph routine `$1FC4`. These establish the display/drawing path from the animated state words; any sound response is outside these immediate calls.

The two task roots and their physical state-reference ledger are described in [TERSE runtime](terse.md#scheduler-task-entry) and [the shared-state trace](reference/shared-state-trace.md).

## Replicated Question Images

Twenty-eight additional image records in PPQ4, PPQ6, PPQ8, PPQ9, PPQ11 and
PPQ14 match complete decoded records in other question ROMs, totaling 4,848
bytes. Each source block names the matching physical device and address.
The listing audit checks all four header bytes, the raster geometry and
whole-record equality to the independently decoded image. This establishes
replicated image storage; individual local action references remain indexed
for further tracing.

## Source Verification

The PPQ image checker validates 193 question images, their headers, pixel geometry and source annotations. The listing-derived audit validates the 28 replicated question images, program image geometry, glyph pointers, counted text, descriptor prefixes and cross-device image extents. Run the full [build](build.md) to execute both checks.
