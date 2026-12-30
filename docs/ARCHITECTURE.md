# Professor Pac-Man Architecture

Professor Pac-Man (1983) combines a resident Z80 executive, DNA's
direct-threaded TERSE language, the Bally Midway 16-color arcade hardware and
a banked library of executable questions. The game separates scheduling and
game rules from native graphics, sound, input and memory services. Its
question modules carry their own behavior as well as their images and text.

## Hardware

The six-board system uses the 91465 16 Color CPU Card, 91466 Screen RAM Board,
91467 Super Game Memory, 91469 Game Board, 91488 Pattern Mover and 91846 640K
EPROM Board. Nine 8 KiB program ROMs contain 72 KiB; fourteen 16 KiB
question ROMs contain another 224 KiB.

![Z80 memory map](../images/professor-pacman-memory-map.svg)

| CPU Address | Function |
| --- | --- |
| $0000–$3FFF | Fixed PPS1/PPS2; writes feed the Function Generator |
| $4000–$7FFF | Banked reads; writes target screen RAM |
| $8000–$BFFF | Banked Super Game Memory reads |
| $C000–$DFFF | Fixed PPS9 |
| $E000–$E1FF | Battery-backed, write-protected RAM |
| $E200–$E7FF | Battery-backed RAM |
| $E800–$FFFF | Work RAM and stacks |

| I/O Port | Function |
| --- | --- |
| $00–$0F | Astrocade video and primary output decoding |
| $10–$1F | Inputs and primary sound |
| $19 | Expand register |
| $50–$58 | Secondary sound |
| $78–$7E | Pattern Mover |
| $BF | Screen page select |
| $C0–$C5 | Screen RAM controls; $C3 reads intercept |
| $F3 | ROM bank select |

The protected RAM aperture is enabled through output address $A55B.
Two six-bit game-board latches drive the coin counters, LEDs and six
answer-button lamps. The two custom I/O chips supply stereo sound.
Ten archived Signetics PLS153A fuse maps (235 bytes each) recover 63 driven
outputs and 199 connected product terms across the CPU, screen RAM, game
and EPROM boards. The [pin-level equations](reference/pls153a_equations.md)
describe the recovered logic. The original
[documentation](reference/ProfPac.pdf) and
[operations manual](reference/professor-pacman-p1.pdf) provide board and
cabinet information.

## Software

Reset at PPS1:$0000 enters cold start at $0015. The native startup initializes
video, probes RAM, selects program configuration 1, checksums ROM and tests
work RAM. Interrupt installation ($13DA) selects Z80 interrupt mode 2 and
programs video vector $08 via port $0E. Handler control at $0C58/$0C83
preserves the primary and alternate registers, IX and IY; the handler state
occupies $FEAA–$FEAC. Startup chooses the operator test thread ($6DD2) or
normal-play thread ($DEBE).

The fixed normal-play wrapper at $DEBD enters the configuration-1
`MAIN_APPLICATION` at PPS8:$BE66. The application validates retained RAM,
initializes the display and scheduler, then runs `MAIN_PROGRESSION_TASK`
at $BCDB. Its persistent child tasks manage start/turn control, attract
sound and coin/credit control. Attract mode alternates the title and challenge
with a working mirror-image demonstration resident in PPS8. Active-low
start inputs at port $10 select one or two players, subject to available
credits or free play.

```mermaid
flowchart TD
    Reset["Reset and initialization"] --> App["Main application"]
    App --> Attract["Attract, credit and start tasks"]
    Attract --> Round["Question round"]
    Round --> Select["Bank-local question initializer"]
    Select --> Actions["Question actions, response and timer"]
    Actions --> Result["Score, feedback and player state"]
    Result -->|Next question| Round
    Result -->|Game over| Scores["High scores"]
    Scores --> Attract
```

The fixed `QUESTION_ROUND_CONTROLLER` at $D0F9 changes to configuration 0,
runs opening actions, selects a question bank and invokes its initializer.
Each PPQ image opens with a word at $4000 pointing to its root directory.
Eight little-endian pointers select tier buckets, each holding a count
and initializer addresses. The initializer supplies a counted action list.
All 45 identified families use four actions for scene setup, randomized
answer placement and synchronized presentation. The fixed controller
starts the response, cursor and timer tasks, evaluates the selected answer
($F726) against the correct answer ($F706), updates per-player state
and executes feedback. Repeat suppression uses the initializer selection
and its variants to diversify successive questions.

