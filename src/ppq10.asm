; Professor Pac-Man question ROM PPQ10
; CPU address $4000-$7FFF when selected through port $F3
; Unfolded die and visual analogy.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ10_UNFOLDED_DIE_ACTIONS                   equ     $669C
PPQ10_VISUAL_ANALOGY_ACTIONS                 equ     $77C1


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
; Three dual-plane images used by the large timed animation.
LARGE_ANIMATION_FRAME_1:
        db      $2E,$2E,$0C,$2F ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $0234                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$50,$14,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        db      $45,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$10,$00,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$01,$41,$55,$57,$55,$40,$00,$00,$00,$00,$51
        db      $40,$14,$0D,$55,$5D,$55,$50,$00,$00,$00,$01,$00,$00,$40,$35,$55
        db      $55,$90,$14,$00,$00,$00,$14,$01,$45,$02,$55,$90,$15,$4F,$04,$00
        db      $00,$00,$40,$00,$04,$25,$56,$4F,$C5,$3F,$C5,$00,$00,$05,$00,$01
        db      $40,$95,$55,$3F,$C1,$30,$C1,$00,$00,$10,$00,$00,$02,$55,$55,$30
        db      $F1,$00,$31,$00,$01,$40,$00,$01,$49,$55,$55,$00,$31,$0C,$F1,$40
        db      $04,$00,$00,$00,$05,$55,$55,$0C,$F1,$00,$30,$40,$50,$00,$00,$11
        db      $41,$55,$55,$00,$31,$00,$01,$54,$00,$00,$00,$01,$10,$55,$55,$00
        db      $01,$80,$15,$50,$00,$00,$00,$00,$00,$55,$56,$00,$25,$57,$FF,$D0
        db      $00,$00,$00,$20,$50,$55,$55,$7F,$FF,$55,$FF,$40,$00,$00,$00,$54
        db      $01,$55,$55,$7F,$FD,$75,$55,$A4,$00,$00,$00,$15,$05,$55,$54,$5F
        db      $FD,$95,$0A,$90,$00,$00,$00,$15,$15,$55,$55,$85,$54,$16,$15,$50
        db      $00,$00,$00,$15,$55,$55,$45,$5A,$A9,$80,$95,$50,$00,$00,$00,$15
        db      $55,$55,$01,$55,$55,$55,$55,$10,$00,$00,$00,$15,$55,$55,$50,$95
        db      $55,$55,$54,$50,$00,$00,$00,$15,$55,$55,$54,$09,$55,$55,$41,$50
        db      $00,$00,$00,$05,$55,$55,$55,$40,$00,$00,$05,$40,$00,$00,$00,$05
        db      $55,$55,$55,$50,$00,$00,$15,$40,$00,$00,$00,$05,$55,$55,$55,$50
        db      $AA,$80,$55,$40,$00,$00,$00,$01,$55,$55,$55,$54,$00,$01,$55,$00
        db      $00,$00,$00,$00,$55,$55,$55,$5B,$40,$0D,$54,$00,$00,$00,$00,$00
        db      $15,$55,$55,$56,$5D,$D5,$50,$00,$00,$00,$00,$00,$05,$55,$55,$55
        db      $6A,$95,$40,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00
        ; Packed 2-bpp plane 2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $02,$BF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2B,$FF,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$BF,$FF,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0A,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$2F
        db      $FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$02,$BF,$FF,$FF,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$0B,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$AF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FE,$C2,$FF,$FF
        db      $FF,$FF,$F0,$00,$00,$00,$00,$02,$AC,$2B,$F0,$00,$0F,$FF,$FC,$00
        db      $00,$00,$00,$03,$C0,$BF,$0F,$FF,$F0,$FF,$FC,$00,$00,$00,$00,$02
        db      $8A,$F0,$FF,$FF,$BF,$3F,$FC,$00,$00,$00,$00,$03,$C3,$C3,$FF,$FF
        db      $FC,$0F,$FC,$00,$00,$00,$00,$02,$80,$3F,$E0,$00,$00,$FF,$FC,$00
        db      $00,$00,$00,$03,$C3,$FE,$83,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$A2
        db      $8F,$EB,$0F,$FF,$FF,$FF,$FF,$00,$00,$00,$02,$F3,$CF,$B0,$3F,$FF
        db      $FF,$F0,$3F,$00,$00,$00,$2B,$F2,$8A,$C3,$FF,$F0,$3F,$CF,$0F,$00
        db      $00,$00,$BF,$F3,$CB,$3F,$FF,$CF,$CF,$3F,$CF,$00,$00,$0A,$FF,$F2
        db      $8C,$FF,$FF,$3F,$C3,$30,$C3,$00,$00,$2F,$FF,$C3,$C3,$FF,$FF,$30
        db      $F3,$00,$33,$00,$02,$BF,$FF,$C2,$8F,$FF,$FF,$00,$33,$0C,$F3,$C0
        db      $0B,$FF,$FF,$0C,$0F,$FF,$FF,$0C,$F3,$00,$30,$C0,$AF,$FF,$FF,$22
        db      $B3,$FF,$FF,$00,$33,$00,$03,$F8,$FF,$FF,$FF,$02,$2C,$FF,$FF,$00
        db      $03,$C0,$3F,$EC,$0F,$FF,$FF,$0C,$FC,$FF,$FF,$00,$3F,$EB,$FF,$E0
        db      $00,$FF,$FC,$3F,$AC,$FF,$FF,$FF,$FF,$AA,$FF,$B0,$00,$0F,$FC,$FF
        db      $33,$FF,$FA,$BF,$FE,$BF,$AA,$FC,$00,$00,$FC,$3F,$CF,$FF,$FF,$AF
        db      $FE,$FF,$3F,$F0,$00,$00,$00,$3F,$3F,$FF,$FF,$FA,$AB,$3F,$3F,$F0
        db      $00,$00,$00,$3F,$FF,$FF,$CF,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$3F
        db      $FF,$FF,$03,$FF,$FF,$FF,$FF,$30,$00,$00,$00,$3F,$FF,$FF,$F0,$FF
        db      $FF,$FF,$FC,$F0,$00,$00,$00,$3F,$FF,$FF,$FC,$0F,$FF,$FF,$C3,$F0
        db      $00,$00,$00,$0F,$FF,$FF,$FF,$C0,$00,$00,$0F,$C0,$00,$00,$00,$0F
        db      $FF,$FF,$FF,$F0,$00,$00,$3F,$C0,$00,$00,$00,$0F,$FF,$FF,$FF,$F0
        db      $AA,$80,$FF,$C0,$00,$00,$00,$03,$FF,$FF,$FF,$FC,$00,$03,$FF,$00
        db      $00,$00,$00,$00,$FF,$FF,$FF,$FF,$C0,$0F,$FC,$00,$00,$00,$00,$00
        db      $3F,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$0F,$FF,$FF,$FF
        db      $FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30
        db      $00,$00,$00,$00

LARGE_ANIMATION_FRAME_2:
        db      $2E,$2E,$0C,$2F ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $0234                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$50,$14,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        db      $45,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$10,$00,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$01,$41,$55,$57,$55,$40,$00,$00,$00,$00,$51
        db      $40,$14,$09,$55,$5D,$55,$50,$00,$00,$00,$01,$00,$00,$40,$25,$55
        db      $55,$98,$14,$00,$00,$00,$14,$01,$45,$02,$55,$9A,$95,$63,$04,$00
        db      $00,$00,$40,$00,$04,$25,$56,$65,$65,$8F,$C5,$00,$00,$05,$00,$01
        db      $40,$95,$55,$95,$69,$30,$C1,$00,$00,$10,$00,$00,$02,$55,$55,$95
        db      $59,$00,$31,$00,$01,$40,$00,$01,$49,$55,$55,$95,$59,$0C,$F1,$40
        db      $04,$00,$00,$00,$05,$55,$55,$95,$69,$00,$30,$40,$50,$00,$00,$11
        db      $41,$55,$55,$15,$51,$00,$01,$54,$00,$00,$00,$01,$10,$55,$55,$80
        db      $01,$80,$15,$50,$00,$00,$00,$00,$00,$55,$56,$AA,$A5,$57,$FF,$D0
        db      $00,$00,$00,$20,$50,$55,$55,$7F,$FF,$55,$FF,$40,$00,$00,$00,$54
        db      $01,$55,$55,$7F,$FD,$75,$55,$A4,$00,$00,$00,$15,$05,$55,$54,$5F
        db      $FD,$95,$0A,$90,$00,$00,$00,$15,$15,$55,$55,$85,$54,$16,$15,$50
        db      $00,$00,$00,$15,$55,$55,$41,$5A,$A9,$80,$95,$50,$00,$00,$00,$15
        db      $55,$55,$00,$55,$55,$55,$55,$50,$00,$00,$00,$15,$55,$55,$50,$15
        db      $55,$55,$55,$50,$00,$00,$00,$15,$55,$55,$54,$01,$55,$55,$45,$50
        db      $00,$00,$00,$05,$55,$55,$55,$40,$15,$55,$05,$40,$00,$00,$00,$05
        db      $55,$55,$55,$40,$00,$00,$15,$40,$00,$00,$00,$05,$55,$55,$55,$50
        db      $AA,$80,$55,$40,$00,$00,$00,$01,$55,$55,$55,$54,$00,$01,$55,$00
        db      $00,$00,$00,$00,$55,$55,$55,$5B,$40,$0D,$54,$00,$00,$00,$00,$00
        db      $15,$55,$55,$56,$5D,$D5,$50,$00,$00,$00,$00,$00,$05,$55,$55,$55
        db      $6A,$95,$40,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00
        ; Packed 2-bpp plane 2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $02,$BF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2B,$FF,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$BF,$FF,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0A,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$2F
        db      $FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$02,$BF,$FF,$FF,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$0B,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$AF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FE,$C2,$FF,$FF
        db      $FF,$FF,$F0,$00,$00,$00,$00,$02,$AC,$2B,$F0,$00,$0F,$FF,$FC,$00
        db      $00,$00,$00,$03,$C0,$BF,$0F,$FF,$F0,$FF,$FC,$00,$00,$00,$00,$02
        db      $8A,$F0,$FF,$FF,$BF,$3F,$FC,$00,$00,$00,$00,$03,$C3,$C3,$FF,$FF
        db      $FC,$0F,$FC,$00,$00,$00,$00,$02,$80,$3F,$E0,$00,$00,$FF,$FC,$00
        db      $00,$00,$00,$03,$C3,$FE,$83,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$A2
        db      $8F,$EB,$0F,$FF,$FF,$FF,$FF,$00,$00,$00,$02,$F3,$CF,$B0,$3F,$FF
        db      $FF,$FC,$3F,$00,$00,$00,$2B,$F2,$8A,$C3,$FF,$FF,$FF,$F3,$0F,$00
        db      $00,$00,$BF,$F3,$CB,$3F,$FF,$FF,$FF,$CF,$CF,$00,$00,$0A,$FF,$F2
        db      $8C,$FF,$FF,$FF,$FF,$30,$C3,$00,$00,$2F,$FF,$C3,$C3,$FF,$FF,$FF
        db      $FF,$00,$33,$00,$02,$BF,$FF,$C2,$8F,$FF,$FF,$FF,$FF,$0C,$F3,$C0
        db      $0B,$FF,$FF,$0C,$0F,$FF,$FF,$FF,$FF,$00,$30,$C0,$AF,$FF,$FF,$22
        db      $B3,$FF,$FF,$3F,$F3,$00,$03,$F8,$FF,$FF,$FF,$02,$2C,$FF,$FF,$C0
        db      $03,$C0,$3F,$EC,$0F,$FF,$FF,$0C,$FC,$FF,$FF,$FF,$FF,$EB,$FF,$E0
        db      $00,$FF,$FC,$3F,$AC,$FF,$FF,$FF,$FF,$AA,$FF,$B0,$00,$0F,$FC,$FF
        db      $33,$FF,$FA,$BF,$FE,$BF,$AA,$FC,$00,$00,$FC,$3F,$CF,$FF,$FF,$AF
        db      $FE,$FF,$3F,$F0,$00,$00,$00,$3F,$3F,$FF,$FF,$FA,$AB,$3F,$3F,$F0
        db      $00,$00,$00,$3F,$FF,$FF,$C3,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$3F
        db      $FF,$FF,$00,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$3F,$FF,$FF,$F0,$3F
        db      $FF,$FF,$FF,$F0,$00,$00,$00,$3F,$FF,$FF,$FC,$03,$FF,$FF,$CF,$F0
        db      $00,$00,$00,$0F,$FF,$FF,$FF,$C0,$3F,$FF,$0F,$C0,$00,$00,$00,$0F
        db      $FF,$FF,$FF,$C0,$00,$00,$3F,$C0,$00,$00,$00,$0F,$FF,$FF,$FF,$F0
        db      $AA,$80,$FF,$C0,$00,$00,$00,$03,$FF,$FF,$FF,$FC,$00,$03,$FF,$00
        db      $00,$00,$00,$00,$FF,$FF,$FF,$FF,$C0,$0F,$FC,$00,$00,$00,$00,$00
        db      $3F,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$0F,$FF,$FF,$FF
        db      $FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30
        db      $00,$00,$00,$00

