# Build and Verification

The original baseline is `roms/original/profpac.zip` (33 members, SHA-1
`fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c`). The build uses the original
zmac 1.3 assembler and the existing assembly sources, for the original target ROM source.

Linux: `./build.sh`. Windows: `build.bat` (Git Bash, bundled Windows zmac).
Node.js and Python 3 are required for the existing structural checks and
deterministic ZIP packaging. `--verbose` shows all ROM hashes and analysis
details, and `--clean` clears old source-directory output plus Python cache.

On a host that cannot execute the bundled 32-bit Linux zmac binary, build the
same assembler from its included source archive, using a scratch directory
outside the source tree:

```sh
mkdir -p build/native-tools
unzip -q tools/zmac-linux.zip -d build/native-tools
(
  cd build/native-tools/zmac-1.3
  gcc -fcommon -o zmac-native zmac.c mio.c getoptn.c
)
ZMAC=build/native-tools/zmac-1.3/zmac-native ./build.sh
```

The build compares all 23 assembled devices to the originals, reconstructs the
full TorrentZip container from those outputs and unchanged PLD members, and
checks the resulting SHA-1 and bytes. The verification tools independently
inspect the existing ROMs and symbolic source. They do not generate or alter
gameplay or target execution tokens.

The build executes the original ROM signatures, scheduler and hardware audit, and task stack audit before assembly. The [shared-state trace](reference/shared-state-trace.md) describes the corresponding static evidence. Cross-project WB and ICEBOX synchronization and runtime tests are recorded in [Technical Debt](TECHNICAL-DEBT.md).

## Release Qualification — v20261229-0001

The release-preparation build ran on Linux x86-64 with zmac 1.3 compiled
from the bundled original source and selected through `ZMAC`.

| Check | Result |
| --- | --- |
| Program ROMs | 9/9 identical |
| Question ROMs | 14/14 identical |
| Complete 33-member TorrentZip | Identical; SHA-1 `fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c` |
| Original ROM signatures, hardware and stack contracts | Pass |
| Question families, graphics, round, game progression, TERSE state, PLD | Pass |
| TERSE dictionary | 23 ROM hashes; 1,221 dictionary records |
| Physical ROM range inventory | 23 devices; 303,104 bytes; 5,844 contiguous typed or review ranges |

All physical ranges and the 28 replicated question images pass the listing audit. MAME, Windows and physical-board execution are separate qualification steps. All assembled ROM images and the original archive match byte-for-byte.
