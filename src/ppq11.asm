; Professor Pac-Man question ROM PPQ11
; CPU address $4000-$7FFF when selected through port $F3
; City object count and city scene reasoning.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ11_CITY_OBJECT_COUNT_ACTIONS              equ     $7091
PPQ11_CITY_REASONING_ACTIONS                 equ     $7675


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
; Complete byte-identical image record: PPQ2:$4002 (PICTURE_COUNT_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4002:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03
        db      $FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5
        db      $00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$3F,$F5,$00,$0F
        db      $FE,$94,$3F,$FF,$FF,$FF,$FE,$54,$0F,$FF,$FF,$FF,$FA,$54,$03,$FF
        db      $FF,$FF,$E9,$50,$01,$BF,$FF,$FE,$A5,$50,$00,$5A,$AA,$AA,$55,$40
        db      $00,$55,$55,$55,$55,$00,$00,$05,$55,$55,$50,$00
REPLICATED_IMAGE_4002_END:
; Complete byte-identical image record: PPQ2:$40A2 (PPQ2_SHARED_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_40A2:
        db      $05,$0C,$03,$1A    ; X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00,$3F,$F8,$00,$3F,$F9,$00,$3F,$F9,$00,$3F,$F9,$00,$3F
        db      $F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9
        db      $40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40
        db      $3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F
        db      $F9,$40,$3F,$F9,$40,$0A,$A9,$40,$01,$55,$40,$01,$55,$40
REPLICATED_IMAGE_40A2_END:
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_01:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94
        db      $05,$7F,$FF,$FF,$FE,$94
        db      $03,$FF,$FF,$FF,$FE,$94
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $3F,$FF,$FF,$FF,$A5,$54
        db      $3F,$FE,$AA,$AA,$95,$50
        db      $FF,$FA,$55,$55,$55,$00
        db      $FF,$E9,$55,$55,$54,$00
        db      $FF,$E5,$50,$00,$00,$00
        db      $FF,$E5,$40,$00,$00,$00
        db      $FF,$E5,$00,$00,$00,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$AA,$AA,$94
        db      $05,$55,$55,$55,$55,$54
        db      $05,$55,$55,$55,$55,$54
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_02:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94
        db      $05,$57,$FF,$FF,$FE,$94
        db      $00,$03,$FF,$FF,$FE,$54
        db      $00,$03,$FF,$FF,$FA,$50
        db      $00,$03,$FF,$FF,$FD,$50
        db      $00,$00,$AA,$AF,$FE,$40
        db      $00,$00,$15,$57,$FF,$50
        db      $00,$00,$15,$57,$FF,$90
        db      $FF,$C0,$00,$03,$FF,$94
        db      $FF,$E0,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_03:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$3F,$F0,$00
        db      $00,$00,$00,$FF,$F8,$00
        db      $00,$00,$03,$FF,$F9,$40
        db      $00,$00,$0F,$FF,$F9,$40
        db      $00,$00,$3F,$FF,$F9,$40
        db      $00,$00,$FF,$FF,$F9,$40
        db      $00,$03,$FF,$BF,$F9,$40
        db      $00,$0F,$FE,$BF,$F9,$40
        db      $00,$3F,$FA,$7F,$F9,$40
        db      $00,$FF,$E9,$7F,$F9,$40
        db      $03,$FF,$A5,$7F,$F9,$40
        db      $0F,$FE,$95,$7F,$F9,$40
        db      $3F,$FA,$55,$3F,$F9,$40
        db      $FF,$FF,$FF,$FF,$FF,$40
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$BF,$FA,$94
        db      $05,$55,$55,$7F,$F9,$54
        db      $05,$55,$55,$7F,$F9,$40
        db      $00,$00,$00,$3F,$F9,$40
        db      $00,$00,$00,$3F,$F9,$40
        db      $00,$00,$00,$0A,$A9,$40
        db      $00,$00,$00,$01,$55,$40
        db      $00,$00,$00,$01,$55,$40
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_04:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$EA,$AA,$AA,$AA,$94
        db      $FF,$E5,$55,$55,$55,$54
        db      $FF,$E5,$55,$55,$55,$54
        db      $FF,$E5,$00,$00,$00,$00
        db      $FF,$EF,$FF,$FF,$00,$00
        db      $FF,$FF,$FF,$FF,$F0,$00
        db      $FF,$FF,$FF,$FF,$FC,$00
        db      $FF,$FF,$FF,$FF,$FD,$00
        db      $FF,$FE,$AA,$AF,$FF,$50
        db      $2A,$AA,$55,$5F,$FF,$90
        db      $05,$55,$55,$57,$FF,$94
        db      $05,$55,$40,$03,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $FF,$C0,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$50
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_05:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$00,$AA,$94
        db      $FF,$E5,$00,$00,$05,$54
        db      $FF,$EF,$FF,$FC,$05,$54
        db      $FF,$FF,$FF,$FF,$C0,$00
        db      $FF,$FF,$FF,$FF,$F8,$00
        db      $FF,$FF,$FF,$FF,$FD,$40
        db      $FF,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_06:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$AB,$FF,$94
        db      $05,$55,$55,$57,$FF,$94
        db      $05,$55,$55,$57,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $00,$00,$00,$0F,$FF,$94
        db      $00,$00,$00,$3F,$FE,$94
        db      $00,$00,$00,$FF,$FA,$54
        db      $00,$00,$03,$FF,$E9,$54
        db      $00,$00,$0F,$FF,$A5,$50
        db      $00,$00,$3F,$FE,$95,$40
        db      $00,$00,$FF,$FA,$55,$00
        db      $00,$03,$FF,$E9,$54,$00
        db      $00,$0F,$FF,$A5,$50,$00
        db      $00,$3F,$FE,$95,$40,$00
        db      $00,$FF,$FA,$55,$00,$00
        db      $03,$FF,$E9,$54,$00,$00
        db      $0F,$FF,$A5,$50,$00,$00
        db      $3F,$FE,$95,$40,$00,$00
        db      $FF,$FA,$55,$00,$00,$00
        db      $2A,$A9,$54,$00,$00,$00
        db      $05,$55,$50,$00,$00,$00
        db      $05,$55,$40,$00,$00,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_07:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FF,$94
        db      $3F,$FF,$FF,$FF,$FE,$94
        db      $0F,$FF,$FF,$FF,$FE,$54
        db      $03,$FF,$FF,$FF,$FA,$50
        db      $0F,$FF,$FF,$FF,$FD,$50
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_08:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$F5,$00,$0F,$FF,$94
        db      $3F,$FF,$FF,$FF,$FF,$94
        db      $3F,$FF,$FF,$FF,$FF,$94
        db      $0F,$FF,$FF,$FF,$FF,$94
        db      $03,$FF,$FF,$FF,$FF,$94
        db      $00,$6A,$AA,$AF,$FF,$94
        db      $00,$15,$55,$57,$FF,$94
        db      $00,$05,$55,$57,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $FF,$C0,$00,$03,$FF,$94
        db      $3F,$F8,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$50
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00

;*****************************************************************************
; SHARED FOUR-FRAME ANIMATION
;
; Four dual-plane image records referenced by the timed descriptor below.
; Each contains geometry, the $AF format marker, a plane byte count and
; two consecutive packed 2-bpp planes.
;*****************************************************************************
SHARED_ANIMATION_FRAME_1:
        db      $08,$07,$07,$18 ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $00A8                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$04,$00,$00,$00,$00,$80,$00,$09,$00,$00,$00,$00,$00,$00,$02
        db      $00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$40,$00,$22,$90,$00,$80,$00,$00,$11,$28,$50,$00
        db      $00,$C0,$00,$00,$58,$80,$00,$00,$00,$0E,$2F,$8A,$80,$00,$0C,$00
        db      $00,$0E,$8A,$8A,$00,$00,$00,$00,$2A,$C8,$3A,$00,$00,$00,$03,$A0
        db      $A8,$00,$00,$00,$00,$02,$A4,$A8,$02,$A0,$20,$00,$03,$84,$28,$02
        db      $00,$00,$00,$00,$20,$2A,$00,$00,$00,$00,$00,$A0,$AA,$0C,$00,$00
        db      $0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00
        db      $00,$00,$00,$00,$00,$01,$00,$00
        ; Packed 2-bpp plane 2
        db      $00,$0C,$00,$00,$00,$00,$80,$00,$0F,$0C,$00,$00,$00,$00,$00,$03
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$0C,$00,$00,$00,$00,$00,$00
        db      $33,$00,$00,$00,$C0,$00,$33,$F0,$C0,$80,$00,$00,$33,$FC,$F0,$00
        db      $00,$C0,$00,$00,$FC,$83,$C0,$00,$00,$0E,$2F,$FA,$83,$C0,$0C,$00
        db      $00,$0F,$CA,$BA,$00,$00,$00,$00,$3F,$C8,$FA,$00,$00,$00,$02,$F0
        db      $FC,$FC,$00,$00,$00,$03,$FC,$FC,$FE,$A0,$2C,$00,$02,$CC,$3C,$F2
        db      $00,$00,$00,$00,$3C,$2A,$00,$00,$00,$00,$00,$FC,$AA,$0C,$00,$00
        db      $0C,$00,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0C,$00,$00,$00,$03,$00,$00,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$08,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$00
        db      $00,$00,$00,$00,$00,$03,$00,$00


SHARED_ANIMATION_FRAME_2:
        db      $06,$0A,$07,$1A ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $00B6                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$00,$00,$00,$40,$03,$C0,$04,$28,$00,$20,$10,$0B,$80
        db      $04,$80,$00,$08,$04,$00,$00,$01,$A0,$80,$02,$04,$02,$40,$54,$0A
        db      $00,$00,$5C,$02,$40,$08,$20,$00,$05,$FF,$02,$80,$64,$88,$00,$17
        db      $FC,$12,$47,$55,$80,$00,$9F,$C2,$76,$4C,$35,$00,$00,$3F,$05,$FE
        db      $4C,$F4,$03,$00,$0C,$17,$C0,$63,$C0,$00,$00,$C0,$F7,$08,$00,$13
        db      $00,$00,$00,$3C,$00,$00,$00,$15,$40,$28,$00,$44,$00,$2A,$A2,$00
        db      $50,$34,$00,$2B,$00,$00,$00,$00,$00,$00,$0B,$14,$00,$00,$00,$3C
        db      $8C,$C3,$D5,$40,$00,$00,$3C,$1C,$70,$00,$00,$00,$00,$01,$20,$F0
        db      $10,$00,$00,$00,$80,$F7,$5C,$04,$03,$00,$08,$04,$3F,$F0,$00,$00
        db      $00,$20,$14,$0D,$41,$00,$2A,$00,$80,$10,$01,$60,$40,$AA,$00,$00
        db      $00,$00,$20,$40,$08,$00
        ; Packed 2-bpp plane 2
        db      $00,$00,$00,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$C0,$03,$C0,$0C,$28,$00,$20,$30,$CB,$80
        db      $0C,$80,$00,$08,$0C,$00,$00,$33,$A0,$80,$02,$0C,$02,$C0,$FC,$0A
        db      $00,$00,$AC,$32,$C0,$08,$20,$00,$0A,$FF,$32,$80,$A8,$88,$00,$2B
        db      $FC,$3E,$CF,$EA,$80,$00,$AF,$C2,$BE,$CC,$3A,$00,$00,$3F,$0A,$FE
        db      $CC,$F8,$03,$00,$0C,$3B,$C0,$E3,$C0,$00,$00,$C0,$FB,$0C,$00,$33
        db      $00,$00,$00,$3C,$00,$00,$0C,$FF,$C0,$28,$00,$CC,$00,$2A,$AE,$C0
        db      $F0,$3C,$00,$3B,$00,$00,$00,$00,$C0,$00,$0B,$38,$00,$00,$0F,$3C
        db      $8C,$C3,$EB,$F0,$00,$C0,$3C,$3C,$F0,$30,$00,$00,$00,$03,$20,$F0
        db      $33,$00,$00,$00,$80,$FB,$AC,$0C,$C3,$00,$08,$0C,$3F,$F0,$00,$00
        db      $00,$20,$3C,$0F,$C3,$00,$3F,$00,$80,$30,$03,$E0,$C0,$FF,$00,$00
        db      $00,$00,$20,$C0,$0C,$00


SHARED_ANIMATION_FRAME_3:
        db      $08,$08,$07,$19 ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $00AF                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $02,$A0,$5F,$40,$01,$43,$F0,$00,$81,$1F,$C7,$D1,$41,$70,$00,$00
        db      $05,$17,$FD,$00,$00,$02,$10,$00,$DF,$D0,$08,$00,$07,$D0,$03,$97
        db      $90,$40,$08,$0D,$33,$00,$3B,$00,$00,$20,$0C,$4A,$00,$14,$00,$BE
        db      $00,$3F,$FE,$00,$9A,$02,$CF,$C0,$0E,$BF,$20,$97,$00,$FF,$F0,$00
        db      $33,$28,$14,$08,$B5,$C0,$0C,$1E,$A4,$00,$1A,$B7,$C4,$00,$08,$00
        db      $00,$18,$B7,$C4,$00,$00,$00,$00,$5A,$B7,$D0,$0D,$89,$40,$00,$00
        db      $A7,$40,$01,$62,$70,$00,$00,$2A,$00,$3F,$5A,$40,$42,$54,$00,$00
        db      $FD,$58,$00,$40,$45,$CC,$00,$3F,$40,$0A,$61,$6B,$D3,$00,$07,$00
        db      $08,$A0,$23,$53,$00,$00,$00,$A2,$80,$2D,$4F,$00,$00,$80,$07,$B0
        db      $0C,$03,$00,$00,$0F,$1A,$FC,$10,$FC,$00,$08,$0C,$FF,$FF,$00,$00
        db      $00,$00,$03,$C5,$D3,$C4,$00,$00,$00,$10,$F1,$50,$C1,$00,$00
        ; Packed 2-bpp plane 2
        db      $03,$F0,$AF,$83,$02,$82,$A0,$00,$C3,$2F,$CB,$E2,$83,$E0,$00,$00
        db      $0A,$2B,$FE,$00,$00,$02,$20,$0C,$EF,$E0,$08,$00,$0B,$E0,$03,$AB
        db      $A0,$C0,$08,$0E,$33,$00,$3B,$00,$00,$20,$0C,$8A,$00,$28,$00,$BE
        db      $00,$3F,$FE,$03,$EF,$02,$CF,$C0,$0E,$BF,$30,$FF,$00,$FF,$F0,$00
        db      $33,$3C,$3C,$0C,$BA,$C0,$0C,$2E,$BC,$00,$3E,$BB,$C8,$00,$08,$00
        db      $00,$3C,$BB,$C8,$00,$00,$00,$00,$FF,$BB,$E0,$0E,$8F,$C0,$00,$00
        db      $AB,$80,$02,$A3,$F0,$00,$00,$2A,$00,$3F,$AB,$C0,$C3,$FC,$00,$00
        db      $FE,$A8,$00,$C0,$CF,$FF,$00,$3F,$80,$0F,$F3,$EB,$EF,$30,$0B,$00
        db      $08,$F0,$23,$AF,$0C,$00,$00,$A2,$80,$2E,$BF,$00,$00,$80,$0B,$B0
        db      $0F,$FF,$00,$00,$0F,$2A,$FC,$30,$FC,$00,$08,$0C,$FF,$FF,$00,$00
        db      $00,$00,$03,$CA,$E3,$CC,$00,$00,$00,$30,$F2,$A0,$C3,$00,$00


SHARED_ANIMATION_FRAME_4:
        db      $08,$0A,$08,$1A ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $00D0                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$03,$FF,$03,$C0,$00,$0C,$00,$00,$0F,$00,$03,$03,$00,$FF,$00
        db      $00,$00,$0C,$D0,$0F,$30,$0C,$00,$00,$00,$5F,$F4,$15,$00,$00,$00
        db      $00,$01,$73,$FC,$3D,$C0,$10,$00,$00,$00,$3C,$33,$3F,$00,$54,$00
        db      $00,$C0,$F0,$00,$00,$00,$FF,$00,$01,$F0,$00,$03,$00,$03,$C0,$00
        db      $3F,$F0,$03,$00,$30,$00,$15,$00,$5F,$F0,$0C,$00,$00,$03,$01,$40
        db      $17,$C0,$00,$00,$00,$00,$00,$00,$1F,$00,$00,$00,$00,$00,$01,$00
        db      $1C,$40,$0C,$00,$00,$00,$15,$00,$1C,$03,$3C,$00,$00,$00,$FD,$00
        db      $30,$00,$C0,$00,$00,$00,$00,$C0,$01,$00,$00,$00,$00,$00,$0F,$00
        db      $00,$30,$00,$00,$00,$00,$CF,$00,$04,$F0,$00,$00,$00,$00,$0C,$00
        db      $05,$57,$00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$C0,$30,$0F,$14,$00,$00,$01,$10,$C0,$C0,$3F,$54,$00
        db      $00,$03,$F3,$F0,$C3,$0D,$10,$00,$00,$03,$3F,$3C,$CC,$05,$00,$00
        db      $00,$00,$35,$40,$15,$04,$00,$00,$00,$00,$03,$C0,$0D,$C0,$00,$00
        ; Packed 2-bpp plane 2
        db      $00,$03,$FF,$03,$C0,$00,$0C,$00,$00,$0F,$00,$03,$03,$00,$FF,$00
        db      $00,$00,$0C,$E0,$0F,$30,$0C,$00,$00,$00,$AF,$F8,$2A,$00,$00,$00
        db      $00,$02,$B3,$FC,$3E,$C0,$20,$00,$00,$00,$3C,$33,$3F,$00,$A8,$00
        db      $00,$C0,$F0,$00,$00,$00,$FF,$00,$02,$F0,$00,$03,$00,$03,$C0,$00
        db      $3F,$F0,$03,$00,$30,$00,$2A,$00,$AF,$F0,$0C,$00,$00,$03,$02,$80
        db      $2B,$C0,$00,$00,$00,$00,$00,$00,$2F,$00,$00,$00,$00,$00,$02,$00
        db      $2C,$80,$0C,$00,$00,$00,$2A,$00,$2C,$03,$3C,$00,$00,$00,$FE,$00
        db      $30,$00,$C0,$00,$00,$00,$00,$C0,$02,$00,$00,$00,$00,$00,$0F,$00
        db      $00,$30,$00,$00,$00,$00,$CF,$00,$08,$F0,$00,$00,$00,$00,$0C,$00
        db      $0A,$AB,$00,$00,$00,$00,$00,$00,$0A,$80,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$C0,$30,$0F,$28,$00,$00,$02,$20,$C0,$C0,$3F,$A8,$00
        db      $00,$03,$F3,$F0,$C3,$0E,$20,$00,$00,$03,$3F,$3C,$CC,$0A,$00,$00
        db      $00,$00,$3A,$80,$2A,$08,$00,$00,$00,$00,$03,$C0,$0E,$C0,$00,$00


; Extended timed descriptor: duration and frame pointer, with a zero-time
; redirect to the first entry for continuous animation.
SHARED_ANIMATION_DESCRIPTOR:
        db      $04,$00,$81
SHARED_ANIMATION_FRAMES:
        db      $10
        dw      SHARED_ANIMATION_FRAME_1
        db      $12
        dw      SHARED_ANIMATION_FRAME_2
        db      $14
        dw      SHARED_ANIMATION_FRAME_3
        db      $12
        dw      SHARED_ANIMATION_FRAME_4
        db      $00
        dw      SHARED_ANIMATION_FRAMES

; Sound profiles and the task that schedules the shared four-frame display.
SHARED_ANIMATION_SOUND_SECOND:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT,$FD3D,XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $14
        dw      XT_LITbyte
        db      $26
        dw      XT_LITbyte
        db      $28
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT,$0066,XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $38
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $07
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT,$FFFF
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT,$FFF9,XT_SOUND_LOAD_SIX_STATE_BYTES,XT_1
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT,$FFFE
        dw      XT_LITbyte
        db      $20
        dw      XT_LIT,$0080,XT_LIT,$FFE4,XT_SOUND_LOAD_SIX_STATE_BYTES,XT_1
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $04
        dw      XT_0,XT_LITbyte
        db      $0F
        dw      XT_LIT,$FFF2,XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_WRITE_REGISTER_01,XT_LITbyte
        db      $28
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_SOUND_REFRESH_CHANNEL_STATE,XT_RETURN

SHARED_ANIMATION_SOUND_FIRST:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT,$FD6D,XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $1F
        dw      XT_LIT,$00FF,XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT,$0068,XT_SOUND_WRITE_REGISTER_01,XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT,$0088,XT_LITbyte
        db      $50
        dw      XT_LIT,$0064,XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $1F
        dw      XT_LIT,$00FF,XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_SOUND_REFRESH_CHANNEL_STATE,XT_RETURN

; Start both channel profiles before installing the timed object descriptor.
SHARED_ANIMATION_SOUND:
        rst     $08
        dw      SHARED_ANIMATION_SOUND_SECOND,SHARED_ANIMATION_SOUND_FIRST,XT_RETURN

SHARED_ANIMATION_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK,CFG0_XT_SET_OBJECT_PAIR_FROM_TASK_OFFSET,XT_SET_OBJECT_MODE_2
        dw      SHARED_ANIMATION_SOUND
        dw      XT_LIT,SHARED_ANIMATION_DESCRIPTOR,XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D,XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5,XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $0C
        dw      XT_SET_TASK_VECTOR_0D,XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS,XT_CLEAR_TASK_ACTIVE_BIT,XT_RETURN

SHARED_ANIMATION_ACTIONS:
        db      $01
        dw      SHARED_ANIMATION_TASK

        db      $1A,$1B,$07,$1C,$AF
        db      $C4,$00,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00,$00,$00,$28
        db      $A2,$AA,$AA,$AA,$AA,$AA,$28,$A2,$00,$00,$00,$00,$02,$28,$A2,$3F
        db      $3F,$23,$F3,$F2,$28,$A2,$3F,$FF,$23,$FF,$F2,$28,$A2,$3F,$3F,$23
        db      $FF,$F2,$28,$A2,$3F,$FC,$20,$FF,$F2,$28,$A2,$3F,$F1,$21,$3F,$F2
        db      $28,$A2,$3F,$F1,$21,$3F,$F2,$28,$A2,$3F,$C5,$21,$4F,$F2,$28,$A2
        db      $00,$00,$00,$00,$02,$28,$A2,$2A,$AA,$AA,$AA,$A2,$28,$A2,$00,$00
        db      $00,$00,$02,$28,$A2,$33,$C5,$21,$4F,$32,$28,$A2,$3F,$C5,$21,$4F
        db      $F2,$28,$A2,$3F,$C5,$21,$4F,$F2,$28,$A2,$3F,$C5,$21,$4F,$F2,$28
        db      $A2,$3F,$F1,$21,$3F,$F2,$28,$A2,$3F,$F1,$21,$3F,$F2,$28,$A2,$00
        db      $00,$00,$00,$02,$28,$A2,$AA,$AA,$AA,$AA,$AA,$28,$80,$00,$00,$00
        db      $00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55,$55,$55,$55
        db      $48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00,$00,$00,$08,$AA
        db      $2A,$AA,$8A,$AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00
        db      $00,$00,$00,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$A3,$00,$00,$00,$00
        db      $03,$28,$A3,$25,$16,$32,$51,$63,$28,$A3,$25,$96,$32,$59,$63,$28
        db      $A3,$26,$16,$32,$5A,$63,$28,$A3,$26,$98,$30,$96,$A3,$28,$A3,$29
        db      $62,$32,$25,$A3,$28,$A3,$25,$62,$32,$25,$63,$28,$A3,$25,$8A,$32
        db      $89,$63,$28,$A3,$00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$FF,$FF,$F3
        db      $28,$A3,$00,$00,$00,$00,$03,$28,$A3,$21,$8A,$32,$89,$23,$28,$A3
        db      $29,$4A,$32,$85,$A3,$28,$A3,$29,$4A,$32,$85,$63,$28,$A3,$25,$4A
        db      $32,$85,$63,$28,$A3,$26,$62,$32,$26,$63,$28,$A3,$26,$62,$32,$16
        db      $63,$28,$A3,$00,$00,$00,$00,$03,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28
        db      $80,$00,$00,$00,$00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55
        db      $55,$55,$55,$55,$48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00
        db      $00,$00,$08,$AA,$2A,$AA,$8A,$AA,$A2,$A8
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 7 bytes/row = 28 pixels, 28 rows; 196 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_09:
        db      $1A,$1B,$07,$1C    ; X reference, Y reference, source-byte width, height
        db      $AF,$C4,$00,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$A0,$00,$00,$00
        db      $00,$00,$28,$A2,$AA,$AA,$AA
        db      $AA,$AA,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$19,$99,$21
        db      $99,$92,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$2A,$AA,$AA
        db      $AA,$A2,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$2B,$AA,$22
        db      $BA,$A2,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$AA,$AA,$AA
        db      $AA,$AA,$28,$80,$00,$00,$00
        db      $00,$00,$08,$8F,$FF,$FF,$FF
        db      $FF,$FF,$C8,$85,$55,$55,$55
        db      $55,$55,$48,$85,$55,$55,$55
        db      $55,$55,$48,$80,$00,$00,$00
        db      $00,$00,$08,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00
        db      $00,$00,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$A3,$00,$00,$00,$00,$03
        db      $28,$A3,$3F,$FF,$33,$FF,$F3,$28,$A3,$3F,$FF,$33,$FF,$F3,$28,$A3
        db      $3F,$FF,$33,$FF,$F3,$28,$A3,$3F,$FF,$33,$FF,$F3,$28,$A3,$3F,$FF
        db      $33,$FF,$F3,$28,$A3,$3F,$FF,$33,$FF,$F3,$28,$A3,$3F,$FF,$33,$FF
        db      $F3,$28,$A3,$00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$FF,$FF,$F3,$28
        db      $A3,$00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$33,$FF,$F3,$28,$A3,$3F
        db      $FF,$33,$FF,$F3,$28,$A3,$2B,$AA,$32,$BA,$A3,$28,$A3,$2B,$AA,$32
        db      $BA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3
        db      $28,$A3,$00,$00,$00,$00,$03,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$80
        db      $00,$00,$00,$00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55
        db      $55,$55,$55,$48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00,$00
        db      $00,$08,$AA,$2A,$AA,$8A,$AA,$A2,$A8
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 7 bytes/row = 28 pixels, 28 rows; 196 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_10:
        db      $1A,$1B,$07,$1C    ; X reference, Y reference, source-byte width, height
        db      $AF,$C4,$00,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$A0,$00,$00,$00
        db      $00,$00,$28,$A2,$AA,$AA,$AA
        db      $AA,$AA,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$1F,$FF,$21
        db      $FF,$F2,$28,$A2,$1F,$FF,$21
        db      $FF,$F2,$28,$A2,$05,$55,$20
        db      $55,$52,$28,$A2,$1F,$FF,$21
        db      $FF,$F2,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$2A,$AA,$AA
        db      $AA,$A2,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$17,$55,$21
        db      $65,$52,$28,$A2,$3A,$55,$22
        db      $AA,$52,$00,$94,$A5,$85,$22
        db      $AA,$50,$00,$97,$55,$45,$21
        db      $A9,$40,$D0,$A3,$15,$06,$3B
        db      $21,$30,$00,$A3,$C0,$2A,$BF
        db      $33,$30,$00,$A0,$CF,$22,$BF
        db      $FC,$32,$08,$A0,$CF,$3E,$CF
        db      $F2,$32,$28,$80,$00,$00,$00
        db      $00,$00,$08,$8F,$FF,$FF,$FF
        db      $FF,$FF,$C8,$85,$55,$55,$55
        db      $55,$55,$48,$85,$55,$55,$55
        db      $55,$55,$48,$80,$00,$00,$00
        db      $00,$00,$08,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00,$00
        db      $00,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$A3,$00,$00,$00,$00,$03,$28
        db      $A3,$15,$55,$31,$55,$53,$28,$A3,$1F,$FF,$31,$FF,$F3,$28,$A3,$1F
        db      $FF,$31,$FF,$F3,$28,$A3,$15,$55,$31,$55,$53,$28,$A3,$1F,$FF,$31
        db      $FF,$F3,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3
        db      $28,$A3,$00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$FF,$FF,$F3,$28,$A3
        db      $00,$00,$00,$00,$03,$28,$A3,$2B,$AA,$32,$AA,$A3,$28,$A3,$3F,$EA
        db      $32,$AA,$A3,$EC,$BC,$FF,$CA,$32,$AA,$A3,$A8,$BD,$FB,$CA,$32,$BA
        db      $8E,$E8,$A2,$3F,$0A,$16,$32,$2E,$B8,$A2,$40,$3A,$AA,$11,$13,$EC
        db      $A0,$46,$22,$96,$98,$13,$38,$A0,$46,$16,$4A,$53,$13,$28,$80,$00
        db      $00,$00,$00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55,$55
        db      $55,$55,$48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00,$00,$00
        db      $08,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$1A,$1B,$07,$1C,$AF,$C4,$00,$AA
        db      $2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00,$00,$00,$28,$A2,$AA,$AA
        db      $AA,$AA,$AA,$28,$A2,$00,$00,$00,$00,$02,$28,$A2,$00,$00,$20,$00
        db      $02,$28,$A2,$03,$00,$20,$30,$02,$28,$A2,$03,$01,$21,$30,$02,$28
        db      $A2,$00,$01,$21,$00,$02,$28,$A2,$00,$05,$21,$40,$02,$28,$A2,$00
        db      $05,$21,$40,$02,$28,$A2,$00,$15,$21,$50,$02,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$2A,$AA,$AA,$AA,$A2,$28,$A2,$00,$00,$00,$00,$02
        db      $28,$A2,$03,$55,$21,$74,$02,$28,$A2,$03,$55,$21,$74,$02,$28,$A2
        db      $03,$55,$21,$74,$02,$28,$A2,$00,$55,$21,$50,$02,$28,$A2,$00,$15
        db      $29,$50,$02,$28,$A2,$00,$05,$21,$40,$02,$28,$A2,$00,$00,$20,$00
        db      $02,$28,$A2,$AA,$AA,$AA,$AA,$AA,$28,$80,$00,$00,$00,$00,$00,$08
        db      $8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55,$55,$55,$55,$48,$85,$55
        db      $55,$55,$55,$55,$48,$80,$00,$00,$00,$00,$00,$08,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00,$00,$00
        db      $28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$A3,$00,$00,$00,$00,$03,$28,$A3
        db      $33,$3F,$33,$3F,$33,$28,$A3,$3F,$FC,$30,$F3,$33,$28,$A3,$3F,$FE
        db      $32,$FF,$F3,$28,$A3,$3F,$F2,$32,$3F,$F3,$28,$A3,$3F,$CA,$32,$8F
        db      $F3,$28,$A3,$3F,$CA,$32,$8F,$F3,$28,$A3,$33,$2A,$32,$A3,$33,$28
        db      $A3,$00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$FF,$FF,$F3,$28,$A3,$00
        db      $00,$00,$00,$03,$28,$A3,$3F,$AA,$32,$B8,$F3,$28,$A3,$3F,$AA,$32
        db      $B8,$F3,$28,$A3,$3F,$AA,$32,$B8,$F3,$28,$A3,$3C,$AA,$32,$A3,$F3
        db      $28,$A3,$3F,$2A,$36,$A3,$F3,$28,$A3,$3F,$CA,$32,$8F,$F3,$28,$A3
        db      $00,$00,$30,$00,$03,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$80,$00,$00
        db      $00,$00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55,$55,$55
        db      $55,$48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00,$00,$00,$08
        db      $AA,$2A,$AA,$8A,$AA,$A2,$A8
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 7 bytes/row = 28 pixels, 28 rows; 196 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_11:
        db      $1A,$1B,$07,$1C    ; X reference, Y reference, source-byte width, height
        db      $AF,$C4,$00,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$A0,$00,$00,$00
        db      $00,$00,$28,$A2,$AA,$AA,$AA
        db      $AA,$AA,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$2A,$AA,$AA
        db      $AA,$A2,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$17,$55,$21
        db      $75,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$15,$55,$21
        db      $55,$52,$28,$A2,$00,$00,$00
        db      $00,$02,$28,$A2,$AA,$AA,$AA
        db      $AA,$AA,$28,$80,$00,$00,$00
        db      $00,$00,$08,$8F,$FF,$FF,$FF
        db      $FF,$FF,$C8,$85,$55,$55,$55
        db      $55,$55,$48,$85,$55,$55,$55
        db      $55,$55,$48,$80,$00,$00,$00
        db      $00,$00,$08,$AA,$2A,$AA,$8A
        db      $AA
        db      $A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$A0,$00,$00,$00,$00,$00,$28
        db      $A3,$FF,$FF,$FF,$FF,$FF,$28,$A3,$00,$00,$00,$00,$03,$28,$A3,$2A
        db      $AA,$32,$AA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2B,$AA,$32
        db      $BA,$A3,$28,$A3,$2B,$AA,$32,$BA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3
        db      $28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3
        db      $00,$00,$00,$00,$03,$28,$A3,$3F,$FF,$FF,$FF,$F3,$28,$A3,$00,$00
        db      $00,$00,$03,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2B,$AA,$32,$BA
        db      $A3,$28,$A3,$2B,$AA,$32,$BA,$A3,$28,$A3,$2B,$AA,$32,$BA,$A3,$28
        db      $A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$2A,$AA,$32,$AA,$A3,$28,$A3,$00
        db      $00,$00,$00,$03,$28,$A3,$FF,$FF,$FF,$FF,$FF,$28,$80,$00,$00,$00
        db      $00,$00,$08,$8F,$FF,$FF,$FF,$FF,$FF,$C8,$85,$55,$55,$55,$55,$55
        db      $48,$85,$55,$55,$55,$55,$55,$48,$80,$00,$00,$00,$00,$00,$08,$AA
        db      $2A,$AA,$8A,$AA,$A2,$A8,$50,$1C,$15,$1F,$AF,$8B,$02,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$02,$AA,$AA,$8A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$A8,$AA,$AA,$A0,$00,$52,$AA,$AA,$8A,$FF,$FF,$EA,$AF,$FF
        db      $EA,$AA,$FF,$FE,$AA,$FF,$FF,$A8,$AA,$AA,$A1,$40,$52,$95,$56,$8A
        db      $EA,$AA,$AA,$BD,$55,$FA,$AB,$D5,$5F,$AA,$EA,$AB,$E8,$A5,$55,$A1
        db      $40,$52,$95,$56,$8A,$DA,$AA,$AA,$F6,$AA,$F6,$AF,$6A,$AF,$6A,$DA
        db      $AB,$D8,$A5,$55,$A1,$40,$52,$95,$56,$8A,$DA,$AA,$AA,$DA,$AA,$B6
        db      $AD,$AA,$AB,$6A,$DA,$AA,$F8,$A5,$55,$A1,$40,$52,$95,$56,$8A,$FF
        db      $FF,$AA,$DA,$AA,$B6,$AD,$AA,$AB,$6A,$DA,$AA,$F8,$A5,$55,$A1,$40
        db      $52,$95,$56,$8A,$EA,$AA,$AA,$DA,$AA,$B6,$AD,$AA,$AB,$6A,$DA,$AA
        db      $F8,$A5,$55,$A1,$40,$52,$95,$56,$8A,$DA,$AA,$AA,$FE,$AA,$F6,$AF
        db      $EA,$AF,$6A,$DA,$AB,$D8,$A5,$55,$A1,$40,$52,$95,$56,$8A,$DA,$AA
        db      $AA,$BF,$FF,$DA,$AB,$FF,$FD,$AA,$DF,$FF,$68,$A5,$55,$A1,$40,$52
        db      $AA,$AA,$8A,$DA,$AA,$AA,$A5,$55,$6A,$AA,$55,$56,$AA,$55,$55,$A8
        db      $AA,$AA,$A1,$40,$52,$AA,$AA,$8A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$A8,$AA,$AA,$A1,$40,$55,$55,$55,$55,$55,$55,$55
        db      $54,$55,$55,$55,$55,$45,$55,$55,$55,$55,$55,$55,$55,$40,$40,$00
        db      $00,$00,$00,$00,$00,$04,$40,$00,$00,$00,$44,$00,$00,$00,$00,$00
        db      $00,$00,$40,$40,$0F,$FF,$FF,$FF,$FF,$F0,$04,$4A,$AA,$AA,$A8,$44
        db      $00,$00,$00,$00,$00,$00,$00,$40,$41,$5E,$AB,$EA,$FB,$FA,$B5,$44
        db      $4A,$AA,$AA,$A8,$44,$15,$45,$56,$55,$55,$55,$50,$40,$45,$5E,$FF
        db      $EE,$FB,$FB,$F5,$44,$4A,$00,$00,$28,$44,$55,$45,$56,$55,$55,$55
        db      $54,$40,$45,$5E,$AB,$AA,$BB,$FA,$B5,$44,$4A,$17,$55,$28,$44,$55
        db      $45,$56,$55,$55,$55,$54,$40,$45,$5F,$FB,$BF,$BB,$FB,$F5,$44,$4A
        db      $15,$55,$28,$44,$55,$A9,$56,$95,$55,$55,$54,$40,$45,$5E,$AB,$BF
        db      $BA,$BA,$B5,$44,$4A,$15,$55,$28,$44,$55,$A9,$55,$65,$55,$55,$54
        db      $40,$45,$5F,$FF,$FF,$FF,$FF,$F5,$44,$4A,$15,$55,$28,$44,$55,$A9
        db      $F5,$6F,$FD,$55,$54,$40,$45,$55,$55,$55,$55,$55,$55,$44,$4A,$15
        db      $55,$28,$44,$55,$A9,$55,$57,$6D,$55,$54,$40,$45,$55,$FF,$55,$55
        db      $55,$55,$44,$4A,$1F,$FD,$14,$44,$55,$A9,$7A,$66,$D5,$55,$54,$40
        db      $45,$55,$FF,$55,$55,$55,$A5,$44,$4A,$1C,$CD,$00,$44,$55,$A9,$56
        db      $A9,$E5,$55,$54,$40,$45,$55,$FF,$D5,$55,$55,$B5,$44,$4A,$1F,$3D
        db      $34,$44,$55,$A9,$55,$67,$D5,$55,$54,$40,$45,$55,$FF,$F5,$55,$55
        db      $A5,$44,$4A,$1C,$CD,$00,$44,$55,$A9,$55,$5B,$95,$55,$54,$40,$45
        db      $55,$FF,$FD,$55,$56,$9A,$44,$4A,$1F,$FD,$14,$44,$55,$A9,$55,$D5
        db      $95,$55,$54,$40,$45,$55,$FF,$FF,$55,$56,$DB,$44,$4A,$15,$55,$28
        db      $44,$57,$6D,$C5,$55,$4D,$75,$D4,$40,$45,$55,$FF,$FF,$55,$56,$9A
        db      $44,$4A,$00,$00,$28,$44,$54,$00,$0F,$FF,$C0,$00,$14,$40,$40,$00
        db      $00,$00,$00,$00,$00,$04,$4A,$AA,$AA,$A8,$44,$00,$00,$00,$00,$00
        db      $00,$00,$40,$55,$55,$55,$55,$55,$55,$55,$54,$4A,$AA,$AA,$A8,$45
        db      $55,$55,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$53,$FF,$FF
        db      $CA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$FF,$FF
        db      $F1,$40,$53,$AA,$AA,$CA,$FF,$FF,$EA,$AF,$FF,$EA,$AA,$FF,$FE,$AA
        db      $FF,$FF,$A8,$EA,$AA,$B1,$40,$53,$BF,$FE,$CA,$FF,$FF,$EA,$BF,$FF
        db      $FA,$AB,$FF,$FF,$AA,$FF,$FF,$E8,$EF,$FF,$B1,$40,$53,$BF,$FE,$CA
        db      $FA,$AA,$AA,$FE,$AA,$FE,$AF,$EA,$AF,$EA,$FA,$AB,$F8,$EF,$FF,$B1
        db      $40,$53,$BF,$FE,$CA,$FA,$AA,$AA,$FA,$AA,$BE,$AF,$AA,$AB,$EA,$FA
        db      $AA,$F8,$EF,$FF,$B1,$40,$53,$BF,$FE,$CA,$FF,$FF,$AA,$FA,$AA,$BE
        db      $AF,$AA,$AB,$EA,$FA,$AA,$F8,$EF,$FF,$B1,$40,$53,$BF,$FE,$CA,$FF
        db      $FF,$AA,$FA,$AA,$BE,$AF,$AA,$AB,$EA,$FA,$AA,$F8,$EF,$FF,$B1,$40
        db      $53,$BF,$FE,$CA,$FA,$AA,$AA,$FE,$AA,$FE,$AF,$EA,$AF,$EA,$FA,$AB
        db      $F8,$EF,$FF,$B1,$40,$53,$BF,$FE,$CA,$FA,$AA,$AA,$BF,$FF,$FA,$AB
        db      $FF,$FF,$AA,$FF,$FF,$E8,$EF,$FF,$B1,$40,$53,$AA,$AA,$CA,$FA,$AA
        db      $AA,$AF,$FF,$EA,$AA,$FF,$FE,$AA,$FF,$FF,$A8,$EA,$AA,$B1,$40,$53
        db      $FF,$FF,$CA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $FF,$FF,$F1,$40,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$AA,$AA,$AA,$AA
        db      $8A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$00,$00,$00,$00,$00
        db      $08,$80,$00,$00,$00,$88,$00,$00,$00,$00,$00,$00,$00,$80,$8F,$FF
        db      $FF,$FF,$FF,$FF,$FC,$08,$8F,$FF,$FF,$FC,$88,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FC,$80,$8E,$AE,$AB,$EA,$FB,$FA,$BA,$88,$8F,$FF,$FF,$FC,$88
        db      $EA,$AA,$AA,$AA,$AA,$AA,$AC,$80,$8A,$AE,$FF,$EE,$FB,$FB,$FA,$88
        db      $8F,$00,$00,$3C,$88,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$80,$8A,$AE,$AB
        db      $AA,$BB,$FA,$BA,$88,$8F,$2B,$AA,$3C,$88,$AA,$AA,$AA,$AA,$AA,$AA
        db      $A8,$80,$8A,$AF,$FB,$BF,$BB,$FB,$FA,$88,$8F,$2A,$AA,$3C,$88,$AA
        db      $A9,$AF,$EA,$AA,$AA,$A8,$80,$8A,$AE,$AB,$BF,$BA,$BA,$BA,$88,$8F
        db      $2A,$AA,$3C,$88,$AA,$A9,$AF,$FA,$AA,$56,$A8,$80,$8A,$AF,$FF,$FF
        db      $FF,$FF,$FA,$88,$8F,$2A,$AA,$3C,$88,$AA,$A9,$FF,$FF,$FD,$65,$A8
        db      $80,$8A,$AA,$AA,$AA,$AA,$AA,$AA,$88,$8F,$2A,$AA,$28,$88,$AA,$A9
        db      $AF,$FA,$A9,$55,$A8,$80,$8A,$A9,$FF,$AA,$AA,$AA,$AA,$88,$8F,$2F
        db      $FE,$28,$88,$AA,$A9,$AF,$FA,$A9,$55,$A8,$80,$8A,$A9,$FF,$6A,$AA
        db      $AA,$AA,$88,$8F,$2F,$FE,$3C,$88,$A9,$A9,$6F,$FE,$A5,$55,$68,$80
        db      $8A,$A9,$FF,$DA,$AA,$AA,$BA,$88,$8F,$2F,$FE,$38,$88,$A9,$A9,$6B
        db      $FA,$A5,$55,$68,$80,$8A,$A9,$FF,$F6,$AA,$AA,$AA,$88,$8F,$2F,$FE
        db      $3C,$88,$A9,$A9,$6A,$AA,$A5,$55,$68,$80,$8A,$A9,$FF,$FD,$AA,$AA
        db      $AA,$88,$8F,$2F,$FE,$28,$88,$A9,$A9,$6A,$AA,$A5,$55,$68,$80,$8A
        db      $A9,$FF,$FF,$6A,$AA,$EB,$88,$8F,$2A,$AA,$28,$88,$AB,$6D,$D5,$55
        db      $5D,$75,$E8,$80,$8A,$A9,$FF,$FF,$6A,$AA,$AA,$88,$8F,$00,$00,$3C
        db      $88,$A9,$55,$5F,$FF,$D5,$55,$68,$80,$80,$00,$00,$00,$00,$00,$00
        db      $08,$8F,$FF,$FF,$FC,$88,$00,$00,$00,$00,$00,$00,$00,$80,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$A8,$8F,$FF,$FF,$FC,$8A,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$80,$35,$1B,$0E,$1E,$AF,$A4,$01,$95,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$60,$95,$00,$00,$9C,$95,$C9,$40,$05
        db      $40,$00,$24,$00,$02,$60,$94,$C0,$00,$90,$95,$09,$30,$01,$4C,$00
        db      $20,$C0,$02,$60,$94,$2A,$AA,$50,$95,$08,$0A,$80,$42,$AA,$90,$6A
        db      $A9,$60,$94,$00,$00,$50,$00,$08,$25,$60,$8C,$00,$20,$00,$01,$60
        db      $95,$00,$03,$20,$00,$08,$15,$50,$80,$00,$28,$00,$0C,$60,$95,$AA
        db      $A8,$20,$AA,$08,$15,$50,$82,$AA,$A6,$AA,$A0,$60,$95,$55,$58,$20
        db      $95,$08,$05,$70,$81,$55,$55,$55,$50,$60,$94,$C0,$00,$20,$95,$0A
        db      $00,$02,$4C,$00,$2C,$00,$00,$60,$94,$00,$00,$9E,$95,$C9,$80,$09
        db      $40,$00,$20,$00,$02,$60,$AA,$AA,$AA,$5A,$95,$A9,$6A,$A5,$6A,$AA
        db      $AA,$AA,$AA,$A0,$55,$55,$55,$55,$45,$55,$55,$55,$55,$55,$55,$55
        db      $55,$50,$40,$00,$00,$00,$44,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $40,$00,$00,$00,$44,$00,$00,$00,$00,$00,$00,$00,$00,$10,$40,$00
        db      $00,$00,$44,$15,$55,$55,$55,$55,$55,$55,$54,$10,$44,$17,$55,$44
        db      $44,$57,$A5,$55,$57,$55,$55,$55,$55,$10,$44,$15,$55,$44,$44,$56
        db      $A5,$55,$73,$D5,$55,$55,$55,$10,$44,$15,$55,$44,$44,$56,$A5,$55
        db      $5F,$F5,$59,$55,$55,$10,$44,$15,$55,$44,$44,$56,$AA,$95,$5F,$F5
        db      $69,$5F,$D5,$10,$40,$00,$00,$00,$44,$56,$AA,$A5,$7F,$96,$99,$5C
        db      $35,$10,$45,$55,$55,$54,$44,$56,$9A,$A5,$FE,$5A,$99,$5C,$35,$10
        db      $40,$00,$00,$00,$44,$55,$55,$55,$E9,$55,$55,$5F,$FD,$10,$40,$15
        db      $55,$40,$44,$50,$00,$01,$51,$50,$00,$5F,$FD,$10,$44,$15,$55,$44
        db      $44,$55,$55,$55,$56,$55,$55,$54,$3D,$10,$44,$15,$55,$44,$44,$55
        db      $55,$55,$56,$55,$55,$40,$01,$10,$44,$15,$7B,$44,$44,$55,$55,$55
        db      $55,$55,$55,$55,$55,$10,$44,$15,$6F,$44,$44,$00,$00,$00,$00,$00
        db      $00,$00,$00,$10,$44,$15,$55,$44,$45,$55,$55,$55,$55,$55,$55,$55
        db      $55,$50,$44,$00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $45,$55,$55,$54,$4A,$2A,$AA,$2A,$AA,$8A,$AA,$8A,$AA,$80,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$FF,$AA,$AA,$FE
        db      $FF,$EF,$EA,$AF,$EA,$AA,$BE,$AA,$AB,$F0,$FE,$EA,$AA,$FA,$FF,$AF
        db      $BA,$AB,$EE,$AA,$BA,$EA,$AB,$F0,$FE,$BF,$FF,$FA,$FF,$AE,$AF,$EA
        db      $EB,$FF,$FA,$FF,$FF,$F0,$FE,$AA,$AA,$FA,$AA,$AE,$BF,$FA,$EE,$AA
        db      $BA,$AA,$AB,$F0,$FF,$AA,$AB,$BA,$AA,$AE,$BF,$FA,$EA,$AA,$BE,$AA
        db      $AE,$F0,$FF,$FF,$FE,$BA,$FF,$AE,$BF,$FA,$EB,$FF,$FF,$FF,$FA,$F0
        db      $FF,$FF,$FE,$BA,$FF,$AE,$AF,$FA,$EB,$FF,$FF,$FF,$FA,$F0,$FE,$EA
        db      $AA,$BA,$FF,$AF,$AA,$AB,$EE,$AA,$BE,$AA,$AA,$F0,$FE,$AA,$AA,$FF
        db      $FF,$EF,$EA,$AF,$EA,$AA,$BA,$AA,$AB,$F0,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$AA,$AA,$AA,$AA,$8A,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$A0,$80,$00,$00,$00,$88,$00,$00,$00,$00,$00
        db      $00,$00,$00,$20,$8F,$FF,$FF,$FC,$88,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$20,$8C,$00,$00,$0C,$88,$EA,$AA,$AA,$AA,$AA,$AA,$AA,$AB,$20
        db      $88,$EB,$AA,$88,$88,$AB,$FA,$AA,$AB,$AA,$AA,$AA,$AA,$20,$88,$EA
        db      $AA,$88,$88,$AB,$FA,$AA,$B3,$EA,$AA,$AA,$AA,$20,$88,$EA,$AA,$88
        db      $88,$AB,$FA,$AA,$AF,$FA,$AA,$AA,$AA,$20,$88,$EA,$AA,$88,$88,$AB
        db      $FF,$EA,$AF,$FA,$AA,$AA,$AA,$20,$83,$FF,$FF,$C0,$88,$AB,$FF,$FA
        db      $BF,$EA,$AA,$A8,$2A,$20,$8A,$AA,$AA,$A8,$88,$AA,$AA,$AA,$FF,$AA
        db      $AA,$A8,$2A,$20,$80,$FF,$FF,$C0,$88,$AF,$FF,$FE,$FE,$BF,$FF,$EA
        db      $AA,$20,$8C,$EA,$AA,$8C,$88,$A0,$00,$02,$F2,$A0,$00,$AA,$AA,$20
        db      $88,$EA,$AA,$88,$88,$AA,$AE,$AA,$AB,$AA,$EA,$BF,$EA,$20,$88,$EA
        db      $AA,$88,$88,$AA,$AE,$AA,$AB,$AA,$EA,$80,$02,$20,$88,$EA,$BB,$88
        db      $88,$55,$55,$55,$55,$55,$55,$55,$55,$20,$88,$EA,$BF,$88,$88,$00
        db      $00,$00,$00,$00,$00,$00,$00,$20,$88,$EA,$AA,$88,$8A,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$A0,$88,$00,$00,$08,$80,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$8A,$AA,$AA,$A8,$8A,$2A,$AA,$2A,$AA,$8A,$AA,$8A
        db      $AA,$80,$50,$1B,$15,$1E,$AF,$76,$02,$FF,$FC,$3C,$4F,$0F,$FF,$C0
        db      $F0,$54,$F0,$F0,$FF,$FF,$0F,$13,$C3,$FF,$F0,$3F,$FF,$00,$FF,$FC
        db      $3C,$4F,$0F,$FF,$F0,$FC,$14,$F0,$F0,$FF,$FF,$0F,$13,$C3,$FF,$FC
        db      $3F,$FF,$00,$F0,$00,$3C,$4F,$0F,$00,$F0,$FF,$04,$F0,$F0,$03,$C0
        db      $0F,$13,$C3,$C0,$3C,$3C,$00,$00,$F0,$01,$3C,$4F,$0F,$00,$F0,$FF
        db      $C0,$F0,$F1,$53,$C5,$4F,$13,$C3,$C0,$3C,$3C,$00,$00,$FF,$F1,$3C
        db      $4F,$0F,$FF,$F0,$F3,$F0,$F0,$F1,$53,$C5,$4F,$13,$C3,$FF,$FC,$3F
        db      $FF,$00,$FF,$F1,$3C,$4F,$0F,$FF,$C0,$F0,$FC,$F0,$F1,$53,$C5,$4F
        db      $13,$C3,$FF,$F0,$3F,$FF,$00,$F0,$01,$3C,$4F,$0F,$3F,$04,$F0,$3F
        db      $F0,$F1,$53,$C5,$4F,$13,$C3,$CF,$C0,$3C,$00,$00,$F1,$55,$3C,$0F
        db      $0F,$0F,$C0,$F1,$0F,$F0,$F1,$53,$C5,$4F,$03,$C3,$C3,$F0,$3C,$00
        db      $00,$F1,$55,$3F,$FF,$0F,$03,$F0,$F1,$43,$F0,$F1,$53,$C5,$4F,$FF
        db      $C3,$C4,$FC,$3F,$FF,$00,$F1,$55,$0F,$FC,$0F,$14,$F0,$F1,$50,$F0
        db      $F1,$53,$C5,$43,$FF,$03,$C5,$3C,$3F,$FF,$00,$02,$AA,$AA,$AA,$AA
        db      $A0,$05,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40
        db      $52,$AA,$AA,$AA,$AA,$A1,$44,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$40,$52,$80,$00,$00,$00,$61,$44,$55,$55,$5D,$55
        db      $55,$D5,$D5,$D5,$55,$55,$61,$55,$54,$40,$52,$8A,$AA,$AA,$A8,$61
        db      $44,$55,$55,$5D,$55,$55,$15,$15,$15,$55,$55,$FC,$55,$54,$40,$52
        db      $8A,$AA,$AA,$A8,$61,$44,$55,$56,$5D,$65,$55,$55,$95,$55,$55,$55
        db      $FC,$55,$54,$40,$52,$8A,$95,$55,$68,$61,$44,$55,$57,$6E,$75,$55
        db      $55,$95,$55,$55,$55,$55,$6A,$84,$40,$52,$8A,$95,$55,$68,$61,$44
        db      $55,$57,$77,$75,$55,$55,$95,$55,$55,$55,$55,$61,$84,$40,$52,$8A
        db      $95,$55,$68,$61,$44,$55,$56,$F7,$E5,$55,$55,$57,$D5,$55,$55,$55
        db      $61,$84,$40,$52,$8A,$95,$55,$68,$61,$44,$55,$55,$55,$55,$55,$55
        db      $5F,$F5,$55,$54,$00,$2A,$84,$40,$52,$8A,$95,$55,$68,$61,$44,$56
        db      $89,$55,$55,$55,$55,$56,$95,$55,$50,$00,$15,$54,$40,$52,$8A,$95
        db      $55,$68,$61,$44,$58,$00,$55,$55,$55,$55,$56,$95,$55,$50,$00,$15
        db      $54,$40,$52,$8A,$95,$55,$68,$61,$44,$50,$00,$55,$55,$55,$55,$56
        db      $95,$55,$50,$00,$15,$54,$40,$52,$8A,$95,$55,$5C,$61,$44,$50,$00
        db      $00,$00,$00,$04,$AA,$AA,$00,$00,$00,$15,$54,$40,$52,$8A,$55,$55
        db      $74,$61,$44,$58,$00,$F0,$C0,$00,$01,$20,$20,$00,$00,$00,$16,$A8
        db      $40,$52,$8A,$AA,$AA,$80,$61,$44,$56,$00,$00,$00,$00,$01,$61,$61
        db      $00,$00,$00,$16,$08,$40,$52,$8A,$AA,$AA,$A8,$61,$44,$55,$80,$00
        db      $00,$00,$01,$61,$61,$00,$00,$00,$16,$18,$40,$52,$8A,$AA,$AA,$A8
        db      $61,$44,$55,$69,$55,$55,$5A,$41,$61,$61,$00,$00,$00,$16,$18,$40
        db      $52,$8A,$AA,$AA,$A8,$61,$44,$FF,$EB,$FF,$FF,$FA,$FF,$FF,$FF,$F4
        db      $F4,$F1,$FF,$FC,$40,$52,$8A,$AA,$AA,$A8,$61,$44,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$40,$52,$8A,$AA,$AA,$A8,$61
        db      $45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40,$FF
        db      $FC,$7C,$4F,$1F,$FF,$C5,$F0,$54,$F1,$F1,$FF,$FF,$1F,$13,$C7,$FF
        db      $F1,$7F,$FF,$40,$D5,$54,$74,$4D,$1D,$55,$A1,$DC,$14,$D1,$D1,$55
        db      $55,$1D,$13,$47,$55,$58,$75,$55,$40,$D0,$00,$74,$4D,$1D,$00,$91
        db      $D7,$04,$D1,$D1,$03,$40,$1D,$13,$47,$40,$24,$74,$00,$40,$D1,$55
        db      $74,$4D,$1D,$14,$91,$D5,$C0,$D1,$D1,$53,$45,$4D,$13,$47,$45,$24
        db      $74,$55,$40,$DF,$F1,$74,$4D,$1D,$FF,$D1,$D1,$70,$D1,$D1,$53,$45
        db      $4D,$13,$47,$7F,$F4,$77,$FF,$40,$D5,$51,$74,$4D,$1D,$55,$81,$D0
        db      $5C,$D1,$D1,$53,$45,$4D,$13,$47,$55,$50,$75,$55,$40,$D0,$01,$74
        db      $4D,$1D,$27,$05,$D1,$17,$D1,$D1,$53,$45,$4D,$13,$47,$49,$C1,$74
        db      $00,$40,$D1,$55,$74,$0D,$1D,$09,$C1,$D1,$45,$D1,$D1,$53,$45,$4D
        db      $03,$47,$42,$70,$74,$55,$40,$D1,$55,$77,$F6,$1D,$12,$71,$D1,$51
        db      $51,$D1,$53,$45,$4D,$FD,$87,$44,$9C,$77,$FF,$40,$D1,$55,$15,$54
        db      $1D,$14,$50,$D1,$54,$51,$D1,$53,$45,$41,$55,$17,$45,$14,$75,$55
        db      $40,$03,$FF,$FF,$FF,$FF,$F0,$0A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$80,$53,$AA,$AA,$AA,$AA,$B1,$48,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$53,$80,$00,$00,$00
        db      $F1,$48,$AA,$AA,$AE,$AA,$AA,$EA,$EA,$EA,$AA,$AA,$B2,$AA,$A8,$80
        db      $53,$8F,$FF,$FF,$FC,$F1,$48,$AA,$AB,$AE,$BA,$AA,$EA,$EA,$EA,$AA
        db      $AA,$FC,$AA,$A8,$80,$53,$8F,$AA,$AA,$BC,$F1,$48,$AA,$AB,$AE,$BA
        db      $AA,$EA,$EA,$EA,$AA,$AA,$FC,$AA,$A8,$80,$53,$8F,$AA,$AA,$FC,$F1
        db      $48,$AA,$AB,$AE,$BA,$AA,$BF,$FF,$AA,$AA,$AA,$AA,$BF,$C8,$80,$53
        db      $8F,$AA,$AA,$FC,$F1,$48,$AA,$AB,$BB,$BA,$AA,$AA,$EA,$AA,$AA,$AA
        db      $AA,$B2,$C8,$80,$53,$8F,$AA,$AA,$FC,$F1,$48,$AA,$AA,$FB,$EA,$AA
        db      $AA,$AB,$EA,$AA,$AA,$AA,$B2,$C8,$80,$53,$8F,$AA,$AA,$FC,$F1,$48
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AF,$FA,$AA,$AB,$FF,$3F,$C8,$80,$53,$8F
        db      $AA,$AA,$FC,$F1,$48,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AF,$FF
        db      $EA,$A8,$80,$53,$8F,$AA,$AA,$FC,$F1,$48,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AF,$F3,$EA,$A8,$80,$53,$8F,$AA,$AA,$FC,$F1,$48,$AA
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AF,$F3,$EA,$A8,$80,$53,$8F,$AA
        db      $AA,$FC,$F1,$48,$AA,$AA,$AA,$AA,$AA,$A8,$FF,$FF,$CF,$C0,$03,$EA
        db      $A8,$80,$53,$8F,$FF,$FF,$FC,$F1,$48,$AA,$AA,$FA,$EA,$AA,$AA,$30
        db      $30,$CF,$CC,$FF,$EB,$FC,$80,$53,$8F,$FF,$FF,$C0,$F1,$48,$AA,$AA
        db      $AA,$AA,$AA,$AA,$B2,$B2,$C0,$0C,$FF,$EB,$0C,$80,$53,$8F,$FF,$FF
        db      $FC,$F1,$48,$AA,$80,$00,$00,$00,$2A,$B2,$B2,$CF,$CC,$FF,$EB,$2C
        db      $80,$53,$8F,$FF,$FF,$FC,$F1,$48,$AA,$BE,$AA,$AA,$AF,$82,$B2,$B2
        db      $00,$00,$00,$2B,$2C,$80,$53,$8F,$FF,$FF,$FC,$F1,$48,$AA,$BE,$AA
        db      $AA,$AF,$AA,$AA,$AA,$AF,$AF,$AF,$AA,$A8,$80,$53,$8F,$FF,$FF,$FC
        db      $F1,$48,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80
        db      $53,$8F,$FF,$FF,$FC,$F1,$4A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$80,$35,$1C,$0E,$1F,$AF,$B2,$01,$FF,$DF,$FF,$FF
        db      $FF,$FF,$FF,$FD,$FF,$FF,$FF,$FF,$FF,$F0,$FF,$4F,$F5,$55,$FF,$D5
        db      $7F,$F4,$FF,$D5,$5F,$D5,$55,$F0,$FF,$43,$F4,$00,$7F,$40,$3F,$F4
        db      $3F,$D0,$07,$D0,$00,$F0,$FD,$33,$F4,$FC,$3D,$3F,$CF,$D3,$3F,$D3
        db      $C1,$D3,$FF,$F0,$FC,$34,$F4,$FD,$34,$FF,$FF,$C3,$4F,$D3,$D0,$D3
        db      $FF,$F0,$F4,$54,$F4,$54,$34,$FF,$FF,$45,$4F,$D3,$F4,$D1,$55,$F0
        db      $F4,$00,$74,$00,$F4,$7F,$DF,$40,$07,$D3,$F4,$D0,$00,$F0,$D0,$FC
        db      $34,$F4,$7C,$1F,$4D,$0F,$C3,$D3,$D0,$D3,$FF,$F0,$D3,$FD,$34,$FD
        db      $3F,$05,$0D,$3F,$D1,$D1,$43,$D1,$55,$F0,$C3,$FF,$04,$FD,$3F,$C0
        db      $34,$3F,$F0,$D0,$0F,$D0,$00,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$05,$55,$55,$55,$54,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$44,$00,$00,$00,$04,$40,$00,$00
        db      $00,$00,$40,$00,$00,$00,$44,$55,$55,$55,$44,$40,$00,$00,$00,$10
        db      $40,$00,$00,$00,$44,$40,$00,$00,$44,$40,$00,$00,$00,$10,$40,$00
        db      $00,$00,$44,$40,$00,$00,$44,$40,$00,$05,$40,$10,$4A,$AA,$A0,$00
        db      $44,$40,$00,$00,$44,$40,$00,$00,$54,$10,$48,$00,$20,$00,$44,$40
        db      $00,$00,$04,$40,$00,$00,$15,$10,$48,$55,$20,$00,$44,$40,$00,$01
        db      $44,$40,$02,$80,$05,$10,$48,$55,$20,$00,$44,$40,$04,$01,$44,$40
        db      $02,$00,$05,$10,$48,$55,$20,$00,$44,$40,$00,$01,$44,$40,$0C,$00
        db      $05,$10,$48,$00,$20,$00,$44,$40,$00,$01,$44,$40,$07,$D0,$05,$10
        db      $4A,$AA,$A0,$00,$44,$40,$00,$00,$04,$40,$0F,$34,$15,$10,$4A,$AA
        db      $A0,$00,$44,$40,$00,$00,$44,$40,$0F,$0D,$55,$10,$49,$55,$60,$00
        db      $44,$40,$00,$00,$44,$40,$00,$01,$55,$10,$48,$00,$20,$00,$44,$40
        db      $00,$00,$44,$40,$00,$00,$55,$10,$48,$00,$20,$00,$44,$40,$00,$00
        db      $44,$40,$00,$00,$55,$10,$48,$00,$00,$00,$44,$40,$00,$00,$44,$40
        db      $00,$00,$55,$10,$55,$55,$55,$55,$44,$40,$00,$00,$44,$55,$55,$55
        db      $55,$50,$00,$00,$00,$00,$04,$55,$55,$55,$44,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$04,$00,$00,$00,$04,$00,$00,$00,$00,$00,$55,$79
        db      $55,$55,$55,$55,$55,$57,$95,$55,$55,$55,$55,$50,$55,$E9,$5F,$FF
        db      $55,$7F,$D5,$5E,$95,$7F,$F5,$7F,$FF,$50,$55,$E9,$5E,$AA,$D5,$EA
        db      $95,$5E,$95,$7A,$AD,$7A,$AA,$90,$57,$AA,$5E,$AA,$97,$AA,$A9,$7A
        db      $A5,$7A,$AB,$7A,$AA,$90,$56,$AE,$5E,$97,$9E,$A5,$59,$6A,$E5,$7A
        db      $7A,$B9,$55,$50,$5E,$FE,$9E,$FE,$9E,$95,$55,$EF,$E9,$7A,$5E,$BB
        db      $FF,$50,$5E,$AA,$DE,$AA,$9E,$D5,$75,$EA,$AD,$7A,$5E,$BA,$AA,$90
        db      $7A,$AA,$AE,$AE,$E6,$B5,$EB,$AA,$AA,$7A,$7A,$BA,$AA,$90,$7A,$57
        db      $AE,$97,$A6,$AF,$AB,$A5,$7B,$7B,$EA,$7B,$FF,$50,$69,$55,$AE,$97
        db      $A5,$AA,$AE,$95,$5A,$BA,$A9,$7A,$AA,$90,$69,$55,$66,$95,$A5,$6A
        db      $9A,$55,$56,$9A,$A5,$5A,$AA,$90,$00,$00,$00,$00,$0A,$AA,$AA,$AA
        db      $A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$88,$00,$00,$00,$08,$80
        db      $00,$00,$00,$00,$80,$00,$00,$00,$88,$AA,$AA,$AA,$88,$80,$00,$00
        db      $00,$20,$80,$00,$00,$00,$88,$80,$00,$00,$88,$80,$00,$00,$00,$20
        db      $80,$00,$00,$00,$88,$8F,$FF,$FC,$88,$80,$00,$0F,$C0,$20,$8A,$AA
        db      $A0,$00,$88,$8F,$FF,$FC,$88,$80,$00,$00,$FC,$20,$88,$00,$20,$00
        db      $88,$80,$00,$00,$08,$80,$00,$00,$3F,$20,$88,$AA,$20,$00,$88,$80
        db      $00,$02,$88,$80,$03,$C0,$0F,$20,$88,$AA,$20,$00,$88,$80,$0C,$02
        db      $88,$80,$03,$00,$0F,$20,$88,$AA,$20,$00,$88,$80,$00,$02,$88,$80
        db      $0C,$00,$0F,$20,$88,$00,$20,$00,$88,$80,$00,$02,$88,$80,$07,$D0
        db      $0F,$20,$8A,$AA,$A0,$00,$88,$80,$00,$00,$08,$80,$0F,$34,$3F,$20
        db      $8B,$FF,$E0,$00,$88,$80,$00,$00,$88,$80,$0F,$0D,$FF,$20,$8B,$FF
        db      $E0,$00,$88,$80,$00,$00,$88,$80,$00,$03,$FF,$20,$88,$00,$20,$00
        db      $88,$80,$00,$00,$88,$80,$0F,$00,$FF,$20,$88,$00,$20,$00,$88,$80
        db      $00,$00,$88,$80,$03,$00,$FF,$20,$88,$00,$00,$00,$88,$80,$00,$00
        db      $88,$80,$03,$00,$FF,$20,$AA,$AA,$AA,$AA,$88,$80,$00,$00,$88,$AA
        db      $AA,$AA,$AA,$A0,$00,$00,$00,$00,$08,$AA,$AA,$AA,$88,$00,$00,$00
        db      $00,$00,$55,$55,$55,$55,$48,$00,$00,$00,$08,$55,$55,$55,$55,$50
        db      $35,$12,$0E,$13,$AF,$0A,$01,$00,$00,$00,$00,$00,$00,$3C,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$D5,$55,$55,$55,$55,$54,$00
        db      $00,$00,$00,$00,$00,$00,$01,$65,$00,$56,$55,$55,$55,$00,$00,$00
        db      $00,$00,$00,$00,$05,$65,$D4,$16,$55,$69,$55,$40,$00,$00,$00,$00
        db      $00,$00,$05,$65,$95,$16,$55,$59,$D5,$40,$00,$00,$00,$00,$00,$00
        db      $15,$65,$90,$16,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15,$65
        db      $40,$06,$55,$5A,$95,$50,$00,$00,$00,$05,$55,$55,$55,$55,$50,$15
        db      $55,$55,$55,$55,$55,$57,$20,$45,$55,$55,$55,$75,$00,$35,$55,$57
        db      $D5,$55,$55,$55,$00,$45,$55,$55,$55,$55,$00,$25,$55,$54,$95,$55
        db      $55,$57,$20,$45,$55,$55,$55,$44,$01,$55,$55,$55,$55,$55,$55,$57
        db      $00,$05,$50,$00,$55,$51,$55,$55,$55,$55,$55,$55,$55,$55,$20,$0E
        db      $90,$00,$05,$54,$44,$55,$55,$55,$54,$00,$01,$55,$00,$01,$40,$00
        db      $05,$55,$55,$55,$55,$55,$50,$00,$00,$58,$00,$74,$40,$00,$01,$54
        db      $44,$55,$55,$55,$50,$00,$00,$13,$F0,$00,$81,$D4,$00,$55,$55,$55
        db      $55,$55,$40,$1D,$40,$11,$10,$54,$00,$50,$00,$00,$00,$00,$00,$00
        db      $00,$05,$00,$01,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$7C,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FC,$00,$00,$00,$00,$00,$00,$00
        db      $02,$FA,$00,$AF,$AA,$AA,$AE,$00,$00,$00,$00,$00,$00,$00,$0A,$FA
        db      $40,$2F,$AA,$FF,$AE,$80,$00,$00,$00,$00,$00,$00,$0A,$FA,$C0,$EF
        db      $AA,$8F,$EF,$80,$00,$00,$00,$00,$00,$00,$2A,$FA,$80,$2F,$AA,$0F
        db      $EF,$A0,$00,$00,$00,$00,$00,$00,$2A,$FA,$2A,$8F,$AA,$8A,$AF,$F0
        db      $00,$00,$00,$0F,$FF,$FF,$FF,$7F,$FA,$3D,$FF,$FF,$F7,$FF,$FF,$FF
        db      $20,$8F,$FF,$FF,$FF,$70,$AA,$3D,$FF,$FF,$F7,$FF,$FF,$FE,$00,$8F
        db      $FF,$FF,$FF,$40,$A8,$7D,$FF,$FD,$F7,$FF,$FF,$FF,$20,$8F,$FF,$FF
        db      $FF,$40,$03,$FD,$FF,$FF,$F7,$FF,$FF,$FF,$00,$0F,$F0,$00,$FF,$73
        db      $FF,$FD,$FF,$FF,$F7,$FF,$FF,$FE,$20,$0F,$F0,$00,$0F,$7C,$CC,$FD
        db      $FF,$FF,$F4,$00,$03,$FE,$00,$03,$C0,$54,$0F,$7F,$FF,$FD,$FF,$FF
        db      $F0,$40,$00,$FF,$00,$B8,$C0,$54,$43,$7C,$CC,$FD,$FF,$FF,$F1,$05
        db      $44,$33,$F0,$FC,$C5,$D4,$50,$7F,$FF,$FD,$FF,$FF,$C5,$5D,$44,$32
        db      $E0,$A8,$15,$51,$54,$00,$00,$00,$00,$00,$05,$55,$15,$02,$A0,$00
        db      $05,$55,$50,$00,$00,$00,$00,$00,$01,$55,$54,$00,$00,$00,$01,$55
        db      $40,$00,$00,$00,$00,$00,$00,$55,$50,$00,$00,$1A,$1C,$07,$1F,$AF
        db      $D9,$00,$55,$55,$55,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00
        db      $2A,$AA,$2A,$AA,$A2,$AA,$A8,$2A,$AA,$2A,$AA,$A2,$AA,$A8,$00,$00
        db      $00,$00,$00,$00,$00,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$AA,$2A,$AA,$8A
        db      $AA,$A2,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$2A,$AA,$A2,$AA
        db      $A0,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$00,$00,$00,$00,$00,$00,$00,$AA
        db      $2A,$AA,$8A,$AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$00,$00,$00
        db      $00,$00,$00,$00,$2A,$AA,$8A,$AA,$A2,$AA,$A8,$2A,$AA,$8A,$AA,$A2
        db      $AA,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$2A,$AA,$8A,$AA,$A2,$A8
        db      $AA,$2A,$AA,$8A,$AA,$A2,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$AA
        db      $2A,$AA,$A2,$AA,$A0,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$2A,$AA,$8A,$AA,$A8,$A8,$AA,$2A,$AA,$8A,$AA,$A8
        db      $A8,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$AA
        db      $AA,$2A,$AA,$A2,$AA,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55
        db      $55,$54,$00,$00,$00,$00,$00,$00,$00,$2A,$AA,$2A,$AA,$A2,$AA,$A8
        db      $2A,$AA,$2A,$AA,$A2,$AA,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$2A
        db      $AA,$8A,$AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$AA,$AA,$2A,$AA,$A2,$AA
        db      $A0,$00,$00,$00,$00,$00,$00,$00,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$AA
        db      $2A,$AA,$8A,$AA,$A2,$A8,$00,$00,$00,$00,$00,$00,$00,$2A,$AA,$8A
        db      $AA,$A2,$AA,$A8,$2A,$AA,$8A,$AA,$A2,$AA,$A8,$00,$00,$00,$00,$00
        db      $00,$00,$AA,$2A,$AA,$8A,$AA,$A2,$A8,$AA,$2A,$AA,$8A,$AA,$A2,$A8
        db      $00,$00,$00,$00,$00,$00,$00,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$AA,$AA
        db      $2A,$AA,$A2,$AA,$A0,$00,$00,$00,$00,$00,$00,$00,$AA,$2A,$AA,$8A
        db      $AA,$A8,$A8,$AA,$2A,$AA,$8A,$AA,$A8,$A8,$00,$00,$00,$00,$00,$00
        db      $00,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$AA,$AA,$2A,$AA,$A2,$AA,$A0,$00
        db      $00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$54,$55,$55,$55
        db      $55,$55,$55,$54,$1A,$0D,$07,$0C,$1F,$24,$35,$55,$55,$55,$55,$55
        db      $55,$54,$65,$96,$59,$65,$96,$59,$64,$CF,$3C,$F3,$CF,$3C,$F3,$CC
        db      $00,$00,$00,$64,$00,$00,$00,$FF,$FF,$1A,$8A,$93,$FF,$FC,$DD,$DC
        db      $29,$FD,$A0,$DD,$DC,$00,$00,$6E,$02,$EC,$00,$00,$55,$54,$CE,$02
        db      $CC,$55,$54,$FF,$FC,$29,$FD,$A0,$FF,$FC,$00,$00,$3A,$8A,$B0,$00
        db      $00,$AA,$AA,$00,$EC,$02,$AA,$A8,$FF,$FF,$FC,$10,$FF,$FF,$FC,$14
        db      $09,$04,$0C,$1F,$2D,$3E,$00,$04,$00,$00,$00,$66,$80,$00,$00,$00
        db      $00,$00,$02,$AA,$A0,$00,$00,$00,$00,$00,$00,$88,$80,$00,$04,$77
        db      $88,$00,$4C,$BB,$88,$80,$0C,$BB,$8C,$00,$00,$BB,$80,$00,$00,$00
        db      $00,$00,$01,$AA,$A0,$00,$13,$1F,$03,$22,$AF,$66,$00,$00,$0F,$00
        db      $00,$FF,$F0,$00,$00,$00,$FF,$3F,$C0,$0F,$3F,$C0,$23,$3F,$C0,$23
        db      $3F,$C0,$00,$3F,$C0,$00,$3F,$C0,$FF,$3F,$C0,$0F,$3F,$C0,$13,$3F
        db      $C0,$13,$3F,$C0,$00,$3F,$C0,$00,$3F,$C0,$FF,$3F,$C0,$0F,$3F,$C0
        db      $33,$3F,$C0,$33,$3F,$C0,$00,$3F,$C0,$00,$00,$00,$00,$0F,$00,$00
        db      $0F,$00,$00,$0F,$00,$00,$0F,$00,$00,$0F,$00,$00,$0F,$00,$00,$0F
        db      $00,$00,$0F,$00,$00,$0F,$00,$00,$0F,$00,$00,$00,$00,$00,$3F,$C0
        db      $03,$FF,$FC,$00,$05,$00,$00,$55,$50,$00,$00,$00,$AA,$2A,$80,$0A
        db      $2A,$80,$22,$2A,$80,$22,$2A,$80,$00,$2A,$80,$00,$2A,$80,$AA,$2A
        db      $80,$0A,$2A,$80,$32,$2A,$80,$32,$2A,$80,$00,$2A,$80,$00,$2A,$80
        db      $AA,$2A,$80,$0A,$2A,$80,$12,$2A,$80,$12,$2A,$80,$00,$2A,$80,$00
        db      $00,$00,$00,$0A,$00,$00,$06,$00,$00,$0A,$00,$00,$06,$00,$00,$0A
        db      $00,$00,$06,$00,$00,$0A,$00,$00,$06,$00,$00,$0A,$00,$00,$06,$00
        db      $00,$00,$00,$00,$25,$40,$02,$AA,$A8,$CF,$2A,$01,$09,$01,$6D,$FD
        db      $EF,$2B,$12,$01,$38,$09,$01,$FF,$F2,$32,$05,$09,$01,$FF,$F2,$53
        db      $01,$F2,$2A,$09,$01,$F0,$00,$09,$01,$D8,$00,$09,$01,$E0,$00,$71
        db      $2B,$09,$01,$80,$00,$35,$2B,$12,$01,$0F,$09,$01,$AF,$00,$2E,$2B
        db      $09,$01,$FF,$F2,$53,$01,$12,$01,$20,$08,$02,$EA,$03,$0A,$6B,$12
        db      $01,$08,$09,$01,$A8,$00,$2E,$2B,$09,$01,$FF,$F2,$53,$01,$AB,$01
        db      $AB,$01,$AB,$01,$A8,$2B,$09,$01,$FF,$F2,$36,$01,$44,$05,$53,$01
        db      $12,$01,$10,$08,$02,$EA,$03,$CD,$6A,$8C,$2B,$FD,$00,$CF,$2A,$01
        db      $09,$01,$3D,$FD,$EF,$2B,$12,$01,$40,$09,$01,$FE,$F2,$32,$05,$12
        db      $01,$00,$12,$01,$00,$2E,$2B,$12,$01,$32,$A8,$2B,$09,$01,$FE,$F2
        db      $53,$01,$F2,$2A,$09,$01,$D8,$00,$09,$01,$E8,$00,$09,$01,$C0,$00
        db      $71,$2B,$09,$01,$80,$00,$35,$2B,$12,$01,$0A,$09,$01,$AA,$00,$2E
        db      $2B,$09,$01,$FE,$F2,$53,$01,$AB,$01,$AB,$01,$AB,$01,$A8,$2B,$09
        db      $01,$FE,$F2,$36,$01,$44,$05,$53,$01,$12,$01,$20,$08,$02,$EA,$03
        db      $4E,$6B,$8C,$2B,$FD,$00,$CF,$BB,$6A,$2F,$6B,$FD,$00,$0D,$06,$06
        db      $0F,$03,$07,$00,$0F,$00
; -----------------------------------------------------------------------------
; CITY_OBJECT_COUNT native 2-bpp image
; 1 bytes/row = 4 pixels, 1 rows; 1 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
CITY_OBJECT_COUNT_IMG_12:
        db      $00,$00,$01,$01    ; X reference, Y reference, source-byte width, height
        db      $10
        db      $20,$30,$00,$00,$00
        db      $00,$0D,$06,$06,$0F,$03,$07,$00,$0F,$00,$04,$04,$04,$08,$08,$08
        db      $00,$00,$00,$00,$0E,$07,$08,$00,$06,$00,$0A,$0F,$0D,$00,$00,$00
        db      $0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F
; Bank-local copy of TERSE J: push the outer loop index.
CITY_OBJECT_COUNT_OUTER_INDEX:
        ld      l,(ix+6)
        ld      h,(ix+7)
        push    hl
        jp      (iy)
        db      $00,$00,$90,$BA,$FF,$CE,$FF,$00,$00
        db      $00,$00,$00,$90,$0A,$00,$CE,$FF,$00,$00,$00,$00,$00,$90,$64,$00
        db      $CE,$FF,$00,$00,$00,$E9,$6B,$F3,$6B,$FD,$6B,$34,$42,$D4,$42,$D4
        db      $42,$94,$41,$14,$44,$34,$42,$34,$42,$74,$43,$14,$44,$74,$43,$74
        db      $43,$D4,$42,$94,$41,$34,$42,$B4,$44,$34,$42,$54,$45,$74,$43,$74
        db      $43,$34,$42,$B4,$44,$34,$42,$D4,$42,$74,$43,$14,$44,$14,$44,$34
        db      $42,$74,$43,$34,$42,$F4,$40,$94,$41,$D4,$42,$54,$45,$B4,$44,$B4
        db      $44,$B4,$44,$A8,$6B,$A8,$6B,$B8,$54,$A8,$6B,$A8,$6B,$17,$62,$B1
        db      $69,$A8,$6B,$A8,$6B,$24,$5D,$9D,$67,$0B,$50,$0B,$50,$0B,$50,$A8
        db      $6B,$7C,$4E,$7C,$4E,$A8,$6B,$0B,$50,$7C,$4E,$29,$53,$29,$53,$0B
        db      $50,$0B,$50,$0B,$50,$A8,$6B,$9A,$51,$9A,$51,$A8,$6B,$29,$53,$29
        db      $53,$29,$53,$29,$53,$56,$69,$7C,$4E,$7C,$4E,$A8,$6B,$56,$69,$56
        db      $69,$A8,$6B,$56,$69,$56,$69,$56,$69,$56,$69,$A8,$6B,$56,$69,$56
        db      $69,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8
        db      $6B,$A8,$6B,$D5,$59,$A8,$6B,$A8,$6B,$24,$5D,$B1,$69,$A8,$6B,$A8
        db      $6B,$B8,$54,$A8,$6B,$17,$62,$7C,$4E,$7C,$4E,$9A,$51,$7C,$4E,$7C
        db      $4E,$A8,$6B,$0B,$50,$0B,$50,$0B,$50,$29,$53,$29,$53,$ED,$4C,$29
        db      $53,$7C,$4E,$0B,$50,$0B,$50,$A8,$6B,$29,$53,$ED,$4C,$56,$69,$ED
        db      $4C,$ED,$4C,$56,$69,$9A,$51,$9A,$51,$9A,$51,$56,$69,$A8,$6B,$7C
        db      $4E,$7C,$4E,$A8,$6B,$ED,$4C,$ED,$4C,$A8,$6B,$56,$69,$56,$69,$56
        db      $69,$A8,$6B,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$56,$69,$56,$69,$9D
        db      $67,$A8,$6B,$A8,$6B,$24,$5D,$B1,$69,$A8,$6B,$17,$62,$A8,$6B,$A8
        db      $6B,$D5,$59,$E8,$69,$ED,$4C,$29,$53,$7C,$4E,$7C,$4E,$A8,$6B,$0B
        db      $50,$0B,$50,$A8,$6B,$29,$53,$29,$53,$A8,$6B,$0B,$50,$0B,$50,$56
        db      $69,$56,$69,$A8,$6B,$7C,$4E,$9A,$51,$A8,$6B,$56,$69,$9A,$51,$A8
        db      $6B,$0B,$50,$0B,$50,$A8,$6B,$A8,$6B,$A8,$6B,$56,$69,$7C,$4E,$A8
        db      $6B,$A8,$6B,$9A,$51,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$A8,$6B,$A8
        db      $6B,$A8,$6B,$56,$69,$A8,$6B,$A8,$6B,$56,$69,$A8,$6B,$9D,$67,$9D
        db      $67,$A8,$6B,$A8,$6B,$24,$5D,$B1,$69,$A8,$6B,$17,$62,$A8,$6B,$A8
        db      $6B,$D5,$59,$0B,$50,$0B,$50,$56,$69,$7C,$4E,$7C,$4E,$A8,$6B,$29
        db      $53,$ED,$4C,$A8,$6B,$0B,$50,$0B,$50,$7C,$4E,$7C,$4E,$A8,$6B,$29
        db      $53,$ED,$4C,$A8,$6B,$9A,$51,$56,$69,$A8,$6B,$7C,$4E,$29,$53,$9A
        db      $51,$56,$69,$A8,$6B,$56,$69,$29,$53,$A8,$6B,$7C,$4E,$A8,$6B,$A8
        db      $6B,$ED,$4C,$0B,$50,$56,$69,$A8,$6B,$A8,$6B,$A8,$6B,$56,$69,$A8
        db      $6B,$56,$69,$A8,$6B,$A8,$6B,$56,$69,$56,$69,$1D,$65,$78,$61,$6D
        db      $69,$6E,$65,$20,$74,$68,$69,$73,$20,$6E,$65,$78,$74,$20,$63,$69
        db      $74,$79,$20,$73,$63,$65,$6E,$65,$20,$24,$68,$6F,$77,$20,$6D,$61
        db      $6E,$79,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
        db      $20,$20,$77,$65,$72,$65,$20,$74,$68,$65,$72,$65,$20,$3F,$50,$81
        db      $50,$81,$80,$80,$70,$80,$60,$81,$60,$81,$80,$80,$C0,$80,$70,$81
        db      $70,$81,$D0,$80,$40,$81,$04,$0F,$FF,$50,$6E,$58,$6E,$60,$6E,$30
        db      $9F,$6D,$55,$6C,$C3,$6C,$31,$6D,$55,$6C,$C3,$6C,$31,$6D,$55,$6C
        db      $C3,$6C,$31,$6D,$9F,$6D,$9F,$6D,$29,$53,$7C,$4E,$0B,$50,$29,$53
        db      $0B,$50,$29,$53,$7C,$4E,$29,$53,$7C,$4E,$0B,$50,$7C,$4E,$0B,$50
CITY_OBJECT_COUNT_PRESENT_RENDER:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LITbyte
        db      $05
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $0B
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      CITY_OBJECT_COUNT_OUTER_INDEX
        dw      XT_LITbyte
        db      $0B
        dw      XT_star
        dw      XT_plus
        dw      XT_2splat
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6E72
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_I
        dw      XT_LITbyte
        db      $1B
        dw      XT_star
        dw      XT_LIT
        dw      $FF85
        dw      XT_plus
        dw      CITY_OBJECT_COUNT_OUTER_INDEX
        dw      XT_LITbyte
        db      $1B
        dw      XT_star
        dw      XT_LITbyte
        db      $4E
        dw      XT_minussign
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LOOP
        dw      XT_LOOP
        dw      XT_LIT
        dw      $6582
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_LIT
        dw      $FF6D
        dw      XT_LIT
        dw      $FF9D
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFA6
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_RETURN

CITY_OBJECT_COUNT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LIT
        dw      $FFEC
        dw      XT_LIT
        dw      $6E0D
        dw      XT_LIT
        dw      $6C07
        dw      XT_LIT
        dw      $6B9F
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $6BB0
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_LIT
        dw      $0064
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      CITY_OBJECT_COUNT_PRESENT_RENDER
        dw      XT_LIT
        dw      $6E68
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_LIT
        dw      $F6DD
        dw      XT_DUP
        dw      XT_BZERO
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FFA0
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $6E2B
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LITbyte
        db      $0C
        dw      XT_LITbyte
        db      $05
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6E8A
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      QUESTION_SLOT_TASK_TABLE_ADDR
        dw      XT_at
        dw      XT_REFRESH_TASK_DELAY
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $CF,$5F,$1C,$43,$1C,$FD,$00,$CF
        db      $99,$15,$A8,$1E,$98,$6B,$09,$01,$A6,$FF,$09,$01,$9D,$FF,$54,$1D
        db      $CF,$1E,$09,$01,$82,$65,$B4,$1C,$14,$1F,$0C,$1E,$09,$01,$54,$01
        db      $5B,$1D,$09,$01,$69,$00,$8A,$6F,$E9,$19,$F3,$1D,$02,$23,$54,$22
        db      $FD,$00,$CF,$99,$15,$A8,$1E,$12,$01,$32,$DF,$1B,$2C,$1A,$09,$01
        db      $6D,$FF,$09,$01,$9D,$FF,$54,$1D,$CF,$1E,$09,$01,$82,$65,$B4,$1C
        db      $14,$1F,$0C,$1E,$09,$01,$54,$01,$5B,$1D,$09,$01,$69,$00,$8A,$6F
        db      $E9,$19,$F3,$1D,$02,$23,$54,$22,$FD,$00,$02,$91,$6F,$C4,$6F

CITY_OBJECT_COUNT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6C0D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      CITY_OBJECT_COUNT_PRESENT_RENDER
        dw      XT_LIT
        dw      $6FFC
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_OBJECT_COUNT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6C25
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_OBJECT_COUNT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6C3D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_OBJECT_COUNT_ACTIONS:
        db      $04    ; action count
        dw      CITY_OBJECT_COUNT_SETUP_ACTION    ; setup action
        dw      CITY_OBJECT_COUNT_CORRECT_ACTION    ; correct answer
        dw      CITY_OBJECT_COUNT_SECOND_ACTION    ; second answer
        dw      CITY_OBJECT_COUNT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 5.
CITY_OBJECT_COUNT_V0_2_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_OBJECT_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 2, 6.
CITY_OBJECT_COUNT_V3_5_T2_6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $03
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_OBJECT_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 3, 7.
CITY_OBJECT_COUNT_V6_8_T3_7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $06
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_OBJECT_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
CITY_OBJECT_COUNT_V9_11_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $09
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_OBJECT_COUNT_ACTIONS
        dw      XT_RETURN
        db      $01,$00,$00,$02,$02,$02,$01,$00,$00
        db      $01,$02,$00,$02,$00,$01,$02,$80,$80,$50,$81,$80,$80,$70,$80,$80
        db      $80,$60,$81,$80,$80,$C0,$80,$D0,$80,$70,$81,$D0,$80,$40,$81,$04
        db      $0F,$FF,$01,$71,$09,$71,$11,$71,$30,$CF,$0E,$1F,$12,$01,$45,$5A
        db      $01,$4C,$01,$12,$01,$47,$60,$01,$36,$01,$9B,$1D,$46,$01,$AA,$1D
        db      $54,$1D,$FD,$00,$02,$61,$20,$02,$62,$20,$02,$63,$20,$A8,$6B,$A8
        db      $6B,$B8,$54,$A8,$6B,$A8,$6B,$17,$62,$B1,$69,$A8,$6B,$A8,$6B,$24
        db      $5D,$9D,$67,$0B,$50,$0B,$50,$0B,$50,$A8,$6B,$7C,$4E,$7C,$4E,$A8
        db      $6B,$0B,$50,$7C,$4E,$29,$53,$29,$53,$0B,$50,$0B,$50,$0B,$50,$A8
        db      $6B,$9A,$51,$9A,$51,$A8,$6B,$56,$69,$29,$53,$29,$53,$29,$53,$56
        db      $69,$7C,$4E,$7C,$4E,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$A8,$6B,$56
        db      $69,$56,$69,$56,$69,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$A8,$6B,$A8
        db      $6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$A8,$6B,$9D,$67,$A8,$6B,$A8
        db      $6B,$24,$5D,$B1,$69,$A8,$6B,$A8,$6B,$B8,$54,$A8,$6B,$A8,$6B,$17
        db      $62,$9A,$51,$9A,$51,$9A,$51,$29,$53,$A8,$6B,$0B,$50,$0B,$50,$0B
        db      $50,$A8,$6B,$29,$53,$ED,$4C,$9A,$51,$9A,$51,$7C,$4E,$7C,$4E,$A8
        db      $6B,$ED,$4C,$ED,$4C,$0B,$50,$A8,$6B,$0B,$50,$0B,$50,$29,$53,$29
        db      $53,$0B,$50,$ED,$4C,$A8,$6B,$9A,$51,$9A,$51,$9A,$51,$A8,$6B,$29
        db      $53,$29,$53,$56,$69,$56,$69,$56,$69,$56,$69,$A8,$6B,$56,$69,$56
        db      $69,$56,$69,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$D5,$59,$B1,$69,$9D
        db      $67,$A8,$6B,$A8,$6B,$B8,$54,$9D,$67,$A8,$6B,$A8,$6B,$17,$62,$29
        db      $53,$7C,$4E,$A8,$6B,$0B,$50,$0B,$50,$0B,$50,$ED,$4C,$ED,$4C,$A8
        db      $6B,$29,$53,$29,$53,$0B,$50,$0B,$50,$A8,$6B,$56,$69,$0B,$50,$7C
        db      $4E,$7C,$4E,$56,$69,$A8,$6B,$56,$69,$9A,$51,$0B,$50,$9A,$51,$A8
        db      $6B,$A8,$6B,$0B,$50,$29,$53,$56,$69,$A8,$6B,$A8,$6B,$A8,$6B,$ED
        db      $4C,$56,$69,$56,$69,$A8,$6B,$A8,$6B,$56,$69,$56,$69,$A8,$6B,$A8
        db      $6B,$A8,$6B,$A8,$6B,$56,$69,$E8,$69,$A8,$6B,$D5,$59,$B1,$69,$A8
        db      $6B,$A8,$6B,$24,$5D,$A8,$6B,$A8,$6B,$A8,$6B,$B8,$54,$A8,$6B,$0B
        db      $50,$0B,$50,$A8,$6B,$ED,$4C,$ED,$4C,$ED,$4C,$A8,$6B,$0B,$50,$29
        db      $53,$29,$53,$A8,$6B,$56,$69,$29,$53,$A8,$6B,$9A,$51,$9A,$51,$9A
        db      $51,$A8,$6B,$29,$53,$7C,$4E,$7C,$4E,$A8,$6B,$A8,$6B,$0B,$50,$A8
        db      $6B,$56,$69,$29,$53,$56,$69,$A8,$6B,$56,$69,$0B,$50,$7C,$4E,$A8
        db      $6B,$A8,$6B,$56,$69,$A8,$6B,$A8,$6B,$56,$69,$A8,$6B,$A8,$6B,$A8
        db      $6B,$56,$69,$56,$69,$25,$77,$68,$69,$63,$68,$20,$62,$75,$69,$6C
        db      $64,$69,$6E,$67,$20,$68,$61,$64,$20,$74,$68,$65,$20,$6D,$6F,$73
        db      $74,$20,$77,$69,$6E,$64,$6F,$77,$73,$20,$3F,$26,$77,$68,$69,$63
        db      $68,$20,$62,$75,$69,$6C,$64,$69,$6E,$67,$20,$68,$61,$64,$20,$74
        db      $68,$65,$20,$6C,$65,$61,$73,$74,$20,$77,$69,$6E,$64,$6F,$77,$73
        db      $20,$3F,$28,$77,$68,$65,$72,$65,$20,$77,$6F,$75,$6C,$64,$20,$79
        db      $6F,$75,$20,$67,$6F,$20,$74,$6F,$20,$70,$6C,$61,$79,$20,$70,$72
        db      $6F,$66,$20,$70,$61,$63,$6D,$61,$6E,$20,$3F,$21,$77,$68,$65,$72
        db      $65,$20,$77,$6F,$75,$6C,$64,$20,$79,$6F,$75,$20,$67,$6F,$20,$74
        db      $6F,$20,$62,$75,$79,$20,$62,$6F,$6F,$74,$73,$20,$3F,$22,$77,$68
        db      $65,$72,$65,$20,$77,$6F,$75,$6C,$64,$20,$79,$6F,$75,$20,$67,$6F
        db      $20,$74,$6F,$20,$62,$75,$79,$20,$61,$20,$6C,$61,$6D,$70,$20,$3F
        db      $24,$77,$68,$65,$72,$65,$20,$77,$6F,$75,$6C,$64,$20,$79,$6F,$75
        db      $20,$67,$6F,$20,$74,$6F,$20,$62,$75,$79,$20,$61,$20,$73,$61,$6C
        db      $61,$6D,$69,$20,$3F,$FF,$72,$FF,$72,$FF,$72,$FF,$72,$25,$73,$25
        db      $73,$25,$73,$25,$73,$75,$73,$BA,$73,$97,$73,$75,$73,$4C,$73,$97
        db      $73,$4C,$73,$BA,$73,$23,$72,$B5,$71,$47,$71,$91,$72,$23,$72,$B5
        db      $71,$47,$71,$91,$72,$23,$72,$B5,$71,$47,$71,$91,$72,$23,$72,$B5
        db      $71,$47,$71,$91,$72

CITY_REASONING_SETUP_RENDER:
        rst     $08
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LITbyte
        db      $05
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $0B
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      CITY_OBJECT_COUNT_OUTER_INDEX
        dw      XT_LITbyte
        db      $0B
        dw      XT_star
        dw      XT_plus
        dw      XT_2splat
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $73FF
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_I
        dw      XT_LITbyte
        db      $1B
        dw      XT_star
        dw      XT_LIT
        dw      $FF85
        dw      XT_plus
        dw      CITY_OBJECT_COUNT_OUTER_INDEX
        dw      XT_LITbyte
        db      $1B
        dw      XT_star
        dw      XT_LITbyte
        db      $4E
        dw      XT_minussign
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LOOP
        dw      XT_LOOP
        dw      XT_RETURN

        db      $00,$00,$90,$A6,$FF,$CE
        db      $FF,$00,$00,$00,$00,$00,$90,$0A,$00,$CE,$FF,$00,$00,$00,$00,$00
        db      $90,$78,$00,$CE,$FF,$00,$00,$00,$74,$74,$7E,$74,$88,$74,$CF,$99
        db      $15,$A8,$1E,$98,$6B,$09,$01,$6D,$FF,$09,$01,$9D,$FF,$54,$1D,$CF
        db      $1E,$09,$01,$82,$65,$B4,$1C,$14,$1F,$0C,$1E,$09,$01,$54,$01,$5B
        db      $1D,$09,$01,$69,$00,$8A,$6F,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD
        db      $00,$CF,$99,$15,$A8,$1E,$12,$01,$32,$DF,$1B,$2C,$1A,$09,$01,$6B
        db      $FF,$09,$01,$9D,$FF,$54,$1D,$CF,$1E,$09,$01,$82,$65,$B4,$1C,$14
        db      $1F,$09,$01,$54,$01,$5B,$1D,$09,$01,$69,$00,$8A,$6F,$E9,$19,$F3
        db      $1D,$02,$23,$54,$22,$FD,$00,$02,$98,$74,$CB,$74,$CF,$99,$15,$C3
        db      $2C,$EA,$03,$4E,$75,$09,$01,$E7,$F6,$3A,$05,$DC,$1E,$40,$2D,$9B
        db      $1E,$1F,$74,$09,$01,$82,$65,$B4,$1C,$CF,$1E,$09,$01,$6D,$FF,$09
        db      $01,$9D,$FF,$54,$1D,$0C,$1E,$12,$01,$32,$DF,$1B,$2C,$1A,$09,$01
        db      $6D,$FF,$24,$1D,$0C,$1E,$F6,$1E,$09,$01,$01,$75,$BB,$22,$F7,$15
        db      $E2,$03,$5A,$75,$23,$71,$A8,$1E,$09,$01,$EA,$4C,$BB,$22,$F7,$15
        db      $02,$23,$54,$22,$FD,$00,$01,$06,$75

CITY_REASONING_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LIT
        dw      $FFEC
        dw      XT_LIT
        dw      $6E0D
        dw      XT_LIT
        dw      $7492
        dw      XT_LIT
        dw      $6B9F
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $6BB0
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_LIT
        dw      $0064
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      CITY_REASONING_SETUP_RENDER
        dw      XT_LITbyte
        db      $0E
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF92
        dw      XT_LIT
        dw      $FFA1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $713E
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $FFA1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $7141
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LIT
        dw      PORT_PATTERN_SOURCE_LO
        dw      XT_LIT
        dw      $FFA1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $7144
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LIT
        dw      $7119
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_LIT
        dw      $F6DD
        dw      XT_DUP
        dw      XT_BZERO
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FF97
        dw      XT_LITbyte
        db      $05
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $73DF
        dw      XT_at
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      QUESTION_SLOT_TASK_TABLE_ADDR
        dw      XT_at
        dw      XT_REFRESH_TASK_DELAY
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_REASONING_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFF6
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $70F1
        dw      XT_Bat
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_SBbang
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7560
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_REASONING_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFF6
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $7560
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_REASONING_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFF6
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $7560
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CITY_REASONING_ACTIONS:
        db      $04    ; action count
        dw      CITY_REASONING_SETUP_ACTION    ; setup action
        dw      CITY_REASONING_CORRECT_ACTION    ; correct answer
        dw      CITY_REASONING_SECOND_ACTION    ; second answer
        dw      CITY_REASONING_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
CITY_REASONING_V0_2_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_REASONING_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
CITY_REASONING_V3_5_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $03
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_REASONING_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
CITY_REASONING_V6_8_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $06
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_REASONING_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
CITY_REASONING_V9_12_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $09
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_REASONING_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
CITY_REASONING_V12_15_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0C
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ11_CITY_REASONING_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01    ; initializer count
        dw      CITY_REASONING_V0_2_T0_INIT    ; entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $01    ; initializer count
        dw      CITY_REASONING_V3_5_T1_INIT    ; entry 0

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $01    ; initializer count
        dw      CITY_OBJECT_COUNT_V3_5_T2_6_INIT    ; entry 0

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      CITY_OBJECT_COUNT_V6_8_T3_7_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01    ; initializer count
        dw      CITY_OBJECT_COUNT_V9_11_T4_INIT    ; entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02    ; initializer count
        dw      CITY_OBJECT_COUNT_V0_2_T5_INIT    ; entry 0
        dw      CITY_REASONING_V6_8_T5_INIT    ; entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02    ; initializer count
        dw      CITY_OBJECT_COUNT_V3_5_T2_6_INIT    ; entry 0
        dw      CITY_REASONING_V9_12_T6_INIT    ; entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02    ; initializer count
        dw      CITY_OBJECT_COUNT_V6_8_T3_7_INIT    ; entry 0
        dw      CITY_REASONING_V12_15_T7_INIT    ; entry 1

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET    ; tier 0
        dw      QUESTION_TIER_1_BUCKET    ; tier 1
        dw      QUESTION_TIER_2_BUCKET    ; tier 2
        dw      QUESTION_TIER_3_BUCKET    ; tier 3
        dw      QUESTION_TIER_4_BUCKET    ; tier 4
        dw      QUESTION_TIER_5_BUCKET    ; tier 5
        dw      QUESTION_TIER_6_BUCKET    ; tier 6
        dw      QUESTION_TIER_7_BUCKET    ; tier 7
        db      $09,$01,$E3,$FF,$54,$1D,$34,$1E,$12,$01,$40,$5C,$1E,$0C,$1E,$09
        db      $01,$8C,$2D,$6B,$2D,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$09,$01
        db      $D8,$FF,$12,$01,$0A,$61,$8C,$09,$01,$CC,$62,$F2,$2C,$02,$23,$F7
        db      $15,$F3,$1D,$09,$01,$08,$68,$B4,$1C,$09,$01,$F5,$75,$D4,$24,$12
        db      $01,$1E,$DF,$1B,$E9,$19,$E2,$4A,$09,$01,$CC,$62,$B4,$1C,$37,$23
        db      $F3,$1D,$12,$01,$1E,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$CF,$99,$15
        db      $12,$8C,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C,$09,$01,$63,$64,$F2
        db      $2C,$02,$23,$F7,$15,$F3,$1D,$09,$01,$14,$68,$B4,$1C,$09,$01,$F5
        db      $75,$D4,$24,$12,$01,$1E,$DF,$1B,$E9,$19,$E2,$4A,$09,$01,$63,$64
        db      $B4,$1C,$37,$23,$F3,$1D,$12,$01,$1E,$DF,$1B,$2C,$1A,$50,$8C,$FD
        db      $00,$04,$88,$76,$E8,$76,$33,$77,$77,$77,$CF,$09,$01,$BB,$77,$FD
        db      $00,$00,$00,$90,$57,$00,$ED,$FF,$40,$05,$00,$00,$8B,$C1,$FF,$11
        db      $00,$80,$F8,$10,$02,$00,$00,$7E,$ED,$FF,$FF,$FF,$30,$F8,$A0,$FF
        db      $00,$00,$6A,$EC,$FF,$F4,$FF,$70,$F9,$10,$FC,$00,$00,$4E,$F6,$FF
        db      $E4,$FF,$70,$FD,$D0,$F8,$00,$00,$29,$09,$00,$F2,$FF,$20,$04,$80
        db      $F9,$01,$00,$00,$00,$52,$00,$00,$00,$E0,$03,$00,$00,$00,$00,$00
        db      $90,$1D,$00,$CC,$FF,$00,$03,$1E,$00,$3C,$03,$00,$E0,$FF,$C0,$00
        db      $40,$F8,$00,$00,$E2,$14,$00,$12,$00,$C0,$05,$30,$05,$00,$00,$23
        db      $0D,$00,$EC,$FF,$10,$05,$20,$FA,$00,$00,$00,$90,$AA,$FF,$0A,$00
        db      $80,$03,$00,$00,$00,$8E,$00,$00,$00,$D0,$07,$00,$00,$00,$00,$62
        db      $BB,$FF,$C0,$FF,$40,$FA,$D0,$FA,$00,$00,$FF,$50,$00,$01,$00,$D0
        db      $07,$20,$00,$00,$00,$00,$90,$B4,$FF,$E2,$FF,$C0,$03,$00,$00,$F0
        db      $56,$00,$24,$00,$30,$07,$F0,$02,$00,$00,$4E,$EA,$FF,$C5,$FF,$70
        db      $FD,$B0,$F8,$00,$00,$FF,$51,$00,$01,$00,$D0,$07,$20,$00,$00,$00
        db      $00,$90,$AA,$FF,$BA,$FF,$00,$03,$00,$00,$EE,$61,$00,$2F,$00,$58
        db      $06,$FC,$02,$00,$00,$58,$E5,$FF,$D7,$FF,$1C,$FC,$28,$FA,$00,$00
        db      $FA,$55,$00,$0D,$00,$F0,$06,$08,$01,$00,$43,$78,$6E,$78,$99,$78
        db      $1F,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F
        db      $6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$20
        db      $04,$00,$89,$00,$03,$5E,$5F,$00,$03,$F2,$5F,$C0,$03,$5E,$5F,$C0
        db      $03,$F2,$5F,$00,$00,$ED,$78,$CF,$99,$15,$09,$01,$A6,$FF,$12,$01
        db      $18,$09,$01,$CA,$78,$09,$01,$C4,$78,$09,$01,$8C,$2D,$37,$8C,$12
        db      $01,$44,$09,$01,$D1,$FF,$54,$1D,$09,$01,$CA,$5E,$F2,$2C,$09,$01
        db      $CB,$77,$D4,$24,$09,$01,$5E,$5F,$F2,$2C,$02,$23,$F7,$15,$42,$42
        db      $09,$01,$E7,$F6,$3A,$05,$F3,$1D,$09,$01,$EA,$78,$B4,$1C,$37,$23
        db      $F6,$1E,$09,$01,$5E,$5F,$B4,$1C,$37,$23,$12,$01,$42,$09,$01,$C7
        db      $FF,$54,$1D,$34,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00
        db      $02,$00,$81,$04,$31,$5B,$04,$16,$5C,$00,$6D,$79,$CF,$99,$15,$4F
        db      $8B,$09,$01,$D8,$FF,$12,$01,$05,$61,$8C,$09,$01,$31,$5B,$F2,$2C
        db      $02,$23,$F7,$15,$F3,$1D,$09,$01,$6A,$79,$B4,$1C,$37,$23,$12,$01
        db      $45,$09,$01,$CC,$FF,$54,$1D,$09,$01,$31,$5B,$B4,$1C,$34,$1E,$12
        db      $01,$40,$5C,$1E,$0C,$1E,$50,$8C,$FD,$00,$02,$00,$81,$04,$EC,$5C
        db      $04,$D1,$5D,$00,$B7,$79,$CF,$99,$15,$7B,$8B,$09,$01,$D8,$FF,$12
        db      $01,$05,$61,$8C,$09,$01,$EC,$5C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D
        db      $78,$4B,$09,$01,$B4,$79,$B4,$1C,$09,$01,$18,$78,$D4,$24,$12,$01
        db      $1E,$DF,$1B,$E9,$19,$09,$01,$31,$5B,$B4,$1C,$37,$23,$50,$8C,$FD
        db      $00,$CF,$99,$15,$12,$8C,$09,$01,$D8,$FF,$12,$01,$05,$61,$8C,$CF
        db      $1E,$09,$01,$31,$5B,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$78,$4B,$09
        db      $01,$6A,$79,$B4,$1C,$09,$01,$18,$78,$D4,$24,$12,$01,$1E,$DF,$1B
        db      $E9,$19,$09,$01,$31,$5B,$B4,$1C,$37,$23,$50,$8C,$FD,$00,$04,$01
        db      $79,$76,$79,$C0,$79,$FB,$79,$CF,$09,$01,$38,$7A,$FD,$00,$00,$00
        db      $90,$3C,$00,$F1,$FF,$C0,$01,$00,$00,$48,$F7,$FF,$D0,$FF,$40,$FF
        db      $30,$FC,$00,$00,$00,$90,$4F,$00,$E9,$FF,$00,$01,$00,$00,$56,$E6
        db      $FF,$D5,$FF,$00,$FE,$A8,$FC,$00,$00,$00,$90,$14,$00,$F2,$FF,$C0
        db      $01,$00,$00,$2A,$21,$00,$CA,$FF,$00,$02,$A8,$FC,$00,$00,$00,$90
        db      $0B,$00,$C1,$FF,$40,$03,$00,$00,$50,$F9,$FF,$EF,$FF,$88,$FE,$78
        db      $FC,$00,$00,$9C,$F6,$FF,$08,$00,$10,$FD,$68,$02,$00,$00,$59,$F4
        db      $FF,$EB,$FF,$D0,$FD,$E0,$FC,$00,$00,$00,$90,$0D,$00,$BE,$FF,$00
        db      $03,$00,$00,$33,$09,$00,$E5,$FF,$38,$01,$50,$FC,$00,$00,$E5,$0E
        db      $00,$0B,$00,$10,$03,$60,$02,$00,$00,$1E,$0D,$00,$F0,$FF,$E0,$02
        db      $68,$FD,$00,$00,$00,$90,$0D,$00,$BC,$FF,$00,$01,$00,$00,$3B,$02
        db      $00,$EC,$FF,$78,$00,$20,$FC,$00,$00,$00,$90,$AA,$FF,$0A,$00,$40
        db      $03,$00,$00,$06,$34,$00,$F8,$FF,$DC,$03,$6C,$FF,$00,$00,$13,$36
        db      $00,$E5,$FF,$7C,$03,$40,$FE,$00,$00,$22,$25,$00,$D7,$FF,$9C,$02
        db      $1C,$FD,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$C0,$02,$00,$00,$02,$3C
        db      $00,$FE,$FF,$E8,$03,$D0,$FF,$00,$00,$10,$54,$00,$DE,$FF,$9C,$03
        db      $84,$FE,$00,$00,$00,$90,$AA,$FF,$BA,$FF,$80,$02,$00,$00,$FA,$60
        db      $00,$0E,$00,$DC,$03,$94,$00,$00,$00,$08,$30,$00,$F6,$FF,$D4,$03
        db      $40,$FF,$00,$F2,$7A,$1D,$7B,$3D,$7B,$1E,$77,$68,$69,$63,$68,$20
        db      $69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64
        db      $20,$66,$69,$67,$75,$72,$65,$20,$CF,$14,$1F,$0C,$1E,$FD,$00,$CF
        db      $54,$1D,$34,$1E,$FD,$00,$72,$7A,$48,$7A,$5D,$7A,$F6,$5A,$F3,$59
        db      $B1,$5A,$CF,$99,$15,$09,$01,$A6,$FF,$12,$01,$18,$09,$01,$63,$7B
        db      $09,$01,$5D,$7B,$09,$01,$8C,$2D,$37,$8C,$12,$01,$03,$2A,$01,$6F
        db      $02,$B8,$02,$25,$01,$90,$7B,$4C,$01,$D4,$24,$B8,$02,$25,$01,$96
        db      $7B,$4C,$01,$F2,$2C,$8A,$02,$02,$23,$F7,$15,$09,$01,$E7,$F6,$3A
        db      $05,$09,$01,$E8,$F6,$3A,$05,$42,$42,$2A,$01,$25,$01,$90,$7B,$4C
        db      $01,$D4,$24,$2A,$01,$25,$01,$96,$7B,$4C,$01,$B4,$1C,$82,$7B,$37
        db      $23,$12,$01,$35,$09,$01,$BC,$FF,$89,$7B,$30,$01,$25,$01,$90,$7B
        db      $4C,$01,$D4,$24,$30,$01,$25,$01,$96,$7B,$4C,$01,$B4,$1C,$82,$7B
        db      $37,$23,$12,$01,$33,$09,$01,$C1,$FF,$89,$7B,$12,$01,$02,$25,$01
        db      $90,$7B,$4C,$01,$D4,$24,$12,$01,$02,$25,$01,$96,$7B,$4C,$01,$B4
        db      $1C,$82,$7B,$37,$23,$12,$01,$35,$09,$01,$BE,$FF,$89,$7B,$50,$8C
        db      $FD,$00,$04,$00,$89,$00,$01,$C1,$55,$00,$01,$74,$56,$C0,$01,$C1
        db      $55,$C0,$01,$74,$56,$00,$00,$4F,$7C,$CF,$99,$15,$4F,$8B,$09,$01
        db      $D8,$FF,$12,$01,$05,$61,$8C,$09,$01,$C1,$55,$F2,$2C,$02,$23,$F7
        db      $15,$F3,$1D,$09,$01,$4C,$7C,$B4,$1C,$37,$23,$12,$01,$3A,$09,$01
        db      $BE,$FF,$54,$1D,$09,$01,$C1,$55,$B4,$1C,$34,$1E,$12,$01,$40,$5C
        db      $1E,$DC,$1E,$0C,$1E,$50,$8C,$FD,$00,$CF,$99,$15,$09,$01,$F3,$59
        db      $B4,$1C,$09,$01,$87,$7A,$D4,$24,$A8,$1E,$D5,$4B,$37,$23,$09,$01
        db      $53,$5A,$B4,$1C,$34,$1E,$02,$23,$FD,$00,$CF,$99,$15,$09,$01,$B1
        db      $5A,$B4,$1C,$09,$01,$B2,$7A,$D4,$24,$A8,$1E,$37,$23,$02,$23,$FD
        db      $00,$CF,$99,$15,$09,$01,$F6,$5A,$B4,$1C,$09,$01,$DD,$7A,$D4,$24
        db      $A8,$1E,$37,$23,$02,$23,$FD,$00,$03,$A3,$7C,$C4,$7C,$DB,$7C,$04
        db      $00,$89,$00,$05,$27,$57,$00,$05,$DA,$57,$C0,$05,$27,$57,$C0,$05
        db      $DA,$57,$00,$00,$FC,$7C,$CF,$99,$15,$7B,$8B,$09,$01,$D8,$FF,$12
        db      $01,$05,$61,$8C,$09,$01,$27,$57,$F2,$2C,$02,$23,$F7,$15,$F3,$1D
        db      $09,$01,$F9,$7C,$B4,$1C,$12,$01,$12,$09,$01,$BE,$FF,$54,$1D,$12
        db      $01,$29,$DF,$1B,$E9,$19,$12,$01,$14,$DF,$1B,$2C,$1A,$F3,$1D,$09
        db      $01,$F2,$7C,$BB,$22,$F7,$15,$50,$8C,$FD,$00,$04,$00,$89,$00,$05
        db      $8D,$58,$00,$05,$40,$59,$C0,$05,$8D,$58,$C0,$05,$40,$59,$00,$00
        db      $58,$7D,$CF,$99,$15,$12,$8C,$09,$01,$D8,$FF,$12,$01,$05,$61,$8C
        db      $09,$01,$8D,$58,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$09,$01,$55,$7D
        db      $B4,$1C,$12,$01,$12,$09,$01,$BE,$FF,$54,$1D,$12,$01,$29,$DF,$1B
        db      $E9,$19,$12,$01,$14,$DF,$1B,$2C,$1A,$F3,$1D,$09,$01,$F2,$7C,$BB
        db      $22,$F7,$15,$50,$8C,$FD,$00,$04,$9C,$7B,$63,$7C,$10,$7D,$6C,$7D
        db      $CF,$09,$01,$B1,$7D,$FD,$00,$05,$41,$7A,$BA,$7D,$10,$73,$C4,$77
        db      $4D,$75,$04,$41,$7A,$BA,$7D,$C4,$77,$4D,$75,$02,$41,$7A,$4D,$75
        db      $01,$10,$73,$01,$10,$73,$04,$41,$7A,$BA,$7D,$C4,$77,$4D,$75,$04
        db      $41,$7A,$BA,$7D,$C4,$77,$4D,$75,$01,$10,$73,$C1,$7D,$CC,$7D,$D5
        db      $7D,$DA,$7D,$DD,$7D,$E0,$7D,$E9,$7D,$F2,$7D,$E2,$03,$0B,$7E,$C2
        db      $1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C
        db      $09,$01,$D8,$FF,$54,$1D,$0C,$1E,$30,$8C,$FD,$00,$CF,$99,$15,$F2
        db      $8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12,$01,$02,$08
        db      $02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E,$C2,$1E,$09,$01,$A4
        db      $79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF
        db      $54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$30,$8C,$FD,$00,$04
        db      $56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32,$1B,$0B,$8B
        db      $09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7,$6E,$9D,$79
        db      $03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29,$68,$03,$11
        db      $6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F,$29,$68,$02
        db      $6B,$6F,$29,$68,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF
