; Professor Pac-Man program ROM PPS8
; Bank configuration 1, CPU address $A000-$BFFF
; Configuration-1 attract and game progression, graphics and native leaves.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $A000

; Continuation of configuration-1 image at PPS7:$9D7F; both devices simultaneously mapped in CPU window. No extra header.
PROGRAM_IMAGE_SPAN_9D7F_TAIL:
        db      $AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00,$52,$AA,$A0,$F0,$00,$01,$42      ; $A000
        db      $AA,$A3,$C0,$00,$00,$05,$4A,$AA,$A8,$F0,$00,$00,$00,$14,$AA,$A8      ; $A010
        db      $3C,$14,$AA,$AA,$AA,$8F,$52,$AA,$AA,$80,$2A,$AA,$AA,$3C,$00,$50      ; $A020
        db      $AA,$AA,$83,$C0,$00,$14,$2A,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$00      ; $A030
        db      $00,$52,$AA,$A8,$3C,$00,$05,$0A,$AA,$A3,$C0,$00,$00,$05,$0A,$AA      ; $A040
        db      $A8,$3C,$00,$00,$00,$14,$AA,$AA,$0F,$14,$AA,$AA,$AA,$8F,$52,$AA      ; $A050
        db      $AA,$80,$2A,$AA,$AA,$3C,$01,$52,$AA,$AA,$A3,$F0,$00,$14,$AA,$AA      ; $A060
        db      $AA,$AA,$AA,$AA,$03,$00,$00,$00,$00,$52,$AA,$AA,$0F,$00,$14,$2A      ; $A070
        db      $AA,$A3,$C0,$00,$00,$15,$2A,$AA,$AA,$3F,$00,$00,$00,$14,$AA,$AA      ; $A080
        db      $83,$C4,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A0,$AA,$AA,$AA,$3C,$05,$42      ; $A090
        db      $AA,$AA,$A0,$F0,$00,$14,$AA,$AA,$AA,$AA,$AA,$A0,$3F,$C0,$00,$00      ; $A0A0
        db      $00,$52,$AA,$AA,$83,$C0,$50,$AA,$AA,$A3,$C0,$00,$00,$54,$2A,$AA      ; $A0B0
        db      $AA,$0F,$00,$00,$00,$14,$AA,$AA,$A0,$F0,$AA,$AA,$AA,$8F,$52,$AA      ; $A0C0
        db      $AA,$AA,$AA,$AA,$AA,$3C,$05,$0A,$AA,$AA,$A8,$3C,$00,$14,$AA,$AA      ; $A0D0
        db      $AA,$AA,$AA,$03,$FC,$05,$55,$40,$00,$52,$AA,$AA,$A0,$F1,$42,$AA      ; $A0E0
        db      $AA,$A3,$C0,$00,$00,$50,$AA,$AA,$AA,$83,$C0,$00,$00,$14,$AA,$AA      ; $A0F0
        db      $A8,$3C,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$AA,$A8,$3C,$15,$2A      ; $A100
        db      $AA,$AA,$AA,$3F,$00,$54,$AA,$AA,$AA,$AA,$A0,$3F,$C0,$05,$55,$40      ; $A110
        db      $00,$52,$AA,$AA,$A8,$3C,$0A,$AA,$AA,$A3,$C0,$00,$01,$52,$AA,$AA      ; $A120
        db      $AA,$A3,$F0,$00,$00,$14,$AA,$AA,$AA,$0C,$AA,$AA,$AA,$8F,$52,$AA      ; $A130
        db      $AA,$AA,$AA,$AA,$A8,$3C,$54,$2A,$AA,$AA,$AA,$0F,$00,$10,$AA,$AA      ; $A140
        db      $AA,$AA,$03,$FC,$00,$05,$00,$00,$00,$52,$AA,$AA,$AA,$0C,$2A,$AA      ; $A150
        db      $AA,$A3,$C0,$00,$05,$42,$AA,$AA,$AA,$A0,$F0,$00,$00,$14,$AA,$AA      ; $A160
        db      $AA,$80,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$AA,$A0,$F0,$50,$AA      ; $A170
        db      $AA,$AA,$AA,$83,$C0,$12,$AA,$AA,$AA,$A0,$3F,$C0,$00,$05,$2A,$A8      ; $A180
        db      $00,$52,$AA,$AA,$AA,$80,$AA,$AA,$AA,$A3,$C0,$00,$05,$0A,$AA,$AA      ; $A190
        db      $AA,$A8,$3C,$00,$00,$14,$AA,$AA,$AA,$A0,$AA,$AA,$AA,$8F,$52,$AA      ; $A1A0
        db      $AA,$AA,$AA,$AA,$80,$F1,$52,$AA,$AA,$AA,$AA,$A3,$F0,$10,$AA,$AA      ; $A1B0
        db      $AA,$AA,$0C,$00,$00,$00,$2A,$A8,$00,$52,$AA,$AA,$AA,$A2,$AA,$AA      ; $A1C0
        db      $AA,$A3,$C0,$00,$15,$2A,$AA,$AA,$AA,$AA,$3F,$00,$00,$14,$AA,$AA      ; $A1D0
        db      $AA,$A8,$AA,$AA,$AA,$8F,$52,$AA,$AA,$AA,$AA,$A8,$0F,$C5,$42,$AA      ; $A1E0
        db      $A8,$2A,$AA,$A0,$F0,$14,$AA,$AA,$AA,$AA,$A0,$00,$00,$00,$2A,$A8      ; $A1F0
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$00,$54,$2A,$AA,$82      ; $A200
        db      $AA,$AA,$0F,$00,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA      ; $A210
        db      $AA,$A8,$00,$00,$3F,$05,$0A,$AA,$A0,$0A,$AA,$A8,$3C,$14,$AA,$AA      ; $A220
        db      $AA,$AA,$AA,$00,$00,$00,$2A,$A8,$F0,$52,$AA,$AA,$AA,$AA,$AA,$AA      ; $A230
        db      $AA,$A3,$C0,$00,$50,$AA,$AA,$00,$AA,$AA,$83,$C0,$00,$14,$AA,$AA      ; $A240
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$FF,$FF,$FC,$15,$2A,$AA      ; $A250
        db      $A0,$0A,$AA,$AA,$3F,$04,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$00,$00      ; $A260
        db      $F0,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$01,$52,$AA,$AA,$00      ; $A270
        db      $AA,$AA,$A3,$F0,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA      ; $A280
        db      $AA,$A8,$FF,$FF,$C0,$54,$2A,$AA,$A8,$2A,$AA,$AA,$0F,$00,$AA,$AA      ; $A290
        db      $AA,$AA,$AA,$AA,$00,$00,$00,$FF,$F0,$52,$AA,$AA,$AA,$AA,$AA,$AA      ; $A2A0
        db      $AA,$A3,$C0,$05,$42,$AA,$AA,$82,$AA,$AA,$A0,$F0,$00,$14,$AA,$AA      ; $A2B0
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$00,$50,$AA,$AA      ; $A2C0
        db      $AA,$AA,$AA,$AA,$83,$C0,$2A,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$FF      ; $A2D0
        db      $F0,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$05,$0A,$AA,$AA,$AA      ; $A2E0
        db      $AA,$AA,$A8,$3C,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA      ; $A2F0
        db      $AA,$A8,$F0,$00,$01,$52,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$F1,$2A,$AA      ; $A300
        db      $AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA      ; $A310
        db      $AA,$A3,$C0,$15,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$3F,$00,$14,$AA,$AA      ; $A320
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$05,$42,$AA,$AA      ; $A330
        db      $AA,$AA,$AA,$AA,$A0,$F0,$0A,$AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$00      ; $A340
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$54,$2A,$AA,$AA,$AA      ; $A350
        db      $AA,$AA,$AA,$0F,$00,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA      ; $A360
        db      $AA,$A8,$F0,$00,$05,$0A,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$3C,$02,$AA      ; $A370
        db      $AA,$AA,$AA,$AA,$A0,$FC,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA      ; $A380
        db      $AA,$A3,$C0,$50,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$83,$C0,$14,$AA,$AA      ; $A390
        db      $AA,$AA,$AA,$AA,$AA,$8F,$52,$AA,$AA,$A8,$F0,$00,$15,$2A,$AA,$AA      ; $A3A0
        db      $AA,$AA,$AA,$AA,$AA,$3F,$02,$AA,$AA,$AA,$AA,$AA,$A3,$F0,$00,$00      ; $A3B0
        db      $00,$52,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C1,$52,$AA,$AA,$AA,$AA      ; $A3C0
        db      $AA,$AA,$AA,$A3,$F0,$14,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$52,$AA      ; $A3D0
        db      $AA,$A8,$F0,$00,$54,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$0F,$00,$AA      ; $A3E0
        db      $AA,$AA,$AA,$AA,$83,$C0,$00,$00,$00,$52,$AA,$AA,$AA,$AA,$AA,$AA      ; $A3F0
        db      $AA,$A3,$C5,$42,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$F0,$14,$AA,$AA      ; $A400
        db      $AA,$AA,$AA,$AA,$AA,$8F,$02,$AA,$AA,$A8,$F0,$00,$00,$AA,$AA,$AA      ; $A410
        db      $AA,$AA,$AA,$AA,$AA,$83,$C0,$0A,$AA,$AA,$AA,$A8,$0F,$C0,$00,$00      ; $A420
        db      $00,$02,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$C0,$0A,$AA,$AA,$AA,$AA      ; $A430
        db      $AA,$AA,$AA,$A8,$3C,$00,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$8F,$02,$AA      ; $A440
        db      $AA,$A8,$F0,$00,$02,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A3,$F0,$02      ; $A450
        db      $AA,$AA,$AA,$A0,$FF,$00,$00,$00,$00,$02,$AA,$AA,$AA,$AA,$AA,$AA      ; $A460
        db      $AA,$A3,$C0,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$3F,$00,$AA,$AA      ; $A470
        db      $AA,$AA,$AA,$AA,$AA,$8F,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00      ; $A480
        db      $00,$00,$00,$00,$00,$03,$F0,$00,$2A,$AA,$AA,$03,$FC,$00,$00,$00      ; $A490
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$C0,$00,$00,$00,$00,$00      ; $A4A0
        db      $00,$00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$00,$03      ; $A4B0
        db      $FF,$FF,$F0,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$03      ; $A4C0
        db      $00,$08,$00,$0F,$C0,$00,$00,$00,$00,$00,$03,$FF,$FF,$FF,$FF,$FF      ; $A4D0
        db      $FF,$FF,$C0,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$00,$3F      ; $A4E0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$00,$03,$FF,$FF,$F0,$00,$00,$3F,$FF,$FF      ; $A4F0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$3F,$C0,$FF,$FF,$00,$00,$00,$00      ; $A500
        db      $00,$00,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$03,$FF,$FF,$FF,$FF      ; $A510
        db      $FF,$FF,$FF,$FF,$FF,$F0,$00,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00      ; $A520
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A530
        db      $03,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A540
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A550
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A560
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00      ; $A570
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A580
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00                          ; $A590
PROGRAM_IMAGE_SPAN_9D7F_TAIL_END:
        db      $00,$00,$00                                                          ; $A59B