LARGE_ANIMATION_FRAME_3:
        db      $2E,$2E,$0C,$2F ; X/Y reference, row width, height
        db      $AF                   ; Dual-plane format
        dw      $0234                 ; Bytes per plane
        ; Packed 2-bpp plane 1
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$50,$14,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        db      $45,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$10,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$01,$40,$95,$55,$55,$40,$00,$00,$00,$00,$51
        db      $40,$14,$09,$55,$55,$55,$50,$00,$00,$00,$01,$00,$00,$40,$25,$55
        db      $55,$94,$14,$00,$00,$00,$14,$01,$45,$02,$55,$55,$55,$54,$04,$00
        db      $00,$00,$40,$00,$04,$25,$55,$55,$55,$53,$C5,$00,$00,$05,$00,$01
        db      $40,$95,$55,$5D,$65,$00,$C1,$00,$00,$10,$00,$00,$02,$55,$55,$75
        db      $59,$00,$31,$00,$01,$40,$00,$01,$49,$55,$55,$95,$59,$0C,$F1,$40
        db      $04,$00,$00,$00,$05,$55,$55,$95,$69,$00,$30,$40,$50,$00,$00,$11
        db      $41,$55,$55,$55,$51,$00,$01,$54,$00,$00,$00,$01,$10,$55,$54,$05
        db      $51,$80,$15,$50,$00,$00,$00,$00,$00,$55,$55,$00,$01,$57,$FF,$D0
        db      $00,$00,$00,$20,$50,$5F,$55,$7F,$FF,$55,$FF,$40,$00,$00,$00,$54
        db      $01,$75,$55,$7F,$FD,$75,$55,$A4,$00,$00,$00,$15,$05,$55,$54,$5F
        db      $FD,$95,$0A,$90,$00,$00,$00,$15,$15,$55,$61,$85,$54,$16,$15,$50
        db      $00,$00,$00,$15,$55,$55,$02,$5A,$A9,$80,$95,$50,$00,$00,$00,$15
        db      $55,$55,$00,$55,$55,$55,$55,$50,$00,$00,$00,$15,$55,$55,$40,$15
        db      $55,$55,$55,$50,$00,$00,$00,$15,$55,$55,$54,$05,$55,$55,$55,$50
        db      $00,$00,$00,$05,$55,$55,$55,$09,$55,$55,$55,$40,$00,$00,$00,$05
        db      $55,$55,$55,$40,$55,$55,$15,$40,$00,$00,$00,$05,$55,$55,$55,$50
        db      $00,$00,$55,$40,$00,$00,$00,$01,$55,$55,$55,$55,$00,$01,$55,$00
        db      $00,$00,$00,$00,$55,$55,$55,$56,$77,$75,$54,$00,$00,$00,$00,$00
        db      $15,$55,$55,$55,$AA,$A5,$50,$00,$00,$00,$00,$00,$05,$55,$55,$55
        db      $55,$55,$40,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10
        db      $00,$00,$00,$00
        ; Packed 2-bpp plane 2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $02,$BF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2B,$FF,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$BF,$FF,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0A,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$2F
        db      $FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$02,$BF,$FF,$FF,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$0B,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$AF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FE,$C2,$FF,$FF
        db      $FF,$FF,$F0,$00,$00,$00,$00,$02,$AC,$2B,$F0,$00,$0F,$FF,$FC,$00
        db      $00,$00,$00,$03,$C0,$BF,$0F,$FF,$F0,$FF,$FC,$00,$00,$00,$00,$02
        db      $8A,$F0,$FF,$FF,$BF,$3F,$FC,$00,$00,$00,$00,$03,$C3,$C3,$FF,$FF
        db      $FF,$CF,$FC,$00,$00,$00,$00,$02,$80,$3F,$EC,$00,$00,$03,$FC,$00
        db      $00,$00,$00,$03,$C3,$FE,$80,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$A2
        db      $8F,$EB,$0F,$FF,$FF,$FF,$FF,$00,$00,$00,$02,$F3,$CF,$B0,$3F,$FF
        db      $FF,$FC,$3F,$00,$00,$00,$2B,$F2,$8A,$C3,$FF,$FF,$FF,$FC,$0F,$00
        db      $00,$00,$BF,$F3,$CB,$3F,$FF,$FF,$FF,$F3,$CF,$00,$00,$0A,$FF,$F2
        db      $8C,$FF,$FF,$FF,$FF,$00,$C3,$00,$00,$2F,$FF,$C3,$C3,$FF,$FF,$FF
        db      $FF,$00,$33,$00,$02,$BF,$FF,$C2,$8F,$FF,$FF,$FF,$FF,$0C,$F3,$C0
        db      $0B,$FF,$FF,$0C,$0F,$FF,$FF,$FF,$FF,$00,$30,$C0,$AF,$FF,$FF,$22
        db      $B3,$FF,$FF,$FF,$F3,$00,$03,$F8,$FF,$FF,$FF,$02,$2C,$FF,$FC,$0F
        db      $F3,$C0,$3F,$EC,$0F,$FF,$FF,$0C,$FC,$FF,$FF,$00,$03,$EB,$FF,$E0
        db      $00,$FF,$FC,$3F,$AC,$FF,$FF,$FF,$FF,$AA,$FF,$B0,$00,$0F,$FC,$FF
        db      $33,$FF,$FA,$BF,$FE,$BF,$AA,$FC,$00,$00,$FC,$3F,$CF,$FF,$FF,$AF
        db      $FE,$FF,$3F,$F0,$00,$00,$00,$3F,$3F,$FF,$F3,$FA,$AB,$3F,$3F,$F0
        db      $00,$00,$00,$3F,$FF,$FF,$03,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$3F
        db      $FF,$FF,$00,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$3F,$FF,$FF,$C0,$3F
        db      $FF,$FF,$FF,$F0,$00,$00,$00,$3F,$FF,$FF,$FC,$0F,$FF,$FF,$FF,$F0
        db      $00,$00,$00,$0F,$FF,$FF,$FF,$0F,$FF,$FF,$FF,$C0,$00,$00,$00,$0F
        db      $FF,$FF,$FF,$C0,$FF,$FF,$3F,$C0,$00,$00,$00,$0F,$FF,$FF,$FF,$F0
        db      $00,$00,$FF,$C0,$00,$00,$00,$03,$FF,$FF,$FF,$FF,$00,$03,$FF,$00
        db      $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$00,$00,$00,$00,$00
        db      $3F,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$0F,$FF,$FF,$FF
        db      $FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30
        db      $00,$00,$00,$00

; Five timed entries select three images and loop to the first entry.
LARGE_ANIMATION_DESCRIPTOR:
        db      $05,$00,$81
LARGE_ANIMATION_FRAMES:
        db      $14
        dw      LARGE_ANIMATION_FRAME_1
        db      $07
        dw      LARGE_ANIMATION_FRAME_2
        db      $24
        dw      LARGE_ANIMATION_FRAME_3
        db      $05
        dw      LARGE_ANIMATION_FRAME_2
        db      $0A
        dw      LARGE_ANIMATION_FRAME_1
        db      $00
        dw      LARGE_ANIMATION_FRAMES

; Initialize and refresh the first and second sound channels.
LARGE_ANIMATION_SOUND_FIRST:
        rst     $08
        dw      XT_0,XT_LIT,$FD6D,XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT,$F2FF,XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $0A
        dw      XT_SOUND_WRITE_REGISTER_08,XT_LITbyte
        db      $2E
        dw      XT_LITbyte
        db      $5E
        dw      XT_LITbyte
        db      $2E
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
LARGE_ANIMATION_SOUND_FIRST_LOOP:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT,$00F8,XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT,$F2FF,XT_DUP,XT_1plusBbang,XT_Bat,XT_LITbyte
        db      $02
        dw      XT_gt,XT_0BRANCH,LARGE_ANIMATION_SOUND_FIRST_LOOP
        dw      XT_SOUND_REFRESH_CHANNEL_STATE,XT_RETURN

LARGE_ANIMATION_SOUND_SECOND:
        rst     $08
        dw      XT_0,XT_LIT,$FD3D,XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT,$F2FE,XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $24
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $0A
        dw      XT_SOUND_WRITE_REGISTER_08,XT_LITbyte
        db      $2E
        dw      XT_LITbyte
        db      $5E
        dw      XT_LITbyte
        db      $2E
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
LARGE_ANIMATION_SOUND_SECOND_LOOP:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT,$00F8,XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10,XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT,$F2FE,XT_DUP,XT_1plusBbang,XT_Bat,XT_LITbyte
        db      $02
        dw      XT_gt,XT_0BRANCH,LARGE_ANIMATION_SOUND_SECOND_LOOP
        dw      XT_SOUND_REFRESH_CHANNEL_STATE,XT_RETURN

LARGE_ANIMATION_SOUND:
        rst     $08
        dw      LARGE_ANIMATION_SOUND_SECOND,LARGE_ANIMATION_SOUND_FIRST,XT_RETURN

; Install the descriptor and wait for the scheduled child actions.
LARGE_ANIMATION_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK,CFG0_XT_SET_OBJECT_PAIR_FROM_TASK_OFFSET,XT_SET_OBJECT_MODE_2
        dw      LARGE_ANIMATION_SOUND
        dw      XT_LIT,LARGE_ANIMATION_DESCRIPTOR,XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $4F
        dw      XT_SET_TASK_VECTOR_0D,XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS,XT_CLEAR_TASK_ACTIVE_BIT,XT_RETURN

LARGE_ANIMATION_ACTIONS:
        db      $01
        dw      LARGE_ANIMATION_TASK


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

