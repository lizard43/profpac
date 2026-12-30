# Native Z80 code map

Professor Pac-Man combines native Z80 routines with direct-threaded TERSE
definitions. Native TERSE definitions terminate their metadata with `$FD,$00`,
execute Z80 instructions, and return to the interpreter through `JP (IY)`.
Direct `CALL`, `JP`, `JR`, and `RST` edges connect those definitions to shared
native helpers.

## ROM coverage

| ROM | CPU mapping | Native bytes | Role |
| --- | --- | ---: | --- |
| `pps1` | `$0000-$1FFF` fixed | 6,199 | Reset, TERSE kernel and primitives, interrupts, banking, video and object engine |
| `pps2` | `$2000-$3FFF` fixed | 825 | Fixed-ROM continuation, numeric and I/O helpers |
| `pps3` | `$8000-$9FFF`, bank configuration 0 | 0 | Graphics, text and threaded data |
| `pps4` | `$A000-$BFFF`, bank configuration 0 | 0 | Graphics and threaded data |
| `pps5` | `$4000-$5FFF`, bank configuration 1 | 1,320 | Self-test, rendering, checksumming, protected-memory aliases and hardware exercisers |
| `pps6` | `$6000-$7FFF`, bank configuration 1 | 39 | Operator/self-test native leaves; menus remain threaded |
| `pps7` | `$8000-$9FFF`, bank configuration 1 | 0 | Graphics and threaded data |
| `pps8` | `$A000-$BFFF`, bank configuration 1 | 49 | Random-state and checksum primitives |
| `pps9` | `$C000-$DFFF` fixed | 35 | Game-specific native leaves; presentation logic remains threaded |

Counts describe native mnemonic bytes emitted in the current listing audit. The interpreter consumes the threaded words, tables, text and graphics in the banked ROMs.

## Reset and startup

Reset enters `RESET_ENTRY` at `$0000`, disables interrupts, and jumps to
`COLD_START` at `$0015`. Startup performs the following native sequence:

1. Select interrupt mode 0 and clear the Astrocade register space addressed
   through ports `$00F4` down to `$0000`.
2. Program the initial video registers and initialize IX to `$EF50` and SP to
   `$F000`.
3. Probe RAM from `$E280`, test the active-low service input, and select program-bank
   configuration 1 with `$20` on port `$F3`.
4. Checksum the selected ROM ranges. Failures select screen-control ports
   `$C0`, `$C1`, or `$C2` and hold the corresponding diagnostic display loop.
5. Fill the upper work-RAM page with nine rotating bit patterns.
6. Select the self-test thread at `$6DD2` when the switch is active, or the
   normal-play thread at `$DEBE` when it is released, and
   enter `TERSE_INIT`/`TERSE_NEXT`.

## Interrupt path

The boot path begins in Z80 interrupt mode 0. `INSTALL_INTERRUPT_HANDLER` at
`$13DA` disables the active handler, programs video interrupt vector `$08` on
port `$0E`, selects interrupt mode 2, installs the handler state, and returns
through TERSE `NEXT`.

`INTERRUPT_ENABLE` at `$0C83` arms dispatch through the state bytes at
`$FEAB-$FEAC`. `INTERRUPT_DISABLE` at `$0C58` either restores normal execution
or saves the complete primary and alternate Z80 register sets plus IX and IY,
then dispatches through the handler pointer at `$FEAA`. The native queue and
handler-list operations occupy `$0C9A-$0D31`.

## Bank switching

Every native instruction that writes port `$F3` is in `pps1`:

| Address | Value/source | Operation |
| --- | --- | --- |
| `$0076` | `$20` | Select program-bank configuration 1 during startup |
| `$00A5` | A | Select the ROM or EPROM bank being checksummed |
| `$00C0` | `$20` | Restore program-bank configuration 1 |
| `$0849` | E | Select a requested bank for a 16-bit fetch |
| `$0850` | `$20` | Restore configuration 1 after the fetch |
| `$0856` | `$00` | Select configuration 0 for an 8-bit fetch |
| `$0860` | `$00` | Select configuration 0 for screen/bank comparison |
| `$08A4` | `$20` | Restore configuration 1 after comparison |
| `$08AC` | `$00` | Select screen-read/configuration 0 |
| `$08B7` | `$20` | Restore configuration 1 after the screen read |

