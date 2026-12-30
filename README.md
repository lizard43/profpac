# Professor Pac-Man

Professor Pac-Man is a 1983 animated quiz game developed by Dave Nutting
Associates (DNA) and published by Bally Midway. It uses the Z80, the
Astrocade-derived 16-color arcade platform and DNA's direct-threaded TERSE
language. This project provides a documented, byte-exact disassembly of the
program and question ROMs.

![Professor Pac-Man cabinet](images/professor-pac-man-31925.jpg)

| | |
| --- | --- |
| Processor | Z80 |
| Language | Native Z80 and direct-threaded TERSE |
| Program ROM | Nine 8 KB devices (72 KB) |
| Question ROM | Fourteen 16 KB devices (224 KB); 640 KB board capacity |
| Display | 16-color screen RAM, Astrocade drawing hardware and Pattern Mover |
| Sound | Two Astrocade custom I/O chips (stereo) |
| Assembler | Bruce Norskog's zmac 1.3 |
| MAME package | `roms/profpac.zip` |
| Original archive SHA-1 | `fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c` |

## Project Layout

| Path | Contents |
| --- | --- |
| `src/pps1.asm`–`src/pps9.asm` | Nine physical program ROMs |
| `src/ppq1.asm`–`src/ppq14.asm` | Fourteen physical question ROMs |
| `src/profpac_common.include` | Shared hardware, RAM and TERSE symbols |
| `src/profpac_question_common.include` | Banked question symbols |
| `roms/original/profpac.zip` | Original ROM and PLD archive |
| `build.sh`, `build.bat` | Native assembly, ROM comparison and packaging |
| `tools/` | Original zmac binaries and source archive; independent analysis |
| `docs/` | Hardware, execution architecture, game flow and research |
| `images/` | Cabinet photographs, memory maps and diagrams |
| `build/`, `roms/` | Untracked generated listings, ROMs and MAME archive |

Every physical ROM has an independent assembly unit. Banked images can share
CPU addresses, so a bare address does not identify a physical definition.
Native instructions and decoded execution-token cells remain symbolic;
graphics, parameters and unclassified data retain their original bytes.

## Memory and ROM Organization

![Z80 memory map](images/professor-pacman-memory-map.svg)

The fixed ROMs hold the kernel, scheduler, executive, interrupt handlers,
native hardware services and bank-control routines. The lower and upper
16 KB banked read windows are controlled through I/O port `$F3`. Writes to
`$4000-$7FFF` always reach screen RAM, even when reads return ROM.

![Bank switching architecture](images/professor-pacman-bank-switching.svg)

| Selector | Reads at `$4000-$7FFF` | Reads at `$8000-$BFFF` |
| --- | --- | --- |
| `$00` | Screen RAM | PPS3–4 |
| `$20` | PPS5–6 | PPS7–8 |
| `$40/$60` | Empty Super Game configurations | Empty |
| `$80-$9F` | PPQ banks 0–31 | PPS3–4 |
| `$A0-$A7` | EPROM banks 32–39 | PPS7–8 |

The released question set occupies banks 0–13 (`$80-$8D`); the remaining
26 positions are unpopulated. Fixed-ROM routines select banks, execute
bank-local definitions and restore the normal-play configuration. The
question modules contain executable TERSE, with data, graphics and parameters.

See [Bank Switching](docs/bank_switching.md), [Hardware](docs/hardware.md)
and [PLS153A Logic Equations](docs/pls153a_equations.md).

## Code Architecture

### TERSE Execution

The Z80 executes native primitives and direct-threaded TERSE definitions.
A colon definition starts with `RST $08`, which saves the caller's
threaded instruction pointer on the IX return stack and enters the nested
body. The dispatcher at `$00F6` fetches a two-byte execution address
through BC and jumps to it.

| Register | Role |
| --- | --- |
| BC | Threaded instruction pointer |
| IX | Threaded return stack |
| IY | Cached dispatcher continuation |
| SP | Parameter and balanced native-call stack |
| HL, DE | Primitive operands and stack values |

See [TERSE](docs/terse.md), [Vocabulary](docs/terse_vocabulary.md),
[Threaded Code](docs/threaded_code.md) and [Native Code](docs/native_code.md).

### Game Executive

Cold startup initializes the hardware and the TERSE stacks, then selects
configuration 1. The active-low service switch enters the operator
application at `$6DD2`; normal operation enters the fixed wrapper at
`$DEBE`, which invokes `MAIN_APPLICATION` at `$BE66`.
The cooperative task graph manages attract mode, credits, players, question
rounds, scoring, bonus questions, high scores and initials.

See [Game Progression](docs/game_progression.md) and [Self Test](docs/self_test.md).

### Executable Question Modules

![Question EPROM map](images/professor-pacman-question-rom-map.svg)

A fixed question-round executive selects a 16 KB PPQ bank and one of its
eight tier buckets. The selected initializer returns a counted action list;
the executive filters repeated identities and launches the presentation
tasks with that bank still active. The fourteen banks contain 201 directory
references, 130 distinct rooted initializers, 45 presentation families,
401 bank-local definitions and 10,532 decoded cells in the family closure.

Each family follows a four-stage presentation contract: scene setup,
correct-answer placement, distractor placement and remaining-slot
completion. The fixed controller owns timing, correctness, scoring and
the return to normal play.

See [Question ROMs](docs/question_roms.md), [Question Round](docs/question_round.md),
[Question Families](docs/question_families.md), [Presentation](docs/question_presentation.md)
and [Graphics and Animation](docs/graphics_animation.md).

## Build

Linux:

```sh
./build.sh
```

Windows 10/11 (Git for Windows / Git Bash):

```bat
build.bat
```

The scripts use the bundled zmac 1.3, Node.js, Python 3 (existing archive
packaging and independent RE verification), and the standard shell tools
`cmp`, `sha1sum`, and `unzip`. An alternative native executable built from
the included, unmodified zmac 1.3 source can be selected through `ZMAC`.

The build:

1. Assembles all 23 program and question ROMs independently.
2. Verifies every ROM against its original SHA-1 and archive member bytes.
3. Packages all 33 original members, including ten unchanged PLD fuse maps,
   into a byte-identical TorrentZip archive.
4. Runs the question, graphics, game progression, TERSE state and PLD
   analysis checks.

Generated ROMs and `profpac.zip` go under `roms/`; listings and analysis
logs go under `build/`. The source directory contains the maintained assembly inputs.

`./build.sh --verbose` displays individual checks; `./build.sh --clean`
clears stale source-directory assembler output and Python cache before building.
See [Build Details](docs/build.md).

## Run in MAME

```sh
mame profpac -window -rompath roms
```

The original archive is the reference for verification. The generated
`roms/profpac.zip` is the test package.

## Documentation

The [TERSE dictionary](dictionary/README.md) provides the bank-aware runtime, root, platform, game and question components.

The [Documentation Index](docs/README.md) organizes the maintained architecture,
ROM inventory, original references and historical research checkpoints.

## Credits

- Dave Nutting Associates — game development.
- Bally Midway — publisher.
- Rick Frankel — programming.
- Mark Steven Pierce and Sue Forner — graphics.
- Marc Canter — sound and music.
- Johnny Lott and *RePlay* publisher Ed Adlum — earlier Pac-Man-plus-quiz proposal.

The original ROM baseline follows MAME's `profpac` set as defined in
`src/mame/bally/astrocde.cpp`. Board names and electrical interfaces follow
the Bally Midway operations manual and schematics.
