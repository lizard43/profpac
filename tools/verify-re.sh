#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
deep=0
verbose=0
for option in "$@"; do
    case "$option" in
        --deep) deep=1 ;;
        -v|--verbose) verbose=1 ;;
        -h|--help) echo "Usage: ./tools/verify-re.sh [--deep] [--verbose]"; exit 0 ;;
        *) echo "Unknown option: $option" >&2; exit 2 ;;
    esac
done
archive=roms/profpac.zip
baseline=roms/original/profpac.zip
[ -f "$archive" ] || {
    echo "Run ./build.sh first to produce the qualified archive and listings." >&2
    exit 1
}
# Compare the generated archive's complete payloads with the original.
stage=$(mktemp -d build/re-verify.XXXXXX)
trap 'rm -rf "$stage"' EXIT
unzip -q "$archive" -d "$stage"
members=$(unzip -Z1 "$baseline" | LC_ALL=C sort)
[ "$members" = "$(unzip -Z1 "$archive" | LC_ALL=C sort)" ]
for name in $members; do
    unzip -p "$baseline" "$name" | cmp -s - "$stage/$name"
done
command -v node >/dev/null 2>&1 || { echo "Node.js is required" >&2; exit 1; }
mkdir -p build
check()
{
    label=$1
    log="build/$2.log"
    shift 2
    if "$@" >"$log" 2>&1; then
        if [ "$verbose" -eq 1 ]; then cat "$log"; fi
        printf '  %-28s OK\n' "$label"
    else
        echo "FAIL: $label (see $log)" >&2
        tail -n 20 "$log" >&2
        exit 1
    fi
}
echo "ROM and source integrity"
check "Original ROM signatures" verify_rom node tools/verify_stage5_rom.js
check "RAM, I/O and scheduler" audit_hardware node tools/audit_stage5_full.js
check "TERSE stack contracts" audit_stack node tools/audit_stage5_stack.js
check "TERSE shared state" analysis_terse_state node tools/analyze_shared_threads.js "$archive" --state-check --check-sources
check "TERSE dictionary" analysis_dictionary node tools/verify_dictionary.js
check "Physical ROM inventory" analysis_rom_ranges node tools/audit_rom_ranges.js

if [ "$deep" -eq 1 ]; then
    command -v python3 >/dev/null 2>&1 || { echo "Python 3 is required for optional deep RE checks" >&2; exit 1; }
    echo "Deep RE verification"
    check "Question families" analysis_question_families python3 tools/analyze_question_families.py --check-sources --quiet "$archive"
    check "Question graphics" analysis_ppq_graphics python3 tools/analyze_ppq_graphics.py "$archive" --check-sources --quiet
    check "Question round" analysis_question_round python3 tools/analyze_question_round.py --check-sources --quiet "$archive"
    check "Game progression" analysis_game_progression python3 tools/analyze_game_progression.py --check-sources --quiet "$archive"
    check "PLD equations" analysis_pld python3 tools/decode_pls153a.py --check "$archive"
fi
echo "Verification passed"
