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

## Architecture

![Z80 memory map](images/professor-pacman-memory-map.svg)

The fixed ROM holds the native Z80 kernel, direct-threaded TERSE interpreter,
scheduler and bank-control services. The two banked 16 KB read windows
select application code, data and executable question modules. Question
initializers return counted action lists to the fixed executive.

- [ROM Bank Switching](docs/bank_switching.md) — hardware and module entry contract
- [TERSE Runtime](docs/terse.md) and [Dictionary](docs/dictionary/README.md)
- [Question Architecture](docs/question_roms.md) and [Game Progression](docs/game_progression.md)
- [Graphics, Text and Animation](docs/graphics_animation.md)
- [DNA Design Reference](docs/dna-design-reference.md) — reusable techniques

The [documentation index](docs/README.md) connects the complete maintained
technical guides, source inventory and original reference material.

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
| `docs/` | Hardware, software architecture, game flow, dictionary and references |
| `images/` | Cabinet photographs, memory maps and diagrams |
| `build/`, `roms/` | Untracked generated listings, ROMs and MAME archive |

Every physical ROM has an independent assembly unit. Banked images can share
CPU addresses, so a bare address does not identify a physical definition.
Native instructions and decoded execution-token cells remain symbolic;
graphics, parameters and unclassified data retain their original bytes.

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