The production directory contains 201 tier references to 130 distinct bank-local
initializers. These resolve to 45 action-list families and 401 threaded
definitions in the family closure. For example, the PPQ1 mirror-flock family
shares a counted list at $5395: three independent child objects use scene
motion data, while the answer actions install the normal or mirrored image.
The [family inventory](reference/question-families.tsv) identifies every
action-list root, its initializers, tiers and variant setup.

| Bank | Root | Tier counts | Initializers |
| --- | --- | --- | ---: |
| PPQ1 | $7B60 | 1/2/3/2/2/2/2/1 | 8 |
| PPQ2 | $7CF7 | 3/3/2/4/2/3/3/3 | 16 |
| PPQ3 | $79A2 | 1/2/2/1/2/1/1/1 | 8 |
| PPQ4 | $7487 | 2/2/2/2/2/2/1/1 | 10 |
| PPQ5 | $7EB0 | 2/2/3/3/3/2/2/2 | 14 |
| PPQ6 | $7B76 | 1/3/2/3/2/2/2/2 | 17 |
| PPQ7 | $7DEF | 1/2/1/3/1/2/2/1 | 9 |
| PPQ8 | $7E37 | 1/1/2/1/1/1/1/1 | 8 |
| PPQ9 | $7DF5 | 5/4/2/1/1/4/4/1 | 5 |
| PPQ10 | $781C | 1/1/2/1/2/1/2/1 | 4 |
| PPQ11 | $770A | 1/1/1/1/1/2/2/2 | 9 |
| PPQ12 | $7A2C | 1/1/1/1/1/1/1/1 | 2 |
| PPQ13 | $7E95 | 3/4/3/1/1/1/1/1 | 13 |
| PPQ14 | $7211 | 2/2/2/2/1/1/1/2 | 7 |

Questions advance through eight six-question tiers; bonus questions select
the upper four tiers and double the scoring path. The correct-answer award
depends on response time; incorrect or expired responses cost a fruit.
Two-player mode maintains independent scores and round counts. At game over
the high-score task ($DB1B) evaluates each applicable score. The insertion
routine at $DA55 keeps ten four-byte scores ($E150–$E177) synchronized with ten
three-byte initials ($E178–$E195). The application returns to attract mode.

The [physical ROM inventory](reference/rom-range-inventory.md) records the
source representation of all 303,104 ROM bytes. Named code, thread cells,
tables and image records coexist with original data declarations. PPQ files
also share substantial byte ranges: PPQ10/12 share 5,437 bytes starting at
$4002, PPQ5/14 share 3,213 at $7221, and PPQ3/4 share 2,583 at $7497.
Additional common ranges and post-directory bytes are recorded in the
[question data inventory](reference/question-data.tsv).

Nine question banks (PPQ1, PPQ3–PPQ8, PPQ13 and PPQ14) share a presentation
pattern table, its nine-pointer sequence and four TERSE words. PPQ2 uses
the same two-channel sound setup with a different pair of counted tasks.
The pattern loader copies nine values into $FDB3–$FDBB; bank-local RAM
operands and branch pointers preserve each variant. Thirteen question ROMs
contain the same four dual-plane images, two channel profiles, presentation
task and relocated $81 timed
descriptor. Its four durations are $10, $12, $14 and $12, followed by a
zero-duration restart. The $AF records contain two consecutive packed 2-bpp planes. The shared
5,437-byte region in PPQ10 and PPQ12 consists of seven images, two timed
frame lists, eight TERSE definitions and two counted action lists.

## TERSE

The fixed PPS1 interpreter uses direct threading: the threaded program is
a sequence of little-endian execution addresses. A colon definition begins
with `RST $08`; the entry routine saves the caller's BC on the threaded
return stack and pops the nested body address into BC. Native primitives
return to the interpreter using `JP (IY)`.

| Entry | Address | Function |
| --- | --- | --- |
| TERSE_COLON_ENTRY | $0008 | Save caller and enter colon body |
| TERSE_INIT | $00F2 | Set IY to NEXT |
| TERSE_NEXT | $00F6 | Fetch execution address and dispatch |

| Register | Role |
| --- | --- |
| BC | Threaded instruction pointer |
| IY | NEXT address |
| IX | Downward-growing threaded return stack ($EF50 at startup) |
| SP | Parameter stack and balanced native calls ($F000 at startup) |
| HL, DE | Primitive operands and stack values |

```z80
TERSE_NEXT:
    ld a,(bc)
    inc bc
    ld l,a
    ld a,(bc)
    inc bc
    ld h,a
    jp (hl)
```

The resident primitive field ($00FD–$05B7) includes stack manipulation,
arithmetic, logical tests, memory/port access, inline literals, branches,
loops, frame access and `CASES`. Protected stores use the native RAM
unlock sequence. The shared assembly includes express fixed tokens as
`XT_*` constants; bank-local execution addresses retain their physical ROM
context.