`CHECKSUM_SELECTED_ROM` at `$00A5` is the common engine beneath two distinct
self-test leaves. `CHECKSUM_SUPER_GAME_ROM_8K` at `$4998` obtains a
configuration byte and checksum from the three-byte table at `$DF00` and checks
one 8 KB segment. `CHECKSUM_QUESTION_EPROM_BANK` at `$49AD` forms selector
`$80+bank`, obtains the expected checksum from `$DF38`, and checks the complete
16 KB question window.

The four game-level TERSE writers are fixed in `pps9`:

| Word | Selector | Operation |
| --- | ---: | --- |
| `SELECT_RANDOM_POPULATED_QUESTION_BANK` `$CEC8` | `$80+bank` | Leave a populated question bank active |
| `SELECT_SUPER_GAME_CONFIGURATION_0` `$D0C9` | `$00` | Map screen reads and `pps3`/`pps4` |
| `SELECT_SUPER_GAME_CONFIGURATION_1` `$D0D4` | `$20` | Map `pps5`-`pps8` |
| `NORMAL_PLAY_THREAD` `$DEBE` | `$20` | Establish configuration 1 before normal application dispatch |

The complete physical selector map and caller graph are in
[hardware.md](hardware.md).

## Hardware paths

- Video and function-generator operations are concentrated in
  `$0DA3-$1294`. They program the expand-color register, screen write mask and
  mode, pattern source and destination, skip, mode, and length registers.
- `FETCH_BANKED_WORD`, `FETCH_BANK_ZERO_BYTE`, `COMPARE_SCREEN_AND_BANK`, and
  `READ_SCREEN_WINDOW_BYTE` at `$0846-$08BA` contain the complete native bank
  window and screen-read operations.
- `WRITE_INDEXED_IO_REGISTER` at `$2AE1` emits A through a BC-selected port.
  TERSE sound words use it for the two Astrocade sound devices at `$10-$18`
  and `$50-$58`.
- Primary controls are read at ports `$10` and `$11`; DIP/operator inputs are
  read at `$13`. Native readers occur in startup, bookkeeping validation,
  gameplay support, and the `pps5` self-tests.
- The `pps5` native self-test layer exercises pattern movement, expand color,
  screen control `$C0-$C5`, page select `$BF`, intercept read `$C3`, video
  registers, RAM, input ports, and device latches. `pps6` supplies the threaded
  operator menus and two native input leaves.

## Source convention

Verified native instructions are emitted mnemonically with CPU addresses on
every line. Native entry points use stable labels; internal control-flow targets
use address labels. TERSE colon definitions, execution tokens, inline literals,
branches, strings, and `CASES` tables use structured assembler directives.
Graphics and unclassified tables retain addressed `DB` definitions.


## Sound Hardware

`src/pps2.asm` now disassembles the previously raw instruction bytes at
`$2AF2-$2B00` as `SOUND_WRITE_REGISTER_08`, completing the native
register-offset 1–8 dispatch family. It also disassembles `$2B8C-$2BA7`
as `SOUND_REFRESH_CHANNEL_STATE`, which invokes the common state setup,
tests the cached channel word and records the update condition before
returning to TERSE.

The indexed I/O helper `WRITE_INDEXED_IO_REGISTER` at `$2AE1` loads
channel state through `$FD81`; the passed register offset determines the
effective output port. `$3D67` and `$3DE7` are threaded audio state update
words in fixed ROM, consumed by the configuration-0 program at `$82E0`.