; -----------------------------------------------------------------------------
; UNFOLDED_DIE native 2-bpp image
; 17 bytes/row = 68 pixels, 15 rows; 255 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
UNFOLDED_DIE_IMG_01:
        db      $42,$0E,$11,$0F    ; X reference, Y reference, source-byte width, height
        db      $1F,$25,$30,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54,$55,$55,$55,$55,$15,$55,$55,$62,$46,$25,$55,$58,$91,$89
        db      $55,$56,$24,$55,$55,$55,$55,$15,$55,$55,$40,$44,$05,$55,$50,$11,$01
        db      $55,$54,$04,$55,$55,$55,$55,$15,$55,$55,$62,$46,$25,$55,$58,$91,$89
        db      $55,$56,$24,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54,$55,$56,$25,$55,$15,$55,$55,$55,$46,$25,$55,$58,$91,$55
        db      $58,$95,$54,$55,$54,$05,$55,$15,$55,$55,$55,$44,$05,$55,$50,$11,$55
        db      $50,$15,$54,$55,$56,$25,$55,$15,$55,$55,$55,$46,$25,$55,$58,$91,$55
        db      $58,$95,$54,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54,$55,$55,$55,$55,$18,$95,$55,$55,$46,$25,$55,$58,$91,$89
        db      $55,$56,$24,$55,$55,$55,$55,$10,$15,$55,$55,$44,$05,$55,$50,$11,$01
        db      $55,$54,$04,$55,$55,$55,$55,$18,$95,$55,$55,$46,$25,$55,$58,$91,$89
        db      $55,$56,$24,$55,$55,$55,$55,$15,$55,$55,$55,$45,$55,$55,$55,$51,$55
        db      $55,$55,$54
; -----------------------------------------------------------------------------
; UNFOLDED_DIE native 2-bpp image
; 4 bytes/row = 16 pixels, 15 rows; 60 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
UNFOLDED_DIE_IMG_02:
        db      $0F,$0E,$04,$0F    ; X reference, Y reference, source-byte width, height
        db      $1F,$25,$30,$55
        db      $55,$55,$55,$55
        db      $55,$55,$89,$55
        db      $55,$55,$01,$55
        db      $55,$55,$89,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $56,$25,$55,$55
        db      $54,$05,$55,$55
        db      $56,$25,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$62
        db      $55,$55,$55,$40
        db      $55,$55,$55,$62
        db      $55,$55,$55,$55
        db      $55,$55,$55
; -----------------------------------------------------------------------------
; UNFOLDED_DIE native 2-bpp image
; 4 bytes/row = 16 pixels, 15 rows; 60 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
UNFOLDED_DIE_IMG_03:
        db      $0F,$0E,$04,$0F    ; X reference, Y reference, source-byte width, height
        db      $1F,$25,$30,$55
        db      $55,$55,$55,$62
        db      $55,$55,$89,$40
        db      $55,$55,$01,$62
        db      $55,$55,$89,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$62
        db      $55,$55,$89,$40
        db      $55,$55,$01,$62
        db      $55,$55,$89,$55
        db      $55,$55,$55,$19,$35,$0D,$36,$14,$2F,$35
        db      $00,$00,$00,$00,$00,$1A,$AA,$40,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$AA,$AA,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$AA
        db      $AA,$AA,$40,$00,$00,$00,$00,$00,$00,$00,$01,$AA,$AA,$AA,$AA,$A4
        db      $00,$00,$00,$00,$00,$00,$00,$1A,$AA,$AA,$AA,$AA,$AA,$40,$00,$00
        db      $00,$00,$00,$01,$AA,$AA,$AA,$AA,$AA,$AA,$A4,$00,$00,$00,$00,$00
        db      $1A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$40,$00,$00,$00,$01,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$A4,$00,$00,$00,$1A,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$40,$00,$01,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $A4,$00,$1A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$40,$6A
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$90,$BA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B0,$BB,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AE,$E0,$AB,$BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$BB,$B0,$AA,$BB,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$E0
        db      $AA,$AB,$BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$B0,$AA,$AA,$BB
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$E0,$AA,$AA,$AB,$BA,$AA,$AA
        db      $AA,$AA,$AA,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$BB,$AA,$AA,$AA,$AA,$AE
        db      $EE,$EE,$EE,$E0,$AA,$AA,$AA,$AB,$BA,$AA,$AA,$AA,$BB,$BB,$BB,$BB
        db      $B0,$AA,$AA,$AA,$AA,$BB,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$E0,$AA,$AA
        db      $AA,$AA,$AB,$BA,$AA,$BB,$BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA
        db      $BB,$AE,$EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA,$AA,$AB,$BB,$BB
        db      $BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE
        db      $EE,$E0,$AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB,$BB,$BB,$B0,$AA
        db      $AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA
        db      $AA,$AA,$BB,$BB,$BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA,$AA,$AE
        db      $EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB
        db      $BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$EE,$E0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA,$AA,$AA
        db      $BB,$BB,$BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE
        db      $EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB,$BB,$BB
        db      $B0,$AA,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA
        db      $AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB,$BB,$BB,$B0,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AE,$EE,$EE,$EE,$EE,$EE,$E0,$AA,$AA,$AA,$AA,$AA,$AA,$BB,$BB
        db      $BB,$BB,$BB,$BB,$B0,$6A,$AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE
        db      $EE,$D0,$1A,$AA,$AA,$AA,$AA,$AA,$BB,$BB,$BB,$BB,$BB,$B9,$40,$01
        db      $AA,$AA,$AA,$AA,$AA,$AE,$EE,$EE,$EE,$EE,$D4,$00,$00,$1A,$AA,$AA
        db      $AA,$AA,$BB,$BB,$BB,$BB,$B9,$40,$00,$00,$01,$AA,$AA,$AA,$AA,$AE
        db      $EE,$EE,$EE,$D4,$00,$00,$00,$00,$1A,$AA,$AA,$AA,$BB,$BB,$BB,$B9
        db      $40,$00,$00,$00,$00,$01,$AA,$AA,$AA,$AE,$EE,$EE,$D4,$00,$00,$00
        db      $00,$00,$00,$1A,$AA,$AA,$BB,$BB,$B9,$40,$00,$00,$00,$00,$00,$00
        db      $01,$AA,$AA,$AE,$EE,$D4,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$AA
        db      $BB,$B9,$40,$00,$00,$00,$00,$00,$00,$00,$00,$01,$AA,$AE,$D4,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$F9,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$54,$00,$00,$00,$00,$00,$00,$03,$2C
        db      $02,$04,$15,$26,$30,$1A,$90,$6A,$A4,$69,$A4,$1A,$90,$03,$34,$02
        db      $14,$15,$26,$30,$1A,$90,$6A,$A4,$69,$A4,$1A,$90,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$1A,$90,$6A,$A4,$69,$A4,$1A,$90,$14,$2D,$0A,$05
        db      $15,$26,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00
        db      $00,$00,$00,$00,$00,$1A,$90,$6A,$A4,$00,$00,$00,$00,$00,$00,$6A
        db      $A4,$69,$A4,$00,$00,$00,$00,$00,$00,$69,$A4,$1A,$90,$00,$00,$00
        db      $00,$00,$00,$1A,$90,$03,$34,$02,$14,$15,$26,$30,$1A,$90,$6A,$A4
        db      $69,$A4,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$6A,$A4
        db      $69,$A4,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$6A,$A4
        db      $69,$A4,$1A,$90,$14,$2C,$0A,$04,$15,$26,$30,$1A,$90,$00,$00,$1A
        db      $90,$00,$00,$1A,$90,$6A,$A4,$00,$00,$6A,$A4,$00,$00,$6A,$A4,$69
        db      $A4,$00,$00,$69,$A4,$00,$00,$69,$A4,$1A,$90,$00,$00,$1A,$90,$00
        db      $00,$1A,$90,$15,$35,$0A,$15,$15,$26,$30,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00
        db      $00,$00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$6A,$A4
        db      $00,$00,$00,$00,$00,$00,$6A,$A4,$69,$A4,$00,$00,$00,$00,$00,$00
        db      $69,$A4,$1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00
        db      $00,$00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$13,$34,$0A,$14
        db      $15,$26,$30,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00
        db      $00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00,$00
        db      $00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$1A,$90,$00,$00,$1A,$90,$00,$00,$1A,$90,$6A,$A4,$00
        db      $00,$6A,$A4,$00,$00,$6A,$A4,$69,$A4,$00,$00,$69,$A4,$00,$00,$69
        db      $A4,$1A,$90,$00,$00,$1A,$90,$00,$00,$1A,$90,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00
        db      $00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00,$00
        db      $00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$14,$34,$0A,$14,$15
        db      $26,$30,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00
        db      $6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$6A,$A4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$69,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90
        db      $00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$6A,$A4,$00,$00
        db      $00,$00,$00,$00,$6A,$A4,$69,$A4,$00,$00,$00,$00,$00,$00,$69,$A4
        db      $1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$1A,$90,$00,$00
        db      $00,$00,$00,$00,$00,$00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00
        db      $69,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00
        db      $6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$14,$35,$0A,$15,$15,$26
        db      $30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1A
        db      $90,$00,$00,$00,$00,$00,$00,$00,$00,$6A,$A4,$00,$00,$00,$00,$00
        db      $00,$00,$00,$69,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00
        db      $00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$00,$00,$6A
        db      $A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00,$00,$00,$00,$00
        db      $00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00
        db      $00,$00,$00,$1A,$90,$6A,$A4,$00,$00,$00,$00,$00,$00,$6A,$A4,$69
        db      $A4,$00,$00,$00,$00,$00,$00,$69,$A4,$1A,$90,$00,$00,$00,$00,$00
        db      $00,$1A,$90,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00
        db      $00,$00,$00,$6A,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$69,$A4,$00
        db      $00,$00,$00,$00,$00,$00,$00,$1A,$90,$00,$00,$00,$00,$00,$00,$1A
        db      $90,$00,$00,$00,$00,$00,$00,$00,$00,$6A,$A4,$00,$00,$00,$00,$00
        db      $00,$00,$00,$69,$A4,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$90,$00
        db      $00,$00,$00,$0F,$19,$01,$08,$15,$26,$37,$00,$14,$AB,$AA,$AA,$A6
        db      $EA,$15,$17,$1C,$05,$10,$15,$26,$37,$00,$00,$00,$00,$14,$00,$00
        db      $00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00
        db      $00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00
        db      $AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$17,$24,$05,$20,$15,$26,$37
        db      $14,$00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA
        db      $00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00
        db      $AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$14
        db      $17,$1C,$05,$10,$15,$26,$37,$00,$00,$00,$00,$14,$00,$00,$00,$00
        db      $AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$14,$00,$A6
        db      $00,$00,$AB,$00,$EA,$00,$00,$AA,$00,$15,$00,$00,$AA,$00,$00,$00
        db      $00,$A6,$00,$00,$14,$00,$EA,$00,$00,$AB,$00,$15,$00,$00,$AA,$00
        db      $00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$17,$24,$05,$20,$15,$26,$37,$14,$00
        db      $00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00
        db      $00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00
        db      $00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00
        db      $A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14
        db      $00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00
        db      $00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$17,$24
        db      $05,$20,$15,$26,$37,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA
        db      $00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00
        db      $AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$AB
        db      $00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00
        db      $00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00
        db      $AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA
        db      $00,$00,$00,$00,$14,$17,$24,$05,$20,$15,$26,$37,$14,$00,$00,$00
        db      $00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00
        db      $A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$AB,$00,$00
        db      $00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$14,$00,$A6,$00,$00,$AB
        db      $00,$EA,$00,$00,$AA,$00,$15,$00,$00,$AA,$00,$00,$00,$00,$A6,$00
        db      $00,$14,$00,$EA,$00,$00,$AB,$00,$15,$00,$00,$AA,$00,$00,$00,$00
        db      $AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00
        db      $00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00
        db      $00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$17,$24,$05,$20
        db      $15,$26,$37,$14,$00,$00,$00,$00,$AB,$00,$00,$00,$00,$AA,$00,$00
        db      $00,$00,$AA,$00,$00,$00,$00,$A6,$00,$14,$00,$00,$EA,$00,$AB,$00
        db      $00,$15,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$14
        db      $00,$00,$EA,$00,$AB,$00,$00,$15,$00,$AA,$00,$00,$00,$00,$AA,$00
        db      $00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$AB,$00,$00
        db      $00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$14,$00
        db      $00,$EA,$00,$AB,$00,$00,$15,$00,$AA,$00,$00,$00,$00,$AA,$00,$00
        db      $00,$00,$A6,$00,$14,$00,$00,$EA,$00,$AB,$00,$00,$15,$00,$AA,$00
        db      $00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00,$00,$00,$00,$EA,$00,$00
        db      $00,$00,$14,$17,$24,$05,$20,$15,$26,$37,$14,$00,$00,$00,$00,$AB
        db      $00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6,$00
        db      $00,$00,$00,$EA,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$14,$AB,$00,$00,$00,$AB,$AA,$00,$00,$00
        db      $AA,$AA,$00,$00,$00,$AA,$A6,$00,$00,$00,$A6,$EA,$00,$00,$00,$EA
        db      $14,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14
        db      $00,$00,$00,$AB,$AB,$00,$00,$00,$AA,$AA,$00,$00,$00,$AA,$AA,$00
        db      $00,$00,$A6,$A6,$00,$00,$00,$EA,$EA,$00,$00,$00,$14,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00
        db      $AB,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$A6
        db      $00,$00,$00,$00,$EA,$00,$00,$00,$00,$14,$0D,$06,$06,$0F,$03,$07
        db      $00,$0F,$00,$00,$00,$01,$01,$10,$20,$30,$00,$00,$00,$00,$0D,$06
        db      $06,$0F,$03,$07,$00,$0F,$00,$04,$04,$04,$08,$08,$08,$00,$00,$00
        db      $00,$0E,$07,$08,$00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00
        db      $00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F,$00,$00,$90,$A6,$FF
        db      $A3,$FF,$00,$00,$00,$00,$00,$90,$0A,$00,$A3,$FF,$00,$00,$00,$00
        db      $00,$90,$6E,$00,$A3,$FF,$00,$00,$00,$9D,$62,$A7,$62,$B1,$62,$16
        db      $74,$68,$69,$73,$20,$69,$73,$20,$61,$20,$64,$69,$65,$20,$75,$6E
        db      $66,$6F,$6C,$64,$65,$64,$27,$77,$68,$69,$63,$68,$20,$62,$65,$6C
        db      $6F,$77,$20,$69,$73,$20,$61,$20,$70,$6F,$73,$73,$69,$62,$6C,$65
        db      $20,$61,$72,$72,$61,$6E,$67,$65,$6D,$65,$6E,$74,$20,$3F,$2A,$77
        db      $68,$69,$63,$68,$20,$62,$65,$6C,$6F,$77,$20,$69,$73,$20,$61,$6E
        db      $20,$69,$6D,$70,$6F,$73,$73,$69,$62,$6C,$65,$20,$61,$72,$72,$61
        db      $6E,$67,$65,$6D,$65,$6E,$74,$20,$3F,$01,$20,$90,$59,$90,$59,$90
        db      $59,$90,$59,$9F,$59,$CE,$59,$9F,$59,$CE,$59,$07,$5A,$36,$5A,$07
        db      $5A,$36,$5A,$65,$5A,$65,$5A,$65,$5A,$65,$5A,$3E,$5B,$3E,$5B,$3E
        db      $5B,$3E,$5B,$0D,$5C,$DC,$5C,$0D,$5C,$DC,$5C,$1B,$5E,$C2,$5E,$67
        db      $60,$C0,$5F,$B5,$5D,$C0,$5F,$0E,$61,$19,$5F,$67,$60,$B5,$5D,$C4
        db      $5D,$B5,$61,$B5,$5D,$67,$60,$B5,$61,$C4,$5D,$B5,$5D,$19,$5F,$0E
        db      $61,$C0,$5F,$1B,$5E,$C0,$5F,$67,$60,$C2,$5E,$19,$5F,$67,$60,$C0
        db      $5F,$C4,$5D,$C0,$5F,$0E,$61,$C2,$5E,$B5,$5D,$B5,$5D,$1B,$5E,$B5
        db      $61,$67,$60,$67,$60,$B5,$61,$1B,$5E,$B5,$5D,$C2,$5E,$0E,$61,$C0
        db      $5F,$B5,$5D,$C0,$5F,$67,$60,$19,$5F,$C4,$5D,$C0,$5F,$67,$60,$C2
        db      $5E,$1B,$5E,$0E,$61,$19,$5F,$B5,$5D,$C0,$5F,$C4,$5D,$B5,$61,$67
        db      $60,$B5,$5D,$C4,$5D,$B5,$61,$67,$60,$B5,$5D,$C0,$5F,$0E,$61,$19
        db      $5F,$B5,$5D,$67,$60,$C2,$5E,$1B,$5E,$C0,$5F,$C4,$5D,$C0,$5F,$67
        db      $60,$19,$5F,$C2,$5E,$B5,$5D,$C0,$5F,$0E,$61,$B5,$61,$67,$60,$B5
        db      $5D,$1B,$5E,$B5,$5D,$1B,$5E,$B5,$61,$67,$60,$B5,$5D,$C0,$5F,$0E
        db      $61,$C2,$5E,$C0,$5F,$C4,$5D,$C0,$5F,$67,$60,$C4,$5D,$19,$5F,$C0
        db      $5F,$C0,$5F,$C0,$5F,$C0,$5F,$B5,$61,$C2,$5E,$B5,$5D,$B5,$5D,$1B
        db      $5E,$0E,$61,$67,$60,$67,$60,$0E,$61,$1B,$5E,$B5,$5D,$19,$5F,$B5
        db      $61,$B5,$5D,$C4,$5D,$67,$60,$67,$60,$19,$5F,$19,$5F,$67,$60,$67
        db      $60,$1B,$5E,$B5,$5D,$B5,$61,$C2,$5E,$B5,$5D,$67,$60,$C4,$5D,$B5
        db      $61,$67,$60,$B5,$5D,$0E,$61,$1B,$5E,$B5,$5D,$19,$5F,$B5,$61,$C0
        db      $5F,$C0,$5F,$C0,$5F,$C0,$5F,$C2,$5E,$C4,$5D,$C4,$5D,$67,$60,$C2
        db      $5E,$1B,$5E,$B5,$5D,$B5,$61,$B5,$61,$B5,$5D,$C0,$5F,$C4,$5D,$C4
        db      $5D,$67,$60,$1B,$5E,$0E,$61,$C4,$5D,$B5,$5D,$19,$5F,$C2,$5E,$C0
        db      $5F,$C0,$5F,$C0,$5F,$19,$5F,$C2,$5E,$19,$5F,$C2,$5E,$C2,$5E,$C0
        db      $5F,$C0,$5F,$19,$5F,$C0,$5F,$19,$5F,$C2,$5E,$B5,$5D,$B5,$5D,$0E
        db      $61,$0E,$61,$67,$60,$67,$60,$B5,$61,$1B,$5E,$B5,$5D,$0E,$61,$0E
        db      $61,$C2,$5E,$1B,$5E,$C0,$5F,$67,$60,$1B,$5E