; Direct 2-bpp object image; four-byte geometry, 57 source bytes per row, 24 rows; descriptor operand pps8:$B73E; ATTRACT_CHALLENGE_PROMPT_TASK.
PROGRAM_IMAGE_A59E:
        db      $00,$00                                                              ; $A59E
        db      $39,$18,$19,$20,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A5A0
        db      $00,$00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A5B0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $A5C0
        db      $00,$00,$00,$15,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55      ; $A5D0
        db      $55,$55,$54,$00,$05,$55,$55,$55,$55,$40,$00,$00,$05,$55,$55,$40      ; $A5E0
        db      $00,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$01,$55      ; $A5F0
        db      $55,$55,$55,$50,$00,$55,$55,$55,$55,$54,$00,$01,$55,$55,$50,$00      ; $A600
        db      $01,$55,$55,$55,$55,$50,$00,$55,$55,$55,$55,$55,$40,$05,$55,$55      ; $A610
        db      $55,$55,$54,$00,$00,$55,$55,$55,$54,$00,$15,$55,$55,$55,$55,$55      ; $A620
        db      $05,$55,$55,$55,$55,$55,$40,$15,$55,$55,$55,$55,$50,$05,$55,$55      ; $A630
        db      $55,$55,$54,$00,$15,$55,$55,$55,$00,$01,$55,$55,$55,$55,$55,$00      ; $A640
        db      $55,$55,$55,$55,$55,$50,$05,$55,$55,$55,$55,$55,$00,$01,$55,$55      ; $A650
        db      $55,$55,$00,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40      ; $A660
        db      $55,$55,$55,$55,$55,$50,$15,$55,$55,$55,$55,$54,$00,$55,$55,$55      ; $A670
        db      $55,$40,$01,$55,$55,$55,$55,$55,$40,$55,$55,$55,$55,$55,$54,$05      ; $A680
        db      $55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$55,$40,$15,$55,$55,$55      ; $A690
        db      $55,$55,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55      ; $A6A0
        db      $55,$55,$55,$55,$54,$01,$55,$55,$55,$55,$50,$01,$55,$55,$55,$55      ; $A6B0
        db      $55,$50,$55,$55,$50,$55,$55,$54,$05,$55,$55,$05,$55,$55,$40,$15      ; $A6C0
        db      $55,$54,$15,$55,$50,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55      ; $A6D0
        db      $55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$05,$55      ; $A6E0
        db      $55,$05,$55,$54,$01,$55,$55,$41,$55,$55,$50,$55,$55,$40,$15,$55      ; $A6F0
        db      $55,$05,$55,$54,$01,$55,$55,$50,$15,$55,$50,$05,$55,$50,$15,$55      ; $A700
        db      $55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55      ; $A710
        db      $50,$55,$55,$55,$55,$55,$54,$05,$55,$54,$01,$55,$54,$01,$55,$55      ; $A720
        db      $00,$55,$55,$54,$55,$55,$40,$15,$55,$55,$05,$55,$54,$01,$55,$55      ; $A730
        db      $50,$55,$55,$50,$05,$55,$54,$15,$55,$55,$40,$00,$00,$05,$55,$55      ; $A740
        db      $00,$00,$00,$01,$55,$55,$55,$50,$00,$00,$55,$55,$55,$54,$00,$00      ; $A750
        db      $15,$55,$54,$01,$55,$55,$01,$55,$55,$00,$55,$55,$54,$55,$55,$50      ; $A760
        db      $55,$55,$55,$05,$55,$55,$05,$55,$55,$50,$55,$55,$54,$15,$55,$54      ; $A770
        db      $15,$55,$55,$40,$00,$00,$05,$55,$55,$00,$00,$00,$01,$55,$55,$55      ; $A780
        db      $54,$00,$00,$55,$55,$55,$55,$00,$00,$15,$55,$55,$05,$55,$55,$01      ; $A790
        db      $55,$55,$41,$55,$55,$54,$55,$55,$55,$55,$55,$55,$05,$55,$55,$55      ; $A7A0
        db      $55,$55,$50,$55,$55,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$05      ; $A7B0
        db      $55,$55,$55,$55,$55,$40,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55      ; $A7C0
        db      $40,$00,$15,$55,$55,$55,$55,$55,$01,$55,$55,$55,$55,$55,$54,$55      ; $A7D0
        db      $55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55      ; $A7E0
        db      $55,$54,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$15      ; $A7F0
        db      $55,$55,$55,$40,$00,$05,$55,$55,$55,$50,$00,$15,$55,$55,$55,$55      ; $A800
        db      $55,$01,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55,$54,$05,$55      ; $A810
        db      $55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$55,$15,$55,$55,$55,$55      ; $A820
        db      $55,$05,$55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$50,$00,$01,$55      ; $A830
        db      $55,$55,$54,$00,$55,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55      ; $A840
        db      $50,$55,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$55,$41,$55,$55      ; $A850
        db      $55,$55,$55,$55,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55,$55,$55      ; $A860
        db      $40,$01,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$00,$55,$55,$55      ; $A870
        db      $55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$50      ; $A880
        db      $05,$55,$55,$55,$55,$55,$00,$55,$55,$55,$55,$55,$54,$15,$55,$55      ; $A890
        db      $55,$55,$55,$05,$55,$55,$55,$55,$55,$40,$00,$55,$55,$55,$55,$00      ; $A8A0
        db      $00,$15,$55,$55,$55,$40,$15,$55,$55,$55,$55,$55,$01,$55,$55,$55      ; $A8B0
        db      $55,$55,$40,$55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$55,$50,$00      ; $A8C0
        db      $55,$55,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$05,$55,$55,$55      ; $A8D0
        db      $55,$55,$40,$00,$15,$55,$55,$55,$40,$00,$05,$55,$55,$55,$50,$15      ; $A8E0
        db      $55,$55,$55,$55,$55,$01,$55,$55,$55,$55,$54,$00,$55,$55,$55,$55      ; $A8F0
        db      $54,$00,$05,$55,$55,$55,$55,$00,$00,$55,$55,$55,$55,$55,$54,$15      ; $A900
        db      $55,$55,$00,$00,$00,$05,$55,$55,$00,$00,$00,$00,$00,$05,$55,$55      ; $A910
        db      $55,$50,$00,$01,$55,$55,$55,$54,$15,$55,$55,$55,$55,$55,$01,$55      ; $A920
        db      $55,$55,$55,$40,$00,$55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55      ; $A930
        db      $00,$00,$55,$55,$55,$55,$55,$54,$15,$55,$55,$00,$00,$00,$05,$55      ; $A940
        db      $55,$00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$01,$55,$55,$55      ; $A950
        db      $54,$15,$55,$55,$55,$55,$55,$01,$55,$55,$41,$55,$40,$00,$55,$55      ; $A960
        db      $54,$00,$00,$00,$05,$55,$55,$05,$55,$40,$00,$15,$55,$55,$55,$55      ; $A970
        db      $50,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55      ; $A980
        db      $55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$54      ; $A990
        db      $01,$55,$55,$41,$55,$50,$00,$55,$55,$54,$00,$00,$00,$05,$55,$55      ; $A9A0
        db      $05,$55,$50,$00,$15,$55,$55,$55,$55,$40,$15,$55,$55,$00,$00,$00      ; $A9B0
        db      $05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$50,$55,$55,$55      ; $A9C0
        db      $55,$55,$54,$05,$55,$55,$55,$55,$50,$01,$55,$55,$41,$55,$54,$00      ; $A9D0
        db      $55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55,$54,$00,$05,$55,$55      ; $A9E0
        db      $55,$55,$40,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41      ; $A9F0
        db      $55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$54,$01,$55,$55,$55      ; $AA00
        db      $55,$50,$01,$55,$55,$41,$55,$55,$00,$55,$55,$54,$00,$00,$00,$05      ; $AA10
        db      $55,$55,$05,$55,$55,$00,$01,$55,$55,$55,$55,$00,$15,$55,$55,$00      ; $AA20
        db      $00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$55,$40,$55      ; $AA30
        db      $55,$55,$55,$55,$50,$00,$55,$55,$55,$55,$40,$01,$55,$55,$41,$55      ; $AA40
        db      $55,$40,$55,$55,$54,$00,$00,$00,$05,$55,$55,$05,$55,$55,$40,$00      ; $AA50
        db      $55,$55,$55,$54,$00,$15,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55      ; $AA60
        db      $55,$41,$55,$55,$55,$55,$55,$00,$55,$55,$55,$55,$55,$40,$00,$15      ; $AA70
        db      $55,$55,$55,$00,$01,$55,$55,$41,$55,$55,$50,$55,$55,$54,$00,$00      ; $AA80
        db      $00,$05,$55,$55,$05,$55,$55,$50,$00,$05,$55,$55,$40,$00,$15,$55      ; $AA90
        db      $55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$41,$55,$55,$55,$55,$50      ; $AAA0
        db      $00,$55,$55,$55,$55,$54,$00,$00,$01,$55,$55,$50,$00,$01,$55,$55      ; $AAB0
        db      $41,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AAC0
        db      $00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AAD0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AAE0
        db      $00,$00,$15,$55,$00,$00,$00,$00,$00,$00                              ; $AAF0
PROGRAM_IMAGE_A59E_END:
        db      $00,$00,$00                                                          ; $AAFA
; Direct 2-bpp object image; four-byte geometry, 41 source bytes per row, 30 rows; descriptor operand pps8:$B72F; ATTRACT_CHALLENGE_PROMPT_TASK.
PROGRAM_IMAGE_AAFD:
        db      $51,$0F,$29                                                          ; $AAFD
        db      $1E,$1A,$27,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$80      ; $AB00
        db      $00,$00,$98,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB20
        db      $00,$00,$00,$00,$00,$00,$95,$AA,$58,$00,$02,$44,$00,$00,$00,$00      ; $AB30
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09,$60      ; $AB50
        db      $00,$94,$00,$01,$84,$09,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB60
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB70
        db      $00,$00,$00,$00,$00,$00,$00,$16,$00,$00,$26,$00,$09,$04,$24,$40      ; $AB80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AB90
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02      ; $ABA0
        db      $60,$01,$40,$26,$00,$06,$04,$18,$40,$00,$00,$00,$00,$00,$00,$00      ; $ABB0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ABC0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$09,$80,$06,$80,$26,$00,$24,$24      ; $ABD0
        db      $90,$40,$00,$00,$15,$50,$25,$56,$15,$85,$55,$60,$15,$82,$56,$01      ; $ABE0
        db      $54,$55,$41,$50,$01,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ABF0
        db      $00,$26,$00,$18,$00,$14,$00,$18,$18,$60,$40,$00,$00,$15,$50,$25      ; $AC00
        db      $56,$15,$85,$55,$56,$15,$82,$56,$01,$58,$55,$41,$50,$05,$60,$00      ; $AC10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$98,$00,$90,$00,$58,$00      ; $AC20
        db      $10,$10,$42,$40,$00,$00,$95,$50,$15,$56,$95,$A5,$80,$55,$15,$89      ; $AC30
        db      $55,$89,$52,$59,$62,$58,$25,$80,$00,$00,$00,$00,$00,$00,$00,$00      ; $AC40
        db      $00,$00,$00,$60,$00,$60,$05,$A0,$00,$10,$92,$41,$80,$00,$00,$95      ; $AC50
        db      $54,$55,$54,$95,$25,$80,$15,$85,$49,$55,$85,$61,$51,$50,$54,$15      ; $AC60
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40,$00,$41,$5A      ; $AC70
        db      $09,$58,$10,$61,$81,$00,$00,$00,$96,$54,$56,$58,$96,$25,$80,$25      ; $AC80
        db      $85,$45,$65,$45,$41,$62,$50,$54,$54,$00,$00,$00,$00,$00,$00,$00      ; $AC90
        db      $00,$00,$00,$00,$01,$80,$02,$40,$60,$24,$04,$10,$41,$86,$06,$06      ; $ACA0
        db      $00,$54,$55,$52,$58,$94,$15,$00,$25,$85,$45,$45,$45,$49,$62,$58      ; $ACB0
        db      $95,$58,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09,$00,$01      ; $ACC0
        db      $80,$18,$10,$00,$11,$01,$04,$24,$06,$02,$54,$55,$51,$5A,$54,$15      ; $ACD0
        db      $00,$15,$89,$55,$89,$55,$85,$40,$54,$15,$60,$00,$00,$00,$00,$00      ; $ACE0
        db      $00,$00,$00,$00,$00,$00,$09,$00,$09,$00,$24,$60,$14,$14,$01,$18      ; $ACF0
        db      $18,$24,$02,$54,$95,$61,$52,$54,$16,$00,$95,$01,$55,$81,$55,$05      ; $AD00
        db      $55,$54,$25,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$09      ; $AD10
        db      $00,$06,$10,$24,$40,$98,$54,$01,$40,$90,$18,$02,$58,$95,$49,$62      ; $AD20
        db      $58,$96,$02,$54,$01,$55,$01,$55,$25,$55,$56,$25,$80,$00,$00,$00      ; $AD30
        db      $00,$00,$00,$00,$00,$00,$00,$00,$09,$80,$14,$18,$98,$60,$50,$64      ; $AD40
        db      $06,$41,$50,$90,$01,$58,$95,$85,$62,$58,$95,$55,$58,$02,$56,$02      ; $AD50
        db      $56,$15,$80,$15,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AD60
        db      $00,$01,$80,$98,$25,$60,$95,$85,$89,$58,$96,$15,$60,$01,$58,$15      ; $AD70
        db      $05,$61,$58,$55,$55,$80,$02,$54,$00,$54,$15,$00,$15,$15,$00,$00      ; $AD80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$6A,$60,$0A,$80,$2A      ; $AD90
        db      $0A,$02,$A0,$28,$2A,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ADA0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ADB0
        db      $00,$00,$00,$00,$95,$80,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00      ; $ADC0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ADD0
        db      $00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$2A,$00,$00      ; $ADE0
        db      $00,$00,$00,$00,$00,$00,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $ADF0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01      ; $AE00
        db      $45,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06      ; $AE10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AE20
        db      $00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$40,$00,$00,$00,$00,$00      ; $AE30
        db      $00,$00,$00,$00,$00,$00,$00,$00,$24,$00,$00,$00,$00,$00,$00,$00      ; $AE40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AE50
        db      $00,$10,$54,$10,$01,$01,$05,$41,$01,$10,$04,$04,$40,$44,$04,$44      ; $AE60
        db      $40,$18,$01,$01,$00,$40,$00,$15,$41,$05,$41,$04,$55,$41,$50,$05      ; $AE70
        db      $50,$55,$05,$45,$51,$50,$40,$45,$51,$50,$11,$01,$10,$01,$45,$10      ; $AE80
        db      $11,$45,$10,$01,$10,$11,$01,$10,$44,$40,$90,$04,$41,$00,$40,$00      ; $AE90
        db      $10,$11,$10,$01,$04,$04,$04,$00,$04,$04,$40,$10,$04,$01,$04,$40      ; $AEA0
        db      $44,$01,$04,$41,$00,$04,$01,$11,$10,$01,$11,$10,$00,$40,$04,$00      ; $AEB0
        db      $40,$44,$40,$A0,$04,$41,$00,$40,$00,$15,$41,$10,$51,$54,$04,$01      ; $AEC0
        db      $40,$05,$50,$55,$05,$05,$51,$50,$11,$05,$51,$04,$41,$00,$04,$01      ; $AED0
        db      $01,$10,$11,$01,$10,$01,$10,$11,$01,$10,$44,$40,$00,$15,$51,$00      ; $AEE0
        db      $40,$00,$10,$11,$10,$11,$04,$04,$00,$10,$04,$04,$40,$00,$44,$01      ; $AEF0
        db      $04,$11,$04,$01,$04,$11,$01,$10,$01,$01,$05,$41,$01,$15,$44,$04      ; $AF00
        db      $40,$44,$04,$44,$40,$00,$10,$11,$54,$55,$00,$10,$11,$05,$41,$04      ; $AF10
        db      $04,$05,$40,$04,$04,$55,$15,$05,$51,$04,$04,$05,$51,$50,$10,$54      ; $AF20
        db      $10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF30
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF40
        db      $00,$00,$00,$00,$00,$00,$00,$04,$00,$40,$00,$00,$00,$00,$00,$00      ; $AF50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF60
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF70
        db      $01,$45,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AF90
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00      ; $AFA0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $AFB0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00          ; $AFC0
PROGRAM_IMAGE_AAFD_END:
        db      $00                                                                  ; $AFCF
        db      $00,$00                                                              ; $AFD0
; Counted glyph string; 30 characters; descriptor operand $B10A followed by glyph rendering.
PROGRAM_TEXT_AFD2:
        db      $1E,$66,$72,$65,$65,$20,$70,$6C,$61,$79,$2C,$20,$73,$6F              ; $AFD2
        db      $20,$68,$69,$74,$20,$74,$68,$65,$20,$62,$75,$74,$74,$6F,$6E,$21      ; $AFE0
        db      $21                                                                  ; $AFF0
PROGRAM_TEXT_AFD2_END:
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Sole attract-screen action at $B4F2.
; Fully decoded 113-cell TERSE definition.
ATTRACT_SCREEN_ACTION_ENTRY:
; ATTRACT_SCREEN_ACTION_ENTRY: decoded TERSE action; original bytes $AFF1–$B115.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $AFF1 colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $AFF2 execution token
        dw     XT_SCREEN_INTERCEPT_ACTION           ; $AFF4 execution token
        dw     $36D5                                ; $AFF6 execution token
        dw     XT_SET_CURRENT_OBJECT_MODE_1         ; $AFF8 execution token
        dw     XT_RESET_OBJECT_DRAW_STATE           ; $AFFA execution token
        dw     XT_LITbyte                           ; $AFFC execution token
        db     $60                                  ; $AFFE inline byte
        dw     XT_LITbyte                           ; $AFFF execution token
        db     $63                                  ; $B001 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR     ; $B002 execution token
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES     ; $B004 execution token
        dw     XT_LIT                               ; $B006 execution token
        dw     $37A7                                ; $B008 inline word
        dw     XT_LIT                               ; $B00A execution token
        dw     $38AE                                ; $B00C inline word
        dw     XT_SET_CURRENT_OBJECT_WORD_1D        ; $B00E execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B010 execution token
        dw     XT_LIT                               ; $B012 execution token
        dw     $FFA0                                ; $B014 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_1        ; $B016 execution token
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES     ; $B018 execution token
        dw     XT_LIT                               ; $B01A execution token
        dw     $3937                                ; $B01C inline word
        dw     XT_SET_CURRENT_OBJECT_WORD_1D        ; $B01E execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B020 execution token
        dw     XT_0                                 ; $B022 execution token
        dw     XT_LITbyte                           ; $B024 execution token
        db     $63                                  ; $B026 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR     ; $B027 execution token
        dw     XT_LIT                               ; $B029 execution token
        dw     $3C7C                                ; $B02B inline word
        dw     XT_SET_CURRENT_OBJECT_WORD_1D        ; $B02D execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B02F execution token
        dw     XT_LITbyte                           ; $B031 execution token
        db     $48                                  ; $B033 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_2        ; $B034 execution token
        dw     XT_LIT                               ; $B036 execution token
        dw     $3A53                                ; $B038 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B03A execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B03C execution token
        dw     XT_LIT                               ; $B03E execution token
        dw     $39C0                                ; $B040 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B042 execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B044 execution token
        dw     XT_LITbyte                           ; $B046 execution token
        db     $0A                                  ; $B048 inline byte
        dw     XT_SET_CURRENT_OBJECT_BYTE_18        ; $B049 execution token
        dw     XT_LIT                               ; $B04B execution token
        dw     $FFFB                                ; $B04D inline word
        dw     XT_LITbyte                           ; $B04F execution token
        db     $3B                                  ; $B051 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR     ; $B052 execution token
        dw     XT_LIT                               ; $B054 execution token
        dw     $F6FD                                ; $B056 inline word
        dw     XT_DUP                               ; $B058 execution token
        dw     XT_SET_CURRENT_OBJECT_WORD_1D        ; $B05A execution token
        dw     XT_LIT                               ; $B05C execution token
        dw     $E147                                ; $B05E inline word
        dw     XT_LIT                               ; $B060 execution token
        dw     $E1FF                                ; $B062 inline word
        dw     XT_Bat                               ; $B064 execution token
        dw     XT_NOT                               ; $B066 execution token
        dw     XT_0BRANCH                           ; $B068 execution token
        dw     ATTRACT_SCREEN_ACTION_ENTRY_BR1      ; $B06A branch target
        dw     XT_DUP                               ; $B06C execution token
        dw     XT_1plusBbang                        ; $B06E execution token
ATTRACT_SCREEN_ACTION_ENTRY_BR1:
        dw     XT_Bat                               ; $B070 execution token
        dw     XT_0                                 ; $B072 execution token
        dw     XT_LITbyte                           ; $B074 execution token
        db     $03                                  ; $B076 inline byte
        dw     XT_PICK                              ; $B077 execution token
        dw     XT_LITbyte                           ; $B079 execution token
        db     $02                                  ; $B07B inline byte
        dw     $216D                                ; $B07C execution token
        dw     XT_LITbyte                           ; $B07E execution token
        db     $02                                  ; $B080 inline byte
        dw     XT_OVER                              ; $B081 execution token
        dw     XT_SBbang                            ; $B083 execution token
        dw     XT_BLANK_LEADING_ASCII_ZEROES        ; $B085 execution token
        dw     XT_UPDATE_OBJECT_GLYPH               ; $B087 execution token
        dw     XT_LITbyte                           ; $B089 execution token
        db     $0F                                  ; $B08B inline byte
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18      ; $B08C execution token
        dw     XT_LITbyte                           ; $B08E execution token
        db     $48                                  ; $B090 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_2        ; $B091 execution token
        dw     XT_SET_CURRENT_OBJECT_MODE_1         ; $B093 execution token
        dw     XT_LITbyte                           ; $B095 execution token
        db     $49                                  ; $B097 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_1        ; $B098 execution token
        dw     XT_LIT                               ; $B09A execution token
        dw     $F6FD                                ; $B09C inline word
        dw     XT_DUP                               ; $B09E execution token
        dw     XT_SET_CURRENT_OBJECT_WORD_1D        ; $B0A0 execution token
        dw     XT_LIT                               ; $B0A2 execution token
        dw     $E1E2                                ; $B0A4 inline word
        dw     XT_FETCH_TWO_ADJACENT_WORDS           ; $B0A6 execution token
        dw     XT_LITbyte                           ; $B0A8 execution token
        db     $03                                  ; $B0AA inline byte
        dw     XT_PICK                              ; $B0AB execution token
        dw     XT_LITbyte                           ; $B0AD execution token
        db     $06                                  ; $B0AF inline byte
        dw     $216D                                ; $B0B0 execution token
        dw     XT_LITbyte                           ; $B0B2 execution token
        db     $06                                  ; $B0B4 inline byte
        dw     XT_OVER                              ; $B0B5 execution token
        dw     XT_SBbang                            ; $B0B7 execution token
        dw     XT_BLANK_LEADING_ASCII_ZEROES        ; $B0B9 execution token
        dw     XT_UPDATE_OBJECT_GLYPH               ; $B0BB execution token
        dw     XT_LIT                               ; $B0BD execution token
        dw     $FF89                                ; $B0BF inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_1        ; $B0C1 execution token
        dw     XT_LIT                               ; $B0C3 execution token
        dw     $F6FD                                ; $B0C5 inline word
        dw     XT_LIT                               ; $B0C7 execution token
        dw     $E1DE                                ; $B0C9 inline word
        dw     XT_FETCH_TWO_ADJACENT_WORDS           ; $B0CB execution token
        dw     XT_LITbyte                           ; $B0CD execution token
        db     $03                                  ; $B0CF inline byte
        dw     XT_PICK                              ; $B0D0 execution token
        dw     XT_LITbyte                           ; $B0D2 execution token
        db     $06                                  ; $B0D4 inline byte
        dw     $216D                                ; $B0D5 execution token
        dw     XT_LITbyte                           ; $B0D7 execution token
        db     $06                                  ; $B0D9 inline byte
        dw     XT_OVER                              ; $B0DA execution token
        dw     XT_SBbang                            ; $B0DC execution token
        dw     XT_BLANK_LEADING_ASCII_ZEROES        ; $B0DE execution token
        dw     XT_UPDATE_OBJECT_GLYPH               ; $B0E0 execution token
        dw     XT_LIT                               ; $B0E2 execution token
        dw     $F727                                ; $B0E4 inline word
        dw     XT_BZERO                             ; $B0E6 execution token
        dw     $359F                                ; $B0E8 execution token
        dw     XT_LIT                               ; $B0EA execution token
        dw     $F727                                ; $B0EC inline word
        dw     XT_BONE                              ; $B0EE execution token
        dw     $359F                                ; $B0F0 execution token
        dw     $33BC                                ; $B0F2 execution token
        dw     XT_LIT                               ; $B0F4 execution token
        dw     FREE_PLAY_FLAG_ADDR                  ; $B0F6 inline word
        dw     XT_Bat                               ; $B0F8 execution token
        dw     XT_0BRANCH                           ; $B0FA execution token
        dw     ATTRACT_SCREEN_ACTION_ENTRY_BR2      ; $B0FC branch target
        dw     XT_LIT                               ; $B0FE execution token
        dw     $FFB0                                ; $B100 inline word
        dw     XT_LIT                               ; $B102 execution token
        dw     $FFA0                                ; $B104 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR     ; $B106 execution token
        dw     XT_LIT                               ; $B108 execution token
        dw     $AFD2                                ; $B10A inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B10C execution token
        dw     XT_UPDATE_OBJECT_GLYPH               ; $B10E execution token
ATTRACT_SCREEN_ACTION_ENTRY_BR2:
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B110 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B112 execution token
        dw     XT_RETURN                            ; $B114 execution token
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 35 rows; descriptor operand $B4E4.
PROGRAM_IMAGE_B116:
        db      $11,$13,$0D,$23,$12,$25,$30,$00,$00,$00                              ; $B116
        db      $00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $B120
        db      $00,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02      ; $B130
        db      $A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$80,$00,$00      ; $B140
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00,$00,$00,$00      ; $B150
        db      $00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $B160
        db      $00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA      ; $B170
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$AA,$00,$00,$00      ; $B180
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00      ; $B190
        db      $00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$01,$55,$40,$00      ; $B1A0
        db      $00,$00,$AA,$80,$00,$00,$00,$00,$00,$05,$55,$50,$00,$00,$02,$AA      ; $B1B0
        db      $00,$00,$00,$00,$00,$00,$14,$00,$14,$00,$00,$0A,$A8,$00,$00,$00      ; $B1C0
        db      $00,$00,$00,$50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00      ; $B1D0
        db      $50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$50,$00,$05      ; $B1E0
        db      $40,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05,$56,$8A,$A8      ; $B1F0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$A0,$14,$00,$15,$5A,$2A,$A2,$AA,$AA,$AA      ; $B200
        db      $AA,$AA,$AA,$00,$05,$55,$55,$58,$82,$8A,$AA,$AA,$AA,$AA,$AA,$80      ; $B210
        db      $00,$01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00,$00,$00,$00      ; $B220
        db      $00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$A0      ; $B230
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$50,$00,$00,$00      ; $B240
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$00      ; $B250
        db      $00,$00,$00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $B260
        db      $00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00      ; $B270
        db      $05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05,$00,$00      ; $B280
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$05,$00,$00,$00,$00,$00      ; $B290
        db      $00,$00,$00,$00,$01,$40,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00      ; $B2A0
        db      $00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$50      ; $B2B0
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00      ; $B2C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00      ; $B2D0
        db      $00                                                                  ; $B2E0
PROGRAM_IMAGE_B116_END:
        db      $00,$00,$00                                                          ; $B2E1
; Animation frame with four-byte geometry, 14 source bytes per row, 19 rows; frame-list descriptor pps8:$B410.
PROGRAM_IMAGE_B2E4:
        db      $13,$08,$0E,$13,$12,$25,$30,$00,$15,$54,$00,$00                      ; $B2E4
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00      ; $B2F0
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$01,$40,$00,$00,$00,$00,$00      ; $B300
        db      $00,$00,$00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00      ; $B310
        db      $00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $B320
        db      $00,$05,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05      ; $B330
        db      $00,$00,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$01,$40,$01      ; $B340
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$55,$55,$56,$A8      ; $B350
        db      $2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$00,$00,$15,$54,$01,$A8,$28,$00      ; $B360
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA      ; $B370
        db      $AA,$AA,$A0,$00,$00,$15,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00      ; $B380
        db      $00,$00,$00,$54,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00      ; $B390
        db      $00,$50,$00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50      ; $B3A0
        db      $00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00      ; $B3B0
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$40      ; $B3C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$00,$00,$00      ; $B3D0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$50,$00,$00,$00,$00,$00      ; $B3E0
        db      $00,$00                                                              ; $B3F0
PROGRAM_IMAGE_B2E4_END:
        db      $00,$00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74              ; $B3F2
        db      $68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$3F ; $B400
; Extended descriptor prefix; flag bit 7 set; operand $B533. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_B410:
        db      $02,$00,$81                                                          ; $B410
PROGRAM_DESCRIPTOR_HEADER_B410_END:
; Animation duration / little-endian frame pointer records, configuration 1; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_B410:
        db      $06                     ; $B413 frame duration
        dw      PROGRAM_IMAGE_B116                  ; $B414 frame image pointer
        db      $04                     ; $B416 frame duration
        dw      PROGRAM_IMAGE_B2E4                  ; $B417 frame image pointer
        db      $00                     ; $B419 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_B410             ; $B41A restart frame list
PROGRAM_FRAME_LIST_B410_END:
; Reachable TERSE entry in shared/overlapping game-thread bytes.
ATTRACT_DEMO_STAGE_ENTRY:
        rst     $08                            ; $B41C colon entry
        db      $99,$15,$A8 ; $B41D retained byte data
        db      $1E,$09,$01,$B0,$FF,$09,$01,$D8,$FF,$54,$1D,$09,$01,$16,$B1,$B4 ; $B420
        db      $1C,$0C,$1E,$09,$01,$74,$FF,$24,$1D,$09,$01,$2F,$32,$B4,$1C,$0C ; $B430
        db      $1E,$09,$01,$96,$00,$DF,$1B,$2C,$1A,$F3,$1D,$12,$01,$32,$DF,$1B ; $B440
        db      $2C,$1A,$09,$01,$B0,$FF,$24,$1D,$09,$01,$16,$B1,$F2,$2C,$12,$01 ; $B450
        db      $3C,$24,$1D,$14,$1F ; $B460 retained byte data
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Shared entry $B465 participates in the overlapping $B41C/$B499
; attract-demonstration thread. Bytes are retained pending a unified
; control-flow rendering, rather than duplicated across definitions.
ATTRACT_DEMO_SHARED_CONTINUATION:
        rst     $08                            ; $B465 colon entry
        db      $1E,$09,$01,$10,$B4,$B4,$1C,$02,$23,$09 ; $B466 retained byte data
        db      $01,$64,$00,$DF,$1B,$09,$01,$56,$F7,$1D,$1C,$E9,$19,$30,$1C,$EA ; $B470
        db      $03,$8D,$B4,$09,$01,$DB,$F6,$3A,$05,$E2,$03,$95,$B4,$09,$01,$16 ; $B480
        db      $B1,$B4,$1C,$34,$1E,$54,$22,$FD,$00 ; $B490 retained byte data
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Second task in ATTRACT_DEMO_QUESTION_ACTIONS ($B4F5).
; Shares control flow with the preceding $B465 entry.
ATTRACT_DEMO_SECOND_ACTION:
        rst     $08                            ; $B499 colon entry
        db      $99,$15,$A8,$1E,$09,$01 ; $B49A retained byte data
        db      $74,$FF,$12,$01,$05,$54,$1D,$09,$01,$AA,$31,$B4,$1C,$0C,$1E,$09 ; $B4A0
        db      $01,$B0,$FF,$24,$1D,$09,$01,$16,$B1,$B4,$1C,$C2,$1E,$0C,$1E,$02 ; $B4B0
        db      $23,$54,$22,$FD,$00 ; $B4C0 retained byte data
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Third task in ATTRACT_DEMO_QUESTION_ACTIONS ($B4F5).
; Standalone non-overlapping 17-cell TERSE word.
ATTRACT_DEMO_THIRD_ACTION:
; ATTRACT_DEMO_THIRD_ACTION: decoded TERSE action; original bytes $B4C5–$B4F1.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $B4C5 colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $B4C6 execution token
        dw     XT_SET_OBJECT_MODE_2                 ; $B4C8 execution token
        dw     XT_LIT                               ; $B4CA execution token
        dw     $FF74                                ; $B4CC inline word
        dw     XT_LIT                               ; $B4CE execution token
        dw     $FFB5                                ; $B4D0 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR     ; $B4D2 execution token
        dw     XT_LIT                               ; $B4D4 execution token
        dw     $329A                                ; $B4D6 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B4D8 execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B4DA execution token
        dw     XT_LIT                               ; $B4DC execution token
        dw     $FFBA                                ; $B4DE inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_1        ; $B4E0 execution token
        dw     XT_LIT                               ; $B4E2 execution token
        dw     $B116                                ; $B4E4 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B4E6 execution token
        dw     XT_SET_CURRENT_OBJECT_FLAGS_6_7      ; $B4E8 execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B4EA execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B4EC execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B4EE execution token
        dw     XT_RETURN                            ; $B4F0 execution token
