# Build and Verification

The original zmac 1.3 assembles each physical ROM independently from
`src/`. The original reference archive is `roms/original/profpac.zip`.

## Build

Linux uses bundled `tools/zmac` and standard shell utilities `sha1sum`,
`cmp`, `zip` and `unzip`:

```sh
./build.sh
```

Windows uses `build.bat`, the bundled `tools\zmac.exe`, native Windows
binary comparison and built-in PowerShell for SHA-1 and ZIP operations.

On Linux, set `ZMAC` to an alternative native executable built from the
included, unmodified zmac 1.3 source if needed.

The build assembles nine 8 KiB program ROMs and fourteen 16 KiB question
ROMs, compares every device against its original SHA-1 and archive member,
then packages the assembled ROMs with the ten original PLD fuse maps.
All 33 archive member names and payloads are verified. The original
TorrentZip archive remains unchanged; the generated MAME ZIP uses the
operating system's ZIP format and compression.

| Artifact | Location |
| --- | --- |
| Assembled ROMs and MAME archive | `roms/` |
| Assembler listings | `build/` |
| MAME archive | `roms/profpac.zip` |
| Original archive SHA-1 | `fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c` |

Start the generated ROM set in MAME:

```sh
mame profpac -window -rompath roms
```

## Optional RE Research

The normal build and ROM verification use native zmac and operating-system
utilities. Independent research tools can be run separately when needed:

```sh
./tools/verify-re.sh
./tools/verify-re.sh --deep
```

The regular research checks use Node.js to examine ROM signatures,
RAM and I/O, scheduler and stack contracts, the TERSE dictionary, and
listing-derived ROM coverage. Deep mode uses Python 3 for independent
analysis of question families, graphics, game progression, the question
controller and PLD equations. These tools are outside the normal build.
Results and logs go under `build/`; add `--verbose` to display details.

The [ROM range inventory](reference/rom-range-inventory.md) and
[symbolic-reference ledger](reference/release-reference-review.md) preserve
source coverage and further research locations. See the
[architecture](ARCHITECTURE.md) for the original execution contracts.
