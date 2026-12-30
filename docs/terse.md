# TERSE runtime notes

Professor Pac-Man contains a direct-threaded TERSE engine. The identification
rests on the executable kernel in `pps1`, its byte-level correspondence with
the mature Gorf engine, the recovered threaded application, and the documented
TERSE vocabulary.

## Runtime entry points

| Address | Name | Contract |
| --- | --- | --- |
| `$0008` | `TERSE_COLON_ENTRY` | Consume the return address left by `RST $08`, save the caller's threaded instruction pointer, and enter the nested body |
| `$00F2` | `TERSE_INIT` | Cache the address of `TERSE_NEXT` in `IY` |
| `$00F6` | `TERSE_NEXT` | Fetch the next 16-bit execution token and jump to its native implementation |

## Register model

| Register | Confirmed role |
| --- | --- |
| `BC` | Threaded instruction pointer |
| `IY` | Cached address of `TERSE_NEXT` (`$00F6`) |
| `IX` | Downward-growing threaded return stack, initialized to `$EF50` |
| `SP` | TERSE parameter stack and balanced native Z80 call stack, initialized to `$F000` |
| `HL`, `DE` | Primitive operands and conventional parameter-stack values |

The separation between `IX` and `SP` is decisive. Colon entry saves `BC` on the
`IX` stack, obtains the nested body address from the return address placed on
`SP` by `RST $08`, and dispatches through `IY`. Native helpers may use `CALL`
and `PUSH`, but must restore the shared hardware stack before threaded
execution resumes.

```mermaid
flowchart TD
    Colon["RST $08 at colon word"] --> Enter["$0008 saves caller BC on IX"]
    Enter --> NewIP["POP BC loads nested body address"]
    NewIP --> Next["$00F6 fetches 16-bit token"]
    Next --> Primitive["Jump to native primitive"]
    Primitive --> Next
```

## Kernel bytes

Initialization falls through into the seven-byte `TERSE_NEXT` loop:

```z80
TERSE_INIT:
        ld      iy,TERSE_NEXT
TERSE_NEXT:
        ld      a,(bc)
        inc     bc
        ld      l,a
        ld      a,(bc)
        inc     bc
        ld      h,a
        jp      (hl)
```

`TERSE_COLON_ENTRY` is thirteen bytes:

```z80
TERSE_COLON_ENTRY:
        dec     ix
        ld      (ix),b
        dec     ix
        ld      (ix),c
        pop     bc
        jp      (iy)
```

## Native primitive field

The dense native-code run beginning at `$00FD` has the expected Forth kernel
shape: literal fetches from `(BC)`, stack shuffles, arithmetic, comparisons,
memory fetch/store, port access, branches, loop control, and transitions back
through `JP (IY)`. This forms the resident primitive vocabulary.

The resident vocabulary at `$00FD-$05B7` is decoded and named. It contains the
foundational stack, arithmetic, comparison, loop, branch, frame, port-I/O, and
memory-update words used by compiled game definitions. The complete address
and stack-effect reference is maintained in
[terse_vocabulary.md](dictionary/terse_vocabulary.md).

The foundational ordering and native implementations establish a direct code
lineage with Gorf. Sea Wolf II carries the earlier compact form of the same
dispatcher and register ABI.

## Specialized Vocabulary

The resident primitive field includes native `MAX`, `MOD`, division, `OF`
and `CASES`, alongside frame-local and parameter accessors. The memory
update vocabulary routes protected-aperture writes through the
native unlock sequence. Bank-local linkage words share fixed-ROM memory
services. The vocabulary and banked application retain the same threaded ABI.

## Naming discipline

Canonical TERSE names are used where the 1981 glossary, surviving source, or an
implementation-identical Gorf word establishes the spelling and semantics.
Behavioral names identify game-specific entries and entries whose original spelling remains under study.
`TERSE_COLON_ENTRY` describes the runtime at `$0008`. The glossary word `ENTER` creates a dictionary entry.

The shared include defines `XT_*` constants for the fixed resident vocabulary.
Banked assembly units use those constants in threaded `DW` cells while `pps1`
retains the native implementation labels. This makes the execution-token field
symbolic without linking the nine overlapping physical ROM units together.

## Threaded application coverage

The [bank-aware dictionary](dictionary/README.md) indexes 437 program colon definitions; the original structural analyzer identifies the threaded execution cells in the program ROMs. Threads are represented as `RST $08`
entries, `DW` execution tokens and word operands, `DB` byte operands and
counted strings, and labeled branch/`CASES` targets. The complete coverage,
initial and service roots, bank contexts, and thread-proven native entries are
documented in [threaded_code.md](threaded_code.md).

## Architecture identification

Professor Pac-Man is a TERSE-family game. Its direct-threaded dispatcher,
separate native and threaded stacks, colon-word entry path, and native primitive
field implement the DNA threaded architecture used by the game application.

## Scheduler Task Entry

The two PPS8 animation task words at $BA31 and $BBE8 begin with `XT_ENTER_ACTION_TASK` (`$1599`). This task-entry operation has a conditional scheduler-aware contract. The native task controller uses the Z80 parameter stack (`SP`), continuation (`IY`), return/control stack (`IX`) and threaded instruction pointer (`BC`) directly.

| Native address | Recovered operation | Consequence |
| --- | --- | --- |
| `$1599` | `EX (SP),IY` | Exchange the data-stack top with the current continuation; task-context reference becomes IY |
| `$159B–$159E` | `LD (IY+1),B`; `LD (IY+0),C` | Save the current threaded instruction pointer into task record offsets +0/+1 |
| `$15A1–$15B6` | Test task flags; optionally invoke `$0D4A`; set task frame offset +10 | Task state/priority-dependent scheduler bookkeeping |
| `$15B9–$15C4` | Clear task flag 3, set flags 1 and 0 | Mark active task continuation |
| `$15C5–$15D1` | Compare current IY task pointer with `($FE8F)` | Select task-switch versus normal continuation |
| `$15D2–$15D8` | Call `$0D4A`, discard one stack word, `JP $157E` | Nonlocal scheduler transfer |
| `$15D9–$15E6` | `POP IY`, pop next BC from `(IX)`, advance IX by two, `JP (IY)` | Resume saved threaded execution/control continuation |

**Operational stack contract of `XT_ENTER_ACTION_TASK`:** it expects a task-context pointer on the parameter-stack top; swaps that word with `IY`, stores BC in the task record, and selects one of the two continuations. On the resume path, it consumes the saved IY stack word and advances IX. On the scheduling path it transfers control to the task scheduler, whose stack and task-record state is managed by the scheduler rather than the caller. Both physical paths and their data/control-stack changes are now documented in `src/pps1.asm`.

**Operational contracts of the two task roots:** `$BA31` and `$BBE8` are task-entry words. Their first action is the scheduler transition above. Once active, their branch graphs perform zero/one-value field mutation, axis projection and object drawing; their final `XT_RETURN` belongs to the task's resumed execution context. Their dictionary records express the scheduler ABI through a conditional `taskControlContract`; the whole-task `stackEffect` is null.

The graphics subpath `$1B2C` executes `CALL $1AC3; PUSH HL; JP (IY)`, putting one computed value on the parameter stack; `$BA79/$BC37` immediately executes `DROP` before entering the screen-drawing helper `$25BB`. PPS1 contains both the named native routine and the byte-exact code.

### Resumed Task Stack Contracts

The branch-aware original-ROM stack simulation establishes the **complete deterministic data-stack effect of each task body after the native scheduler transition**:

| Genuine task word | Executed token starts | Branch and loop joins | Data-stack underflows | Normal RETURN delta |
| --- | ---: | --- | ---: | ---: |
| `CORRECT_FEEDBACK_AXIS_ANIMATION` `$BA31` | 140 | All consistent | 0 | 0 |
| `MAIN_APPLICATION_AXIS_ANIMATION` `$BBE8` | 92 | All consistent, including DO/LOOP | 0 | 0 |

Thus both post-scheduler bodies have `( -- )` stack contracts. The *whole* task-entry contract is `task-context exchange → {resume | nonlocal scheduler transfer} → balanced animation body on resume`. The game dictionary records both `stage5.postSchedulerStackEffect` and the two-path `taskControlContract`; they deliberately retain `stackEffect: null` for whole task invocations.

The proof uses the original PPS8 instruction-cell decoder and the *actual native* root effect of `XT_MINUS` `$0168`: `( n -- -n )`, **zero stack-depth change**, distinct from binary subtraction `XT_minussign` `$0160`: `( a b -- a-b )`. The native build runs `tools/audit_stage5_stack.js`; both roots return zero at all verified exits.

The native masked renderer `$25BB` begins with `DI, PUSH BC, PUSH IY`, and saves/restores its CPU registers before returning; its data-stack effect is `( -- )`. The source producer `$1B2C` pushes one computed value, which the immediately following `DROP` consumes.

See [the shared-state execution trace](reference/shared-state-trace.md) for physical call and RAM-cell details.