ATTRACT_SCREEN_ACTIONS:
        db      $01 ; $B4F2 action count
        dw      ATTRACT_SCREEN_ACTION_ENTRY ; $B4F3 action word
ATTRACT_DEMO_QUESTION_ACTIONS:
        db      $03 ; $B4F5 action count
        dw      ATTRACT_DEMO_STAGE_ENTRY ; $B4F6 action word
        dw      ATTRACT_DEMO_SECOND_ACTION ; $B4F8 action word
        dw      ATTRACT_DEMO_THIRD_ACTION ; $B4FA action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
ATTRACT_DEMO_QUESTION_TASK:
        rst    $08                          ; $B4FC colon entry
        dw     XT_ENTER_ACTION_TASK         ; $B4FD execution token
        dw     XT_LITbyte                   ; $B4FF execution token
        db     $14                          ; $B501 inline byte
        dw     XT_SET_TASK_VECTOR_0D        ; $B502 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $B504 execution token
        dw     XT_LIT                       ; $B506 execution token
        dw     $B4F2                        ; $B508 inline word
        dw     XT_START_COUNTED_ACTION_LIST ; $B50A execution token
        dw     XT_YIELD_ACTION_TASK         ; $B50C execution token
        dw     XT_LIT                       ; $B50E execution token
        dw     $FFB0                        ; $B510 inline word
        dw     XT_LITbyte                   ; $B512 execution token
        db     $17                          ; $B514 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $B515 execution token
        dw     XT_LIT                       ; $B517 execution token
        dw     $B3F5                        ; $B519 inline word
        dw     XT_SET_CURRENT_OBJECT_WORD_1D ; $B51B execution token
        dw     XT_LITbyte                   ; $B51D execution token
        db     $01                          ; $B51F inline byte
        dw     XT_SET_CURRENT_OBJECT_BYTE_18 ; $B520 execution token
        dw     XT_INITIALIZE_OBJECT_DRAW_STATE ; $B522 execution token
        dw     XT_RESET_OBJECT_DRAW_STATE   ; $B524 execution token
        dw     XT_SET_OBJECT_MODE_1         ; $B526 execution token
        dw     XT_LITbyte                   ; $B528 execution token
        db     $5A                          ; $B52A inline byte
        dw     XT_LIT                       ; $B52B execution token
        dw     $FFF1                        ; $B52D inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $B52F execution token
        dw     XT_LIT                       ; $B531 execution token
        dw     $B410                        ; $B533 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $B535 execution token
        dw     XT_LITbyte                   ; $B537 execution token
        db     $50                          ; $B539 inline byte
        dw     XT_SET_TASK_VECTOR_0D        ; $B53A execution token
        dw     XT_LIT                       ; $B53C execution token
        dw     $F756                        ; $B53E inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $B540 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $B542 execution token
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT4; $B544 execution token
        dw     XT_NOT                       ; $B546 execution token
        dw     XT_0BRANCH                   ; $B548 execution token
        dw     ATTRACT_DEMO_QUESTION_TASK_BR1 ; $B54A branch target
        dw     XT_LIT                       ; $B54C execution token
        dw     $B4F5                        ; $B54E inline word
        dw     XT_START_COUNTED_ACTION_LIST ; $B550 execution token
        dw     XT_YIELD_ACTION_TASK         ; $B552 execution token
        dw     XT_LIT                       ; $B554 execution token
        dw     $0064                        ; $B556 inline word
        dw     XT_SET_TASK_VECTOR_0D        ; $B558 execution token
        dw     XT_LIT                       ; $B55A execution token
        dw     $F6DB                        ; $B55C inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $B55E execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $B560 execution token
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT4; $B562 execution token
        dw     XT_NOT                       ; $B564 execution token
        dw     XT_0BRANCH                   ; $B566 execution token
        dw     ATTRACT_DEMO_QUESTION_TASK_BR1 ; $B568 branch target
        dw     XT_LITbyte                   ; $B56A execution token
        db     $50                          ; $B56C inline byte
        dw     XT_SET_TASK_VECTOR_0D        ; $B56D execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $B56F execution token
ATTRACT_DEMO_QUESTION_TASK_BR1:
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $B571 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $B573 execution token
        dw     XT_RETURN                    ; $B575 execution token
        db     $5E,$5E,$00,$4A,$4A,$00,$3E,$3E,$00 ; $B577 original bytes
        db      $2E,$2E,$2E,$2E,$2E,$2E,$2E,$00,$00,$00,$7E,$7E,$7E,$7E,$7E,$00 ; $B580
        db      $BD,$BD,$BD,$BD,$BD,$BD,$BD,$77,$B5,$87,$B5,$01,$0F,$FF,$97,$B5 ; $B590
        db      $97,$B5,$99,$B5,$30                                                  ; $B5A0
; Animation frame with four-byte geometry, 1 source bytes per row, 1 rows; frame-list descriptor pps8:$B5AA.
PROGRAM_IMAGE_B5A5:
        db      $00,$00,$01,$01,$00                                                  ; $B5A5
PROGRAM_IMAGE_B5A5_END:
; Extended descriptor prefix; flag bit 7 set; operand $B5FC. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_B5AA:
        db      $02,$00,$81                                                          ; $B5AA
PROGRAM_DESCRIPTOR_HEADER_B5AA_END:
; Animation duration / little-endian frame pointer records, configuration 1; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_B5AA:
        db      $08                     ; $B5AD frame duration
        dw      PPS7_FRAME_9AFF_ADDR                ; $B5AE frame image pointer
        db      $04                     ; $B5B0 frame duration
        dw      PROGRAM_IMAGE_B5A5                  ; $B5B1 frame image pointer
        db      $00                     ; $B5B3 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_B5AA             ; $B5B4 restart frame list
PROGRAM_FRAME_LIST_B5AA_END:
; Counted glyph string; descriptor operand pps8:$B71F, joined at $B721, followed by glyph rendering at $B723.
PROGRAM_TEXT_B5B6:
        db      $19,$20,$69,$6E,$73,$65,$72,$74,$20,$63                              ; $B5B6
        db      $6F,$69,$6E,$20,$74,$6F,$20,$63,$68,$61,$6C,$6C,$65,$6E,$67,$65      ; $B5C0
PROGRAM_TEXT_B5B6_END:
APPLY_DESCRIPTOR_AND_SET_VALUES:
        rst     $08                             ; $B5D0 colon entry
        dw      XT_APPLY_OBJECT_DESCRIPTOR; $B5D1 execution token
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR; $B5D3 execution token
        dw      XT_RETURN               ; $B5D5 _RETURN
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_B5D7:
        rst    $08                          ; $B5D7 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $B5D8 execution token
        dw     XT_LITbyte                   ; $B5DA execution token
        db     $04                          ; $B5DC inline byte
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B; $B5DD execution token
        dw     XT_LIT                       ; $B5DF execution token
        dw     $0064                        ; $B5E1 inline word
        dw     XT_LITbyte                   ; $B5E3 execution token
        db     $02                          ; $B5E5 inline byte
        dw     XT_LIT                       ; $B5E6 execution token
        dw     $9ADA                        ; $B5E8 inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B5EA execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B5EC execution token
        dw     XT_SET_OBJECT_MODE_2         ; $B5EE execution token
        dw     XT_LIT                       ; $B5F0 execution token
        dw     $9B18                        ; $B5F2 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $B5F4 execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B5F6 execution token
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE ; $B5F8 execution token
        dw     XT_LIT                       ; $B5FA execution token
        dw     $B5AA                        ; $B5FC inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $B5FE execution token
        dw     XT_LITbyte                   ; $B600 execution token
        db     $02                          ; $B602 inline byte
        dw     XT_BARRAY                    ; $B603 execution token
        dw     $F72C                        ; $B605 inline word
        dw     XT_DUP                       ; $B607 execution token
        dw     XT_BZERO                     ; $B609 execution token
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $B60B execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $B60D execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $B60F execution token
        dw     XT_RETURN                    ; $B611 execution token
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; First action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 15-cell TERSE definition.
ATTRACT_PROMPT_STAGE_ENTRY:
; ATTRACT_PROMPT_STAGE_ENTRY: decoded TERSE action; original bytes $B613–$B63A.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $B613 colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $B614 execution token
        dw     XT_SET_OBJECT_MODE_2                 ; $B616 execution token
        dw     XT_LIT                               ; $B618 execution token
        dw     $0064                                ; $B61A inline word
        dw     XT_LITbyte                           ; $B61C execution token
        db     $02                                  ; $B61E inline byte
        dw     XT_LIT                               ; $B61F execution token
        dw     $9D6D                                ; $B621 inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B623 execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B625 execution token
        dw     XT_LITbyte                           ; $B627 execution token
        db     $02                                  ; $B629 inline byte
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B      ; $B62A execution token
        dw     XT_LITbyte                           ; $B62C execution token
        db     $03                                  ; $B62E inline byte
        dw     XT_BARRAY                            ; $B62F execution token
        dw     $F72C                                ; $B631 inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1         ; $B633 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5 ; $B635 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B637 execution token
        dw     XT_RETURN                            ; $B639 execution token
TERSE_COLON_B63B:
        rst     $08                             ; $B63B colon entry
        dw      XT_SET_CURRENT_OBJECT_AXIS_A; $B63C execution token
        dw      XT_SET_OBJECT_FLAGS_0F_10_BIT3; $B63E execution token
        dw      XT_RETURN               ; $B640 _RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Second action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 23-cell TERSE definition.
ATTRACT_PROMPT_SECOND_ACTION:
; ATTRACT_PROMPT_SECOND_ACTION: decoded TERSE action; original bytes $B642–$B67E.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $B642 colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $B643 execution token
        dw     XT_SET_OBJECT_MODE_2                 ; $B645 execution token
        dw     XT_LITbyte                           ; $B647 execution token
        db     $02                                  ; $B649 inline byte
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B      ; $B64A execution token
        dw     XT_LIT                               ; $B64C execution token
        dw     $FF88                                ; $B64E inline word
        dw     XT_LITbyte                           ; $B650 execution token
        db     $19                                  ; $B652 inline byte
        dw     XT_LIT                               ; $B653 execution token
        dw     $8645                                ; $B655 inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B657 execution token
        dw     XT_DRAW_CURRENT_OBJECT               ; $B659 execution token
        dw     XT_LIT                               ; $B65B execution token
        dw     $92B1                                ; $B65D inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B65F execution token
        dw     XT_LIT                               ; $B661 execution token
        dw     $0136                                ; $B663 inline word
        dw     XT_STORE_CONVERTED_OBJ_WORD_23       ; $B665 execution token
        dw     XT_0                                 ; $B667 execution token
        dw     XT_BARRAY                            ; $B669 execution token
        dw     $F72C                                ; $B66B inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1         ; $B66D execution token
        dw     XT_LIT                               ; $B66F execution token
        dw     $0096                                ; $B671 inline word
        dw     $B63B                                ; $B673 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5 ; $B675 execution token
        dw     XT_RENDER_CURRENT_OBJECT             ; $B677 execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B679 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B67B execution token
        dw     XT_RETURN                            ; $B67D execution token
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Third action in ATTRACT_CHALLENGE_PROMPT_ACTIONS ($B6C2).
; Fully decoded 25-cell TERSE definition.
ATTRACT_PROMPT_THIRD_ACTION:
; ATTRACT_PROMPT_THIRD_ACTION: decoded TERSE action; original bytes $B67F–$B6C1.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $B67F colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $B680 execution token
        dw     XT_SET_OBJECT_MODE_2                 ; $B682 execution token
        dw     XT_LIT                               ; $B684 execution token
        dw     $006E                                ; $B686 inline word
        dw     XT_SET_TASK_VECTOR_0D                ; $B688 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5   ; $B68A execution token
        dw     XT_LITbyte                           ; $B68C execution token
        db     $02                                  ; $B68E inline byte
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B      ; $B68F execution token
        dw     XT_LIT                               ; $B691 execution token
        dw     $FF86                                ; $B693 inline word
        dw     XT_LITbyte                           ; $B695 execution token
        db     $14                                  ; $B697 inline byte
        dw     XT_LIT                               ; $B698 execution token
        dw     $8000                                ; $B69A inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B69C execution token
        dw     XT_LIT                               ; $B69E execution token
        dw     $92C9                                ; $B6A0 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR           ; $B6A2 execution token
        dw     XT_LIT                               ; $B6A4 execution token
        dw     $0154                                ; $B6A6 inline word
        dw     XT_STORE_CONVERTED_OBJ_WORD_23       ; $B6A8 execution token
        dw     XT_1                                 ; $B6AA execution token
        dw     XT_BARRAY                            ; $B6AC execution token
        dw     $F72C                                ; $B6AE inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1         ; $B6B0 execution token
        dw     XT_LIT                               ; $B6B2 execution token
        dw     $0096                                ; $B6B4 inline word
        dw     $B63B                                ; $B6B6 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5 ; $B6B8 execution token
        dw     XT_RENDER_CURRENT_OBJECT             ; $B6BA execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B6BC execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B6BE execution token
        dw     XT_RETURN                            ; $B6C0 execution token
ATTRACT_CHALLENGE_PROMPT_ACTIONS:
        db      $03 ; $B6C2 action count
        dw      ATTRACT_PROMPT_STAGE_ENTRY ; $B6C3 action word
        dw      ATTRACT_PROMPT_SECOND_ACTION ; $B6C5 action word
        dw      ATTRACT_PROMPT_THIRD_ACTION ; $B6C7 action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
