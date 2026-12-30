; Professor Pac-Man program ROM PPS8
; Bank configuration 1, CPU address $A000-$BFFF
; Configuration-1 attract and game progression, graphics and native leaves.
; Native mnemonics, threaded tokens, structured records and addressed data.

        include "src/profpac_common.include"

        org     $A000

; Continuation of configuration-1 image at PPS7:$9D7F; both devices simultaneously mapped in CPU window. No extra header.
PROGRAM_IMAGE_SPAN_9D7F_TAIL:
        db      $AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00,$52,$AA,$A0,$F0,$00,$01,$42
        db      $AA,$A3,$C0,$00,$00,$05,$4A,$AA,$A8,$F0,$00,$00,$00,$14,$AA,$A8
        db      $3C,$14,$AA,$AA,$AA,$8F,$52,$AA,$AA,$80,$2A,$AA,$AA,$3C,$00,$50
        db      $AA,$AA,$83,$C0,$00,$14,$2A,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$00
        db      $00,$52,$AA,$A8,$3C,$00,$05,$0A,$AA,$A3,$C0,$00,$00,$05,$0A,$AA
        db      $A8,$3C,$00,$00,$00,$14,$AA,$AA,$0F,$14,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$80,$2A,$AA,$AA,$3C,$01,$52,$AA,$AA,$A3,$F0,$00,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$03,$00,$00,$00,$00,$52,$AA,$AA,$0F,$00,$14,$2A
        db      $AA,$A3,$C0,$00,$00,$15,$2A,$AA,$AA,$3F,$00,$00,$00,$14,$AA,$AA
        db      $83,$C4,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A0,$AA,$AA,$AA,$3C,$05,$42
        db      $AA,$AA,$A0,$F0,$00,$14,$AA,$AA,$AA,$AA,$AA,$A0,$3F,$C0,$00,$00
        db      $00,$52,$AA,$AA,$83,$C0,$50,$AA,$AA,$A3,$C0,$00,$00,$54,$2A,$AA
        db      $AA,$0F,$00,$00,$00,$14,$AA,$AA,$A0,$F0,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$AA,$AA,$AA,$AA,$3C,$05,$0A,$AA,$AA,$A8,$3C,$00,$14,$AA,$AA
        db      $AA,$AA,$AA,$03,$FC,$05,$55,$40,$00,$52,$AA,$AA,$A0,$F1,$42,$AA
        db      $AA,$A3,$C0,$00,$00,$50,$AA,$AA,$AA,$83,$C0,$00,$00,$14,$AA,$AA
        db      $A8,$3C,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$AA,$A8,$3C,$15,$2A
        db      $AA,$AA,$AA,$3F,$00,$54,$AA,$AA,$AA,$AA,$A0,$3F,$C0,$05,$55,$40
        db      $00,$52,$AA,$AA,$A8,$3C,$0A,$AA,$AA,$A3,$C0,$00,$01,$52,$AA,$AA
        db      $AA,$A3,$F0,$00,$00,$14,$AA,$AA,$AA,$0C,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$AA,$AA,$AA,$A8,$3C,$54,$2A,$AA,$AA,$AA,$0F,$00,$10,$AA,$AA
        db      $AA,$AA,$03,$FC,$00,$05,$00,$00,$00,$52,$AA,$AA,$AA,$0C,$2A,$AA
        db      $AA,$A3,$C0,$00,$05,$42,$AA,$AA,$AA,$A0,$F0,$00,$00,$14,$AA,$AA
        db      $AA,$80,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$AA,$A0,$F0,$50,$AA
        db      $AA,$AA,$AA,$83,$C0,$12,$AA,$AA,$AA,$A0,$3F,$C0,$00,$05,$2A,$A8
        db      $00,$52,$AA,$AA,$AA,$80,$AA,$AA,$AA,$A3,$C0,$00,$05,$0A,$AA,$AA
        db      $AA,$A8,$3C,$00,$00,$14,$AA,$AA,$AA,$A0,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$AA,$AA,$AA,$80,$F1,$52,$AA,$AA,$AA,$AA,$A3,$F0,$10,$AA,$AA
        db      $AA,$AA,$0C,$00,$00,$00,$2A,$A8,$00,$52,$AA,$AA,$AA,$A2,$AA,$AA
        db      $AA,$A3,$C0,$00,$15,$2A,$AA,$AA,$AA,$AA,$3F,$00,$00,$14,$AA,$AA
        db      $AA,$A8,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$A8,$0F,$C5,$42,$AA
        db      $A8,$2A,$AA,$A0,$F0,$14,$AA,$AA,$AA,$AA,$A0,$00,$00,$00,$2A,$A8
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$00,$54,$2A,$AA,$82
        db      $AA,$AA,$0F,$00,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$A8,$00,$00,$3F,$05,$0A,$AA,$A0,$0A,$AA,$A8,$3C,$14,$AA,$AA
        db      $AA,$AA,$AA,$00,$00,$00,$2A,$A8,$F0,$52,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C0,$00,$50,$AA,$AA,$00,$AA,$AA,$83,$C0,$00,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$FF,$FF,$FC,$15,$2A,$AA
        db      $A0,$0A,$AA,$AA,$3F,$04,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$00,$00
        db      $F0,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$01,$52,$AA,$AA,$00
        db      $AA,$AA,$A3,$F0,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$A8,$FF,$FF,$C0,$54,$2A,$AA,$A8,$2A,$AA,$AA,$0F,$00,$AA,$AA
        db      $AA,$AA,$AA,$AA,$00,$00,$00,$FF,$F0,$52,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C0,$05,$42,$AA,$AA,$82,$AA,$AA,$A0,$F0,$00,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$00,$50,$AA,$AA
        db      $AA,$AA,$AA,$AA,$83,$C0,$2A,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$FF
        db      $F0,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$05,$0A,$AA,$AA,$AA
        db      $AA,$AA,$A8,$3C,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$A8,$F0,$00,$01,$52,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$F1,$2A,$AA
        db      $AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C0,$15,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$3F,$00,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$05,$42,$AA,$AA
        db      $AA,$AA,$AA,$AA,$A0,$F0,$0A,$AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$00
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$54,$2A,$AA,$AA,$AA
        db      $AA,$AA,$AA,$0F,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$A8,$F0,$00,$05,$0A,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$3C,$02,$AA
        db      $AA,$AA,$AA,$AA,$A0,$FC,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C0,$50,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$83,$C0,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$15,$2A,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$3F,$02,$AA,$AA,$AA,$AA,$AA,$A3,$F0,$00,$00
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C1,$52,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$A3,$F0,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA
        db      $AA,$A8,$F0,$00,$54,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$0F,$00,$AA
        db      $AA,$AA,$AA,$AA,$83,$C0,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C5,$42,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$F0,$14,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$02,$AA,$AA,$A8,$F0,$00,$00,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$83,$C0,$0A,$AA,$AA,$AA,$A8,$0F,$C0,$00,$00
        db      $00,$02,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$0A,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$A8,$3C,$00,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$02,$AA
        db      $AA,$A8,$F0,$00,$02,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$F0,$02
        db      $AA,$AA,$AA,$A0,$FF,$00,$00,$00,$00,$02,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A3,$C0,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$3F,$00,$AA,$AA
        db      $AA,$AA,$AA,$AA,$AA,$8F,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$03,$F0,$00,$2A,$AA,$AA,$03,$FC,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$00,$03
        db      $FF,$FF,$F0,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$03
        db      $00,$08,$00,$0F,$C0,$00,$00,$00,$00,$00,$03,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$C0,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$00,$3F
        db      $FF,$FF,$FF,$FF,$FF,$FF,$00,$03,$FF,$FF,$F0,$00,$00,$3F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$3F,$C0,$FF,$FF,$00,$00,$00,$00
        db      $00,$00,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$03,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$F0,$00,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $03,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
