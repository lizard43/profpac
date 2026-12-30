#!/bin/sh
set -eu
cd "$(dirname "$0")"
ROOT=$(pwd)
BASELINE=roms/original/profpac.zip
OUTPUT=roms/profpac.zip
EXPECTED_ZIP_SHA1=fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c
ZMAC=${ZMAC:-tools/zmac}
for utility in sha1sum unzip zip cmp; do
    command -v "$utility" >/dev/null 2>&1 || { echo "Required command: $utility" >&2; exit 1; }
done
case "$ZMAC" in
    /*) ;;
    *) ZMAC="$(pwd)/$ZMAC" ;;
esac
[ -x "$ZMAC" ] || { echo "Assembler unavailable: $ZMAC" >&2; exit 1; }
echo "ROM build"
echo "    source: $ROOT/src (9 program and 14 question ROMs)"
echo "    output: $ROOT/roms"
echo
echo "[1/4] Preparing clean build and ROM output"
printf '%s  %s\n' "$EXPECTED_ZIP_SHA1" "$BASELINE" | sha1sum -c --quiet -
mkdir -p build roms
rm -f "$OUTPUT"
stage=$(mktemp -d build/package.XXXXXX)
trap 'rm -rf "$stage"' EXIT


build_rom()
{
    name=$1
    source=$2
    hash=$4
    if [ "$phase" = assemble ]; then
        rm -f "roms/$name" "build/professor_pacman_$name.lst"
        "$ZMAC" -o "roms/$name" -x "build/professor_pacman_$name.lst" "$source"
        [ -s "build/professor_pacman_$name.lst" ] || { echo "Missing listing: $name" >&2; exit 1; }
        return
    fi
    actual=$(sha1sum "roms/$name")
    actual=${actual%% *}
    if [ "$actual" != "$hash" ]; then
        printf 'SHA-1 mismatch: %s\n  expected: %s\n    actual: %s\n' "$name" "$hash" "$actual" >&2
        exit 1
    fi
    unzip -p "$BASELINE" "$name" | cmp -s - "roms/$name" || { echo "FAIL: $name ROM comparison" >&2; exit 1; }
    case "$name" in
        pps1) range='$0000-$1FFF' ;;
        pps2) range='$2000-$3FFF' ;;
        pps3|pps7) range='$8000-$9FFF' ;;
        pps4|pps8) range='$A000-$BFFF' ;;
        pps5) range='$4000-$5FFF' ;;
        pps6) range='$6000-$7FFF' ;;
        pps9) range='$C000-$DFFF' ;;
        ppq*) range='$4000-$7FFF' ;;
    esac
    printf '  %-12s CPU %-11s %5d bytes  SHA-1 OK\n' "$name" "$range" "$(wc -c < "roms/$name")"
    cp "roms/$name" "$stage/$name"
}

roms()
{
build_rom pps1 src/pps1.asm program f7a9606ce6d66c3e6d210cc25572904aeab2b6c8
build_rom pps2 src/pps2.asm program b730b24088dcfddbe954670ff9212b7383c923f6
build_rom pps3 src/pps3.asm program ffbb156f417d20478117b39de28a15680993b528
build_rom pps4 src/pps4.asm program 33c797c690801afded45091d822347e1ecc72b54
build_rom pps5 src/pps5.asm program fb4d3ba40697425d69ee19bfdcf00aea1df5fa80
build_rom pps6 src/pps6.asm program f706cef6518b7d839377aa8a7c75fdeed4985c57
build_rom pps7 src/pps7.asm program 201b930cca9669114ffc97978cade69587e34a0f
build_rom pps8 src/pps8.asm program 786b30cd7a7db55bdde05909d7a1a7f122b6e546
build_rom pps9 src/pps9.asm program 8b7ed84090dbc5181deef6f55ec755c05d4c0d5e
build_rom ppq1 src/ppq1.asm question d81caaa639f63d971a0d3199b9da6359211edf3d
build_rom ppq2 src/ppq2.asm question f9455868c70f479ede0e0621f21f69da165d9b7a
build_rom ppq3 src/ppq3.asm question 24fb14c6b31b7f27e0737605cfbf963d29dd3fc5
build_rom ppq4 src/ppq4.asm question 92d2391e4c8aef46cc8e92b8cf9a8ec9a1b5ff68
build_rom ppq5 src/ppq5.asm question d5d6afaadb022b109c14c3911eceb0769204df6c
build_rom ppq6 src/ppq6.asm question 45b4925709da6790676319268398f6cfcf12794b
build_rom ppq7 src/ppq7.asm question f2f09fdb13920012a6a43958b640d7a06c0c8e69
build_rom ppq8 src/ppq8.asm question e8fe02c85e90320680a14ad560204d5c235730ad
build_rom ppq9 src/ppq9.asm question 2f03f799c319309b5ebf9a5299891d1824398ba5
build_rom ppq10 src/ppq10.asm question db991b93001d2da16b398ee8e9b01b8f0dfe5740
build_rom ppq11 src/ppq11.asm question 7f68a8b89117b7ab8724869401a861fe7cff28d9
build_rom ppq12 src/ppq12.asm question c7052bf9ce9d2006dda5ddc07ad164d0119b86ea
build_rom ppq13 src/ppq13.asm question d47655300c8747698a46f30deb65fe762073e869
build_rom ppq14 src/ppq14.asm question 73d28a79b76795d3016dd608f9ab3d255f40e477
}

echo "[2/4] Assembling program and question ROMs"
echo "      zmac: $ZMAC"
case $("$ZMAC" --version 2>&1) in
    *1.3*) echo "      Detected zmac v1.3 compatibility mode" ;;
esac
phase=assemble
roms
echo "     images: $ROOT/roms/pps* (9 ROMs), ppq* (14 ROMs)"
echo "   listings: $ROOT/build/professor_pacman_*.lst"
echo "[3/4] Verifying physical ROM images"
phase=verify
roms
echo "      23/23 ROMs match original bytes"
echo "[4/4] Creating profpac.zip"
# The original archive is SHA-1-qualified above. Preserve the ten PLDs.
unzip -q "$BASELINE" 'pls153a_*' -d "$stage"
echo "      Including 10 original PLS153A fuse maps"
zip -q -j -X "$OUTPUT" "$stage"/*
unzip -t "$OUTPUT" >/dev/null
# Qualify the complete member set and every payload, independent of ZIP compression.
unzip -Z1 "$BASELINE" | LC_ALL=C sort > "$stage/original-members.txt"
unzip -Z1 "$OUTPUT" | LC_ALL=C sort > "$stage/generated-members.txt"
cmp "$stage/original-members.txt" "$stage/generated-members.txt"
[ "$(wc -l < "$stage/original-members.txt")" -eq 33 ]
while IFS= read -r name; do
    unzip -p "$OUTPUT" "$name" | cmp -s - "$stage/$name" || { echo "FAIL: $name ZIP payload" >&2; exit 1; }
    unzip -p "$BASELINE" "$name" | cmp -s - "$stage/$name" || { echo "FAIL: $name original payload" >&2; exit 1; }
done < "$stage/original-members.txt"
echo "   archive: $ROOT/$OUTPUT ($(wc -c < "$OUTPUT") bytes)"
echo "      33/33 ZIP members match original bytes"
echo
echo "Build complete."
echo "  ROM files: $ROOT/roms/pps1-pps9, ppq1-ppq14"
echo "  MAME ZIP: $ROOT/$OUTPUT"