ATTRACT_CHALLENGE_PROMPT_TASK:
        rst    $08                          ; $B6C9 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $B6CA execution token
        dw     XT_SCREEN_INTERCEPT_ACTION   ; $B6CC execution token
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE ; $B6CE execution token
        dw     XT_SET_CURRENT_OBJECT_MODE_1 ; $B6D0 execution token
        dw     XT_LITbyte                   ; $B6D2 execution token
        db     $04                          ; $B6D4 inline byte
        dw     XT_0                         ; $B6D5 execution token
        dw     XT_DO                        ; $B6D7 execution token
        dw     XT_I                         ; $B6D9 execution token
        dw     XT_BARRAY                    ; $B6DB execution token
        dw     $F72C                        ; $B6DD inline word
        dw     XT_BZERO                     ; $B6DF execution token
        dw     XT_LOOP                      ; $B6E1 execution token
        dw     XT_LIT                       ; $B6E3 execution token
        dw     $FF63                        ; $B6E5 inline word
        dw     XT_LIT                       ; $B6E7 execution token
        dw     $FFA8                        ; $B6E9 inline word
        dw     XT_LIT                       ; $B6EB execution token
        dw     $92DB                        ; $B6ED inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B6EF execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B6F1 execution token
        dw     XT_LIT                       ; $B6F3 execution token
        dw     CREDIT_COUNT_ADDR            ; $B6F5 inline word
        dw     XT_Bat                       ; $B6F7 execution token
        dw     XT_zeroequal                 ; $B6F9 execution token
        dw     XT_0BRANCH                   ; $B6FB execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR3 ; $B6FD branch target
        dw     XT_LITbyte                   ; $B6FF execution token
        db     $02                          ; $B701 inline byte
        dw     XT_SET_CURRENT_OBJECT_BYTE_18 ; $B702 execution token
        dw     XT_LIT                       ; $B704 execution token
        dw     $FFB5                        ; $B706 inline word
        dw     XT_LITbyte                   ; $B708 execution token
        db     $40                          ; $B70A inline byte
        dw     XT_LIT                       ; $B70B execution token
        dw     FREE_PLAY_FLAG_ADDR          ; $B70D inline word
        dw     XT_Bat                       ; $B70F execution token
        dw     XT_0BRANCH                   ; $B711 execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR1 ; $B713 branch target
        dw     XT_LIT                       ; $B715 execution token
        dw     $AFD2                        ; $B717 inline word
        dw     XT_BRANCH                    ; $B719 execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR2 ; $B71B branch target
ATTRACT_CHALLENGE_PROMPT_TASK_BR1:
        dw     XT_LIT                       ; $B71D execution token
        dw     $B5B6                        ; $B71F inline word
ATTRACT_CHALLENGE_PROMPT_TASK_BR2:
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B721 execution token
        dw     XT_UPDATE_OBJECT_GLYPH       ; $B723 execution token
        dw     XT_RESET_OBJECT_DRAW_STATE   ; $B725 execution token
ATTRACT_CHALLENGE_PROMPT_TASK_BR3:
        dw     XT_0                         ; $B727 execution token
        dw     XT_LIT                       ; $B729 execution token
        dw     $FFAA                        ; $B72B inline word
        dw     XT_LIT                       ; $B72D execution token
        dw     $AAFD                        ; $B72F inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B731 execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B733 execution token
        dw     XT_LIT                       ; $B735 execution token
        dw     $FF62                        ; $B737 inline word
        dw     XT_LITbyte                   ; $B739 execution token
        db     $0A                          ; $B73B inline byte
        dw     XT_LIT                       ; $B73C execution token
        dw     $A59E                        ; $B73E inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B740 execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B742 execution token
        dw     XT_LIT                       ; $B744 execution token
        dw     $FFBF                        ; $B746 inline word
        dw     XT_LIT                       ; $B748 execution token
        dw     $FFE7                        ; $B74A inline word
        dw     XT_LIT                       ; $B74C execution token
        dw     $9D7F                        ; $B74E inline word
        dw     CFG1_XT_APPLY_DESCRIPTOR_AND_SET_VALUES; $B750 execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $B752 execution token
        dw     $22AB                        ; $B754 execution token
        dw     ROUND_TERSE_B5D7             ; $B756 execution token
        dw     XT_LIT                       ; $B758 execution token
        dw     $B59B                        ; $B75A inline word
        dw     XT_DUP                       ; $B75C execution token
        dw     XT_SOUND_UPDATE_STATE_F6E2   ; $B75E execution token
        dw     XT_SOUND_UPDATE_STATE_F6E0   ; $B760 execution token
        dw     XT_LIT                       ; $B762 execution token
        dw     $0096                        ; $B764 inline word
        dw     XT_SET_TASK_VECTOR_0D        ; $B766 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $B768 execution token
        dw     XT_LIT                       ; $B76A execution token
        dw     $B6C2                        ; $B76C inline word
        dw     XT_START_COUNTED_ACTION_LIST ; $B76E execution token
ATTRACT_CHALLENGE_PROMPT_TASK_BR4:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $B770 execution token
        dw     XT_LIT                       ; $B772 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $B774 inline word
        dw     XT_Bat                       ; $B776 execution token
        dw     $2329                        ; $B778 execution token
        dw     XT_LIT                       ; $B77A execution token
        dw     $E1FF                        ; $B77C inline word
        dw     XT_Bat                       ; $B77E execution token
        dw     XT_NOT                       ; $B780 execution token
        dw     XT_OR                        ; $B782 execution token
        dw     XT_OR                        ; $B784 execution token
        dw     XT_0BRANCH                   ; $B786 execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR4 ; $B788 branch target
        dw     XT_LIT                       ; $B78A execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $B78C inline word
        dw     XT_Bat                       ; $B78E execution token
        dw     XT_0BRANCH                   ; $B790 execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR5 ; $B792 branch target
        dw     $36C8                        ; $B794 execution token
ATTRACT_CHALLENGE_PROMPT_TASK_BR5:
        dw     XT_LITbyte                   ; $B796 execution token
        db     $04                          ; $B798 inline byte
        dw     XT_0                         ; $B799 execution token
        dw     XT_DO                        ; $B79B execution token
        dw     XT_I                         ; $B79D execution token
        dw     XT_BARRAY                    ; $B79F execution token
        dw     $F72C                        ; $B7A1 inline word
        dw     XT_BONE                      ; $B7A3 execution token
        dw     XT_LOOP                      ; $B7A5 execution token
ATTRACT_CHALLENGE_PROMPT_TASK_BR6:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $B7A7 execution token
        dw     $2329                        ; $B7A9 execution token
        dw     XT_0BRANCH                   ; $B7AB execution token
        dw     ATTRACT_CHALLENGE_PROMPT_TASK_BR6 ; $B7AD branch target
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $B7AF execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $B7B1 execution token
        dw     XT_RETURN                    ; $B7B3 execution token
; Counted glyph string; 7 characters; descriptor operand $B8E5 followed by glyph rendering.
PROGRAM_TEXT_B7B5:
        db      $07,$63,$72,$65,$64,$69,$74,$20                                      ; $B7B5
PROGRAM_TEXT_B7B5_END:
        db      $25,$20,$20,$20,$20                                                  ; $B7BD
        db      $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$70,$72,$65,$73 ; $B7C2
        db      $73,$20,$31,$20,$70,$6C,$61,$79,$65,$72,$20,$62,$75,$74,$74,$6F ; $B7D2
        db      $6E,$2B,$6F,$72,$20,$69,$6E,$73,$65,$72,$74,$20,$61,$64,$64,$69 ; $B7E2
        db      $74,$69,$6F,$6E,$61,$6C,$20,$63,$6F,$69,$6E,$20,$66,$6F,$72,$20 ; $B7F2
        db      $32,$20,$70,$6C,$61,$79,$65,$72,$20,$67,$61,$6D,$65,$2B,$20,$20 ; $B802
        db      $20,$20,$20,$20,$20,$20,$20,$20,$70,$72,$65,$73,$73,$20,$31,$20 ; $B812
        db      $70,$6C,$61,$79,$65,$72,$20,$6F,$72,$20,$32,$20,$70,$6C,$61,$79 ; $B822
        db      $65,$72,$20,$62,$75,$74,$74,$6F,$6E                             ; $B832
TERSE_COLON_B83B:
        rst     $08                             ; $B83B colon entry
        dw      XT_APPLY_OBJECT_DESCRIPTOR; $B83C execution token
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18; $B83E execution token
        dw      XT_SET_CURRENT_OBJECT_VALUE_2; $B840 execution token
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE; $B842 execution token
        dw      XT_RETURN               ; $B844 _RETURN
; Reachable TERSE entry in shared/overlapping game-thread bytes.
; Sole action in CREDIT_START_PROMPT_ACTIONS ($B8B1).
; Fully decoded 37-cell TERSE definition.
CREDIT_PROMPT_STAGE_ENTRY:
; CREDIT_PROMPT_STAGE_ENTRY: decoded TERSE action; original bytes $B846–$B8B0.
; Recovered execution-token control flow; branch destinations are byte-exact.
        rst    $08                                  ; $B846 colon entry
        dw     XT_ENTER_ACTION_TASK                 ; $B847 execution token
        dw     XT_SET_CURRENT_OBJECT_MODE_1         ; $B849 execution token
        dw     XT_0                                 ; $B84B execution token
        dw     XT_SET_CURRENT_OBJECT_BYTE_18        ; $B84D execution token
        dw     XT_SET_CURRENT_OBJECT_MODE_1         ; $B84F execution token
        dw     XT_LIT                               ; $B851 execution token
        dw     $FF7E                                ; $B853 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_1        ; $B855 execution token
        dw     XT_LIT                               ; $B857 execution token
        dw     $FFE2                                ; $B859 inline word
        dw     XT_LITbyte                           ; $B85B execution token
        db     $02                                  ; $B85D inline byte
        dw     XT_LIT                               ; $B85E execution token
        dw     CREDIT_COUNT_ADDR                    ; $B860 inline word
        dw     XT_Bat                               ; $B862 execution token
        dw     XT_QUESTION_MINUS_DUP                ; $B864 execution token
        dw     XT_0BRANCH                           ; $B866 execution token
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR4        ; $B868 branch target
        dw     XT_LITbyte                           ; $B86A execution token
        db     $03                                  ; $B86C inline byte
        dw     XT_less                              ; $B86D execution token
        dw     XT_0BRANCH                           ; $B86F execution token
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR1        ; $B871 branch target
        dw     XT_SCREEN_INTERCEPT_FIXED_ARGS        ; $B873 execution token
CREDIT_PROMPT_STAGE_ENTRY_BR1:
        dw     XT_LIT                               ; $B875 execution token
        dw     CREDIT_COUNT_ADDR                    ; $B877 inline word
        dw     XT_Bat                               ; $B879 execution token
        dw     XT_1                                 ; $B87B execution token
        dw     XT_gt                                ; $B87D execution token
        dw     XT_0BRANCH                           ; $B87F execution token
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR2        ; $B881 branch target
        dw     XT_LIT                               ; $B883 execution token
        dw     $B80F                                ; $B885 inline word
        dw     XT_BRANCH                            ; $B887 execution token
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR3        ; $B889 branch target
CREDIT_PROMPT_STAGE_ENTRY_BR2:
        dw     XT_LIT                               ; $B88B execution token
        dw     $FFF6                                ; $B88D inline word
        dw     XT_LITbyte                           ; $B88F execution token
        db     $02                                  ; $B891 inline byte
        dw     XT_LIT                               ; $B892 execution token
        dw     $B7BD                                ; $B894 inline word
        dw     $B83B                                ; $B896 execution token
        dw     XT_LIT                               ; $B898 execution token
        dw     $B7E3                                ; $B89A inline word
CREDIT_PROMPT_STAGE_ENTRY_BR3:
        dw     XT_BRANCH                            ; $B89C execution token
        dw     CREDIT_PROMPT_STAGE_ENTRY_BR5        ; $B89E branch target
CREDIT_PROMPT_STAGE_ENTRY_BR4:
        dw     XT_LITbyte                           ; $B8A0 execution token
        db     $02                                  ; $B8A2 inline byte
        dw     XT_minussign                         ; $B8A3 execution token
        dw     XT_LIT                               ; $B8A5 execution token
        dw     $B5B6                                ; $B8A7 inline word
CREDIT_PROMPT_STAGE_ENTRY_BR5:
        dw     $B83B                                ; $B8A9 execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS            ; $B8AB execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT             ; $B8AD execution token
        dw     XT_RETURN                            ; $B8AF execution token
CREDIT_START_PROMPT_ACTIONS:
        db      $01 ; $B8B1 action count
        dw      CREDIT_PROMPT_STAGE_ENTRY ; $B8B2 action word
; Reachable question-round TERSE word; decoded from original ROM bytes.
CREDIT_START_PROMPT_TASK:
        rst    $08                          ; $B8B4 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $B8B5 execution token
        dw     XT_SCREEN_INTERCEPT_ACTION   ; $B8B7 execution token
        dw     $36D5                        ; $B8B9 execution token
        dw     XT_LITbyte                   ; $B8BB execution token
        db     $0F                          ; $B8BD inline byte
        dw     XT_SET_CURRENT_OBJECT_BYTE_18 ; $B8BE execution token
CREDIT_START_PROMPT_TASK_BR1:
        dw     XT_SET_CURRENT_OBJECT_MODE_1 ; $B8C0 execution token
        dw     XT_LIT                       ; $B8C2 execution token
        dw     CREDIT_COUNT_ADDR            ; $B8C4 inline word
        dw     XT_Bat                       ; $B8C6 execution token
        dw     XT_LITbyte                   ; $B8C8 execution token
        db     $03                          ; $B8CA inline byte
        dw     XT_less                      ; $B8CB execution token
        dw     XT_0BRANCH                   ; $B8CD execution token
        dw     CREDIT_START_PROMPT_TASK_BR2 ; $B8CF branch target
        dw     XT_LIT                       ; $B8D1 execution token
        dw     $B8B1                        ; $B8D3 inline word
        dw     XT_START_COUNTED_ACTION_LIST ; $B8D5 execution token
        dw     XT_YIELD_ACTION_TASK         ; $B8D7 execution token
CREDIT_START_PROMPT_TASK_BR2:
        dw     XT_LIT                       ; $B8D9 execution token
        dw     $FFEC                        ; $B8DB inline word
        dw     XT_LIT                       ; $B8DD execution token
        dw     $FFA6                        ; $B8DF inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $B8E1 execution token
        dw     XT_LIT                       ; $B8E3 execution token
        dw     $B7B5                        ; $B8E5 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $B8E7 execution token
        dw     XT_DRAW_CURRENT_GLYPH_STRING ; $B8E9 execution token
        dw     XT_LIT                       ; $B8EB execution token
        dw     $F6FD                        ; $B8ED inline word
        dw     XT_LIT                       ; $B8EF execution token
        dw     CREDIT_COUNT_ADDR            ; $B8F1 inline word
        dw     XT_Bat                       ; $B8F3 execution token
        dw     XT_0                         ; $B8F5 execution token
        dw     XT_LITbyte                   ; $B8F7 execution token
        db     $03                          ; $B8F9 inline byte
        dw     XT_PICK                      ; $B8FA execution token
        dw     XT_LITbyte                   ; $B8FC execution token
        db     $02                          ; $B8FE inline byte
        dw     $216D                        ; $B8FF execution token
        dw     XT_LITbyte                   ; $B901 execution token
        db     $02                          ; $B903 inline byte
        dw     XT_OVER                      ; $B904 execution token
        dw     XT_SBbang                    ; $B906 execution token
        dw     XT_DUP                       ; $B908 execution token
        dw     XT_SET_CURRENT_OBJECT_WORD_1D ; $B90A execution token
        dw     XT_BLANK_LEADING_ASCII_ZEROES; $B90C execution token
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS; $B90E execution token
        dw     XT_UPDATE_OBJECT_GLYPH       ; $B910 execution token