PROGRAM_IMAGE_SPAN_9D7F_TAIL_END:
        db      $00,$00,$00
; Direct 2-bpp object image; four-byte geometry, 57 source bytes per row, 24 rows; descriptor operand pps8:$B73E; ATTRACT_CHALLENGE_PROMPT_TASK.
PROGRAM_IMAGE_A59E:
        db      $00,$00
        db      $39,$18,$19,$20,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55
        db      $55,$55,$54,$00,$05,$55,$55,$55,$55,$40,$00,$00,$05,$55,$55,$40
        db      $00,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$01,$55
        db      $55,$55,$55,$50,$00,$55,$55,$55,$55,$54,$00,$01,$55,$55,$50,$00
        db      $01,$55,$55,$55,$55,$50,$00,$55,$55,$55,$55,$55,$40,$05,$55,$55
        db      $55,$55,$54,$00,$00,$55,$55,$55,$54,$00,$15,$55,$55,$55,$55,$55
        db      $05,$55,$55,$55,$55,$55,$40,$15,$55,$55,$55,$55,$50,$05,$55,$55
        db      $55,$55,$54,$00,$15,$55,$55,$55,$00,$01,$55,$55,$55,$55,$55,$00
        db      $55,$55,$55,$55,$55,$50,$05,$55,$55,$55,$55,$55,$00,$01,$55,$55
        db      $55,$55,$00,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40
        db      $55,$55,$55,$55,$55,$50,$15,$55,$55,$55,$55,$54,$00,$55,$55,$55
        db      $55,$40,$01,$55,$55,$55,$55,$55,$40,$55,$55,$55,$55,$55,$54,$05
        db      $55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$55,$40,$15,$55,$55,$55
        db      $55,$55,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55
        db      $55,$55,$55,$55,$54,$01,$55,$55,$55,$55,$50,$01,$55,$55,$55,$55
        db      $55,$50,$55,$55,$50,$55,$55,$54,$05,$55,$55,$05,$55,$55,$40,$15
        db      $55,$54,$15,$55,$50,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55
        db      $55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$05,$55
        db      $55,$05,$55,$54,$01,$55,$55,$41,$55,$55,$50,$55,$55,$40,$15,$55
        db      $55,$05,$55,$54,$01,$55,$55,$50,$15,$55,$50,$05,$55,$50,$15,$55
        db      $55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55
        db      $50,$55,$55,$55,$55,$55,$54,$05,$55,$54,$01,$55,$54,$01,$55,$55
        db      $00,$55,$55,$54,$55,$55,$40,$15,$55,$55,$05,$55,$54,$01,$55,$55
        db      $50,$55,$55,$50,$05,$55,$54,$15,$55,$55,$40,$00,$00,$05,$55,$55
        db      $00,$00,$00,$01,$55,$55,$55,$50,$00,$00,$55,$55,$55,$54,$00,$00
        db      $15,$55,$54,$01,$55,$55,$01,$55,$55,$00,$55,$55,$54,$55,$55,$50
        db      $55,$55,$55,$05,$55,$55,$05,$55,$55,$50,$55,$55,$54,$15,$55,$54
        db      $15,$55,$55,$40,$00,$00,$05,$55,$55,$00,$00,$00,$01,$55,$55,$55
        db      $54,$00,$00,$55,$55,$55,$55,$00,$00,$15,$55,$55,$05,$55,$55,$01
        db      $55,$55,$41,$55,$55,$54,$55,$55,$55,$55,$55,$55,$05,$55,$55,$55
        db      $55,$55,$50,$55,$55,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$05
        db      $55,$55,$55,$55,$55,$40,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55
        db      $40,$00,$15,$55,$55,$55,$55,$55,$01,$55,$55,$55,$55,$55,$54,$55
        db      $55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55
        db      $55,$54,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$15
        db      $55,$55,$55,$40,$00,$05,$55,$55,$55,$50,$00,$15,$55,$55,$55,$55
        db      $55,$01,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55,$54,$05,$55
        db      $55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$55,$15,$55,$55,$55,$55
        db      $55,$05,$55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$50,$00,$01,$55
        db      $55,$55,$54,$00,$55,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55
        db      $50,$55,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$55,$41,$55,$55
        db      $55,$55,$55,$55,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55
        db      $40,$01,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$00,$55,$55,$55
        db      $55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$50
        db      $05,$55,$55,$55,$55,$55,$00,$55,$55,$55,$55,$55,$54,$15,$55,$55
        db      $55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$00,$55,$55,$55,$55,$00
        db      $00,$15,$55,$55,$55,$40,$15,$55,$55,$55,$55,$55,$01,$55,$55,$55
        db      $55,$55,$40,$55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$55,$50,$00
        db      $55,$55,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55
        db      $55,$55,$40,$00,$15,$55,$55,$55,$40,$00,$05,$55,$55,$55,$50,$15
        db      $55,$55,$55,$55,$55,$01,$55,$55,$55,$55,$54,$00,$55,$55,$55,$55
        db      $54,$00,$05,$55,$55,$55,$55,$00,$00,$55,$55,$55,$55,$55,$54,$15
        db      $55,$55,$00,$00,$00,$05,$55,$55,$00,$00,$00,$00,$00,$05,$55,$55
        db      $55,$50,$00,$01,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$01,$55
        db      $55,$55,$55,$40,$00,$55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55
        db      $00,$00,$55,$55,$55,$55,$55,$54,$15,$55,$55,$00,$00,$00,$05,$55
        db      $55,$00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$01,$55,$55,$55
        db      $54,$15,$55,$55,$55,$55,$55,$01,$55,$55,$41,$55,$40,$00,$55,$55
        db      $54,$00,$00,$00,$05,$55,$55,$05,$55,$40,$00,$15,$55,$55,$55,$55
        db      $50,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55
        db      $55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$54
        db      $01,$55,$55,$41,$55,$50,$00,$55,$55,$54,$00,$00,$00,$05,$55,$55
        db      $05,$55,$50,$00,$15,$55,$55,$55,$55,$40,$15,$55,$55,$00,$00,$00
        db      $05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55
        db      $55,$55,$54,$05,$55,$55,$55,$55,$50,$01,$55,$55,$41,$55,$54,$00
        db      $55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55,$54,$00,$05,$55,$55
        db      $55,$55,$40,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41
        db      $55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$01,$55,$55,$55
        db      $55,$50,$01,$55,$55,$41,$55,$55,$00,$55,$55,$54,$00,$00,$00,$05
        db      $55,$55,$05,$55,$55,$00,$01,$55,$55,$55,$55,$00,$15,$55,$55,$00
        db      $00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$40,$55
        db      $55,$55,$55,$55,$50,$00,$55,$55,$55,$55,$40,$01,$55,$55,$41,$55
        db      $55,$40,$55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55,$55,$40,$00
        db      $55,$55,$55,$54,$00,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55
        db      $55,$41,$55,$55,$55,$55,$55,$00,$55,$55,$55,$55,$55,$40,$00,$15
        db      $55,$55,$55,$00,$01,$55,$55,$41,$55,$55,$50,$55,$55,$54,$00,$00
        db      $00,$05,$55,$55,$05,$55,$55,$50,$00,$05,$55,$55,$40,$00,$15,$55
        db      $55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$50
        db      $00,$55,$55,$55,$55,$54,$00,$00,$01,$55,$55,$50,$00,$01,$55,$55
        db      $41,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$15,$55,$00,$00,$00,$00,$00,$00
