# Professor Pac-Man ROM disassembly

![](images/professor-pac-man-31925.jpg)

Professor Pac-Man is a 1983 animated quiz game developed by Dave Nutting
Associates and published by Bally Midway. Its dedicated Astrocade-family board
set combines a Z80, 16-color screen RAM, stereo Astrocade sound, banked program
ROM, battery-backed state, and a 640 KB EPROM board used for executable question
modules.

This project provides byte-exact source for every processor-visible program and
question ROM in the MAME `profpac` set. It preserves the physical ROM layout
while expressing the native Z80 kernel, TERSE runtime, threaded application,
question controller, and question-family action graphs as readable source.

## System architecture

| Component | Implementation |
| --- | --- |
| Processor | Z80 |
| Application language | Native Z80 and direct-threaded TERSE |
| Display | 16-color screen RAM with Astrocade drawing hardware and Pattern Mover |
| Sound | Two Astrocade custom I/O chips arranged as stereo channels |
| Program storage | Nine 8 KB `pps` ROMs in fixed and banked windows |
| Question storage | Fourteen populated 16 KB `ppq` EPROMs on a forty-bank board |
| Persistent state | Battery-backed RAM for settings, audits, statistics, and high scores |
| Bank control | Port `$F3` selects the program configuration and question EPROM |
| Programmable logic | Ten PLS153A fuse maps implementing board-level combinatorial glue |

The fixed ROMs contain the runtime, interrupt handlers, hardware services, game
executive, and bank-control code. Banked program ROMs provide additional TERSE
words, presentation code, graphics, and tables. Each question EPROM is an
executable presentation module containing TERSE initializers and actions
alongside its text, graphics, animation data, and parameters.

```mermaid
flowchart TD
    Reset["Reset and hardware initialization"] --> Mode{"Test switch"}
    Mode -->|"active"| Test["Self-test and operator application"]
    Mode -->|"released"| Main["Normal-play application"]
    Main --> Attract["Attract, credits, and start control"]
    Attract --> Round["Question-round controller"]
    Round --> Bank["Select PPQ module through port $F3"]
    Bank --> Present["Run four-stage presentation graph"]
    Present --> Round
    Round --> Result["Score, bonus, turns, and game over"]
```

Cold start establishes the Z80 and TERSE stacks, initializes the hardware, and
selects program configuration 1. An active test switch enters the self-test
thread at `$6DD2`. Normal operation enters the fixed wrapper at `$DEBE`,
which selects configuration 1 and calls `MAIN_APPLICATION` at `$BE66`.