CREDIT_START_PROMPT_TASK_BR3:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $B912 execution token
        dw     XT_LIT                       ; $B914 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $B916 inline word
        dw     XT_Bat                       ; $B918 execution token
        dw     XT_LIT                       ; $B91A execution token
        dw     $E1FF                        ; $B91C inline word
        dw     XT_Bat                       ; $B91E execution token
        dw     XT_NOT                       ; $B920 execution token
        dw     XT_OR                        ; $B922 execution token
        dw     XT_0BRANCH                   ; $B924 execution token
        dw     CREDIT_START_PROMPT_TASK_BR3 ; $B926 branch target
        dw     XT_LIT                       ; $B928 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $B92A inline word
        dw     XT_Bat                       ; $B92C execution token
        dw     XT_0BRANCH                   ; $B92E execution token
        dw     CREDIT_START_PROMPT_TASK_BR4 ; $B930 branch target
        dw     $36C8                        ; $B932 execution token
        dw     XT_0                         ; $B934 execution token
        dw     XT_LIT                       ; $B936 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $B938 inline word
        dw     XT_BZERO                     ; $B93A execution token
        dw     XT_BRANCH                    ; $B93C execution token
        dw     CREDIT_START_PROMPT_TASK_BR5 ; $B93E branch target
CREDIT_START_PROMPT_TASK_BR4:
        dw     XT_LIT                       ; $B940 execution token
        dw     $F754                        ; $B942 inline word
        dw     XT_BONE                      ; $B944 execution token
        dw     XT_1                         ; $B946 execution token
CREDIT_START_PROMPT_TASK_BR5:
        dw     XT_0BRANCH                   ; $B948 execution token
        dw     CREDIT_START_PROMPT_TASK_BR1 ; $B94A branch target
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $B94C execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $B94E execution token
        dw     XT_RETURN                    ; $B950 execution token
TERSE_COLON_B952:
        rst     $08                             ; $B952 colon entry
        dw      XT_0                    ; $B953 _0
        dw      XT_LIT                  ; $B955 _LIT
        dw      $F000                ; $B957 inline word
        dw      XT_LIT                  ; $B959 _LIT
        dw      $0EFF                ; $B95B inline word
        dw      $21A2                ; $B95D execution token $21A2
        dw      XT_RETURN               ; $B95F _RETURN
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 10 rows; descriptor operand pps9:$DBDF; GAME_OVER_HIGH_SCORE_TASK.
PROGRAM_IMAGE_B961:
        db      $1A,$00,$0D,$0A,$1F,$20,$30,$15,$55,$55,$55,$55,$55,$55,$55,$55      ; $B961
        db      $55,$55,$55,$54,$50,$54,$10,$55,$00,$15,$00,$54,$01,$40,$05,$00      ; $B971
        db      $05,$50,$54,$10,$54,$15,$04,$14,$10,$50,$41,$41,$05,$55,$50,$54      ; $B981
        db      $10,$54,$15,$54,$15,$50,$50,$41,$41,$05,$55,$50,$54,$10,$55,$00      ; $B991
        db      $14,$15,$50,$50,$41,$41,$05,$55,$50,$00,$10,$41,$55,$04,$15,$50      ; $B9A1
        db      $50,$40,$05,$00,$05,$50,$54,$10,$55,$55,$04,$15,$50,$50,$41,$41      ; $B9B1
        db      $05,$55,$50,$54,$10,$54,$15,$04,$14,$10,$50,$41,$41,$05,$55,$50      ; $B9C1
        db      $54,$10,$55,$00,$15,$00,$54,$01,$41,$41,$00,$05,$15,$55,$55,$55      ; $B9D1
        db      $55,$55,$55,$55,$55,$55                                              ; $B9E1
PROGRAM_IMAGE_B961_END:
        db      $55,$55,$54,$05,$70,$75,$70,$69,$6C,$0E                              ; $B9E7
        db      $62,$6F,$6E,$75,$73,$20,$71,$75,$65,$73,$74,$69,$6F,$6E         ; $B9F1
TERSE_COLON_B9FF:
        rst     $08                             ; $B9FF colon entry
        dw      XT_SET_CURRENT_OBJECT_MODE_1; $BA00 execution token
        dw      XT_LITbyte              ; $BA02 _LITbyte
        db      $4B                  ; $BA04 inline byte
        dw      XT_SET_CURRENT_OBJECT_BYTE_18; $BA05 execution token
        dw      XT_LIT                  ; $BA07 _LIT
        dw      $FFAA                ; $BA09 inline word
        dw      XT_LITbyte              ; $BA0B _LITbyte
        db      $10                  ; $BA0D inline byte
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR; $BA0E execution token
        dw      XT_LIT                  ; $BA10 _LIT
        dw      $B9F0                ; $BA12 inline word
        dw      XT_SET_CURRENT_OBJECT_WORD_1D; $BA14 execution token
        dw      XT_UPDATE_OBJECT_GLYPH  ; $BA16 execution token
        dw      XT_LIT                  ; $BA18 _LIT
        dw      $B9EA                ; $BA1A inline word
        dw      XT_SET_CURRENT_OBJECT_WORD_1D; $BA1C execution token
        dw      XT_LIT                  ; $BA1E _LIT
        dw      $FFD0                ; $BA20 inline word
        dw      XT_LIT                  ; $BA22 _LIT
        dw      $FFE6                ; $BA24 inline word
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR; $BA26 execution token
        dw      XT_LITbyte              ; $BA28 _LITbyte
        db      $4D                  ; $BA2A inline byte
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18; $BA2B execution token
        dw      XT_UPDATE_OBJECT_GLYPH  ; $BA2D execution token
        dw      XT_RETURN               ; $BA2F _RETURN
; Stage 5 verified original byte stream; one real RST $08 entry.
; Embedded $CF,$01 pairs are XT_equal ($01CF), not nested colon words.
CORRECT_FEEDBACK_AXIS_ANIMATION:
        rst     $08 ; $BA31 genuine colon entry
        dw      XT_ENTER_ACTION_TASK ; $BA32 TERSE execution token
        dw      XT_LIT ; $BA34 TERSE execution token
        dw      $FFFF ; $BA36 inline word
        dw      XT_LIT ; $BA38 TERSE execution token
        dw      ANIM_FEEDBACK_B_STEP_ADDR ; $BA3A inline word
        dw      XT_bang ; $BA3C TERSE execution token
        dw      XT_1 ; $BA3E TERSE execution token
        dw      XT_LIT ; $BA40 TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BA42 inline word
        dw      XT_bang ; $BA44 TERSE execution token
        dw      XT_SET_OBJECT_MODE_2 ; $BA46 TERSE execution token
        dw      XT_LIT ; $BA48 TERSE execution token
        dw      $0096 ; $BA4A inline word
        dw      XT_LITbyte ; $BA4C TERSE execution token
        db      $5A ; $BA4E inline byte
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BA4F TERSE execution token
        dw      XT_LIT ; $BA51 TERSE execution token
        dw      ANIM_PHASE_COUNTER_ADDR ; $BA53 inline word
        dw      XT_BZERO ; $BA55 TERSE execution token
        dw      XT_LIT ; $BA57 TERSE execution token
        dw      $0096 ; $BA59 inline word
        dw      XT_LIT ; $BA5B TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BA5D inline word
        dw      XT_bang ; $BA5F TERSE execution token
        dw      XT_0 ; $BA61 TERSE execution token
        dw      XT_LIT ; $BA63 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BA65 inline word
        dw      XT_bang ; $BA67 TERSE execution token
        dw      XT_RESET_OBJECT_DRAW_STATE ; $BA69 TERSE execution token
        dw      XT_LITbyte ; $BA6B TERSE execution token
        db      $06 ; $BA6D inline byte
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18 ; $BA6E TERSE execution token
        dw      XT_0 ; $BA70 TERSE execution token
        dw      XT_LITbyte ; $BA72 TERSE execution token
        db      $5A ; $BA74 inline byte
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BA75 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BA77 TERSE execution token
        dw      XT_OBJECT_DRAW_SOURCE ; $BA79 TERSE execution token
        dw      XT_DROP ; $BA7B TERSE execution token
        dw      XT_OBJECT_MASKED_DRAW ; $BA7D TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BA7F TERSE execution token
        dw      XT_GET_OBJECT_AXIS_B ; $BA81 TERSE execution token
        dw      XT_DUP ; $BA83 TERSE execution token
        dw      XT_LIT ; $BA85 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BA87 inline word
        dw      XT_at ; $BA89 TERSE execution token
        dw      XT_not_equal ; $BA8B TERSE execution token
        dw      XT_0BRANCH ; $BA8D TERSE execution token
        dw      $BAA4 ; $BA8F inline branch
        dw      XT_LIT ; $BA91 TERSE execution token
        dw      ANIM_FEEDBACK_B_STEP_ADDR ; $BA93 inline word
        dw      XT_at ; $BA95 TERSE execution token
        dw      XT_LITbyte ; $BA97 TERSE execution token
        db      $02 ; $BA99 inline byte
        dw      XT_star ; $BA9A TERSE execution token
        dw      XT_plus ; $BA9C TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BA9E TERSE execution token
        dw      XT_BRANCH ; $BAA0 TERSE execution token
        dw      $BAB9 ; $BAA2 inline branch
        dw      XT_DROP ; $BAA4 TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BAA6 TERSE execution token
        dw      XT_GET_OBJECT_AXIS_A ; $BAA8 TERSE execution token
        dw      XT_LIT ; $BAAA TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BAAC inline word
        dw      XT_at ; $BAAE TERSE execution token
        dw      XT_LITbyte ; $BAB0 TERSE execution token
        db      $02 ; $BAB2 inline byte
        dw      XT_star ; $BAB3 TERSE execution token
        dw      XT_plus ; $BAB5 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BAB7 TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BAB9 TERSE execution token
        dw      XT_DUP ; $BABB TERSE execution token
        dw      XT_GET_OBJECT_AXIS_A ; $BABD TERSE execution token
        dw      XT_LIT ; $BABF TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BAC1 inline word
        dw      XT_at ; $BAC3 TERSE execution token
        dw      XT_LIT ; $BAC5 TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BAC7 inline word
        dw      XT_at ; $BAC9 TERSE execution token
        dw      XT_star ; $BACB TERSE execution token
        dw      XT_equal ; $BACD TERSE execution token
        dw      XT_SWAP ; $BACF TERSE execution token
        dw      XT_GET_OBJECT_AXIS_B ; $BAD1 TERSE execution token
        dw      XT_LIT ; $BAD3 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BAD5 inline word
        dw      XT_at ; $BAD7 TERSE execution token
        dw      XT_equal ; $BAD9 TERSE execution token
        dw      XT_AND ; $BADB TERSE execution token
        dw      XT_0BRANCH ; $BADD TERSE execution token
        dw      $BA79 ; $BADF inline branch
        dw      XT_LIT ; $BAE1 TERSE execution token
        dw      ANIM_PHASE_COUNTER_ADDR ; $BAE3 inline word
        dw      XT_DUP ; $BAE5 TERSE execution token
        dw      XT_1plusBbang ; $BAE7 TERSE execution token
        dw      XT_Bat ; $BAE9 TERSE execution token
        dw      XT_1 ; $BAEB TERSE execution token
        dw      XT_equal ; $BAED TERSE execution token
        dw      XT_0BRANCH ; $BAEF TERSE execution token
        dw      $BB1E ; $BAF1 inline branch
        dw      XT_GET_CURRENT_TASK ; $BAF3 TERSE execution token
        dw      XT_GET_CURRENT_OBJECT_VALUE_1 ; $BAF5 TERSE execution token
        dw      XT_MINUS ; $BAF7 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_VALUE_1 ; $BAF9 TERSE execution token
        dw      XT_LIT ; $BAFB TERSE execution token
        dw      $FFFF ; $BAFD inline word
        dw      XT_LIT ; $BAFF TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BB01 inline word
        dw      XT_bang ; $BB03 TERSE execution token
        dw      XT_LITbyte ; $BB05 TERSE execution token
        db      $5A ; $BB07 inline byte
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BB08 TERSE execution token
        dw      XT_LIT ; $BB0A TERSE execution token
        dw      $FFFF ; $BB0C inline word
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BB0E TERSE execution token
        dw      XT_LIT ; $BB10 TERSE execution token
        dw      $0097 ; $BB12 inline word
        dw      XT_LIT ; $BB14 TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BB16 inline word
        dw      XT_bang ; $BB18 TERSE execution token
        dw      XT_BRANCH ; $BB1A TERSE execution token
        dw      $BB92 ; $BB1C inline branch
        dw      XT_LIT ; $BB1E TERSE execution token
        dw      ANIM_PHASE_COUNTER_ADDR ; $BB20 inline word
        dw      XT_Bat ; $BB22 TERSE execution token
        dw      XT_LITbyte ; $BB24 TERSE execution token
        db      $02 ; $BB26 inline byte
        dw      XT_equal ; $BB27 TERSE execution token
        dw      XT_0BRANCH ; $BB29 TERSE execution token
        dw      $BB5F ; $BB2B inline branch
        dw      XT_GET_CURRENT_TASK ; $BB2D TERSE execution token
        dw      XT_GET_CURRENT_OBJECT_VALUE_2 ; $BB2F TERSE execution token
        dw      XT_MINUS ; $BB31 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_VALUE_2 ; $BB33 TERSE execution token
        dw      XT_1 ; $BB35 TERSE execution token
        dw      XT_LIT ; $BB37 TERSE execution token
        dw      ANIM_FEEDBACK_B_STEP_ADDR ; $BB39 inline word
        dw      XT_bang ; $BB3B TERSE execution token
        dw      XT_LIT ; $BB3D TERSE execution token
        dw      $FFA5 ; $BB3F inline word
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BB41 TERSE execution token
        dw      XT_0 ; $BB43 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BB45 TERSE execution token
        dw      XT_LIT ; $BB47 TERSE execution token
        dw      $0096 ; $BB49 inline word
        dw      XT_LIT ; $BB4B TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BB4D inline word
        dw      XT_bang ; $BB4F TERSE execution token
        dw      XT_LIT ; $BB51 TERSE execution token
        dw      $FFFF ; $BB53 inline word
        dw      XT_LIT ; $BB55 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BB57 inline word
        dw      XT_bang ; $BB59 TERSE execution token
        dw      XT_BRANCH ; $BB5B TERSE execution token
        dw      $BB92 ; $BB5D inline branch
        dw      XT_LIT ; $BB5F TERSE execution token
        dw      ANIM_PHASE_COUNTER_ADDR ; $BB61 inline word
        dw      XT_Bat ; $BB63 TERSE execution token
        dw      XT_LITbyte ; $BB65 TERSE execution token
        db      $03 ; $BB67 inline byte
        dw      XT_equal ; $BB68 TERSE execution token
        dw      XT_0BRANCH ; $BB6A TERSE execution token
        dw      $BB92 ; $BB6C inline branch
        dw      XT_GET_CURRENT_TASK ; $BB6E TERSE execution token
        dw      XT_GET_CURRENT_OBJECT_VALUE_1 ; $BB70 TERSE execution token
        dw      XT_MINUS ; $BB72 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_VALUE_1 ; $BB74 TERSE execution token
        dw      XT_1 ; $BB76 TERSE execution token
        dw      XT_LIT ; $BB78 TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BB7A inline word
        dw      XT_bang ; $BB7C TERSE execution token
        dw      XT_LIT ; $BB7E TERSE execution token
        dw      $FFA5 ; $BB80 inline word
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BB82 TERSE execution token
        dw      XT_1 ; $BB84 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BB86 TERSE execution token
        dw      XT_LIT ; $BB88 TERSE execution token
        dw      $0097 ; $BB8A inline word
        dw      XT_LIT ; $BB8C TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BB8E inline word
        dw      XT_bang ; $BB90 TERSE execution token
        dw      XT_LIT ; $BB92 TERSE execution token
        dw      ANIM_PHASE_COUNTER_ADDR ; $BB94 inline word
        dw      XT_Bat ; $BB96 TERSE execution token
        dw      XT_LITbyte ; $BB98 TERSE execution token
        db      $04 ; $BB9A inline byte
        dw      XT_gt_equal ; $BB9B TERSE execution token
        dw      XT_0BRANCH ; $BB9D TERSE execution token
        dw      $BA79 ; $BB9F inline branch
        dw      $B9FF ; $BBA1 TERSE execution token
        dw      $2789 ; $BBA3 TERSE execution token
        dw      XT_RETURN ; $BBA5 TERSE execution token
