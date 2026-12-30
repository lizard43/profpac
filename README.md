# Professor Pac-Man


Professor Pac-Man is a 1983 animated quiz game developed by Dave Nutting
Associates and published by Bally Midway. Its Astrocade-family board set uses a Z80, 16-color screen RAM, stereo Astrocade sound, banked program
ROM, battery-backed state, and a 640 KB EPROM board used for executable question
modules.

![](images/professor-pac-man-31925.jpg)

- Dave Nutting Associates developer
- Rick Frankel programmer
- Mark Steven Pierce and Sue Forner graphics
- Marc Canter sound and music

This project is byte-exact source for each program and question ROM.

## Build

Linux:

```sh
./build.sh
```

Windows:

```bat
build.bat
```

Run in MAME:

```sh
mame profpac -window -rompath roms
```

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

Cold start sets the Z80 and TERSE stacks, initializes the hardware, and
selects program configuration 1. An active test switch enters the self-test
thread at `$6DD2`. Normal operation enters the fixed wrapper at `$DEBE`,
which selects configuration 1 and calls `MAIN_APPLICATION` at `$BE66`.

Details are documented in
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

The recovered dictionary contains 445 program and 638 question-bank colon definitions.
The fixed and banked sources emit execution tokens symbolically, including
inline operands, branch targets, counted strings, and `CASES` tables.

- [TERSE architecture](docs/ARCHITECTURE.md#terse) defines the runtime and execution model.
- [TERSE dictionary and glossary](docs/dictionary/README.md) catalog resident words, stack effects, definitions, roots and bank contexts.
- [Hardware architecture](docs/ARCHITECTURE.md#hardware) documents the Z80 kernel and I/O.
- [Bank switching](docs/bank_switching.md) describes the ROM windows, selectors and bank-local execution.
- [DNA design reference](docs/dna-design-reference.md) identifies reusable design techniques.

## Self-test and operator application

The test-switch path is a separate TERSE application. It implements circuitry,
RAM, ROM, continuous-operation, video, audio, switch, device, statistics, and
operator-settings menus. Its ROM tests cover the populated program and question
devices and distinguish empty question sockets. See
[diagnostics](docs/ARCHITECTURE.md#diagnostics) for the decoded hierarchy and execution tokens.