PROGRAM_IMAGE_A59E_END:
        db      $00,$00,$00
; Direct 2-bpp object image; four-byte geometry, 41 source bytes per row, 30 rows; descriptor operand pps8:$B72F; ATTRACT_CHALLENGE_PROMPT_TASK.
PROGRAM_IMAGE_AAFD:
        db      $51,$0F,$29
        db      $1E,$1A,$27,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$80
        db      $00,$00,$98,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$95,$AA,$58,$00,$02,$44,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09,$60
        db      $00,$94,$00,$01,$84,$09,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$16,$00,$00,$26,$00,$09,$04,$24,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02
        db      $60,$01,$40,$26,$00,$06,$04,$18,$40,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$09,$80,$06,$80,$26,$00,$24,$24
        db      $90,$40,$00,$00,$15,$50,$25,$56,$15,$85,$55,$60,$15,$82,$56,$01
        db      $54,$55,$41,$50,$01,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$26,$00,$18,$00,$14,$00,$18,$18,$60,$40,$00,$00,$15,$50,$25
        db      $56,$15,$85,$55,$56,$15,$82,$56,$01,$58,$55,$41,$50,$05,$60,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$98,$00,$90,$00,$58,$00
        db      $10,$10,$42,$40,$00,$00,$95,$50,$15,$56,$95,$A5,$80,$55,$15,$89
        db      $55,$89,$52,$59,$62,$58,$25,$80,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$60,$00,$60,$05,$A0,$00,$10,$92,$41,$80,$00,$00,$95
        db      $54,$55,$54,$95,$25,$80,$15,$85,$49,$55,$85,$61,$51,$50,$54,$15
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40,$00,$41,$5A
        db      $09,$58,$10,$61,$81,$00,$00,$00,$96,$54,$56,$58,$96,$25,$80,$25
        db      $85,$45,$65,$45,$41,$62,$50,$54,$54,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$80,$02,$40,$60,$24,$04,$10,$41,$86,$06,$06
        db      $00,$54,$55,$52,$58,$94,$15,$00,$25,$85,$45,$45,$45,$49,$62,$58
        db      $95,$58,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09,$00,$01
        db      $80,$18,$10,$00,$11,$01,$04,$24,$06,$02,$54,$55,$51,$5A,$54,$15
        db      $00,$15,$89,$55,$89,$55,$85,$40,$54,$15,$60,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$09,$00,$09,$00,$24,$60,$14,$14,$01,$18
        db      $18,$24,$02,$54,$95,$61,$52,$54,$16,$00,$95,$01,$55,$81,$55,$05
        db      $55,$54,$25,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09
        db      $00,$06,$10,$24,$40,$98,$54,$01,$40,$90,$18,$02,$58,$95,$49,$62
        db      $58,$96,$02,$54,$01,$55,$01,$55,$25,$55,$56,$25,$80,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$09,$80,$14,$18,$98,$60,$50,$64
        db      $06,$41,$50,$90,$01,$58,$95,$85,$62,$58,$95,$55,$58,$02,$56,$02
        db      $56,$15,$80,$15,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$80,$98,$25,$60,$95,$85,$89,$58,$96,$15,$60,$01,$58,$15
        db      $05,$61,$58,$55,$55,$80,$02,$54,$00,$54,$15,$00,$15,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$6A,$60,$0A,$80,$2A
        db      $0A,$02,$A0,$28,$2A,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$95,$80,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$2A,$00,$00
        db      $00,$00,$00,$00,$00,$00,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        db      $45,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$24,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$10,$54,$10,$01,$01,$05,$41,$01,$10,$04,$04,$40,$44,$04,$44
        db      $40,$18,$01,$01,$00,$40,$00,$15,$41,$05,$41,$04,$55,$41,$50,$05
        db      $50,$55,$05,$45,$51,$50,$40,$45,$51,$50,$11,$01,$10,$01,$45,$10
        db      $11,$45,$10,$01,$10,$11,$01,$10,$44,$40,$90,$04,$41,$00,$40,$00
        db      $10,$11,$10,$01,$04,$04,$04,$00,$04,$04,$40,$10,$04,$01,$04,$40
        db      $44,$01,$04,$41,$00,$04,$01,$11,$10,$01,$11,$10,$00,$40,$04,$00
        db      $40,$44,$40,$A0,$04,$41,$00,$40,$00,$15,$41,$10,$51,$54,$04,$01
        db      $40,$05,$50,$55,$05,$05,$51,$50,$11,$05,$51,$04,$41,$00,$04,$01
        db      $01,$10,$11,$01,$10,$01,$10,$11,$01,$10,$44,$40,$00,$15,$51,$00
        db      $40,$00,$10,$11,$10,$11,$04,$04,$00,$10,$04,$04,$40,$00,$44,$01
        db      $04,$11,$04,$01,$04,$11,$01,$10,$01,$01,$05,$41,$01,$15,$44,$04
        db      $40,$44,$04,$44,$40,$00,$10,$11,$54,$55,$00,$10,$11,$05,$41,$04
        db      $04,$05,$40,$04,$04,$55,$15,$05,$51,$04,$04,$05,$51,$50,$10,$54
        db      $10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$04,$00,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $01,$45,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
PROGRAM_IMAGE_AAFD_END:
        db      $00
        db      $00,$00