TERSE_COLON_BBA7:
        rst     $08                             ; $BBA7 colon entry
        dw      XT_0                    ; $BBA8 _0
        dw      XT_LITbyte              ; $BBAA _LITbyte
        db      $4F                  ; $BBAC inline byte
        dw      XT_LIT                  ; $BBAD _LIT
        dw      $00C8                ; $BBAF inline word
        dw      XT_LITbyte              ; $BBB1 _LITbyte
        db      $0C                  ; $BBB3 inline byte
        dw      XT_SCREEN_INTERCEPT_DRAW_ACTION; $BBB4 execution token
        dw      XT_RETURN               ; $BBB6 _RETURN
; Correct-answer feedback task (based on embedded literal 'correct').
; Calls CORRECT_FEEDBACK_AXIS_ANIMATION at $BBCE after setting $F758.
; Includes audio/output side effects; complete stack effect pending.
CORRECT_FEEDBACK_TASK:
        rst     $08                             ; $BBB8 colon entry
        dw      $34B1                ; $BBB9 execution token $34B1
        dw      XT_LITbyte              ; $BBBB _LITbyte
        db      $15                  ; $BBBD inline byte
        dw      XT_LIT                  ; $BBBE _LIT
        dw      $00BF                ; $BBC0 inline word
        dw      XT_OUTP                 ; $BBC2 _OUTP
        dw      TERSE_COLON_BBA7     ; $BBC4 TERSE_COLON_BBA7
        dw      XT_LIT                  ; $BBC6 _LIT
        dw      $F758                ; $BBC8 inline word
        dw      XT_DUP                  ; $BBCA _DUP
        dw      $2290                ; $BBCC execution token $2290
        dw      $BA31                ; $BBCE execution token $BA31
        dw      $2784                ; $BBD0 execution token $2784
        dw      XT_RETURN               ; $BBD2 _RETURN
        db      $13,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$63,$6F,$72 ; $BBD4
        db      $72,$65,$63,$74 ; $BBE4 retained byte data
; Stage 5 verified original byte stream; one real RST $08 entry.
; Embedded $CF,$01 pairs are XT_equal ($01CF), not nested colon words.
MAIN_APPLICATION_AXIS_ANIMATION:
        rst     $08 ; $BBE8 genuine colon entry
        dw      XT_ENTER_ACTION_TASK ; $BBE9 TERSE execution token
        dw      XT_LITbyte ; $BBEB TERSE execution token
        db      $2A ; $BBED inline byte
        dw      XT_LIT ; $BBEE TERSE execution token
        dw      PORT_SCREEN_PAGE ; $BBF0 inline word
        dw      XT_OUTP ; $BBF2 TERSE execution token
        dw      XT_SCREEN_INTERCEPT_ACTION ; $BBF4 TERSE execution token
        dw      XT_LIT ; $BBF6 TERSE execution token
        dw      $FFFF ; $BBF8 inline word
        dw      XT_LIT ; $BBFA TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BBFC inline word
        dw      XT_bang ; $BBFE TERSE execution token
        dw      XT_SET_OBJECT_MODE_2 ; $BC00 TERSE execution token
        dw      XT_0 ; $BC02 TERSE execution token
        dw      XT_LIT ; $BC04 TERSE execution token
        dw      $FFEA ; $BC06 inline word
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BC08 TERSE execution token
        dw      XT_LIT ; $BC0A TERSE execution token
        dw      $FF64 ; $BC0C inline word
        dw      XT_LIT ; $BC0E TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BC10 inline word
        dw      XT_bang ; $BC12 TERSE execution token
        dw      XT_LIT ; $BC14 TERSE execution token
        dw      $FF9D ; $BC16 inline word
        dw      XT_LIT ; $BC18 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BC1A inline word
        dw      XT_bang ; $BC1C TERSE execution token
        dw      XT_RESET_OBJECT_DRAW_STATE ; $BC1E TERSE execution token
        dw      XT_LITbyte ; $BC20 TERSE execution token
        db      $0D ; $BC22 inline byte
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18 ; $BC23 TERSE execution token
        dw      XT_LIT ; $BC25 TERSE execution token
        dw      $009A ; $BC27 inline word
        dw      XT_LITbyte ; $BC29 TERSE execution token
        db      $2D ; $BC2B inline byte
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BC2C TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BC2E TERSE execution token
        dw      XT_LITbyte ; $BC30 TERSE execution token
        db      $02 ; $BC32 inline byte
        dw      XT_0 ; $BC33 TERSE execution token
        dw      XT_DO ; $BC35 TERSE execution token
        dw      XT_OBJECT_DRAW_SOURCE ; $BC37 TERSE execution token
        dw      XT_DROP ; $BC39 TERSE execution token
        dw      XT_OBJECT_MASKED_DRAW ; $BC3B TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BC3D TERSE execution token
        dw      XT_GET_OBJECT_AXIS_B ; $BC3F TERSE execution token
        dw      XT_DUP ; $BC41 TERSE execution token
        dw      XT_LIT ; $BC43 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BC45 inline word
        dw      XT_at ; $BC47 TERSE execution token
        dw      XT_not_equal ; $BC49 TERSE execution token
        dw      XT_0BRANCH ; $BC4B TERSE execution token
        dw      $BC62 ; $BC4D inline branch
        dw      XT_LIT ; $BC4F TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BC51 inline word
        dw      XT_at ; $BC53 TERSE execution token
        dw      XT_LITbyte ; $BC55 TERSE execution token
        db      $02 ; $BC57 inline byte
        dw      XT_star ; $BC58 TERSE execution token
        dw      XT_plus ; $BC5A TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_B ; $BC5C TERSE execution token
        dw      XT_BRANCH ; $BC5E TERSE execution token
        dw      $BC77 ; $BC60 inline branch
        dw      XT_DROP ; $BC62 TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BC64 TERSE execution token
        dw      XT_GET_OBJECT_AXIS_A ; $BC66 TERSE execution token
        dw      XT_LIT ; $BC68 TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BC6A inline word
        dw      XT_at ; $BC6C TERSE execution token
        dw      XT_LITbyte ; $BC6E TERSE execution token
        db      $02 ; $BC70 inline byte
        dw      XT_star ; $BC71 TERSE execution token
        dw      XT_plus ; $BC73 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_AXIS_A ; $BC75 TERSE execution token
        dw      XT_GET_CURRENT_TASK ; $BC77 TERSE execution token
        dw      XT_DUP ; $BC79 TERSE execution token
        dw      XT_GET_OBJECT_AXIS_A ; $BC7B TERSE execution token
        dw      XT_LIT ; $BC7D TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BC7F inline word
        dw      XT_at ; $BC81 TERSE execution token
        dw      XT_equal ; $BC83 TERSE execution token
        dw      XT_SWAP ; $BC85 TERSE execution token
        dw      XT_GET_OBJECT_AXIS_B ; $BC87 TERSE execution token
        dw      XT_LIT ; $BC89 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BC8B inline word
        dw      XT_at ; $BC8D TERSE execution token
        dw      XT_equal ; $BC8F TERSE execution token
        dw      XT_AND ; $BC91 TERSE execution token
        dw      XT_0BRANCH ; $BC93 TERSE execution token
        dw      $BC37 ; $BC95 inline branch
        dw      XT_LIT ; $BC97 TERSE execution token
        dw      $009A ; $BC99 inline word
        dw      XT_LIT ; $BC9B TERSE execution token
        dw      ANIM_AXIS_A_TARGET_ADDR ; $BC9D inline word
        dw      XT_bang ; $BC9F TERSE execution token
        dw      XT_LITbyte ; $BCA1 TERSE execution token
        db      $2D ; $BCA3 inline byte
        dw      XT_LIT ; $BCA4 TERSE execution token
        dw      ANIM_AXIS_B_TARGET_ADDR ; $BCA6 inline word
        dw      XT_bang ; $BCA8 TERSE execution token
        dw      XT_1 ; $BCAA TERSE execution token
        dw      XT_LIT ; $BCAC TERSE execution token
        dw      ANIM_AXIS_A_STEP_ADDR ; $BCAE inline word
        dw      XT_bang ; $BCB0 TERSE execution token
        dw      XT_LOOP ; $BCB2 TERSE execution token
        dw      XT_SET_CURRENT_OBJECT_MODE_1 ; $BCB4 TERSE execution token
        dw      XT_LIT ; $BCB6 TERSE execution token
        dw      $BBD4 ; $BCB8 inline word
        dw      XT_SET_CURRENT_OBJECT_WORD_1D ; $BCBA TERSE execution token
        dw      XT_LITbyte ; $BCBC TERSE execution token
        db      $4A ; $BCBE inline byte
        dw      XT_SET_CURRENT_OBJECT_BYTE_18 ; $BCBF TERSE execution token
        dw      XT_LIT ; $BCC1 TERSE execution token
        dw      $FF74 ; $BCC3 inline word
        dw      XT_LIT ; $BCC5 TERSE execution token
        dw      $FFDD ; $BCC7 inline word
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BCC9 TERSE execution token
        dw      XT_UPDATE_OBJECT_GLYPH ; $BCCB TERSE execution token
        dw      XT_0 ; $BCCD TERSE execution token
        dw      XT_LIT ; $BCCF TERSE execution token
        dw      PORT_SCREEN_PAGE ; $BCD1 inline word
        dw      XT_OUTP ; $BCD3 TERSE execution token
        dw      XT_CLEAR_TASK_ACTIVE_BIT ; $BCD5 TERSE execution token
        dw      $2789 ; $BCD7 TERSE execution token
        dw      XT_RETURN ; $BCD9 TERSE execution token
; Reachable question-round TERSE word; decoded from original ROM bytes.
MAIN_PROGRESSION_TASK:
        rst    $08                          ; $BCDB colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BCDC execution token
        dw     XT_LIT                       ; $BCDE execution token
        dw     $2D95                        ; $BCE0 inline word
        dw     XT_LOAD_PRESENTATION_30_AND_SET_FDAF; $BCE2 execution token
        dw     XT_LIT                       ; $BCE4 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BCE6 inline word
        dw     XT_BZERO                     ; $BCE8 execution token
        dw     XT_LIT                       ; $BCEA execution token
        dw     $E1EB                        ; $BCEC inline word
        dw     XT_BZERO                     ; $BCEE execution token
        dw     XT_LIT                       ; $BCF0 execution token
        dw     $C004                        ; $BCF2 inline word
        dw     XT_at                        ; $BCF4 execution token
        dw     XT_START_COUNTED_ACTION_LIST ; $BCF6 execution token
        dw     XT_YIELD_ACTION_TASK         ; $BCF8 execution token
        dw     XT_LIT                       ; $BCFA execution token
        dw     $E1EC                        ; $BCFC inline word
        dw     XT_DUP                       ; $BCFE execution token
        dw     XT_Bat                       ; $BD00 execution token
        dw     XT_LITbyte                   ; $BD02 execution token
        db     $09                          ; $BD04 inline byte
        dw     XT_gt                        ; $BD05 execution token
        dw     XT_0BRANCH                   ; $BD07 execution token
        dw     MAIN_PROGRESSION_TASK_BR1    ; $BD09 branch target
        dw     XT_LITbyte                   ; $BD0B execution token
        db     $09                          ; $BD0D inline byte
        dw     XT_OVER                      ; $BD0E execution token
        dw     XT_SBbang                    ; $BD10 execution token
MAIN_PROGRESSION_TASK_BR1:
        dw     XT_Bat                       ; $BD12 execution token
        dw     XT_zeroequal                 ; $BD14 execution token
        dw     XT_LIT                       ; $BD16 execution token
        dw     FREE_PLAY_FLAG_ADDR          ; $BD18 inline word
        dw     XT_Bat                       ; $BD1A execution token
        dw     XT_OR                        ; $BD1C execution token
        dw     XT_0BRANCH                   ; $BD1E execution token
        dw     MAIN_PROGRESSION_TASK_BR8    ; $BD20 branch target
MAIN_PROGRESSION_TASK_BR2:
        dw     XT_LIT                       ; $BD22 execution token
        dw     $C006                        ; $BD24 inline word
        dw     XT_at                        ; $BD26 execution token
        dw     XT_START_COUNTED_ACTION_LIST ; $BD28 execution token
MAIN_PROGRESSION_TASK_BR3:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $BD2A execution token
        dw     XT_LIT                       ; $BD2C execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD2E inline word
        dw     XT_Bat                       ; $BD30 execution token
        dw     $2329                        ; $BD32 execution token
        dw     XT_OR                        ; $BD34 execution token
        dw     XT_0BRANCH                   ; $BD36 execution token
        dw     MAIN_PROGRESSION_TASK_BR3    ; $BD38 branch target
        dw     XT_LIT                       ; $BD3A execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD3C inline word
        dw     XT_Bat                       ; $BD3E execution token
        dw     XT_NOT                       ; $BD40 execution token
        dw     XT_0BRANCH                   ; $BD42 execution token
        dw     MAIN_PROGRESSION_TASK_BR6    ; $BD44 branch target
        dw     XT_SOUND_SETUP_BOTH_CHANNELS ; $BD46 execution token
        dw     XT_LIT                       ; $BD48 execution token
        dw     $E1EF                        ; $BD4A inline word
        dw     XT_Bat                       ; $BD4C execution token
        dw     XT_LIT                       ; $BD4E execution token
        dw     $FD83                        ; $BD50 inline word
        dw     XT_SBbang                    ; $BD52 execution token
        dw     XT_LIT                       ; $BD54 execution token
        dw     $C008                        ; $BD56 inline word
        dw     XT_at                        ; $BD58 execution token
        dw     XT_START_COUNTED_ACTION_LIST ; $BD5A execution token
