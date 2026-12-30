# Professor Pac-Man

Professor Pac-Man is a 1983 animated quiz game developed by Dave Nutting
Associates and published by Bally Midway. This repository contains the
byte-exact Z80 and direct-threaded TERSE disassembly of its nine program
ROMs and fourteen banked question ROMs.

![Professor Pac-Man cabinet](images/professor-pac-man-31925.jpg)

Read the [Architecture](docs/ARCHITECTURE.md) for hardware, software, TERSE,
bank switching, graphics, sound and diagnostics. The
[DNA Design Reference](docs/dna-design-reference.md) captures reusable
engineering techniques from the original game.

## Build

```sh
./build.sh
mame profpac -window -rompath roms
```

On Windows, use `build.bat`. The build uses native zmac 1.3 and operating-system utilities,
assembling all 23 ROMs and verifying all 33 members of `roms/profpac.zip`.
See [Build and Verification](docs/BUILD.md) for prerequisites and optional
deep analysis.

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