; Counted glyph string; 30 characters; descriptor operand $B10A followed by glyph rendering.
PROGRAM_TEXT_AFD2:
        db      $1E,$66,$72,$65,$65,$20,$70,$6C,$61,$79,$2C,$20,$73,$6F
        db      $20,$68,$69,$74,$20,$74,$68,$65,$20,$62,$75,$74,$74,$6F,$6E,$21
        db      $21
PROGRAM_TEXT_AFD2_END:
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Sole attract-screen action at $B4F2.
; Fully decoded 113-cell TERSE definition.
ATTRACT_SCREEN_ACTION_ENTRY:
; ATTRACT_SCREEN_ACTION_ENTRY: decoded TERSE action; original bytes $AFF1–$B115.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     $36D5
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LITbyte
        db     $60
        dw     XT_LITbyte
        db     $63
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES
        dw     XT_LIT
        dw     $37A7
        dw     XT_LIT
        dw     $38AE
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FFA0
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES
        dw     XT_LIT
        dw     $3937
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_0
        dw     XT_LITbyte
        db     $63
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $3C7C
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $3A53
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $39C0
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $0A
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFFB
        dw     XT_LITbyte
        db     $3B
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $F6FD
        dw     XT_DUP
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_LIT
        dw     $E147
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ATTRACT_SCREEN_ACTION_ENTRY_BR1
        dw     XT_DUP
        dw     XT_1plusBbang
ATTRACT_SCREEN_ACTION_ENTRY_BR1:
        dw     XT_Bat
        dw     XT_0
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $02
        dw     $216D
        dw     XT_LITbyte
        db     $02
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LITbyte
        db     $0F
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $49
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $F6FD
        dw     XT_DUP
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_LIT
        dw     $E1E2
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $06
        dw     $216D
        dw     XT_LITbyte
        db     $06
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     $FF89
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $F6FD
        dw     XT_LIT
        dw     $E1DE
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $06
        dw     $216D
        dw     XT_LITbyte
        db     $06
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     $F727
        dw     XT_BZERO
        dw     $359F
        dw     XT_LIT
        dw     $F727
        dw     XT_BONE
        dw     $359F
        dw     $33BC
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ATTRACT_SCREEN_ACTION_ENTRY_BR2
        dw     XT_LIT
        dw     $FFB0
        dw     XT_LIT
        dw     $FFA0
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $AFD2
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_UPDATE_OBJECT_GLYPH
ATTRACT_SCREEN_ACTION_ENTRY_BR2:
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 35 rows; descriptor operand $B4E4.
PROGRAM_IMAGE_B116:
        db      $11,$13,$0D,$23,$12,$25,$30,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02
        db      $A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$80,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$AA,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$01,$55,$40,$00
        db      $00,$00,$AA,$80,$00,$00,$00,$00,$00,$05,$55,$50,$00,$00,$02,$AA
        db      $00,$00,$00,$00,$00,$00,$14,$00,$14,$00,$00,$0A,$A8,$00,$00,$00
        db      $00,$00,$00,$50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$50,$00,$05
        db      $40,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05,$56,$8A,$A8
        db      $AA,$AA,$AA,$AA,$AA,$AA,$A0,$14,$00,$15,$5A,$2A,$A2,$AA,$AA,$AA
        db      $AA,$AA,$AA,$00,$05,$55,$55,$58,$82,$8A,$AA,$AA,$AA,$AA,$AA,$80
        db      $00,$01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00,$00,$00,$00
        db      $00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$A0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$50,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00
        db      $05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$05,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$40,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$50
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00
        db      $00
PROGRAM_IMAGE_B116_END:
        db      $00,$00,$00
; Animation frame with four-byte geometry, 14 source bytes per row, 19 rows; frame-list descriptor pps8:$B410.
PROGRAM_IMAGE_B2E4:
        db      $13,$08,$0E,$13,$12,$25,$30,$00,$15,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$01,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$05,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05
        db      $00,$00,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$01,$40,$01
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$55,$55,$56,$A8
        db      $2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$00,$00,$15,$54,$01,$A8,$28,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA
        db      $AA,$AA,$A0,$00,$00,$15,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$50,$00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50
        db      $00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$50,$00,$00,$00,$00,$00
        db      $00,$00
PROGRAM_IMAGE_B2E4_END:
        db      $00,$00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74
        db      $68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$3F
; Extended descriptor prefix; flag bit 7 set; operand $B533. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_B410:
        db      $02,$00,$81
PROGRAM_DESCRIPTOR_HEADER_B410_END:
; Animation duration / little-endian frame pointer records, configuration 1; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_B410:
        db      $06    ; frame duration
        dw      PROGRAM_IMAGE_B116    ; frame image pointer
        db      $04    ; frame duration
        dw      PROGRAM_IMAGE_B2E4    ; frame image pointer
        db      $00    ; zero-duration redirect
        dw      PROGRAM_FRAME_LIST_B410    ; restart frame list
PROGRAM_FRAME_LIST_B410_END:
; Reachable TERSE entry in shared/overlapping game-thread bytes.
ATTRACT_DEMO_STAGE_ENTRY:
        rst     $08
        db      $99,$15,$A8
        db      $1E,$09,$01,$B0,$FF,$09,$01,$D8,$FF,$54,$1D,$09,$01,$16,$B1,$B4
        db      $1C,$0C,$1E,$09,$01,$74,$FF,$24,$1D,$09,$01,$2F,$32,$B4,$1C,$0C
        db      $1E,$09,$01,$96,$00,$DF,$1B,$2C,$1A,$F3,$1D,$12,$01,$32,$DF,$1B
        db      $2C,$1A,$09,$01,$B0,$FF,$24,$1D,$09,$01,$16,$B1,$F2,$2C,$12,$01
        db      $3C,$24,$1D,$14,$1F
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Shared entry $B465 participates in the overlapping $B41C/$B499
; attract-demonstration thread. Bytes are retained pending a unified
; control-flow rendering, rather than duplicated across definitions.
ATTRACT_DEMO_SHARED_CONTINUATION:
        rst     $08
        db      $1E,$09,$01,$10,$B4,$B4,$1C,$02,$23,$09
        db      $01,$64,$00,$DF,$1B,$09,$01,$56,$F7,$1D,$1C,$E9,$19,$30,$1C,$EA
        db      $03,$8D,$B4,$09,$01,$DB,$F6,$3A,$05,$E2,$03,$95,$B4,$09,$01,$16
        db      $B1,$B4,$1C,$34,$1E,$54,$22,$FD,$00
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Second task in ATTRACT_DEMO_QUESTION_ACTIONS ($B4F5).
; Shares control flow with the preceding $B465 entry.
ATTRACT_DEMO_SECOND_ACTION:
        rst     $08
        db      $99,$15,$A8,$1E,$09,$01
        db      $74,$FF,$12,$01,$05,$54,$1D,$09,$01,$AA,$31,$B4,$1C,$0C,$1E,$09
        db      $01,$B0,$FF,$24,$1D,$09,$01,$16,$B1,$B4,$1C,$C2,$1E,$0C,$1E,$02
        db      $23,$54,$22,$FD,$00
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Third task in ATTRACT_DEMO_QUESTION_ACTIONS ($B4F5).
; Standalone non-overlapping 17-cell TERSE word.
ATTRACT_DEMO_THIRD_ACTION:
; ATTRACT_DEMO_THIRD_ACTION: decoded TERSE action; original bytes $B4C5–$B4F1.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $FF74
        dw     XT_LIT
        dw     $FFB5
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $329A
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FFBA
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $B116
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
ATTRACT_SCREEN_ACTIONS:
        db      $01    ; action count
        dw      ATTRACT_SCREEN_ACTION_ENTRY    ; action word