MAIN_PROGRESSION_TASK_BR4:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $BD5C execution token
        dw     XT_LIT                       ; $BD5E execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD60 inline word
        dw     XT_Bat                       ; $BD62 execution token
        dw     $2329                        ; $BD64 execution token
        dw     XT_OR                        ; $BD66 execution token
        dw     XT_0BRANCH                   ; $BD68 execution token
        dw     MAIN_PROGRESSION_TASK_BR4    ; $BD6A branch target
        dw     XT_LIT                       ; $BD6C execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD6E inline word
        dw     XT_Bat                       ; $BD70 execution token
        dw     XT_NOT                       ; $BD72 execution token
        dw     XT_0BRANCH                   ; $BD74 execution token
        dw     MAIN_PROGRESSION_TASK_BR6    ; $BD76 branch target
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $BD78 execution token
        dw     XT_LIT                       ; $BD7A execution token
        dw     $C00C                        ; $BD7C inline word
        dw     XT_at                        ; $BD7E execution token
        dw     XT_START_COUNTED_ACTION_LIST ; $BD80 execution token
MAIN_PROGRESSION_TASK_BR5:
        dw     XT_RESCHEDULE_CURRENT_OBJECT ; $BD82 execution token
        dw     XT_LIT                       ; $BD84 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD86 inline word
        dw     XT_Bat                       ; $BD88 execution token
        dw     $2329                        ; $BD8A execution token
        dw     XT_OR                        ; $BD8C execution token
        dw     XT_0BRANCH                   ; $BD8E execution token
        dw     MAIN_PROGRESSION_TASK_BR5    ; $BD90 branch target
MAIN_PROGRESSION_TASK_BR6:
        dw     XT_LIT                       ; $BD92 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BD94 inline word
        dw     XT_Bat                       ; $BD96 execution token
        dw     XT_0BRANCH                   ; $BD98 execution token
        dw     MAIN_PROGRESSION_TASK_BR7    ; $BD9A branch target
        dw     $36C8                        ; $BD9C execution token
        dw     XT_LIT                       ; $BD9E execution token
        dw     $F756                        ; $BDA0 inline word
        dw     XT_BONE                      ; $BDA2 execution token
        dw     XT_YIELD_ACTION_TASK         ; $BDA4 execution token
MAIN_PROGRESSION_TASK_BR7:
        dw     XT_LIT                       ; $BDA6 execution token
        dw     GAME_ACTIVE_FLAG_ADDR        ; $BDA8 inline word
        dw     XT_BZERO                     ; $BDAA execution token
        dw     XT_LIT                       ; $BDAC execution token
        dw     CREDIT_COUNT_ADDR            ; $BDAE inline word
        dw     XT_Bat                       ; $BDB0 execution token
        dw     XT_0BRANCH                   ; $BDB2 execution token
        dw     MAIN_PROGRESSION_TASK_BR2    ; $BDB4 branch target
MAIN_PROGRESSION_TASK_BR8:
        dw     XT_LIT                       ; $BDB6 execution token
        dw     $C00A                        ; $BDB8 inline word
        dw     XT_at                        ; $BDBA execution token
        dw     XT_START_COUNTED_ACTION_LIST ; $BDBC execution token
        dw     XT_YIELD_ACTION_TASK         ; $BDBE execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BDC0 execution token
        dw     XT_RETURN                    ; $BDC2 execution token
        db      $1E,$72,$61,$66,$21,$21,$21,$6D,$73,$70,$21,$21,$21,$6D,$61,$63 ; $BDC4
        db      $21,$21,$21,$73,$65,$66,$21,$21,$21,$64,$6E,$61,$21,$21,$21     ; $BDD4
TERSE_COLON_BDE3:
        rst     $08                             ; $BDE3 colon entry
        dw      XT_LITbyte              ; $BDE4 _LITbyte
        db      $21                  ; $BDE6 inline byte
        dw      XT_LIT                  ; $BDE7 _LIT
        dw      $E178                ; $BDE9 inline word
        dw      XT_LITbyte              ; $BDEB _LITbyte
        db      $1E                  ; $BDED inline byte
        dw      $21A2                ; $BDEE execution token $21A2
        dw      XT_LITbyte              ; $BDF0 _LITbyte
        db      $1E                  ; $BDF2 inline byte
        dw      XT_0                    ; $BDF3 _0
        dw      XT_DO                   ; $BDF5 _DO
        dw      XT_I                    ; $BDF7 _I
        dw      XT_LIT                  ; $BDF9 _LIT
        dw      $BDC4                ; $BDFB inline word
        dw      XT_plus                 ; $BDFD _plus
        dw      XT_1plus                ; $BDFF _1plus
        dw      XT_Bat                  ; $BE01 _Bat
        dw      XT_LIT                  ; $BE03 _LIT
        dw      $E178                ; $BE05 inline word
        dw      XT_I                    ; $BE07 _I
        dw      XT_plus                 ; $BE09 _plus
        dw      XT_SBbang               ; $BE0B _SBbang
        dw      XT_LOOP                 ; $BE0D _LOOP
        dw      XT_LIT                  ; $BE0F _LIT
        dw      $E150                ; $BE11 inline word
        dw      XT_2plus                ; $BE13 _2plus
        dw      XT_1                    ; $BE15 _1
        dw      XT_LITbyte              ; $BE17 _LITbyte
        db      $0A                  ; $BE19 inline byte
        dw      XT_DO                   ; $BE1A _DO
        dw      XT_I                    ; $BE1C _I
        dw      XT_LIT                  ; $BE1E _LIT
        dw      $03E8                ; $BE20 inline word
        dw      XT_star                 ; $BE22 _star
        dw      XT_OVER                 ; $BE24 _OVER
        dw      XT_bang                 ; $BE26 _bang
        dw      XT_LITbyte              ; $BE28 _LITbyte
        db      $04                  ; $BE2A inline byte
        dw      XT_plus                 ; $BE2B _plus
        dw      XT_LIT                  ; $BE2D _LIT
        dw      $FFFF                ; $BE2F inline word
        dw      XT_plusLOOP             ; $BE31 _plusLOOP
        dw      XT_RETURN               ; $BE33 _RETURN
UPDATE_RANDOM_SEED:
        pop hl                          ; $BE35
        ld a,r                          ; $BE36
        ld e,a                          ; $BE38
        and $cf                         ; $BE39
        add a,(hl)                      ; $BE3B
        ld (hl),a                       ; $BE3C
        ld a,e                          ; $BE3D
        and $f5                         ; $BE3E
        inc hl                          ; $BE40
        sub (hl)                        ; $BE41
        ld (hl),a                       ; $BE42
        jp (iy)                         ; $BE43
; TERSE native checksum: initialize 16-bit accumulator DE and BC count
; in alternate registers; sum bytes from HL until BC wraps to zero;
; push sum and return through TERSE NEXT. Read input port each iteration.
CHECKSUM_ADDRESS_SPACE:
        exx                             ; $BE45
        ld bc,$0000                     ; $BE46
        ld de,$0000                     ; $BE49
        ld hl,$0000                     ; $BE4C
ADDRESS_SUM_CHECKSUM_LOOP:
        in a,(PORT_INPUT_PRIMARY)       ; $BE4F
        ld a,e                          ; $BE51
        add a,(hl)                      ; $BE52
        ld e,a                          ; $BE53
        ld a,$00                        ; $BE54
        adc a,d                         ; $BE56
        ld d,a                          ; $BE57
        cpi                             ; $BE58
        jp pe,ADDRESS_SUM_CHECKSUM_LOOP                     ; $BE5A
        push de                         ; $BE5D
        exx                             ; $BE5E
        jp (iy)                         ; $BE5F
; TERSE native wrapper: CALL protected NVRAM bookkeeping reset at $0673
; and resume through JP (IY). Invoked by service application.
REINITIALIZE_BOOKKEEPING_STATE:
        call FIXED_RESET_BOOKKEEPING_CONTROL_BYTES; $BE61
        jp (iy)                         ; $BE64
MAIN_APPLICATION:
        rst     $08                             ; $BE66 colon entry
        dw      XT_LITbyte              ; $BE67 _LITbyte
        db      $2C                  ; $BE69 inline byte
        dw      XT_LITbyte              ; $BE6A _LITbyte
        db      $09                  ; $BE6C inline byte
        dw      XT_OUTP                 ; $BE6D _OUTP
        dw      XT_VALIDATE_BATTERY_RAM ; $BE6F VALIDATE_BATTERY_RAM
        dw      XT_LIT                  ; $BE71 _LIT
        dw      $E1FC                ; $BE73 inline word
        dw      XT_Bat                  ; $BE75 _Bat
        dw      XT_0BRANCH              ; $BE77 _0BRANCH
        dw      LBE85                ; $BE79 branch target
        dw      TERSE_COLON_BDE3     ; $BE7B TERSE_COLON_BDE3
        dw      REINITIALIZE_BOOKKEEPING_STATE          ; $BE7D REINITIALIZE_BOOKKEEPING_STATE
        dw      XT_LIT                  ; $BE7F _LIT
        dw      $E1FC                ; $BE81 inline word
        dw      XT_BZERO                ; $BE83 _BZERO
LBE85:
        dw      XT_LIT                  ; $BE85 _LIT
        dw      $E1FD                ; $BE87 inline word
        dw      XT_Bat                  ; $BE89 _Bat
        dw      XT_0gt                  ; $BE8B _0gt
        dw      XT_LIT                  ; $BE8D _LIT
        dw      CURRENT_PLAYER_INDEX_ADDR; $BE8F inline word
        dw      XT_Bat                  ; $BE91 _Bat
        dw      XT_0gt                  ; $BE93 _0gt
        dw      XT_AND                  ; $BE95 _AND
        dw      XT_0BRANCH              ; $BE97 _0BRANCH
        dw      LBEB3                ; $BE99 branch target
        dw      $34B1                ; $BE9B execution token $34B1
        dw      $34C3                ; $BE9D execution token $34C3
        dw      XT_LIT                  ; $BE9F _LIT
        dw      $FCB9                ; $BEA1 inline word
        dw      XT_DUP                  ; $BEA3 _DUP
        dw      $2290                ; $BEA5 execution token $2290
        dw      XT_LIT                  ; $BEA7 _LIT
        dw      $C01C                ; $BEA9 inline word
        dw      XT_at                   ; $BEAB _at
        dw      XT_EXECUTE              ; $BEAD _EXECUTE
        dw      XT_BRANCH               ; $BEAF _BRANCH
        dw      LBF20                ; $BEB1 branch target
LBEB3:
        dw      TERSE_COLON_B952     ; $BEB3 TERSE_COLON_B952
        dw      XT_LITbyte              ; $BEB5 _LITbyte
        db      $10                  ; $BEB7 inline byte
        dw      XT_INP                  ; $BEB8 _INP
        dw      XT_LIT                  ; $BEBA _LIT
        dw      $E1E6                ; $BEBC inline word
        dw      XT_SBbang               ; $BEBE _SBbang
        dw      XT_LIT                  ; $BEC0 _LIT
        dw      $E1FD                ; $BEC2 inline word
        dw      XT_Bat                  ; $BEC4 _Bat
        dw      XT_zeroequal            ; $BEC6 _zeroequal
        dw      XT_0BRANCH              ; $BEC8 _0BRANCH
        dw      LBEFC                ; $BECA branch target
        dw      CHECKSUM_ADDRESS_SPACE ; $BECC CHECKSUM_ADDRESS_SPACE
        dw      XT_0                    ; $BECE _0
        dw      XT_ARRAY                ; $BED0 _ARRAY
        dw      $FDAB                ; $BED2 inline word
        dw      XT_bang                 ; $BED4 _bang
        dw      $34C3                ; $BED6 execution token $34C3
        dw      CORRECT_FEEDBACK_TASK     ; $BED8 CORRECT_FEEDBACK_TASK
        dw      XT_LIT                  ; $BEDA _LIT
        dw      $F758                ; $BEDC inline word
        dw      XT_DUP                  ; $BEDE _DUP
        dw      $2290                ; $BEE0 execution token $2290
        dw      $BBE8                ; $BEE2 execution token $BBE8
        dw      $2784                ; $BEE4 execution token $2784
        dw      XT_LIT                  ; $BEE6 _LIT
        dw      $FE7C                ; $BEE8 inline word
        dw      XT_at                   ; $BEEA _at
        dw      XT_1                    ; $BEEC _1
        dw      XT_ARRAY                ; $BEEE _ARRAY
        dw      $FDAB                ; $BEF0 inline word
        dw      XT_plusbang             ; $BEF2 _plusbang
        dw      XT_0                    ; $BEF4 _0
        dw      XT_ARRAY                ; $BEF6 _ARRAY
        dw      $FDAB                ; $BEF8 inline word
        dw      UPDATE_RANDOM_SEED   ; $BEFA UPDATE_RANDOM_SEED
LBEFC:
        dw      XT_LIT                  ; $BEFC _LIT
        dw      $E1FF                ; $BEFE inline word
        dw      XT_BONE                 ; $BF00 _BONE
        dw      XT_LIT                  ; $BF02 _LIT
        dw      $E1EF                ; $BF04 inline word
        dw      XT_Bat                  ; $BF06 _Bat
        dw      XT_LIT                  ; $BF08 _LIT
        dw      $FD83                ; $BF0A inline word
        dw      XT_SBbang               ; $BF0C _SBbang
        dw      XT_0                    ; $BF0E _0
        dw      XT_LIT                  ; $BF10 _LIT
        dw      $00BF                ; $BF12 inline word
        dw      XT_OUTP                 ; $BF14 _OUTP
        dw      $34B1                ; $BF16 execution token $34B1
        dw      $34C3                ; $BF18 execution token $34C3
        dw      XT_LIT                  ; $BF1A _LIT
        dw      $FCB9                ; $BF1C inline word
        dw      CFG1_XT_MAIN_PROGRESSION_TASK; $BF1E execution token
LBF20:
        dw      $2784                ; $BF20 execution token $2784
        dw      XT_RETURN               ; $BF22 _RETURN
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF24
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF34
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF44
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF54
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF64
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF74
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF84
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BF94
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BFA4
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BFB4
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BFC4
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BFD4
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $BFE4
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF                 ; $BFF4