The [TERSE vocabulary](dictionary/terse_vocabulary.md#sound-control-words) lists the sound-related words.


### Sound state native helper closure

The previously raw `$2BCE-$2BFF` Z80 region is now structured code.
At `$2BCE`, `SOUND_UPDATE_CHANNEL_BOUNDS` compares the new state
value against the cached byte at `IY+6`, and updates fields at
`IY+$13`, `IY+6`, `IY+2` and `IY+3` where applicable. At
`$2BEF`, `SOUND_RECORD_CHANNEL_STATE` consumes operands, invokes
this helper, reloads the TERSE instruction pointer from IX, then jumps
through IY.

Three following TERSE definitions, formerly raw bytes at
`$2C00-$2C22`, initialize the two sound channel state blocks at
`$FD6D` and `$FD3D`, and provide a common paired entry.


## Bookkeeping and Service Routines

| Address | Word | Verified code behavior |
| --- | --- | --- |
| `$0673` | `RESET_BOOKKEEPING_CONTROL_BYTES` | Protected writes to E1FF, E1EB, E1FD |
| `$0791` | `ACCUMULATE_NV_SCORE_BUCKET` | Classifies an input value against a threshold and increments the corresponding persistent counter |
| `$07BF` | `UPDATE_PERSISTENT_MAX_SCORE` | Compares score with persistent maximum at E196 and stores if greater |
| `$07CF` | `ACCUMULATE_SCORE_IN_BUCKETS` | Maximum and score histogram update using E198 and $1388 width |
| `$07E7` | `ACCOUNT_ONE_OR_TWO_PLAYER_SCORES` | Processes E1E2 and conditionally E1DE in two-player mode |
| `$07FE` | `ACCOUNT_TIME_IN_90_UNIT_BUCKETS` | Updates E1C0 histogram with $005A stride |
| `$0813` | `ACCOUNT_TIME_IN_180_UNIT_BUCKETS` | Updates E1AC histogram with $00B4 stride |
| `$0828` | `CONVERT_PACKED_INDEX_TO_OFFSET` | Converts input bitfields to a 16-bit table offset in DE |

### PPS5 Screen and Service Hardware

| Address | Word | Verified code behavior |
| --- | --- | --- |
| `$40FD` | `PROGRAM_PATTERN_MOVER_TRANSFER` | Programs expand color, screen write control and pattern-mover ports |
| `$422A` | `ROTATE_NIBBLES_IN_WORD_LOW_BYTE` | Nibble rotation in a TERSE stack word |
| `$4234` | `DRAW_PATTERN_WORD_SET_MODE` | Invokes pattern mover from a TERSE drawing entry |
| `$4296` | `COMPUTE_TEXT_RASTER_ADDRESS` | Produces raster destination address from coordinates |
| `$42B1` | `COPY_EXPANDED_TEXT_RASTER` | Raster-copy loop doubling source bytes, advancing rows by $50 |
| `$432E` | `READ_SERVICE_INPUT_BITS` | Reads service inputs and constructs a composite button bitmask |
| `$436B` | `SET_SCREEN_WRITE_MASK_WORD` | Native TERSE write to screen mask port C5 |
| `$4371` | `SET_SCREEN_INTERCEPT_WORD` | Native TERSE write to intercept control C3 |
| `$4377` | `SET_SCREEN_PAGE_WORD` | Native TERSE write to screen-page selector BF |
| `$4658` | `READ_INVERTED_GAME_OPTION_BIT` | Inverts low bit of E1D4 and pushes result |
| `$4665` | `WRITE_THREE_SCREEN_CONTROL_REGS` | Writes C2, C1, C0 from transformed stack values |

### PPS8 Diagnostics

`CHECKSUM_ADDRESS_SPACE` at $BE45 sums the selected address space; loop $BE4F. The wrapper at $BE61 calls the persistent bookkeeping reset at $0673 and resumes TERSE.

## Task and Object Continuations

- PPS1:$15F7, `XT_YIELD_ACTION_TASK`: saves BC in the current object at
  +2/+3, sets flag bit 3 at +4 and rejoins the scheduler.
- PPS1:$1608, `XT_REFRESH_TASK_DELAY` (task --): exchanges IY with the task
  pointer, tests flag bit 3, conditionally refreshes delay +$0A from $FEA0
  minus one, clears the flag, restores BC/IY and resumes dispatch.
- PPS2:$2630, `XT_DRAW_OBJECT_AND_SAVE_AXES` ( -- ): threaded composition of
  masked draw, current-task axis A/B fetches and current-object pair store.

## Native Animation Selector

`ANIMATION_SELECT_FRAME` (PPS1:$1708–$17CF) reads the active object through IY, selects the descriptor payload at offsets +$38/+$39, processes optional indirect and angle/mode tables, and selects the timed frame. The three-byte duration path begins at $179D. The selected image pointer is written to +$1D/+$1E at $17C7; +$3A and +$3B hold the duration remainder and frame index. The routine restores the alternate registers and returns. See [Graphics, Text and Animation](graphics_animation.md#timed-frame-lists) for the verified list format.