ATTRACT_DEMO_QUESTION_ACTIONS:
        db      $03    ; action count
        dw      ATTRACT_DEMO_STAGE_ENTRY    ; action word
        dw      ATTRACT_DEMO_SECOND_ACTION    ; action word
        dw      ATTRACT_DEMO_THIRD_ACTION    ; action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
ATTRACT_DEMO_QUESTION_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $B4F2
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $FFB0
        dw     XT_LITbyte
        db     $17
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $B3F5
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_LITbyte
        db     $01
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_INITIALIZE_OBJECT_DRAW_STATE
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $5A
        dw     XT_LIT
        dw     $FFF1
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $B410
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LITbyte
        db     $50
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_LIT
        dw     $F756
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT4
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ATTRACT_DEMO_QUESTION_TASK_BR1
        dw     XT_LIT
        dw     $B4F5
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $0064
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_LIT
        dw     $F6DB
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT4
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ATTRACT_DEMO_QUESTION_TASK_BR1
        dw     XT_LITbyte
        db     $50
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
ATTRACT_DEMO_QUESTION_TASK_BR1:
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
        db     $5E,$5E,$00,$4A,$4A,$00,$3E,$3E,$00
        db      $2E,$2E,$2E,$2E,$2E,$2E,$2E,$00,$00,$00,$7E,$7E,$7E,$7E,$7E,$00
        db      $BD,$BD,$BD,$BD,$BD,$BD,$BD,$77,$B5,$87,$B5,$01,$0F,$FF,$97,$B5
        db      $97,$B5,$99,$B5,$30
; Animation frame with four-byte geometry, 1 source bytes per row, 1 rows; frame-list descriptor pps8:$B5AA.
PROGRAM_IMAGE_B5A5:
        db      $00,$00,$01,$01,$00
PROGRAM_IMAGE_B5A5_END:
; Extended descriptor prefix; flag bit 7 set; operand $B5FC. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_B5AA:
        db      $02,$00,$81
PROGRAM_DESCRIPTOR_HEADER_B5AA_END:
; Animation duration / little-endian frame pointer records, configuration 1; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_B5AA:
        db      $08    ; frame duration
        dw      PPS7_FRAME_9AFF_ADDR    ; frame image pointer
        db      $04    ; frame duration
        dw      PROGRAM_IMAGE_B5A5    ; frame image pointer
        db      $00    ; zero-duration redirect
        dw      PROGRAM_FRAME_LIST_B5AA    ; restart frame list
PROGRAM_FRAME_LIST_B5AA_END:
; Counted glyph string; descriptor operand pps8:$B71F, joined at $B721, followed by glyph rendering at $B723.
PROGRAM_TEXT_B5B6:
        db      $19,$20,$69,$6E,$73,$65,$72,$74,$20,$63
        db      $6F,$69,$6E,$20,$74,$6F,$20,$63,$68,$61,$6C,$6C,$65,$6E,$67,$65
PROGRAM_TEXT_B5B6_END:
APPLY_DESCRIPTOR_AND_SET_VALUES:
        rst     $08
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_RETURN
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_B5D7:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LITbyte
        db     $04
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw     XT_LIT
        dw     $0064
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $9ADA
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $9B18
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $B5AA
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LITbyte
        db     $02
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_DUP
        dw     XT_BZERO
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; First action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 15-cell TERSE definition.
ATTRACT_PROMPT_STAGE_ENTRY:
; ATTRACT_PROMPT_STAGE_ENTRY: decoded TERSE action; original bytes $B613–$B63A.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $0064
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $9D6D
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LITbyte
        db     $02
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw     XT_LITbyte
        db     $03
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
TERSE_COLON_B63B:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_SET_OBJECT_FLAGS_0F_10_BIT3
        dw      XT_RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Second action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 23-cell TERSE definition.
ATTRACT_PROMPT_SECOND_ACTION:
; ATTRACT_PROMPT_SECOND_ACTION: decoded TERSE action; original bytes $B642–$B67E.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LITbyte
        db     $02
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw     XT_LIT
        dw     $FF88
        dw     XT_LITbyte
        db     $19
        dw     XT_LIT
        dw     $8645
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $92B1
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $0136
        dw     XT_STORE_CONVERTED_OBJ_WORD_23
        dw     XT_0
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_LIT
        dw     $0096
        dw     $B63B
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Third action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 25-cell TERSE definition.
ATTRACT_PROMPT_THIRD_ACTION:
; ATTRACT_PROMPT_THIRD_ACTION: decoded TERSE action; original bytes $B67F–$B6C1.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $006E
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $02
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw     XT_LIT
        dw     $FF86
        dw     XT_LITbyte
        db     $14
        dw     XT_LIT
        dw     $8000
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_LIT
        dw     $92C9
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $0154
        dw     XT_STORE_CONVERTED_OBJ_WORD_23
        dw     XT_1
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_LIT
        dw     $0096
        dw     $B63B
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
ATTRACT_CHALLENGE_PROMPT_ACTIONS:
        db      $03    ; action count
        dw      ATTRACT_PROMPT_STAGE_ENTRY    ; action word
        dw      ATTRACT_PROMPT_SECOND_ACTION    ; action word
        dw      ATTRACT_PROMPT_THIRD_ACTION    ; action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
ATTRACT_CHALLENGE_PROMPT_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $04
        dw     XT_0
        dw     XT_DO
        dw     XT_I
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_BZERO
        dw     XT_LOOP
        dw     XT_LIT
        dw     $FF63
        dw     XT_LIT
        dw     $FFA8
        dw     XT_LIT
        dw     $92DB
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR3
        dw     XT_LITbyte
        db     $02
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFB5
        dw     XT_LITbyte
        db     $40
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR1
        dw     XT_LIT
        dw     $AFD2
        dw     XT_BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR2
ATTRACT_CHALLENGE_PROMPT_TASK_BR1:
        dw     XT_LIT
        dw     $B5B6