UNFOLDED_DIE_ANSWER_RENDER_1:
        rst     $08
        dw      XT_LIT
        dw      $56CB
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_RETURN

UNFOLDED_DIE_ANSWER_RENDER_2:
        rst     $08
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_RETURN

UNFOLDED_DIE_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2FD
        dw      XT_SBbang
        dw      XT_LITbyte
        db      $18
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FF74
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $62C1
        dw      XT_LIT
        dw      $62BB
        dw      XT_LIT
        dw      $625C
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $626D
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LITbyte
        db      $46
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $553F
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $35
        dw      XT_LITbyte
        db      $12
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5645
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $5688
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $00C8
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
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
        dw      XT_LIT
        dw      $FF74
        dw      XT_LIT
        dw      $FFE4
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      UNFOLDED_DIE_SETUP_ACTION_C_1
        dw      XT_LIT
        dw      $62D8
        dw      XT_BRANCH
        dw      UNFOLDED_DIE_SETUP_ACTION_C_2
UNFOLDED_DIE_SETUP_ACTION_C_1:
        dw      XT_LIT
        dw      $6300
UNFOLDED_DIE_SETUP_ACTION_C_2:
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LIT
        dw      $632B
        dw      XT_LIT
        dw      QUESTION_OBJECT_WORD_1D_CACHE_ADDR
        dw      XT_bang
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

UNFOLDED_DIE_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $22
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      UNFOLDED_DIE_ANSWER_RENDER_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $632D
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      UNFOLDED_DIE_CORRECT_ACTION_C_1
        dw      XT_ARRAY
        dw      $638D
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $635D
        dw      XT_BRANCH
        dw      UNFOLDED_DIE_CORRECT_ACTION_C_2
UNFOLDED_DIE_CORRECT_ACTION_C_1:
        dw      XT_ARRAY
        dw      $644D
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $641D
UNFOLDED_DIE_CORRECT_ACTION_C_2:
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_SET_OBJECT_MODE_1
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $0087
        dw      XT_LIT
        dw      $FFF3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      LARGE_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

UNFOLDED_DIE_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $22
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      UNFOLDED_DIE_ANSWER_RENDER_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $632D
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      UNFOLDED_DIE_SECOND_ACTION_C_1
        dw      XT_ARRAY
        dw      $644D
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $641D
        dw      XT_BRANCH
        dw      UNFOLDED_DIE_SECOND_ACTION_C_2
UNFOLDED_DIE_SECOND_ACTION_C_1:
        dw      XT_ARRAY
        dw      $638D
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $635D
UNFOLDED_DIE_SECOND_ACTION_C_2:
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_SET_OBJECT_MODE_1
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

UNFOLDED_DIE_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $22
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      UNFOLDED_DIE_ANSWER_RENDER_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $632D
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      UNFOLDED_DIE_REMAINING_ACTION_C_1
        dw      XT_ARRAY
        dw      $64AD
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $647D
        dw      XT_BRANCH
        dw      UNFOLDED_DIE_REMAINING_ACTION_C_2
UNFOLDED_DIE_REMAINING_ACTION_C_1:
        dw      XT_ARRAY
        dw      $63ED
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $63BD
UNFOLDED_DIE_REMAINING_ACTION_C_2:
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_SET_OBJECT_MODE_1
        dw      UNFOLDED_DIE_ANSWER_RENDER_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

UNFOLDED_DIE_ACTIONS:
        db      $04    ; action count
        dw      UNFOLDED_DIE_SETUP_ACTION    ; setup action
        dw      UNFOLDED_DIE_CORRECT_ACTION    ; correct answer
        dw      UNFOLDED_DIE_SECOND_ACTION    ; second answer
        dw      UNFOLDED_DIE_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 2, 3, 4, 5, 6, 7.
