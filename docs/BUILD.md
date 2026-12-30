# Build and Verification

The original zmac 1.3 assembler builds each physical ROM separately from
`src/`. The original reference archive is `roms/original/profpac.zip`.
Linux requires Bash or a POSIX shell, Node.js, zmac and the standard
`cmp`, `sha1sum` and `unzip` utilities. Windows uses Git for Windows
(Git Bash), Node.js and the bundled Windows zmac executable.

## Build

```sh
./build.sh
```

On Windows, run `build.bat`. The scripts use the bundled assembler by
default; set `ZMAC` to an alternative native zmac 1.3 executable if needed.
Use `./build.sh --verbose` to see the assembler output and
`./build.sh --clean` to clear generated source-directory output.

The build assembles nine 8 KiB program ROMs and fourteen 16 KiB question
ROMs, compares each against its original SHA-1 and corresponding archive
member, then packages the assembled ROMs with ten original PLD fuse maps.
The Node.js TorrentZip packager uses the bundled Pako 1.0.11 deflate
implementation for the original compressed representation. It verifies the
complete archive byte for byte before publishing it.

| Artifact | Location |
| --- | --- |
| Assembled ROMs and MAME archive | `roms/` |
| Assembler listings and logs | `build/` |
| Final archive | `roms/profpac.zip` |
| Original archive SHA-1 | `fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c` |

Start the generated ROM set in MAME:

```sh
mame profpac -window -rompath roms
```

## Verification

Run the separate verification command after assembly:

```sh
./verify.sh
./verify.sh --deep
```

The regular verification uses Node.js to check device signatures, RAM and
I/O references, scheduler and stack contracts, the TERSE dictionary, and
complete listing-derived ROM coverage. The inventory is generated in
`build/rom-ranges.tsv` and `build/rom-range-summary.json`.

The optional deep mode uses Python 3 for independent examination of
question families, graphics, the question-round controller, game progression
and the PLD equations. These tools support continued reverse engineering.
Both modes write their individual logs under `build/`; add `--verbose`
to display the results. The normal build requires Node.js and zmac.

The [ROM range inventory](reference/rom-range-inventory.md) and
[symbolic-reference ledger](reference/release-reference-review.md)
retain the source coverage and further research locations. See the
[architecture](ARCHITECTURE.md) for the original execution contracts.