The normal application is a cooperative task graph. It coordinates attract
presentation, coin and credit handling, one- or two-player start selection,
question rounds, scoring, bonus questions, game over, high-score qualification,
and initials entry. The decoded configuration-1 graph is documented in
[software architecture](docs/ARCHITECTURE.md#software), including the complete question executive.

## Memory and ROM organization

![Professor Pac-Man Z80 CPU memory map](images/professor-pacman-memory-map.png)

`pps1`, `pps2`, and `pps9` remain fixed in the CPU address space. Port `$F3`
selects the two banked read windows. Configuration 0 maps `pps3` and `pps4` as
question-round support; configuration 1 maps `pps5` and `pps6` into the lower
window and `pps7` and `pps8` into the upper window for the main application.
Writes to `$4000-$7FFF` always reach 16-color screen RAM, even when reads from
that range return program or question ROM.

The 640 KB EPROM board provides forty 16 KB question-bank positions. The
production set populates banks 0 through 13 with `ppq1`-`ppq14`; banks 14
through 39 are empty. A question selector maps one complete PPQ module into
`$4000-$7FFF` while retaining the supporting program configuration in
`$8000-$BFFF`.

![Professor Pac-Man question EPROM map](images/professor-pacman-question-rom-map.png)

### Stage 5: game-state RAM inside work RAM

![Shared TERSE work RAM state and caller diagram](images/professor-pacman-game-state-map.svg)

This **focused work-RAM submap** complements the hardware-wide CPU and question-bank diagrams above. The configuration-1 PPS8 shared threads reference a byte at `$F6EB` and four consecutive 16-bit words at `$F716–$F71D`. Correct-answer feedback (`$BBB8`) calls the real colon word at `$BA31`; `MAIN_APPLICATION` (`$BE66`) calls the other real colon word at `$BBE8`. Seven apparent RST markers embedded within their streams are actually `XT_equal` (`$01CF`) execution tokens, not additional words. The [runtime-aware physical trace](docs/reference/shared-state-trace.md) documents the original addressed bytes, RAM operations, and caller relationships. Two genuine state colon graphs expose 232 unique token addresses and 33 physical RAM-reference literals; 232 instruction cells in the shared source have been promoted to readable TERSE tokens without changing their byte values.

The complete memory, I/O, banking, video, and control specification is in
[hardware architecture](docs/ARCHITECTURE.md#hardware) and [bank switching](docs/ARCHITECTURE.md#bank-switching).

Ten PLS153A devices provide combinatorial decode, timing, selection, and
control logic across four boards. Their complete 1,842-fuse maps, pin roles,
output enables, polarities, and Boolean equations are documented in
[PLS153A equations](docs/reference/pls153a_equations.md).

## Executable question system

Each `ppq` bank begins
with an eight-tier directory of initializer buckets. The fixed controller
selects a tier and populated bank, executes one initializer, filters the
returned action-list identity against recent history, and launches the accepted
presentation.

The fourteen banks contain 201 rooted directory references resolving to 130
bank-local initializers and 45 presentation families. Every family implements
the same four-stage contract:

1. Configure the scene.
2. Place the correct answer in a randomized slot.
3. Place one distractor in a different slot.
4. Fill the remaining slot and synchronize child actions.

The promoted family closure contains 401 bank-local TERSE definitions and
10,532 cells. The sources name every family, lifecycle action, internal thread,
initializer variant range, and tier bucket by function; the independent source audits check the symbolic PPQ execution labels. Family code selects prompts and
variants, constructs objects, starts animation tasks, yields cooperatively, and
signals completion. The fixed question-round controller owns answer timing,
correctness, score awards, player state, bonus scheduling, and the return to the
main application.

- [Software architecture](docs/ARCHITECTURE.md#software): bank directories, tier calculation, initializers, action lists, repeat filtering and round control.
- [Question family inventory](docs/reference/question-families.tsv): all 45 families, tier coverage, variants and prompts.
- [Graphics and sound](docs/ARCHITECTURE.md#graphics-and-sound): image records, rendering and animation.

The initializers, action lists, and presentation tasks are compiled
direct-threaded TERSE routines. The following section defines the runtime that
executes them.

## TERSE execution model

Professor Pac-Man uses the DNA TERSE architecture: a compact native Z80
vocabulary executes direct-threaded application code. A colon definition begins
with `RST $08`. The handler saves the caller's threaded instruction pointer on
the `IX` return stack, loads the nested body into `BC`, and dispatches through
`TERSE_NEXT` at `$00F6`.

| Register | TERSE role |
| --- | --- |
| `BC` | Threaded instruction pointer |
| `IY` | Cached address of `TERSE_NEXT` |
| `IX` | Downward-growing threaded return stack, initialized to `$EF50` |
| `SP` | Parameter stack and balanced native-call stack, initialized to `$F000` |
| `HL`, `DE` | Primitive operands and parameter-stack values |

```z80
TERSE_NEXT:
        ld      a,(bc)
        inc     bc
        ld      l,a
        ld      a,(bc)
        inc     bc
        ld      h,a
        jp      (hl)
```

The resident native vocabulary at `$00FD-$05B7` supplies stack operations,
literals, arithmetic, comparisons, memory and port access, branches, loops,
frames, and protected-memory updates. Its implementations and register ABI
establish direct lineage with the TERSE engines in Sea Wolf II and Gorf.

The recovered program dictionary contains 437 colon definitions.
The fixed and banked sources emit execution tokens symbolically, including
inline operands, branch targets, counted strings, and `CASES` tables.

- [TERSE architecture](docs/ARCHITECTURE.md#terse) defines the runtime and execution model.
- [TERSE dictionary and glossary](docs/dictionary/README.md) catalog resident words, stack effects, definitions, roots and bank contexts.
- [Hardware architecture](docs/ARCHITECTURE.md#hardware) documents the Z80 kernel, I/O and banking.

## Self-test and operator application

The test-switch path is a separate TERSE application. It implements circuitry,
RAM, ROM, continuous-operation, video, audio, switch, device, statistics, and
operator-settings menus. Its ROM tests cover the populated program and question
devices and distinguish empty question sockets. See
[diagnostics](docs/ARCHITECTURE.md#diagnostics) for the decoded hierarchy and execution tokens.

## Source organization

| Path | Contents |
| --- | --- |
| `src/pps1.asm`-`src/pps9.asm` | Nine independent 8 KB program-ROM assembly units |
| `src/ppq1.asm`-`src/ppq14.asm` | Fourteen independent 16 KB question-ROM assembly units |
| `src/profpac_common.include` | Shared hardware, RAM, TERSE, and application symbols |
| `src/profpac_question_common.include` | Shared question-bank mapping and format symbols |
| `tools/analyze_question_banks.py` | PPQ directory and tier validation |
| `tools/analyze_question_families.py` | Family identity, action-graph, and source validation |
| `tools/analyze_ppq_graphics.py` | Native 2-bpp PPQ image discovery and inline-pixel validation |
| `tools/analyze_question_round.py` | Fixed question-round closure validation |
| `tools/analyze_game_progression.py` | Configuration-1 application closure validation |
| `tools/decode_pls153a.py` | PLS153A fuse-map validation and Boolean-equation recovery |
| `docs/*.md` | Hardware, TERSE, question-system, game-flow, and self-test references |
| `build.sh`, `build.bat` | Native assembly, packaging, byte comparison and SHA-1 verification |

Each physical ROM has an independent assembly unit because fixed and banked
devices occupy overlapping CPU address ranges. Native code is emitted as Z80
mnemonics. TERSE code is emitted as structured execution-token cells. Text,
graphics, descriptors, and other tables are emitted at their physical
addresses, preserving the original ROM bytes.

The ten `pls153a_*` archive members are PLS153A fuse maps for the CPU, EPROM,
game, and screen-RAM boards. They are packaged unchanged as board logic data.

## Build

Requirements:

- Bundled zmac 1.3 at `tools/zmac` (Linux) or `tools/zmac.exe` (Windows)
- Standard Linux shell utilities or native Windows batch and built-in PowerShell
- The canonical MAME `profpac.zip` at `roms/original/profpac.zip`

Linux:

```sh
./build.sh
```

Windows:

```bat
build.bat
```

The build performs four steps:

1. Prepare the build and ROM output directories and verify the original archive
   SHA-1: `fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c`.
2. Assemble `pps1`–`pps9` and `ppq1`–`ppq14` independently with zmac.
   ROM images go to `roms/` and listings to `build/`.
3. Compare each assembled ROM's SHA-1 and bytes with its original member.
4. Create `roms/profpac.zip` with the ten original PLS153A dumps and verify
   all 33 member names and payloads against the original archive.

Run in MAME:

```sh
mame profpac -window -rompath roms
```

The independent structural analyzers protect the readable disassembly as well
as the ROM bytes, including the 193 reachable PPQ image records, PLS153A
equations, question families, question-round and main-progression TERSE
structures. Run them separately with `./tools/verify-re.sh --deep`.
See [build and verification](docs/BUILD.md) for details.

## Provenance and credits

The binary baseline is the MAME `profpac` set defined in
`src/mame/bally/astrocde.cpp`. Board names, switch assignments, memory
behavior, and diagnostic functions follow the Bally Midway Professor Pac-Man
operations manual and schematics.

Production credits identify Dave Nutting Associates as developer, Rick Frankel
as programmer, Mark Steven Pierce and Sue Forner for graphics, and Marc Canter
for sound and music. Johnny Lott and *RePlay* publisher Ed Adlum originated the
earlier Pac-Man-plus-quiz proposal; the released game is DNA's animated
multiple-choice implementation.


### Hash comparisons and multi-entry TERSE validation

Stage 3 of the RE identifies multi-entry TERSE control flow in PPS8/PPS9 and
fully decodes six more attract/prompt actions. Use the Node.js-only inspection
tool for an independent original-ROM audit:

```sh
node tools/analyze_shared_threads.js --check-sources
node tools/analyze_shared_threads.js --markdown
```

See [shared-state trace](docs/reference/shared-state-trace.md) and the
[TERSE dictionary](docs/dictionary/README.md). This inspection complements the mandatory native build and hash checks.


### Stage 5 original-ROM state audit

```sh
node tools/analyze_shared_threads.js --state-audit --check-sources
node tools/analyze_shared_threads.js --state-detail --check-sources
node tools/analyze_shared_threads.js --state-check --check-sources
```

The physical audit emits one row per unique instruction address even when multiple entries share it. The detail output lists each reachable source-addressed LIT operation and immediate memory primitive; the strict check also verifies the two fixed caller tokens and two genuine colon roots. This independent original-ROM inspection complements the native 23-ROM and ZIP-member byte comparisons.

For the complete 232-cell, bank-aware shared execution-token map, see [shared-state trace](docs/reference/shared-state-trace.md). Regenerate it using `node tools/analyze_shared_threads.js --token-map --check-sources` against the original ROM.

The seven `$01CF` (`XT_equal`) threaded tokens and two colon roots at `$BA31` and `$BBE8` are documented in the [shared-state trace](docs/reference/shared-state-trace.md).


### Stage 5 graphics and verified ROM acceptance

The two state roots are named `CORRECT_FEEDBACK_AXIS_ANIMATION` ($BA31) and `MAIN_APPLICATION_AXIS_ANIMATION` ($BBE8). Their target/step RAM fields and native object-axis accessors are documented in [shared-state trace](docs/reference/shared-state-trace.md). The direct hardware output is to display-page port $BF, with masked-screen drawing through PPS2:$2D2B and glyph refresh at PPS2:$2083. Use `node tools/verify_stage5_rom.js` for the independent original ZIP/23-ROM/617+16-byte acceptance; the native build verifies all 23 ROMs and 33 ZIP member payloads.

The Stage 5 animation bodies now have proven post-scheduler `( -- )` stack effects across all 232 physical ROM token cells; `XT_ENTER_ACTION_TASK` has a separately recorded conditional resume-or-scheduler contract. See the [shared-state trace](docs/reference/shared-state-trace.md). The full native zmac rebuild remains a required merge gate.