UNFOLDED_DIE_T2_3_4_5_6_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ10_UNFOLDED_DIE_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 5 bytes/row = 20 pixels, 32 rows; 160 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_01:
        db      $0E,$18,$05,$20    ; X reference, Y reference, source-byte width, height
        db      $1F,$24,$35,$00,$06
        db      $AA,$00,$00,$00,$06
        db      $AA,$00,$00,$00,$06
        db      $AA,$00,$00,$00,$11
        db      $FF,$C0,$00,$00,$40
        db      $7F,$F0,$00,$01,$0A
        db      $1F,$FC,$00,$04,$2A
        db      $87,$FF,$00,$12,$FF
        db      $F1,$FF,$C0,$6F,$FF
        db      $FF,$7F,$F0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$A0,$55,$55
        db      $55,$6A,$80,$55,$55
        db      $55,$6A,$00,$55,$55
        db      $55,$68,$00,$55,$55
        db      $55,$60,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 13 bytes/row = 52 pixels, 29 rows; 377 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_02:
        db      $26,$1C,$0D,$1D    ; X reference, Y reference, source-byte width, height
        db      $AF,$79,$01,$00,$00,$00,$03,$FF,$FF,$F8,$00,$00,$00
        db      $00,$F8,$00,$00,$00,$3F,$CC,$3F,$FF,$FF,$FF,$87,$FF
        db      $FF,$FB,$C0,$74,$00,$00,$1F,$7F,$FF,$FF,$FF,$FF,$F7
        db      $75,$FF,$F0,$07,$CF,$7C,$D4,$3F,$FF,$FF,$FC,$FF,$D7
        db      $FF,$CC,$F0,$82,$FF,$FF,$E0,$BF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FC,$F0,$28,$3F,$FF,$0A,$3F,$FF,$FF,$FF,$FF,$FF
        db      $7F,$EC,$30,$00,$C0,$C0,$CA,$FF,$FF,$FF,$FF,$F6,$7F
        db      $DF,$E8,$30,$01,$04,$C4,$0B,$FF,$FF,$FF,$FF,$FF,$F7
        db      $FD,$E8,$30,$00,$D1,$D1,$CB,$FF,$FF,$FF,$FF,$D3,$FD
        db      $FF,$9C,$30,$00,$75,$D7,$4F,$FF,$FF,$FF,$FF,$F7,$FF
        db      $FF,$FC,$30,$00,$1F,$FD,$2F,$FF,$FF,$FF,$FF,$FD,$FF
        db      $FF,$FC,$30,$00,$17,$F5,$BF,$FF,$FF,$FF,$FF,$FF,$4D
        db      $FF,$FC,$30,$00,$07,$F4,$9F,$C3,$FF,$FF,$F7,$FF,$FF
        db      $FF,$FC,$30,$00,$1F,$FD,$07,$FF,$FF,$FC,$FF,$FF,$F3
        db      $FF,$F0,$10,$00,$13,$71,$07,$FF,$FF,$FF,$FF,$FF,$50
        db      $FF,$D0,$30,$00,$05,$54,$03,$FF,$FE,$BF,$FF,$FD,$00
        db      $0F,$C0,$00,$00,$00,$00,$01,$FF,$FE,$BF,$FF,$D5,$15
        db      $43,$F0,$34,$00,$01,$50,$00,$7F,$F4,$3F,$FF,$D4,$55
        db      $50,$FC,$34,$00,$00,$00,$00,$1F,$F0,$FF,$FF,$41,$55
        db      $50,$FC,$34,$00,$00,$00,$00,$07,$FC,$7F,$FC,$05,$55
        db      $40,$F0,$10,$00,$00,$00,$00,$03,$F4,$00,$00,$08,$82
        db      $03,$C0,$00,$00,$00,$00,$00,$03,$D0,$00,$00,$04,$41
        db      $03,$C1,$00,$00,$00,$00,$00,$01,$F0,$40,$00,$0C,$C3
        db      $03,$00,$40,$00,$00,$00,$00,$00,$D0,$00,$00,$00,$00
        db      $0F,$00,$C0,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00
        db      $0C,$02,$C0,$00,$00,$00,$00,$03,$C4,$00,$00,$00,$00
        db      $3C,$03,$C0,$00,$00,$00,$00,$01,$C0,$00,$00,$00,$00
        db      $14,$03,$C0,$00,$00,$00,$00,$0A,$82,$00,$00,$00,$00
        db      $A8,$0A,$00,$00,$00,$00,$00,$2A,$0A,$00,$00,$00,$02
        db      $A0,$28,$00,$00,$00
        db      $00,$01,$55,$55,$54,$00,$00,$00,$00,$F4,$00,$00,$00,$15,$44,$15
        db      $55,$55,$55,$47,$FD,$55,$55,$40,$75,$00,$00,$5F,$55,$55,$55,$55
        db      $FF,$F5,$55,$55,$D0,$03,$CF,$7C,$C0,$15,$55,$55,$54,$FF,$D5,$55
        db      $54,$70,$C2,$FF,$FF,$E0,$D5,$55,$55,$55,$FF,$FD,$55,$54,$D0,$3C
        db      $3F,$FF,$0F,$15,$55,$55,$55,$7F,$FF,$55,$55,$70,$00,$C0,$C0,$C5
        db      $55,$55,$55,$55,$F5,$7F,$D5,$55,$30,$01,$00,$C0,$05,$55,$55,$55
        db      $57,$D5,$57,$FD,$54,$30,$00,$EE,$EE,$C5,$55,$55,$55,$57,$D5,$55
        db      $FF,$5C,$30,$00,$75,$D7,$45,$55,$55,$55,$57,$F5,$55,$FF,$FC,$30
        db      $00,$1F,$FD,$15,$55,$55,$55,$57,$FD,$55,$FF,$FC,$30,$00,$17,$F5
        db      $7D,$55,$55,$55,$57,$FF,$55,$FF,$FC,$30,$00,$07,$F4,$5F,$C1,$55
        db      $55,$57,$FF,$FF,$FF,$FD,$30,$00,$1F,$FD,$07,$FF,$F5,$54,$FF,$FF
        db      $F7,$FF,$F4,$10,$00,$13,$71,$07,$FF,$F5,$5F,$FF,$FF,$51,$FF,$D4
        db      $30,$00,$15,$55,$03,$FF,$FD,$7F,$FF,$FD,$54,$1F,$D0,$00,$00,$00
        db      $00,$01,$FF,$FD,$7F,$FF,$D5,$40,$43,$F0,$34,$00,$00,$00,$00,$7F
        db      $F4,$3F,$FF,$D5,$00,$01,$FC,$34,$00,$00,$00,$00,$1F,$F4,$FF,$FF
        db      $54,$00,$04,$FC,$34,$00,$00,$00,$00,$07,$FC,$7F,$FD,$00,$00,$10
        db      $F4,$10,$00,$00,$00,$00,$03,$F4,$00,$00,$09,$92,$43,$D0,$00,$00
        db      $00,$00,$00,$03,$D0,$00,$00,$00,$00,$03,$C1,$00,$00,$00,$00,$00
        db      $01,$F1,$40,$00,$0C,$C3,$03,$45,$40,$00,$00,$00,$00,$00,$D1,$00
        db      $00,$00,$00,$0F,$01,$40,$00,$00,$00,$00,$00,$D1,$00,$00,$00,$00
        db      $0D,$01,$40,$00,$00,$00,$00,$03,$C5,$00,$00,$00,$00,$3D,$01,$40
        db      $00,$00,$00,$00,$01,$C0,$00,$00,$00,$00,$14,$01,$40,$00,$00,$00
        db      $00,$0F,$C3,$00,$00,$00,$00,$FC,$0F,$40,$00,$00,$00,$00,$3F,$0F
        db      $00,$00,$00,$03,$F0,$3D,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_03:
        db      $17,$18,$09,$24    ; X reference, Y reference, source-byte width, height
        db      $AF,$44,$01,$00,$00,$00,$00,$00,$00
        db      $02,$08,$80,$03,$00,$00,$00,$00,$00
        db      $08,$08,$80,$03,$C0,$00,$00,$00,$00
        db      $20,$82,$08,$0F,$C0,$00,$00,$00,$00
        db      $8A,$88,$2A,$37,$C0,$00,$00,$00,$00
        db      $95,$70,$20,$37,$C0,$00,$00,$00,$00
        db      $9F,$FF,$80,$3F,$F0,$00,$00,$00,$00
        db      $7F,$D7,$C0,$73,$FC,$00,$00,$00,$00
        db      $7F,$43,$E0,$F7,$FC,$00,$00,$00,$01
        db      $FF,$FF,$A8,$7F,$FC,$00,$00,$00,$07
        db      $FF,$FF,$55,$FF,$FF,$40,$00,$00,$17
        db      $FF,$FD,$50,$4F,$F3,$FF,$00,$00,$DF
        db      $FF,$FC,$20,$73,$F3,$7F,$FF,$57,$FF
        db      $FF,$F4,$20,$7D,$F7,$FD,$CD,$FF,$FC
        db      $FF,$F6,$00,$1F,$3F,$DF,$FF,$3F,$F3
        db      $FF,$F6,$00,$17,$CF,$3F,$FF,$CF,$3F
        db      $FF,$DC,$00,$3F,$FF,$CF,$FF,$FF,$FF
        db      $FF,$DC,$00,$05,$3F,$F0,$CF,$FF,$FF
        db      $FF,$F0,$00,$0C,$FF,$FF,$FF,$FF,$FF
        db      $7F,$70,$00,$01,$F3,$FC,$33,$FF,$FD
        db      $F3,$30,$00,$00,$CF,$3F,$FF,$5F,$F7
        db      $CF,$70,$00,$00,$3C,$FF,$C3,$FF,$5F
        db      $FC,$C0,$00,$00,$01,$FF,$FC,$7C,$FF
        db      $F3,$00,$00,$00,$03,$73,$FF,$DC,$FF
        db      $DC,$00,$00,$00,$00,$07,$FF,$F3,$FF
        db      $70,$00,$00,$00,$00,$0C,$FF,$CF,$FD
        db      $00,$00,$00,$00,$00,$01,$FF,$FD,$DC
        db      $00,$00,$00,$00,$00,$00,$7F,$F7,$F4
        db      $00,$00,$00,$00,$00,$00,$3D,$C1,$FC
        db      $00,$00,$00,$00,$00,$00,$1F,$00,$7C
        db      $00,$00,$00,$00,$00,$00,$1C,$00,$1D
        db      $00,$00,$00,$00,$00,$00,$18,$00,$0A
        db      $00,$00,$00,$00,$00,$00,$18,$00,$02
        db      $40,$00,$00,$00,$00,$00,$08,$00,$00
        db      $40,$00,$00,$00,$00,$00,$0A,$00,$00
        db      $A0,$00,$00,$00,$00,$00,$6A,$A0,$0A
        db      $AA
        db      $40,$00,$00,$00,$00,$00,$00,$00,$02,$8A,$80,$03,$00,$00,$00,$00
        db      $00,$0A,$8A,$40,$03,$C0,$00,$00,$00,$00,$2A,$69,$A8,$0F,$C0,$00
        db      $00,$00,$00,$A5,$66,$A6,$37,$C0,$00,$00,$00,$00,$95,$7A,$A0,$37
        db      $C0,$00,$00,$00,$00,$9F,$FF,$80,$3F,$F0,$00,$00,$00,$00,$7F,$D7
        db      $C0,$73,$FC,$00,$00,$00,$00,$7F,$43,$F0,$F7,$FC,$00,$00,$00,$01
        db      $FF,$FF,$FC,$7F,$FC,$00,$00,$00,$07,$FF,$FF,$FF,$FF,$FF,$40,$00
        db      $00,$17,$FF,$FF,$F0,$4F,$F3,$FF,$00,$00,$DF,$FF,$FC,$A0,$73,$F3
        db      $7F,$FF,$57,$FF,$FF,$F6,$A0,$7D,$F7,$FD,$CD,$FF,$FC,$FF,$F6,$80
        db      $1F,$3F,$DF,$FF,$3F,$F3,$FF,$F5,$80,$17,$CF,$3F,$FF,$CF,$3F,$FF
        db      $DC,$00,$3F,$FF,$CF,$FF,$FF,$FF,$FF,$DC,$00,$05,$3F,$F0,$CF,$FF
        db      $FF,$FF,$F0,$00,$0C,$FF,$FF,$FF,$FF,$FF,$7F,$70,$00,$01,$F3,$FC
        db      $33,$FF,$FD,$F3,$30,$00,$00,$CF,$3F,$FF,$5F,$F7,$CF,$70,$00,$00
        db      $3C,$FF,$C3,$FF,$5F,$FC,$C0,$00,$00,$01,$FF,$FC,$7C,$FF,$F3,$00
        db      $00,$00,$03,$73,$FF,$DC,$FF,$DC,$00,$00,$00,$00,$07,$FF,$F3,$FF
        db      $70,$00,$00,$00,$00,$0C,$FF,$CF,$FD,$00,$00,$00,$00,$00,$01,$FF
        db      $FD,$DC,$00,$00,$00,$00,$00,$00,$7F,$F7,$F4,$00,$00,$00,$00,$00
        db      $00,$3D,$C1,$FC,$00,$00,$00,$00,$00,$00,$1F,$00,$7C,$00,$00,$00
        db      $00,$00,$00,$1C,$00,$1D,$00,$00,$00,$00,$00,$00,$3C,$00,$0F,$00
        db      $00,$00,$00,$00,$00,$3C,$00,$03,$C0,$00,$00,$00,$00,$00,$0C,$00
        db      $00,$C0,$00,$00,$00,$00,$00,$0F,$00,$00,$F0,$00,$00,$00,$00,$00
        db      $FF,$F0,$0F,$FF,$C0,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 2 bytes/row = 8 pixels, 9 rows; 18 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_04:
        db      $07,$08,$02,$09    ; X reference, Y reference, source-byte width, height
        db      $1D,$2F
        db      $35,$1A
        db      $70,$6A
        db      $AC,$AA
        db      $A4,$6A
        db      $AB,$EA
        db      $AB,$DA
        db      $A7,$3D
        db      $9F,$0F
        db      $FF,$00,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 4 bytes/row = 16 pixels, 15 rows; 60 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_05:
        db      $0E,$0E,$04,$0F    ; X reference, Y reference, source-byte width, height
        db      $1F,$2A,$30,$00
        db      $05,$40,$00,$00
        db      $55,$54,$00,$01
        db      $55,$55,$00,$06
        db      $55,$56,$40,$18
        db      $55,$54,$90,$15
        db      $95,$59,$50,$56
        db      $15,$52,$54,$55
        db      $A5,$69,$54,$56
        db      $15,$52,$54,$15
        db      $95,$59,$50,$18
        db      $55,$54,$90,$06
        db      $55,$56,$40,$01
        db      $55,$55,$00,$00
        db      $55,$54,$00,$00
        db      $05
        db      $40,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 3 bytes/row = 12 pixels, 60 rows; 180 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_06:
        db      $0A,$23,$03,$3C    ; X reference, Y reference, source-byte width, height
        db      $AF,$B4,$00
        db      $02,$FF,$80
        db      $0A,$AF,$E0
        db      $2F,$FB,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$FF,$B8
        db      $2F,$F0,$F8
        db      $2F,$CF,$38
        db      $2F,$CC,$E8
        db      $2F,$CC,$F8
        db      $0B,$CC,$E0
        db      $2F,$CC,$F8
        db      $0B,$CC,$E0
        db      $0F,$CC,$F0
        db      $03,$CF,$00
        db      $0B,$F0,$E0
        db      $03,$FF,$C0
        db      $0B,$FF,$E0
        db      $03,$FF,$C0
        db      $0A,$FF,$A0
        db      $03,$FF,$C0
        db      $02,$FF,$80
        db      $00,$FF,$00
        db      $02,$FF,$80
        db      $00,$FF,$00
        db      $02,$FF,$80
        db      $00,$FF,$00
        db      $02,$BE,$80
        db      $00,$FF,$00
        db      $02,$BE,$80
        db      $00,$FF,$00
        db      $00,$55,$00
        db      $00,$55,$00
        db      $00,$44,$00
        db      $00,$55,$00
        db      $00,$55,$00
        db      $00,$44,$00
        db      $00,$55,$00
        db      $00,$55,$00
        db      $00,$44,$00
        db      $00,$55,$00
        db      $01,$55,$40
        db      $00,$00,$00
        db      $3B,$FE,$E8
        db      $3F,$FE,$E8,$01,$55,$40
        db      $0D,$55,$50,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15
        db      $55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55
        db      $54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54
        db      $15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$55,$54,$15,$50,$54,$15
        db      $45,$14,$15,$44,$54,$15,$44,$54,$05,$44,$50,$15,$44,$54,$05,$44
        db      $50,$05,$44,$50,$01,$45,$00,$05,$50,$50,$01,$55,$40,$05,$55,$50
        db      $01,$55,$40,$05,$55,$50,$01,$55,$40,$01,$55,$40,$00,$55,$00,$01
        db      $55,$40,$00,$55,$00,$01,$55,$40,$00,$55,$00,$01,$55,$40,$00,$55
        db      $00,$01,$55,$40,$00,$55,$00,$00,$55,$00,$00,$55,$00,$00,$44,$00
        db      $00,$55,$00,$00,$55,$00,$00,$44,$00,$00,$55,$00,$00,$55,$00,$00
        db      $44,$00,$00,$55,$00,$01,$55,$40,$00,$00,$00,$1D,$55,$54,$15,$55
        db      $54
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 12 bytes/row = 48 pixels, 29 rows; 348 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_07:
        db      $22,$16,$0C,$1D    ; X reference, Y reference, source-byte width, height
        db      $1F,$2A,$3C,$00,$05,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$15,$80,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$56,$80,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$01,$5A,$08,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$68,$A4,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$A2,$97,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$56,$8A,$55,$40,$01,$50,$00,$00,$00
        db      $05,$55,$00,$68,$29,$55,$70,$01,$04,$00,$01,$3F
        db      $15,$55,$10,$02,$A5,$55,$54,$01,$14,$41,$13,$70
        db      $15,$54,$50,$2A,$95,$5F,$57,$4C,$50,$41,$3C,$0F
        db      $C5,$51,$14,$09,$55,$55,$D5,$4C,$14,$3F,$C0,$FF
        db      $C5,$45,$44,$03,$55,$55,$D5,$41,$51,$00,$3F,$FF
        db      $C4,$11,$50,$00,$55,$57,$55,$34,$11,$0F,$FF,$FF
        db      $C1,$54,$50,$00,$35,$55,$54,$F4,$D1,$3F,$FF,$FF
        db      $15,$15,$00,$00,$05,$55,$53,$F4,$D4,$FF,$FF,$30
        db      $45,$45,$00,$00,$0D,$55,$4F,$F4,$C3,$FF,$FF,$01
        db      $51,$50,$00,$00,$05,$50,$3F,$F3,$FF,$CF,$C0,$44
        db      $54,$40,$00,$00,$00,$0F,$FF,$FF,$FF,$C0,$15,$45
        db      $14,$00,$00,$00,$3F,$F3,$FF,$FF,$FC,$15,$6E,$81
        db      $40,$00,$00,$00,$37,$FF,$3F,$FF,$01,$5E,$D5,$50
        db      $00,$00,$00,$00,$37,$FF,$F3,$FC,$55,$E5,$50,$00
        db      $00,$00,$00,$00,$3F,$FF,$FF,$01,$5E,$54,$00,$00
        db      $00,$00,$00,$00,$0F,$FF,$FF,$15,$E5,$40,$00,$00
        db      $00,$00,$00,$00,$03,$FF,$F1,$5E,$54,$00,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$15,$A9,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$01,$5E,$95,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$A9,$50,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0A,$D5,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 6 bytes/row = 24 pixels, 22 rows; 132 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_08:
        db      $15,$15,$06,$16    ; X reference, Y reference, source-byte width, height
        db      $18,$26,$3F,$00,$00,$00
        db      $15,$55,$40,$00,$02,$57
        db      $F5,$55,$10,$00,$25,$54
        db      $FD,$54,$50,$00,$95,$55
        db      $3F,$51,$50,$02,$55,$55
        db      $4F,$C5,$50,$09,$55,$55
        db      $53,$35,$50,$05,$55,$55
        db      $44,$FD,$50,$25,$55,$55
        db      $71,$3F,$50,$15,$55,$54
        db      $4C,$4F,$D0,$15,$55,$57
        db      $17,$53,$C0,$15,$55,$44
        db      $C5,$54,$C0,$31,$55,$71
        db      $75,$55,$40,$3C,$54,$4C
        db      $55,$56,$40,$7F,$17,$17
        db      $55,$59,$80,$5F,$C4,$C5
        db      $55,$66,$80,$57,$F1,$75
        db      $55,$99,$00,$55,$CC,$55
        db      $56,$66,$00,$55,$3F,$15
        db      $59,$98,$00,$54,$5F,$C5
        db      $66,$60,$00,$51,$57,$F1
        db      $99,$80,$00,$45,$55,$FD
        db      $68,$00,$00,$15,$55,$42
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 13 bytes/row = 52 pixels, 36 rows; 468 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_09:
        db      $29,$20,$0D,$24    ; X reference, Y reference, source-byte width, height
        db      $1E,$2F,$3A,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$01,$60,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$BC,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$35,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$05,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$02,$90,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$7C,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$3D,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$05,$80,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$02,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$60,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$9C,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$35,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$50,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$01,$40,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$15,$50,$00,$00,$00,$00,$00,$00,$05,$40,$00,$00
        db      $03,$95,$54,$00,$00,$00,$00,$00,$00,$01,$50,$00,$00
        db      $3B,$E5,$54,$00,$00,$00,$00,$00,$00,$00,$54,$00,$01
        db      $BE,$F9,$40,$00,$00,$00,$00,$00,$00,$00,$15,$00,$15
        db      $6F,$BC,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55
        db      $5B,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55
        db      $54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55
        db      $40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$40
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 5 bytes/row = 20 pixels, 15 rows; 75 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_10:
        db      $12,$0E,$05,$0F    ; X reference, Y reference, source-byte width, height
        db      $12,$21,$3C,$00,$05
        db      $55,$40,$00,$02,$55
        db      $55,$5C,$00,$0D,$55
        db      $55,$57,$C0,$39,$55
        db      $55,$55,$70,$35,$55
        db      $55,$55,$78,$79,$55
        db      $55,$55,$C8,$4D,$55
        db      $55,$55,$D8,$53,$D5
        db      $55,$7F,$18,$74,$3F
        db      $FF,$D0,$A8,$75,$40
        db      $00,$25,$98,$75,$55
        db      $5F,$95,$A8,$B5,$55
        db      $5F,$E5,$98,$35,$55
        db      $5F,$95,$A0,$09,$55
        db      $5F,$D5,$80,$00,$95
        db      $5F,$98,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 6 bytes/row = 24 pixels, 23 rows; 138 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_11:
        db      $17,$16,$06,$17    ; X reference, Y reference, source-byte width, height
        db      $AF,$8A,$00,$0E,$AA,$AB
        db      $00,$00,$00,$3A,$CF,$3A
        db      $B0,$00,$00,$EF,$FF,$FF
        db      $AC,$00,$00,$A3,$33,$33
        db      $2B,$00,$00,$BF,$FF,$FF
        db      $FA,$00,$00,$B3,$33,$33
        db      $32,$C0,$00,$BF,$FF,$FF
        db      $FE,$80,$00,$B3,$33,$33
        db      $33,$B0,$00,$BF,$FF,$FF
        db      $FF,$B0,$00,$A3,$33,$33
        db      $33,$B0,$00,$EF,$FF,$FF
        db      $FF,$B0,$00,$2B,$33,$33
        db      $33,$B0,$00,$3A,$FF,$FF
        db      $FF,$B0,$00,$0E,$B3,$33
        db      $3C,$AE,$00,$03,$AB,$FF
        db      $F2,$BB,$00,$00,$2A,$AA
        db      $AA,$12,$E0,$00,$00,$AA
        db      $AB,$44,$B0,$00,$00,$00
        db      $0E,$11,$2E,$00,$00,$00
        db      $0B,$84,$4B,$00,$00,$00
        db      $00,$E1,$12,$00,$00,$00
        db      $00,$B8,$42,$00,$00,$00
        db      $00,$0E,$0A,$00,$00,$00
        db      $00,$0B,$A8,$07,$FF,$FD
        db      $00,$00,$00,$1F,$10,$4F,$D0,$00,$00,$70,$00,$00,$F4,$00,$00,$F4
        db      $44,$44,$7D,$00,$00,$C0,$00,$00,$0F,$00,$00,$C4,$44,$44,$47,$40
        db      $00,$C0,$00,$00,$03,$C0,$00,$C4,$44,$44,$44,$D0,$00,$C0,$00,$00
        db      $00,$D0,$00,$F4,$44,$44,$44,$D0,$00,$70,$00,$00,$00,$D0,$00,$3C
        db      $44,$44,$44,$D0,$00,$1F,$00,$00,$00,$D0,$00,$07,$C4,$44,$40,$F5
        db      $00,$01,$FC,$00,$03,$DD,$00,$00,$1F,$FF,$FF,$EF,$50,$00,$00,$55
        db      $5D,$BB,$D0,$00,$00,$00,$07,$EE,$F5,$00,$00,$00,$05,$FB,$BD,$00
        db      $00,$00,$00,$7E,$EF,$00,$00,$00,$00,$5F,$BF,$00,$00,$00,$00,$07
        db      $FD,$00,$00,$00,$00,$05,$F4
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 1 bytes/row = 4 pixels, 4 rows; 4 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_12:
        db      $03,$03,$01,$04    ; X reference, Y reference, source-byte width, height
        db      $15
        db      $2F
        db      $30
        db      $69
        db      $AA
        db      $AA,$69
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 26 rows; 234 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_13:
        db      $22,$19,$09,$1A    ; X reference, Y reference, source-byte width, height
        db      $1C,$20,$30,$00,$00,$00,$05,$54,$00
        db      $00,$00,$00,$00,$00,$00,$15,$55,$00
        db      $00,$00,$00,$00,$00,$00,$50,$01,$40
        db      $00,$00,$00,$00,$00,$01,$40,$00,$50
        db      $00,$00,$00,$00,$00,$01,$40,$00,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40
        db      $00,$00,$00,$00,$00,$00,$00,$05,$00
        db      $00,$00,$00,$00,$00,$00,$00,$14,$00
        db      $00,$00,$00,$00,$00,$00,$00,$50,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$55,$55,$55,$55,$55
        db      $55,$55,$54,$00,$00,$90,$55,$00,$0B,$00,$C0,$01,$00,$00,$60,$B4
        db      $FF,$B4,$FF,$40,$FD,$40,$FD,$00,$00,$00,$90,$55,$00,$E5,$FF,$80
        db      $01,$00,$00,$6F,$B3,$FF,$DF,$FF,$70,$FC,$6C,$FE,$00,$00,$00,$90
        db      $55,$00,$BE,$FF,$40,$01,$00,$00,$82,$B3,$FF,$04,$00,$18,$FC,$30
        db      $00,$00,$D8,$74,$ED,$74,$02,$75,$00,$00,$90,$55,$00,$0A,$00,$00
        db      $01,$00,$00,$62,$B5,$FF,$BC,$FF,$1C,$FD,$64,$FD,$00,$00,$00,$90
        db      $55,$00,$E5,$FF,$C0,$01,$00,$00,$70,$B5,$FF,$E2,$FF,$64,$FC,$84
        db      $FE,$00,$00,$00,$90,$55,$00,$BF,$FF,$C0,$01,$00,$00,$84,$B4,$FF
        db      $07,$00,$1C,$FC,$60,$00,$00,$1D,$75,$32,$75,$47,$75,$00,$05,$00
        db      $07,$00,$00,$04,$00,$00,$00,$00,$00,$0D,$06,$06,$00,$00,$07,$00
        db      $05,$00,$00,$03,$00,$06,$06,$06,$06,$03,$00,$04,$02,$00,$06,$00
        db      $00,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D,$00
        db      $0F,$07,$00,$0F,$0F,$0F,$00,$00,$04,$00,$00,$07,$00,$05,$00,$00
        db      $00,$00,$00,$00,$04,$00,$00,$07,$00,$05,$00,$00,$03,$00,$06,$06
        db      $06,$06,$03,$00,$04,$02,$00,$06,$00,$00,$00,$0A,$0F,$0D,$00,$00
        db      $00,$0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F,$01
        db      $20,$06,$69,$73,$20,$74,$6F,$20,$03,$61,$73,$20,$53,$67,$4C,$6A
        db      $37,$6D,$A6,$6E,$94,$70,$C1,$72,$AC,$66,$DB,$6C,$F4,$6C,$09,$70
        db      $6F,$72,$DC,$73,$4C,$6A,$53,$67,$A6,$6E,$94,$70,$C1,$72,$37,$6D
        db      $DB,$6C,$AC,$66,$09,$70,$6F,$72,$DC,$73,$F4,$6C,$AC,$66,$DB,$6C
        db      $A6,$6E,$09,$70,$A6,$6E,$C1,$72,$4C,$6A,$4C,$6A,$F4,$6C,$C1,$72
        db      $F4,$6C,$09,$70

