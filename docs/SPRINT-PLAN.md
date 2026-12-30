# Sprint Plan

## v20261229-0001 — Repository Release Preparation

1. Align project layout with the current DNA disassembly repositories.
2. Consolidate maintained documentation and preserve earlier research in Git history.
3. Document bank selection, resident services and executable PPQ modules.
4. Qualify all original ROM images using zmac 1.3, full archive comparison and structural checks.
5. Review the fresh PR, then transfer ownership after approval.

## Continuing Research

- Trace the original host-development environment and source/XC lineage.
- Extend operand-aware comparison of PPQ target-image residues and original FS.XC references.
- Complete runtime and physical hardware observations as equipment becomes available.

The original source, TERSE loader, interpreter, cross-compiler, runtime and
physical ROM images remain the architectural authority. See
[Engineering Rules](../ENGINEERING-RULES.md) and [Technical Debt](TECHNICAL-DEBT.md).

## Disassembly Completion

1. Establish the bank-aware dictionary and verify its existing records against
   the original ROM images, source labels and shared aliases.
2. Resolve native call and jump operands, followed by TERSE execution tokens.
   Use physical ROM and configuration to distinguish overlapping addresses.
3. Classify addressed byte ranges as graphics, sounds, strings, descriptors,
   tables, padding and development residue. Identify the producer or consumer.
4. Complete sound cue, animation, operator settings, statistics and NVRAM
   structure analysis. Expand the glossary and dictionary as names and stack
   contracts are established.
5. Standardize routine headers, register and stack contracts, comments and
   labels. Record per-ROM coverage and qualify each increment with byte-exact
   assembly and the structural tests.
