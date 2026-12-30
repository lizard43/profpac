# ROM Bank-Switching Architecture

Professor Pac-Man uses the DNA 16-color arcade platform's Super Game Memory
board (91467) and 640K EPROM board (91846). The resident Z80 and TERSE
interpreter remain in fixed ROM while the game changes the physical memory
visible in two 16 KB windows.

![Bank switching architecture](../images/professor-pacman-bank-switching.svg)

## Bank Selection

Port `$F3` selects the Super Game configuration with bits 5–6. Bit 7, when set,
overrides only the lower `$4000-$7FFF` read window using a question EPROM.
The upper `$8000-$BFFF` window remains governed by bits 5–6. Writes to the
lower window always reach video RAM.

The EPROM selector is `$80 + bank` for the production configuration.
The hardware supports forty 16 KB slots (640 KB); fourteen are populated.
Possible selector values and their exact physical ROMs are tabulated in
[Hardware](hardware.md#bank-control).

## Fixed Code and Banked Modules

The fixed ROM always exposes the TERSE interpreter and the bank manager.
During startup the normal configuration is selected with `$20`. The fixed
question controller enters configuration 0, selects a populated PPQ bank,
then runs its initializer and presentation graph while that bank is active.
It restores configuration 1 at the end of the round.

| Fixed entry | CPU address | Role |
| --- | --- | --- |
| `CHECKSUM_SELECTED_ROM` | `$00A5` | Select and checksum ROM for diagnostics |
| `FETCH_BANKED_WORD` | `$0846` | Select requested bank, read a word, restore configuration 1 |
| `FETCH_BANK_ZERO_BYTE` | `$0855` | Read byte in configuration 0, restore configuration 1 |
| `SELECT_RANDOM_POPULATED_QUESTION_BANK` | `$CEC8` | Select populated PPQ bank; leave active |
| `SELECT_SUPER_GAME_CONFIGURATION_0` | `$D0C9` | Enter question program context |
| `SELECT_SUPER_GAME_CONFIGURATION_1` | `$D0D4` | Restore main application context |
| `QUESTION_ROUND_CONTROLLER` | `$D0F9` | Select and execute question, score, restore configuration |
| `NORMAL_PLAY_THREAD` | `$DEBE` | Enter normal application in configuration 1 |

A bank-local execution token is a CPU address whose physical source depends
on the active bank. The shared interpreter and fixed service words require
no bank-qualified token format because their addresses are invariant.

## Module Entry Contract

At CPU `$4000`, the first word points to an eight-entry directory of tier
buckets. Each bucket contains a count and initializer addresses. The
initializer returns the address of a counted action list; the fixed executive
launches the ordered presentation tasks using the existing scheduler and
TERSE interpreter. The selected bank remains mapped until the presentation
and question round finish.

This is a useful historical model for larger Astrocade applications:
keep the runtime, bank selection and return path resident; give each bank
a defined entry interface; and retain the bank context for bank-local
execution and data references. A modern 8 KB cartridge window would require
its own hardware-specific selector and return mechanism. The original
arcade port `$F3` and 16 KB memory layout do not imply that a modern console
cartridge implements the same electrical interface.

## Logical Records and Device Boundaries

Configuration 1 exposes PPS7 and PPS8 contiguously. The image at
$9D7F extends through PPS8:$A59A, demonstrating that native image records
can cross physical device boundaries when both devices are mapped together.
See [Graphics, Text and Animation](graphics_animation.md#bank-scoped-image-records)
and [DNA design reference](dna-design-reference.md#pp-d03--logical-records-across-physical-banks).

## Further Detail

- [Complete memory map and selector/caller table](hardware.md)
- [Native bank helpers](native_code.md#bank-switching)
- [Question directory and exports](question_roms.md)
- [Fixed question executive](question_round.md)
- [Physical programmable logic](pls153a_equations.md)