VISUAL_ANALOGY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $75D4
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_ANALOGY_SETUP_ACTION_C_1
        dw      XT_LIT
        dw      $755C
        dw      XT_LIT
        dw      $759B
        dw      XT_BRANCH
        dw      VISUAL_ANALOGY_SETUP_ACTION_C_2
VISUAL_ANALOGY_SETUP_ACTION_C_1:
        dw      XT_LIT
        dw      $7517
        dw      XT_LIT
        dw      $7562
VISUAL_ANALOGY_SETUP_ACTION_C_2:
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_ANALOGY_SETUP_ACTION_C_3
        dw      XT_LIT
        dw      $75A4
        dw      XT_BRANCH
        dw      VISUAL_ANALOGY_SETUP_ACTION_C_4
VISUAL_ANALOGY_SETUP_ACTION_C_3:
        dw      XT_LIT
        dw      $756B
VISUAL_ANALOGY_SETUP_ACTION_C_4:
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_LIT
        dw      $FF94
        dw      XT_LIT
        dw      $FFF1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_ARRAY
        dw      $75E1
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFEB
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_ARRAY
        dw      $75ED
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0B
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FFAE
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $75D6
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FF72
        dw      XT_LIT
        dw      $FFBF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $75DD
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FFC5
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $75D6
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FFAF
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_ARRAY
        dw      $75F9
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $15
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $73E7
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7605
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $12
        dw      XT_LIT
        dw      $FFBB
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      LARGE_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
VISUAL_ANALOGY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7611
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $0A
        dw      XT_minussign
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $761D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $0A
        dw      XT_minussign
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_ACTIONS:
        db      $04    ; action count
        dw      VISUAL_ANALOGY_SETUP_ACTION    ; setup action
        dw      VISUAL_ANALOGY_CORRECT_ACTION    ; correct answer
        dw      VISUAL_ANALOGY_SECOND_ACTION    ; second answer
        dw      VISUAL_ANALOGY_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