ATTRACT_CHALLENGE_PROMPT_TASK_BR2:
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_RESET_OBJECT_DRAW_STATE
ATTRACT_CHALLENGE_PROMPT_TASK_BR3:
        dw     XT_0
        dw     XT_LIT
        dw     $FFAA
        dw     XT_LIT
        dw     $AAFD
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FF62
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $A59E
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FFBF
        dw     XT_LIT
        dw     $FFE7
        dw     XT_LIT
        dw     $9D7F
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_ASSIGN_AVAILABLE_PRESENTATION_SLOT
        dw     ROUND_TERSE_B5D7
        dw     XT_LIT
        dw     $B59B
        dw     XT_DUP
        dw     XT_SOUND_UPDATE_STATE_F6E2
        dw     XT_SOUND_UPDATE_STATE_F6E0
        dw     XT_LIT
        dw     $0096
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $B6C2
        dw     XT_START_COUNTED_ACTION_LIST
ATTRACT_CHALLENGE_PROMPT_TASK_BR4:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     $2329
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_OR
        dw     XT_OR
        dw     XT_0BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR4
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR5
        dw     $36C8
ATTRACT_CHALLENGE_PROMPT_TASK_BR5:
        dw     XT_LITbyte
        db     $04
        dw     XT_0
        dw     XT_DO
        dw     XT_I
        dw     XT_BARRAY
        dw     $F72C
        dw     XT_BONE
        dw     XT_LOOP
ATTRACT_CHALLENGE_PROMPT_TASK_BR6:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     $2329
        dw     XT_0BRANCH
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR6
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Counted glyph string; 7 characters; descriptor operand $B8E5 followed by glyph rendering.
PROGRAM_TEXT_B7B5:
        db      $07,$63,$72,$65,$64,$69,$74,$20
PROGRAM_TEXT_B7B5_END:
        db      $25,$20,$20,$20,$20
        db      $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$70,$72,$65,$73
        db      $73,$20,$31,$20,$70,$6C,$61,$79,$65,$72,$20,$62,$75,$74,$74,$6F
        db      $6E,$2B,$6F,$72,$20,$69,$6E,$73,$65,$72,$74,$20,$61,$64,$64,$69
        db      $74,$69,$6F,$6E,$61,$6C,$20,$63,$6F,$69,$6E,$20,$66,$6F,$72,$20
        db      $32,$20,$70,$6C,$61,$79,$65,$72,$20,$67,$61,$6D,$65,$2B,$20,$20
        db      $20,$20,$20,$20,$20,$20,$20,$20,$70,$72,$65,$73,$73,$20,$31,$20
        db      $70,$6C,$61,$79,$65,$72,$20,$6F,$72,$20,$32,$20,$70,$6C,$61,$79
        db      $65,$72,$20,$62,$75,$74,$74,$6F,$6E
TERSE_COLON_B83B:
        rst     $08
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Sole action in CREDIT_START_PROMPT_ACTIONS ($B8B1).
; Fully decoded 37-cell TERSE definition.
CREDIT_PROMPT_STAGE_ENTRY:
; CREDIT_PROMPT_STAGE_ENTRY: decoded TERSE action; original bytes $B846–$B8B0.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_0
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LIT
        dw     $FF7E
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $FFE2
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_QUESTION_MINUS_DUP
        dw     XT_0BRANCH
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR4
        dw     XT_LITbyte
        db     $03
        dw     XT_less
        dw     XT_0BRANCH
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR1
        dw     XT_SCREEN_INTERCEPT_FIXED_ARGS
CREDIT_PROMPT_STAGE_ENTRY_BR1:
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_gt
        dw     XT_0BRANCH
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR2
        dw     XT_LIT
        dw     $B80F
        dw     XT_BRANCH
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR3
CREDIT_PROMPT_STAGE_ENTRY_BR2:
        dw     XT_LIT
        dw     $FFF6
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $B7BD
        dw     $B83B
        dw     XT_LIT
        dw     $B7E3
CREDIT_PROMPT_STAGE_ENTRY_BR3:
        dw     XT_BRANCH
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR5
CREDIT_PROMPT_STAGE_ENTRY_BR4:
        dw     XT_LITbyte
        db     $02
        dw     XT_minussign
        dw     XT_LIT
        dw     $B5B6
CREDIT_PROMPT_STAGE_ENTRY_BR5:
        dw     $B83B
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
CREDIT_START_PROMPT_ACTIONS:
        db      $01    ; action count
        dw      CREDIT_PROMPT_STAGE_ENTRY    ; action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
CREDIT_START_PROMPT_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     $36D5
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
CREDIT_START_PROMPT_TASK_BR1:
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_LITbyte
        db     $03
        dw     XT_less
        dw     XT_0BRANCH
        dw     CREDIT_START_PROMPT_TASK_BR2
        dw     XT_LIT
        dw     $B8B1
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
CREDIT_START_PROMPT_TASK_BR2:
        dw     XT_LIT
        dw     $FFEC
        dw     XT_LIT
        dw     $FFA6
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $B7B5
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_GLYPH_STRING
        dw     XT_LIT
        dw     $F6FD
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_0
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $02
        dw     $216D
        dw     XT_LITbyte
        db     $02
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_DUP
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw     XT_UPDATE_OBJECT_GLYPH
CREDIT_START_PROMPT_TASK_BR3:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_OR
        dw     XT_0BRANCH
        dw     CREDIT_START_PROMPT_TASK_BR3
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     CREDIT_START_PROMPT_TASK_BR4
        dw     $36C8
        dw     XT_0
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_BZERO
        dw     XT_BRANCH
        dw     CREDIT_START_PROMPT_TASK_BR5
CREDIT_START_PROMPT_TASK_BR4:
        dw     XT_LIT
        dw     $F754
        dw     XT_BONE
        dw     XT_1
CREDIT_START_PROMPT_TASK_BR5:
        dw     XT_0BRANCH
        dw     CREDIT_START_PROMPT_TASK_BR1
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
TERSE_COLON_B952:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $F000
        dw      XT_LIT
        dw      $0EFF
        dw      $21A2
        dw      XT_RETURN
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 10 rows; descriptor operand pps9:$DBDF; GAME_OVER_HIGH_SCORE_TASK.
PROGRAM_IMAGE_B961:
        db      $1A,$00,$0D,$0A,$1F,$20,$30,$15,$55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$54,$50,$54,$10,$55,$00,$15,$00,$54,$01,$40,$05,$00
        db      $05,$50,$54,$10,$54,$15,$04,$14,$10,$50,$41,$41,$05,$55,$50,$54
        db      $10,$54,$15,$54,$15,$50,$50,$41,$41,$05,$55,$50,$54,$10,$55,$00
        db      $14,$15,$50,$50,$41,$41,$05,$55,$50,$00,$10,$41,$55,$04,$15,$50
        db      $50,$40,$05,$00,$05,$50,$54,$10,$55,$55,$04,$15,$50,$50,$41,$41
        db      $05,$55,$50,$54,$10,$54,$15,$04,$14,$10,$50,$41,$41,$05,$55,$50
        db      $54,$10,$55,$00,$15,$00,$54,$01,$41,$41,$00,$05,$15,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55
