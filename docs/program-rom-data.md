# Program ROM Data Structures

The native renderer, descriptor installer and ROM diagnostics consume the
following structures. The physical ROM and bank configuration establish the
identity of each address. The [ROM range inventory](rom-range-inventory.md)
records the corresponding source boundaries.

## Glyph Dispatch and Records

The fixed table at PPS1:$08C0-$097F holds 96 little-endian pointers indexed
by character code minus $20. The TERSE word at $0980 checks its character
range and looks up the same table. The native glyph renderer at $1FC4 uses
the table at $1FDD. Zero-valued entries are retained in the table; the TERSE
lookup examines zero entries at $09A6.

Each nonzero pointer addresses an image header. The advance byte immediately
precedes that header, as established by the native renderer at $2033-$2034.

| Offset from pointer | Field |
| ---: | --- |
| -1 | Character advance |
| 0 | X reference |
| 1 | Y reference |
| 2 | Source bytes per row |
| 3 | Height in rows |
| 4 onward | Packed 2-bpp raster, width × height bytes |

The 71 distinct nonzero targets occupy four contiguous runs:

| Physical ROM | Inclusive address range | Records | Bytes |
| --- | --- | ---: | ---: |
| PPS1, fixed | $09B6-$0C28 | 45 | 627 |
| PPS2, fixed | $3325-$3388 | 10 | 100 |
| PPS2, fixed | $3426-$349E | 10 | 121 |
| PPS5, configuration 1 | $40A3-$40FC | 6 | 90 |
| Total | | 71 | 938 |

Source labels identify individual glyph records and their character-code
references. The banked range requires configuration 1 when selected.
The native build audit verifies all 96 table cells' nonzero targets, unique
record count and geometry.

## Direct Image and Text Records

The initial fifteen directly referenced program images occupy 2,655 bytes across PPS2,
PPS3, PPS4, PPS7, PPS8 and PPS9. Each record has a four-byte header followed
by width-times-height packed bytes. A source label identifies each record,
and its comment records the literal operand that reaches the native
descriptor installer or draw wrapper.

The initial three counted glyph strings (52 bytes including length bytes) have direct
consumers: PPS3:$90DE, PPS8:$AFD2 and PPS8:$B7B5. The first byte gives
character count; the following bytes are consumed by the glyph renderer.

The extended descriptor installer at $1CB4 examines bit 7 of offset +2.
The initial twelve directly referenced extended prefixes are named in source (36 bytes).
Their variable payloads remain separate format-review ranges. The
[graphics and animation reference](graphics_animation.md) describes the
shared renderer and installer.

## Diagnostic Tables

| Physical range | Structure | Native consumer |
| --- | --- | --- |
| PPS9:$DF00-$DF32 | 17 three-byte configuration/checksum records | PPS5:$499D |
| PPS9:$DF38-$DF53 | 14 little-endian question-ROM checksum complements | PPS5:$49B5 |

The diagnostics calculate the byte sum and add the stored complement and
one. The [hardware reference](hardware.md) explains the bank-selection and
diagnostic contracts.

## Uniform Tail

PPS6:$6E33-$7FFF is a contiguous 4,557-byte range of $FF values. The
source names the physical tail and the audit checks every byte. Its format
is established; the range remains in review for consumer/use classification.

## Bank-Scoped Image Records

The configuration-0 question-round graph establishes the callers of an
additional 21 direct images in PPS3 and PPS4. The round-status task and the
response-display task use fixed-ROM execution words with data residing in the
configuration-0 upper banked window. Seven additional direct images reside in
configuration 1 (PPS7 and PPS8), selected by the attract and game-over tasks.
Together these 28 records add 8,676 bytes to the image inventory. The source
comments identify the fixed or bank-local consumer and literal cell.

### Image spanning two physical ROMs

The configuration-1 attract task passes address $9D7F at PPS8:$B74E to the
descriptor-and-position helper at $B750 and draws at $B752. Its native image
header specifies 56 source bytes per row and 37 rows. The resulting 2,076-byte
record (4 header bytes and 2,072 raster bytes) crosses the $A000 device boundary.

| Physical segment | CPU range | Bytes |
| --- | --- | ---: |
| PPS7, header and initial raster | $9D7F-$9FFF | 641 |
| PPS8, remaining raster | $A000-$A59A | 1,435 |
| Total | $9D7F-$A59A | 2,076 |

Both ROMs are simultaneously mapped in configuration 1. The native renderer
can traverse the contiguous CPU address range with a single image pointer.
The leaf physical segments retain distinct labels and the listing audit
checks that their concatenated length equals the original image geometry.

This record demonstrates why the data object boundary and physical device
boundary are separate concepts. See [DNA design reference](dna-design-reference.md)
for application to future banked TERSE systems.

The pass also identifies a counted string at PPS8:$B5B6 (26 bytes) and three
extended descriptor prefixes (9 bytes). Their exact source and consumer
locations remain in the inventory.