VISUAL_ANALOGY_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ10_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 1, 4.
VISUAL_ANALOGY_V2_3_T1_4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ10_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 2, 6.
VISUAL_ANALOGY_V4_5_T2_6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ10_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_ANALOGY_V0_1_T0_INIT    ; entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_ANALOGY_V2_3_T1_4_INIT    ; entry 0

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_ANALOGY_V4_5_T2_6_INIT    ; entry 0
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_ANALOGY_V2_3_T1_4_INIT    ; entry 0
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01    ; initializer count
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_ANALOGY_V4_5_T2_6_INIT    ; entry 0
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      UNFOLDED_DIE_T2_3_4_5_6_7_INIT    ; entry 0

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
        db      $00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $55,$40,$00,$00,$00,$00,$00,$00,$00,$90,$A6,$FF,$00,$00,$00,$00
        db      $00,$00,$00,$90,$A6,$FF,$DA,$FF,$00,$00,$00,$00,$00,$90,$A6,$FF
        db      $B5,$FF,$00,$00,$00,$43,$78,$4D,$78,$57,$78,$00,$00,$90,$A6,$FF
        db      $CE,$FF,$00,$00,$00,$00,$00,$90,$00,$00,$EA,$FF,$00,$00,$00,$00
        db      $00,$90,$5A,$00,$CE,$FF,$00,$00,$00,$67,$78,$71,$78,$7B,$78,$04
        db      $00,$81,$02,$B2,$72,$02,$8D,$74,$02,$68,$76,$02,$8D,$74,$00,$8E
        db      $78,$00,$00,$00,$0D,$06,$06,$0F,$03,$07,$00,$0F,$00,$04,$04,$04
        db      $08,$08,$08,$00,$00,$00,$00,$0E,$07,$08,$00,$06,$00,$0A,$0F,$0D
        db      $00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F
        db      $0F,$1A,$6C,$6F,$6F,$6B,$20,$61,$74,$20,$74,$68,$69,$73,$20,$74
        db      $61,$62,$6C,$65,$20,$73,$65,$74,$74,$69,$6E,$67,$21,$77,$68,$69
        db      $63,$68,$20,$70,$6C,$61,$74,$65,$20,$77,$61,$73,$20,$6E,$6F,$74
        db      $20,$6F,$6E,$20,$74,$68,$65,$20,$74,$61,$62,$6C,$65,$3F,$23,$77
        db      $68,$69,$63,$68,$20,$73,$65,$72,$69,$65,$73,$20,$6F,$66,$20,$70
        db      $6C,$61,$74,$65,$73,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D
        db      $65,$3F,$1C,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$70,$6C,$61,$74
        db      $65,$73,$20,$77,$65,$72,$65,$20,$72,$6F,$75,$6E,$64,$3F,$20,$1C
        db      $68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$70,$6C,$61,$74,$65,$73,$20
        db      $77,$65,$72,$65,$20,$73,$71,$75,$61,$72,$65,$3F,$26,$68,$6F,$77
        db      $20,$6D,$61,$6E,$79,$20,$74,$68,$72,$65,$65,$20,$73,$69,$64,$65
        db      $64,$20,$70,$6C,$61,$74,$65,$73,$20,$61,$72,$65,$20,$74,$68,$65
        db      $72,$65,$3F,$31,$48,$D1,$48,$23,$49,$C3,$49,$E6,$6A,$DA,$6B,$CA
        db      $6D,$C6,$6E,$C6,$6C,$E6,$6A,$DA,$6B,$C6,$6E,$CA,$6D,$C2,$6F,$DA
        db      $6B,$E6,$6A,$C2,$6F,$CA,$6D,$C6,$6E,$CA,$6D,$C6,$6E,$CA,$6D,$C6
        db      $6C,$CA,$6D,$C6,$6E,$CA,$6D,$DA,$6B,$B6,$70,$E6,$6A,$B6,$70,$C6
        db      $6E,$E6,$6A,$DA,$6B,$CA,$6D,$DA,$6B,$C6,$6C,$CA,$6D,$C6,$6E,$B6
        db      $70,$DA,$6B,$C6,$6C,$C6,$6E,$CA,$6D,$C2,$6F,$C2,$6F,$C6,$6E,$E6
        db      $6A,$C6,$6C,$CA,$6D,$C2,$6F,$CA,$6D,$DA,$6B,$E6,$6A,$C6,$6E,$C6
        db      $6C,$CA,$6D,$E6,$6A,$DA,$6B,$C6,$6C,$E6,$6A,$CA,$6D,$C6,$6C,$DA
        db      $6B,$C6,$6E,$C6,$6C,$E6,$6A,$C6,$6C,$B6,$70,$CA,$6D,$B6,$70,$C6
        db      $6E,$E6,$6A,$C6,$6C,$C6,$6E,$C2,$6F,$CA,$6D,$E6,$6A,$CA,$6D,$C6
        db      $6C,$C6,$6E,$E6,$6A,$C6,$6C,$E6,$6A,$E6,$6A,$C6,$6C,$DA,$6B,$DA
        db      $6B,$C2,$6F,$B6,$70,$97,$79,$19,$7A,$D3,$79,$E7,$79,$FB,$79,$A1
        db      $79,$DD,$79,$C9,$79,$97,$79,$C9,$79,$23,$7A,$97,$79,$B5,$79,$BF
        db      $79,$B5,$79,$23,$7A,$DD,$79,$2D,$7A,$37,$7A,$E7,$79,$97,$79,$19
        db      $7A,$D3,$79,$E7,$79,$FB,$79,$A1,$79,$DD,$79,$C9,$79,$97,$79,$C9
        db      $79,$D3,$79,$C9,$79,$E7,$79,$FB,$79,$95,$79,$93,$79,$8F,$79,$95
        db      $79,$93,$79,$8F,$79,$A1,$79,$BF,$79,$DD,$79,$F1,$79,$D3,$79,$97
        db      $79,$AB,$79,$E7,$79,$A1,$79,$19,$7A,$F1,$79,$FB,$79,$BF,$79,$AB
        db      $79,$93,$79,$95,$79,$91,$79,$91,$79,$95,$79,$93,$79,$AB,$79,$C9
        db      $79,$A1,$79,$FB,$79,$AB,$79,$05,$7A,$D3,$79,$BF,$79,$05,$7A,$23
        db      $7A,$0F,$7A,$BF,$79,$FB,$79,$97,$79,$91,$79,$91,$79,$93,$79,$93
        db      $79,$91,$79,$91,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A
        db      $79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$E8,$78,$E8,$78,$E8,$78,$E8
        db      $78,$2E,$79,$2E,$79,$4B,$79,$4B,$79,$68,$79,$68,$79,$04,$04,$04
        db      $04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05
        db      $05,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$01,$01,$01,$01,$01
        db      $01,$01,$01,$01,$01,$CF,$2A,$01,$6F,$02,$36,$01,$B8,$02,$A6,$01
        db      $5A,$01,$4C,$01,$B4,$1C,$0C,$1E,$09,$01,$2D,$72,$F2,$2C,$09,$01
        db      $AA,$71,$F2,$2C,$0E,$1F,$9B,$1D,$12,$01,$3E,$5A,$01,$24,$1D,$8A
        db      $02,$43,$01,$FD,$00,$CF,$36,$01,$12,$01,$04,$CF,$01,$EA,$03,$77
        db      $7B,$09,$01,$A5,$FF,$24,$1D,$E2,$03,$7D,$7B,$09,$01,$82,$FF,$24
        db      $1D,$09,$01,$EB,$FF,$3C,$1D,$2A,$01,$6F,$02,$09,$01,$6C,$72,$F2
        db      $2C,$0E,$1F,$9B,$1D,$12,$01,$3E,$5A,$01,$24,$1D,$8A,$02,$FD,$00
        db      $CF,$36,$01,$12,$01,$04,$CF,$01,$EA,$03,$B2,$7B,$09,$01,$9B,$FF
        db      $24,$1D,$E2,$03,$B8,$7B,$09,$01,$79,$FF,$24,$1D,$09,$01,$EF,$FF
        db      $3C,$1D,$2A,$01,$6F,$02,$B8,$02,$25,$01,$88,$31,$4C,$01,$F2,$2C
        db      $0E,$1F,$9B,$1D,$12,$01,$3E,$5A,$01,$24,$1D,$8A,$02,$FD,$00,$CF
        db      $F7,$2C,$1A,$01,$09,$7B,$53,$01,$36,$01,$12,$01,$05,$CF,$01,$EA
        db      $03,$F7,$7B,$09,$01,$7E,$FF,$E2,$03,$FB,$7B,$09,$01,$9F,$FF,$09
        db      $01,$EC,$FF,$54,$1D,$A8,$1E,$F7,$2C,$36,$01,$25,$01,$41,$7A,$4C
        db      $01,$46,$01,$1A,$01,$09,$7B,$53,$01,$31,$7B,$FD,$00,$CF,$DB,$7B
        db      $12,$01,$2D,$DF,$1B,$2C,$1A,$7B,$4D,$F7,$2C,$1A,$01,$09,$7B,$53
        db      $01,$61,$7B,$12,$01,$1E,$DF,$1B,$2C,$1A,$09,$01,$80,$00,$03,$1F
        db      $A8,$1E,$7B,$4D,$F7,$2C,$1A,$01,$09,$7B,$53,$01,$61,$7B,$12,$01
        db      $1E,$DF,$1B,$2C,$1A,$37,$23,$FD,$00,$CF,$99,$15,$09,$01,$9D,$78
        db      $7C,$2D,$09,$01,$9C,$FF,$12,$01,$14,$09,$01,$CD,$78,$F7,$2C,$1A
        db      $01,$1D,$7B,$53,$01,$12,$01,$04,$CF,$01,$EA,$03,$82,$7C,$09,$01
        db      $61,$78,$E2,$03,$86,$7C,$09,$01,$85,$78,$09,$01,$8C,$2D,$37,$8C
        db      $DB,$7B,$21,$1F,$09,$01,$B4,$00,$DF,$1B,$2C,$1A,$EE,$8B,$40,$2D
        db      $09,$01,$9C,$FF,$12,$01,$16,$F7,$2C,$25,$01,$E1,$7A,$4C,$01,$C4
        db      $8B,$12,$01,$03,$2A,$01,$6F,$02,$B8,$02,$25,$01,$F4,$F6,$4C,$01
        db      $08,$16,$8A,$02,$02,$23,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15,$4F
        db      $8B,$F7,$15,$09,$01,$D3,$FF,$12,$01,$05,$61,$8C,$F7,$2C,$36,$01
        db      $25,$01,$69,$7A,$4C,$01,$46,$01,$1A,$01,$1D,$7B,$53,$01,$31,$7B
        db      $02,$23,$F7,$15,$40,$2D,$DB,$7B,$9B,$1E,$12,$01,$1E,$DF,$1B,$2C
        db      $1A,$F7,$2C,$1A,$01,$09,$7B,$53,$01,$9C,$7B,$12,$01,$1E,$DF,$1B
        db      $2C,$1A,$09,$01,$E7,$F6,$3A,$05,$09,$01,$86,$00,$09,$01,$EC,$FF
        db      $54,$1D,$9B,$1E,$09,$01,$68,$76,$B4,$1C,$0C,$1E,$12,$01,$2D,$DF
        db      $1B,$2C,$1A,$DC,$1E,$09,$01,$7F,$00,$24,$1D,$09,$01,$B2,$FD,$5B
        db      $1D,$09,$01,$7B,$FF,$5F,$1C,$21,$1F,$30,$01,$40,$1F,$09,$01,$8B
        db      $78,$B4,$1C,$14,$1F,$0C,$1E,$E7,$15,$76,$4E,$43,$1C,$E9,$19,$E0
        db      $1D,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$F7,$15,$09,$01,$D3,$FF
        db      $12,$01,$05,$61,$8C,$F7,$2C,$36,$01,$25,$01,$91,$7A,$4C,$01,$46
        db      $01,$1A,$01,$1D,$7B,$53,$01,$31,$7B,$02,$23,$F7,$15,$40,$2D,$09
        db      $01,$19,$7C,$DD,$2C,$37,$23,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C
        db      $F7,$15,$09,$01,$D3,$FF,$12,$01,$05,$61,$8C,$F7,$2C,$36,$01,$25
        db      $01,$B9,$7A,$4C,$01,$46,$01,$1A,$01,$1D,$7B,$53,$01,$31,$7B,$02
        db      $23,$F7,$15,$40,$2D,$09,$01,$19,$7C,$DD,$2C,$37,$23,$50,$8C,$FD
        db      $00,$04,$55,$7C,$C8,$7C,$61,$7D,$97,$7D,$CF,$12,$01,$0A,$32,$1B
        db      $12,$01,$0A,$5A,$01,$2B,$8B,$09,$01,$CD,$7D,$FD,$00,$CF,$12,$01
        db      $0F,$32,$1B,$12,$01,$05,$5A,$01,$2B,$8B,$09,$01,$CD,$7D,$FD,$00
        db      $CF,$12,$01,$0A,$32,$1B,$2B,$8B,$09,$01,$CD,$7D,$FD,$00,$CF,$12
        db      $01,$06,$32,$1B,$12,$01,$0E,$5A,$01,$2B,$8B,$09,$01,$CD,$7D,$FD
        db      $00,$01,$D8,$6A,$01,$37,$60,$02,$D8,$6A,$D6,$7D,$01,$1D,$60,$01
        db      $E9,$7D,$01,$2A,$60,$01,$0A,$7E,$01,$FC,$7D,$1D,$7E,$20,$7E,$23
        db      $7E,$28,$7E,$2B,$7E,$2E,$7E,$31,$7E,$34,$7E,$09,$01,$A4,$79,$F2
        db      $2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D
        db      $0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$04,$56,$7D
        db      $A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32,$1B,$2B,$8B,$09,$01
        db      $69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7,$6E,$9D,$79,$03,$D5
        db      $6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29,$68,$03,$11,$6F,$93
        db      $54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F,$29,$68,$02,$6B,$6F
        db      $29,$68,$80,$7E,$85,$7E,$8A,$7E,$91,$7E,$98,$7E,$9F,$7E,$A4,$7E
        db      $A9,$7E,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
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
        db      $FF,$FF,$FF,$FF