PROGRAM_IMAGE_B961_END:
        db      $55,$55,$54,$05,$70,$75,$70,$69,$6C,$0E
        db      $62,$6F,$6E,$75,$73,$20,$71,$75,$65,$73,$74,$69,$6F,$6E
TERSE_COLON_B9FF:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LITbyte
        db      $4B
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FFAA
        dw      XT_LITbyte
        db      $10
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $B9F0
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_LIT
        dw      $B9EA
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FFD0
        dw      XT_LIT
        dw      $FFE6
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $4D
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RETURN
; Stage 5 verified original byte stream; one real RST $08 entry.
; Embedded $CF,$01 pairs are XT_equal ($01CF), not nested colon words.
CORRECT_FEEDBACK_AXIS_ANIMATION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFFF
        dw      XT_LIT
        dw      ANIM_FEEDBACK_B_STEP_ADDR
        dw      XT_bang
        dw      XT_1
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_bang
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $0096
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      ANIM_PHASE_COUNTER_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      $0096
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_0
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_bang
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LITbyte
        db      $06
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_0
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_OBJECT_DRAW_SOURCE
        dw      XT_DROP
        dw      XT_OBJECT_MASKED_DRAW
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_B
        dw      XT_DUP
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_at
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      $BAA4
        dw      XT_LIT
        dw      ANIM_FEEDBACK_B_STEP_ADDR
        dw      XT_at
        dw      XT_LITbyte
        db      $02
        dw      XT_star
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_BRANCH
        dw      $BAB9
        dw      XT_DROP
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_A
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_at
        dw      XT_LITbyte
        db      $02
        dw      XT_star
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_GET_CURRENT_TASK
        dw      XT_DUP
        dw      XT_GET_OBJECT_AXIS_A
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_at
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_at
        dw      XT_star
        dw      XT_equal
        dw      XT_SWAP
        dw      XT_GET_OBJECT_AXIS_B
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_at
        dw      XT_equal
        dw      XT_AND
        dw      XT_0BRANCH
        dw      $BA79
        dw      XT_LIT
        dw      ANIM_PHASE_COUNTER_ADDR
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      $BB1E
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_MINUS
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFFF
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_bang
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_LIT
        dw      $FFFF
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $0097
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_BRANCH
        dw      $BB92
        dw      XT_LIT
        dw      ANIM_PHASE_COUNTER_ADDR
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_equal
        dw      XT_0BRANCH
        dw      $BB5F
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_MINUS
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_1
        dw      XT_LIT
        dw      ANIM_FEEDBACK_B_STEP_ADDR
        dw      XT_bang
        dw      XT_LIT
        dw      $FFA5
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $0096
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_LIT
        dw      $FFFF
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_bang
        dw      XT_BRANCH
        dw      $BB92
        dw      XT_LIT
        dw      ANIM_PHASE_COUNTER_ADDR
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_equal
        dw      XT_0BRANCH
        dw      $BB92
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_MINUS
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_1
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_bang
        dw      XT_LIT
        dw      $FFA5
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_1
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $0097
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_LIT
        dw      ANIM_PHASE_COUNTER_ADDR
        dw      XT_Bat
        dw      XT_LITbyte
        db      $04
        dw      XT_gt_equal
        dw      XT_0BRANCH
        dw      $BA79
        dw      $B9FF
        dw      $2789
        dw      XT_RETURN
TERSE_COLON_BBA7:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $4F
        dw      XT_LIT
        dw      $00C8
        dw      XT_LITbyte
        db      $0C
        dw      XT_SCREEN_INTERCEPT_DRAW_ACTION
        dw      XT_RETURN
; Correct-answer feedback task (based on embedded literal 'correct').
; Calls CORRECT_FEEDBACK_AXIS_ANIMATION at $BBCE after setting $F758.
; Includes audio/output side effects; complete stack effect pending.
CORRECT_FEEDBACK_TASK:
        rst     $08
        dw      $34B1
        dw      XT_LITbyte
        db      $15
        dw      XT_LIT
        dw      $00BF
        dw      XT_OUTP
        dw      TERSE_COLON_BBA7
        dw      XT_LIT
        dw      $F758
        dw      XT_DUP
        dw      $2290
        dw      $BA31
        dw      $2784
        dw      XT_RETURN
        db      $13,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$63,$6F,$72
        db      $72,$65,$63,$74
; Stage 5 verified original byte stream; one real RST $08 entry.
; Embedded $CF,$01 pairs are XT_equal ($01CF), not nested colon words.
MAIN_APPLICATION_AXIS_ANIMATION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $2A
        dw      XT_LIT
        dw      PORT_SCREEN_PAGE
        dw      XT_OUTP
        dw      XT_SCREEN_INTERCEPT_ACTION
        dw      XT_LIT
        dw      $FFFF
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_bang
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_0
        dw      XT_LIT
        dw      $FFEA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $FF64
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_LIT
        dw      $FF9D
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_bang
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LITbyte
        db      $0D
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $009A
        dw      XT_LITbyte
        db      $2D
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LITbyte
        db      $02
        dw      XT_0
        dw      XT_DO
        dw      XT_OBJECT_DRAW_SOURCE
        dw      XT_DROP
        dw      XT_OBJECT_MASKED_DRAW
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_B
        dw      XT_DUP
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_at
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      $BC62
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_at
        dw      XT_LITbyte
        db      $02
        dw      XT_star
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_BRANCH
        dw      $BC77
        dw      XT_DROP
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_A
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_at
        dw      XT_LITbyte
        db      $02
        dw      XT_star
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_GET_CURRENT_TASK
        dw      XT_DUP
        dw      XT_GET_OBJECT_AXIS_A
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_at
        dw      XT_equal
        dw      XT_SWAP
        dw      XT_GET_OBJECT_AXIS_B
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_at
        dw      XT_equal
        dw      XT_AND
        dw      XT_0BRANCH
        dw      $BC37
        dw      XT_LIT
        dw      $009A
        dw      XT_LIT
        dw      ANIM_AXIS_A_TARGET_ADDR
        dw      XT_bang
        dw      XT_LITbyte
        db      $2D
        dw      XT_LIT
        dw      ANIM_AXIS_B_TARGET_ADDR
        dw      XT_bang
        dw      XT_1
        dw      XT_LIT
        dw      ANIM_AXIS_A_STEP_ADDR
        dw      XT_bang
        dw      XT_LOOP
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LIT
        dw      $BBD4
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LITbyte
        db      $4A
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF74
        dw      XT_LIT
        dw      $FFDD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_0
        dw      XT_LIT
        dw      PORT_SCREEN_PAGE
        dw      XT_OUTP
        dw      XT_CLEAR_TASK_ACTIVE_BIT
        dw      $2789
        dw      XT_RETURN