The cooperative scheduler runs counted lists of child execution addresses.
At $1599 the native task engine tests a conditional continuation; $15F7
yields, and $1608 refreshes delayed tasks when flagged. Object drawing at
PPS2:$2630 combines masking with preservation of the object's position
axes. The fixed executive waits through normal scheduler yields, so game
logic can express concurrent scene, input and animation work as TERSE tasks.
The [shared-state trace](reference/shared-state-trace.md) details the
resumed task stack contracts and access sites.

The [TERSE dictionary](dictionary/README.md) contains 100 native root words,
155 platform aliases, 445 program definitions and 638 question definitions.
The [glossary](dictionary/GLOSSARY.md) gives word semantics and stack
effects, while the six JSON components preserve execution addresses, bank
context and ROM identity.

## Bank Switching

See [ROM Bank-Switching Architecture](bank_switching.md) for the selector interface and module entry contract.

![ROM bank switching](../images/professor-pacman-bank-switching.svg)

Port $F3 independently influences the two read windows. Bits 5–6 always
select a Super Game Memory configuration; bit 7 enables the 640K EPROM
board override of the lower window. The upper window continues to follow
bits 5–6. Screen RAM writes at $4000–$7FFF remain available regardless of
the selected read bank.

| Selector | $4000–$7FFF Read | $8000–$9FFF | $A000–$BFFF |
| --- | --- | --- | --- |
| $00 | Screen RAM | PPS3 | PPS4 |
| $20 | PPS5/PPS6 | PPS7 | PPS8 |
| $40 | Empty | Empty | Empty |
| $60 | Empty | Empty | Empty |
| $80–$9F | Question banks 0–31 | PPS3 | PPS4 |
| $A0–$A7 | Question banks 32–39 | PPS7 | PPS8 |

The EPROM board provides forty 16 KiB banks (640 KiB). Selectors $80–$8D
map production PPQ1–PPQ14; $8E–$A7 select unpopulated sockets that read
$FF. A board jumper permits an alternate base of $A8; production software
uses $80. MAME models selectors above $A7 as open banks. The gameplay
selection bound at PPS9:$DF1D is $1F; an empty bank is recognized by a first directory word of $FFFF. The board diagnostics exercise all forty bank positions.

All native `OUT ($F3),A` instructions reside in PPS1. Fixed PPS9 TERSE
words perform game-level selection. The ten entry points define the
complete bank-control interface.

| Entry | Selector | Operation |
| --- | --- | --- |
| Cold start $0074 | $20 | Establish normal application configuration |
| CHECKSUM_SELECTED_ROM $00A5 | Caller supplied | Check 8 KiB program segment or 16 KiB question bank |
| FETCH_BANKED_WORD $0846 | Caller supplied | Read a word and restore $20 |
| FETCH_BANK_ZERO_BYTE $0855 | $00 | Read a byte and restore $20 |
| COMPARE_SCREEN_AND_BANK $085F | $00 | Compare screen/bank paths and restore $20 |
| READ_SCREEN_WINDOW_BYTE $08A8 | $00 | Read screen window and restore $20 |
| SELECT_RANDOM_POPULATED_QUESTION_BANK $CEC8 | $80 + bank | Select populated bank and leave active |
| SELECT_SUPER_GAME_CONFIGURATION_0 $D0C9 | $00 | Enter question context |
| SELECT_SUPER_GAME_CONFIGURATION_1 $D0D4 | $20 | Restore application context |
| NORMAL_PLAY_THREAD $DEBE | $20 | Enter normal application |

The fixed executive selects configuration 0 through $D0C9 at $D0FC before invoking
the bank-local PPQ directory at $4000 (bank selector service $CEC8).
The chosen question and its children retain that mapping while running.
At $D355 the controller restores configuration 1 through $D0D4 before
dispatching the application return action; the address $BCDB then refers
to PPS8 rather than PPS4. All routines that change the mapping must
preserve the active execution context of their callers.

Both read windows and the fixed ROM can therefore cooperate on a single
logical object. The image beginning at PPS7:$9D7F extends through
PPS8:$A59A (2,076 bytes). Configuration 1 maps both adjacent devices
simultaneously, so the direct renderer receives one contiguous CPU pointer.
This distinction between physical devices and CPU-visible records is
fundamental to the bank-qualified source and dictionary.

## Graphics and Sound

Native rendering uses a common 2-bpp record: four header bytes contain X
reference, Y reference, row width in bytes and height. Row-major pixels
follow, with the high two bits representing the first pixel in a byte.
The drawing wrapper at $2CF2 uses the native rendering services; TERSE
tasks select records and update object state.

