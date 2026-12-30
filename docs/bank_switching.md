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

The nine 8 KiB program ROMs occupy fixed and switchable windows. PPS1/PPS2
remain at $0000–$3FFF; PPS9 remains at $C000–$DFFF.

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
| `COMPARE_SCREEN_AND_BANK` | `$085F` | Compare screen and bank paths, restore configuration 1 |
| `READ_SCREEN_WINDOW_BYTE` | `$08A8` | Read screen window, restore configuration 1 |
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
execution and data references. An 8 KiB cartridge window can use the same resident dispatcher and bank-local
entry pattern with its own selector and return mechanism.

## Logical Records and Device Boundaries

Configuration 1 exposes PPS7 and PPS8 contiguously. The image at
$9D7F extends through PPS8:$A59A, demonstrating that native image records
can cross physical device boundaries when both devices are mapped together.
See [Graphics and Sound](ARCHITECTURE.md#graphics-and-sound)
and [DNA design reference](dna-design-reference.md#pp-d03--logical-records-across-physical-banks).

- [Hardware and memory map](ARCHITECTURE.md#hardware)
- [Question controller](ARCHITECTURE.md#software)
- [Programmable logic equations](reference/pls153a_equations.md)