; Reachable question-round TERSE word; decoded from original ROM bytes.
MAIN_PROGRESSION_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     $2D95
        dw     XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     $E1EB
        dw     XT_BZERO
        dw     XT_LIT
        dw     $C004
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $E1EC
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_LITbyte
        db     $09
        dw     XT_gt
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR1
        dw     XT_LITbyte
        db     $09
        dw     XT_OVER
        dw     XT_SBbang
MAIN_PROGRESSION_TASK_BR1:
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_OR
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR8
MAIN_PROGRESSION_TASK_BR2:
        dw     XT_LIT
        dw     $C006
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
MAIN_PROGRESSION_TASK_BR3:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     $2329
        dw     XT_OR
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR3
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR6
        dw     XT_SOUND_SETUP_BOTH_CHANNELS
        dw     XT_LIT
        dw     $E1EF
        dw     XT_Bat
        dw     XT_LIT
        dw     $FD83
        dw     XT_SBbang
        dw     XT_LIT
        dw     $C008
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
MAIN_PROGRESSION_TASK_BR4:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     $2329
        dw     XT_OR
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR4
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR6
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C00C
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
MAIN_PROGRESSION_TASK_BR5:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     $2329
        dw     XT_OR
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR5
MAIN_PROGRESSION_TASK_BR6:
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR7
        dw     $36C8
        dw     XT_LIT
        dw     $F756
        dw     XT_BONE
        dw     XT_YIELD_ACTION_TASK
MAIN_PROGRESSION_TASK_BR7:
        dw     XT_LIT
        dw     GAME_ACTIVE_FLAG_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     MAIN_PROGRESSION_TASK_BR2
MAIN_PROGRESSION_TASK_BR8:
        dw     XT_LIT
        dw     $C00A
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
        db      $1E,$72,$61,$66,$21,$21,$21,$6D,$73,$70,$21,$21,$21,$6D,$61,$63
        db      $21,$21,$21,$73,$65,$66,$21,$21,$21,$64,$6E,$61,$21,$21,$21
TERSE_COLON_BDE3:
        rst     $08
        dw      XT_LITbyte
        db      $21
        dw      XT_LIT
        dw      $E178
        dw      XT_LITbyte
        db      $1E
        dw      $21A2
        dw      XT_LITbyte
        db      $1E
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $BDC4
        dw      XT_plus
        dw      XT_1plus
        dw      XT_Bat
        dw      XT_LIT
        dw      $E178
        dw      XT_I
        dw      XT_plus
        dw      XT_SBbang
        dw      XT_LOOP
        dw      XT_LIT
        dw      $E150
        dw      XT_2plus
        dw      XT_1
        dw      XT_LITbyte
        db      $0A
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $03E8
        dw      XT_star
        dw      XT_OVER
        dw      XT_bang
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      XT_LIT
        dw      $FFFF
        dw      XT_plusLOOP
        dw      XT_RETURN
UPDATE_RANDOM_SEED:
        pop hl
        ld a,r
        ld e,a
        and $cf
        add a,(hl)
        ld (hl),a
        ld a,e
        and $f5
        inc hl
        sub (hl)
        ld (hl),a
        jp (iy)
; TERSE native checksum: initialize 16-bit accumulator DE and BC count
; in alternate registers; sum bytes from HL until BC wraps to zero;
; push sum and return through TERSE NEXT. Read input port each iteration.
CHECKSUM_ADDRESS_SPACE:
        exx
        ld bc,$0000
        ld de,$0000
        ld hl,$0000
ADDRESS_SUM_CHECKSUM_LOOP:
        in a,(PORT_INPUT_PRIMARY)
        ld a,e
        add a,(hl)
        ld e,a
        ld a,$00
        adc a,d
        ld d,a
        cpi
        jp pe,ADDRESS_SUM_CHECKSUM_LOOP
        push de
        exx
        jp (iy)
; TERSE native wrapper: CALL protected NVRAM bookkeeping reset at $0673
; and resume through JP (IY). Invoked by service application.
REINITIALIZE_BOOKKEEPING_STATE:
        call FIXED_RESET_BOOKKEEPING_CONTROL_BYTES
        jp (iy)
MAIN_APPLICATION:
        rst     $08
        dw      XT_LITbyte
        db      $2C
        dw      XT_LITbyte
        db      $09
        dw      XT_OUTP
        dw      XT_VALIDATE_BATTERY_RAM
        dw      XT_LIT
        dw      $E1FC
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      LBE85
        dw      TERSE_COLON_BDE3
        dw      REINITIALIZE_BOOKKEEPING_STATE
        dw      XT_LIT
        dw      $E1FC
        dw      XT_BZERO
LBE85:
        dw      XT_LIT
        dw      $E1FD
        dw      XT_Bat
        dw      XT_0gt
        dw      XT_LIT
        dw      CURRENT_PLAYER_INDEX_ADDR
        dw      XT_Bat
        dw      XT_0gt
        dw      XT_AND
        dw      XT_0BRANCH
        dw      LBEB3
        dw      $34B1
        dw      $34C3
        dw      XT_LIT
        dw      $FCB9
        dw      XT_DUP
        dw      $2290
        dw      XT_LIT
        dw      $C01C
        dw      XT_at
        dw      XT_EXECUTE
        dw      XT_BRANCH
        dw      LBF20
LBEB3:
        dw      TERSE_COLON_B952
        dw      XT_LITbyte
        db      $10
        dw      XT_INP
        dw      XT_LIT
        dw      $E1E6
        dw      XT_SBbang
        dw      XT_LIT
        dw      $E1FD
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      LBEFC
        dw      CHECKSUM_ADDRESS_SPACE
        dw      XT_0
        dw      XT_ARRAY
        dw      $FDAB
        dw      XT_bang
        dw      $34C3
        dw      CORRECT_FEEDBACK_TASK
        dw      XT_LIT
        dw      $F758
        dw      XT_DUP
        dw      $2290
        dw      $BBE8
        dw      $2784
        dw      XT_LIT
        dw      $FE7C
        dw      XT_at
        dw      XT_1
        dw      XT_ARRAY
        dw      $FDAB
        dw      XT_plusbang
        dw      XT_0
        dw      XT_ARRAY
        dw      $FDAB
        dw      UPDATE_RANDOM_SEED
LBEFC:
        dw      XT_LIT
        dw      $E1FF
        dw      XT_BONE
        dw      XT_LIT
        dw      $E1EF
        dw      XT_Bat
        dw      XT_LIT
        dw      $FD83
        dw      XT_SBbang
        dw      XT_0
        dw      XT_LIT
        dw      $00BF
        dw      XT_OUTP
        dw      $34B1
        dw      $34C3
        dw      XT_LIT
        dw      $FCB9
        dw      CFG1_XT_MAIN_PROGRESSION_TASK
LBF20:
        dw      $2784
        dw      XT_RETURN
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
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