The $AF dual-plane form extends the four-byte geometry with a format marker
and a 16-bit byte count per plane (width × height). Two packed 2-bpp planes
follow. PPS1:$1174 recognizes the marker; the pattern-transfer setup at $0E48
selects the first plane mask and retains the second mask at $FE82. The first
transfer advances the source automatically; the second pass at $0F3A restores
the destination and uses the following plane. This represents four bits per
pixel in two passes. Sixty-one records use this format, including the three
large frames shared by PPQ7, PPQ10 and PPQ12.

The glyph table at PPS1:$08C0 contains 96 character pointers to 71 distinct
records. The pointer addresses the same geometry header; a proportional
advance byte immediately precedes it. The text routines at $09A0/$09AE and
the renderer at $1FC4/$2034 use the character index and advance to lay out
text. A font is therefore a pointer table plus reusable image records.

The descriptor installer at $1CB4 examines bit 7 of byte +2. Direct images
carry a row width; extended descriptors carry a low-nibble control field
and a variable payload. Bit 0 resets animation state, bit 1 copies byte
+0 and initializes state to one, and bit 3 selects a two-byte setup form.
Native object tasks consume the remaining descriptor data and update the
image pointer supplied to the common drawing path.

A descriptor flag byte $81 identifies timed frame lists. Each three-byte
record contains a duration and little-endian frame pointer; a zero duration
redirects through the pointer, allowing an animation to loop. PPS1:$1708–
$17CF advances the list, maintaining the object's duration (+$3A), index
(+$3B) and image pointer (+$1D/+$1E). Fifteen program lists contain 83 timed
frames and 15 redirects (294 bytes). The question sources annotate 193
direct images and 28 complete replicated records totaling 4,848 bytes.

The vector engine uses the 65-byte quarter-wave table at $17D0–$1810.
Projection at $1811 reflects an eight-bit phase across four quadrants,
scales a 16-bit magnitude and applies its sign. Adding $40 to the phase
obtains the perpendicular component. Object refresh at $187A reads phase
(+$42) and magnitudes (+$3E/$3F, +$40/$41); it writes four component cells
at +$23, +$25, +$27 and +$29. This lets TERSE coordinate movement with
small native math and rendering words.

The two sound channels share native register and state services. Indexed
output at $2AE1, register-8 handling at $2AF2 and refresh at $2B8C serve
two state blocks at $FD6D and $FD3D; $FD81 selects the active sound state.
The bounds and record-state routines at $2BCE/$2BEF support the fixed
sound threads at $3D67/$3DE7.

## Diagnostics

The cabinet test switch selects the service thread at $6DD2 during reset.
The menu at $6DA7 uses the right player's A (up), B (select) and C (down)
buttons. Circuitry tests exercise the Function Generator, intercept,
screen RAM, scratchpad, protected RAM and selectable ROM boards.

| Circuitry Test | Entry |
| --- | --- |
| Write modes | $5CDC |
| Intercept | $58ED |
| Screen RAM | $4E47 |
| Scratchpad | $4FEE |
| Write protection | $50EE |
| Super Game ROM | $5469 |
| 16K EPROM card | $5576 |
| 32K ROM card | $5650 |

The original checksum mechanism uses 17 selector/complement records at
PPS9:$DF00 for 8 KiB program devices and 14 word complements at $DF38 for
16 KiB question devices. The sum plus complement plus one gives zero.
The native checksum engine is PPS1:$00A5; PPS5:$499D/$49B5 apply the tables.
Continuous test ($6C2E) starts fresh at $6C17 or resumes retained pass/error
counters at $6B7E.

| Operator Function | Entry |
| --- | --- |
| Cross-hatch, color bars, grey levels, purity | $4BC1, $4C15, $4CA2, $4CBC |
| Sound test | $6387 |
| Live switch inputs | $6529 |
| Coin counters, LEDs and lamps | $6A38 |
| Statistics | $5E3A, $5EF3, $5FB2 |
| Game settings menu | $6D3E |

Statistics use 90-second one-player, 180-second two-player and 5,000-point
score buckets. Factory settings are shill sounds off, free play off, both
doors at one coin per credit, three fruits, bonus every three correct
answers, and starting/incremental difficulty 3. The editable settings
occupy protected retained RAM at $E1EE–$E1FB.

The [build and verification guide](BUILD.md) explains the reproducible ROM
assembly and independent source analyses. Reusable original engineering
techniques are collected in the [DNA design reference](dna-design-reference.md).
