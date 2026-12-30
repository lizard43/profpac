; Professor Pac-Man program ROM PPS4
; Bank configuration 0, CPU address $A000-$BFFF
; Configuration-0 graphics, presentation threads and common object data.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $A000

; Direct 2-bpp object image; four-byte geometry, 2 source bytes per row, 8 rows; descriptor operand pps9:$C136; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A000:
        db      $08,$0D,$02,$08,$1D,$20,$30,$55,$54,$00,$00,$05,$40,$05,$40,$05      ; $A000
        db      $40,$05,$40,$05                                                      ; $A010
PROGRAM_IMAGE_A000_END:
        db      $40,$05,$40                                                          ; $A014
; Direct 2-bpp object image; four-byte geometry, 10 source bytes per row, 39 rows; descriptor operand $BF6C.
PROGRAM_IMAGE_A017:
        db      $14,$13,$0A,$27,$16,$20,$30,$00,$00                                  ; $A017
        db      $00,$01,$55,$55,$00,$00,$00,$00,$00,$00,$00,$55,$55,$55,$54,$00      ; $A020
        db      $00,$00,$00,$00,$05,$55,$55,$55,$55,$40,$00,$00,$00,$00,$15,$55      ; $A030
        db      $55,$55,$55,$50,$00,$00,$00,$01,$55,$55,$55,$55,$55,$55,$00,$00      ; $A040
        db      $00,$05,$55,$55,$55,$55,$55,$55,$40,$00,$00,$15,$55,$55,$55,$55      ; $A050
        db      $55,$55,$50,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$55      ; $A060
        db      $55,$55,$55,$55,$55,$55,$54,$00,$01,$55,$55,$55,$55,$55,$55,$55      ; $A070
        db      $55,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$05,$55,$55,$55      ; $A080
        db      $55,$55,$55,$55,$55,$40,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50      ; $A090
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$15,$55,$55,$55,$55,$55      ; $A0A0
        db      $55,$55,$55,$50,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$55,$55      ; $A0B0
        db      $55,$55,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55,$55,$55,$55      ; $A0C0
        db      $55,$54,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55      ; $A0D0
        db      $55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54      ; $A0E0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$55,$55,$55,$55,$55,$55      ; $A0F0
        db      $55,$55,$55,$54,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$15,$55      ; $A100
        db      $55,$55,$55,$55,$55,$55,$55,$50,$15,$55,$55,$55,$55,$55,$55,$55      ; $A110
        db      $55,$50,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$05,$55,$55,$55      ; $A120
        db      $55,$55,$55,$55,$55,$40,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40      ; $A130
        db      $01,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$55,$55,$55,$55,$55      ; $A140
        db      $55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$15      ; $A150
        db      $55,$55,$55,$55,$55,$55,$50,$00,$00,$05,$55,$55,$55,$55,$55,$55      ; $A160
        db      $40,$00,$00,$01,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$15,$55      ; $A170
        db      $55,$55,$55,$50,$00,$00,$00,$00,$05,$55,$55,$55,$55,$40,$00,$00      ; $A180
        db      $00,$00,$00,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$01,$55,$55      ; $A190
        db      $00                                                                  ; $A1A0
PROGRAM_IMAGE_A017_END:
        db      $00,$00,$00                                                          ; $A1A1
; Direct 2-bpp object image; four-byte geometry, 4 source bytes per row, 15 rows; descriptor operand pps9:$C115/$C16E; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A1A4:
        db      $04,$02,$04,$0F,$12,$20,$32,$AA,$5A,$AA,$AA,$AA                      ; $A1A4
        db      $55,$AA,$AA,$AA,$A5,$5A,$AA,$AA,$AA,$55,$AA,$AA,$AA,$A5,$6A,$AA      ; $A1B0
        db      $AA,$96,$AA,$AA,$AA,$5A,$AA,$AA,$A9,$6A,$AA,$A5,$55,$AA,$AA,$95      ; $A1C0
        db      $56,$AA,$AA,$55,$5A,$AA,$AA,$55,$5A,$AA,$AA,$55,$6A,$AA,$AA,$95      ; $A1D0
        db      $55,$AA,$AA,$A9                                                      ; $A1E0
PROGRAM_IMAGE_A1A4_END:
        db      $56,$AA,$AA,$00,$02,$03,$0F,$12,$20,$32,$5A,$AA                      ; $A1E4
        db      $AA,$56,$AA,$AA,$A5,$AA,$AA,$A9,$6A,$AA,$AA,$5A,$AA,$AA,$96,$AA ; $A1F0
        db      $AA,$A5,$AA,$AA,$95,$6A,$AA,$55,$5A,$A9,$55,$5A,$A5,$A5,$5A,$AA ; $A200
        db      $95,$5A,$A5,$55,$5A,$A5,$55,$6A,$AA,$96,$AA,$00,$08,$07,$0A,$12 ; $A210
        db      $20,$32,$AA,$AA,$AA,$AA,$6A,$A9,$6A,$AA,$AA,$AA,$AA,$6A,$95,$AA ; $A220
        db      $AA,$AA,$AA,$A9,$6A,$56,$AA,$AA,$AA,$AA,$A5,$55,$6A,$96,$AA,$AA ; $A230
        db      $AA,$A5,$55,$69,$5A,$AA,$AA,$AA,$A5,$55,$55,$AA,$AA,$AA,$AA,$A5 ; $A240
        db      $55,$5A,$AA,$55,$55,$55,$55,$55,$69,$5A,$55,$55,$55,$55,$55,$55 ; $A250
        db      $AA,$AA,$AA,$AA,$AA,$55,$5A,$AA                                      ; $A260
; Animation frame with four-byte geometry, 5 source bytes per row, 16 rows; frame-list descriptor pps4:$BF3E.
PROGRAM_IMAGE_A268:
        db      $00,$10,$05,$10,$12,$20,$32,$AA                                      ; $A268
        db      $AA,$AA,$A9,$AA,$AA,$AA,$AA,$A6,$A6,$AA,$AA,$5A,$9A,$9A,$AA,$AA      ; $A270
        db      $9A,$5A,$6A,$AA,$AA,$59,$55,$A9,$AA,$AA,$55,$55,$A6,$AA,$AA,$55      ; $A280
        db      $55,$5A,$AA,$AA,$95,$55,$6A,$AA,$AA,$95,$55,$AA,$AA,$AA,$A5,$56      ; $A290
        db      $AA,$AA,$AA,$96,$AA,$AA,$AA,$AA,$5A,$AA,$AA,$AA,$A9,$6A,$AA,$AA      ; $A2A0
        db      $AA,$A5,$AA,$AA,$AA,$55,$56,$AA,$AA,$AA,$55,$5A                      ; $A2B0
PROGRAM_IMAGE_A268_END:
        db      $AA,$AA,$AA                                                          ; $A2BC
; Animation frame with four-byte geometry, 4 source bytes per row, 17 rows; frame-list descriptor pps4:$BF3E.
PROGRAM_IMAGE_A2BF:
        db      $00                                                                  ; $A2BF
        db      $11,$04,$11,$12,$20,$32,$AA,$AA,$A9,$AA,$AA,$AA,$69,$A6,$AA,$AA      ; $A2C0
        db      $69,$A6,$AA,$AA,$69,$A6,$AA,$AA,$69,$A6,$AA,$9A,$55,$66,$AA,$95      ; $A2D0
        db      $55,$56,$AA,$A5,$55,$56,$AA,$A9,$55,$5A,$AA,$A9,$55,$5A,$AA,$AA      ; $A2E0
        db      $55,$6A,$AA,$AA,$96,$AA,$AA,$AA,$5A,$AA,$AA,$A9,$6A,$AA,$AA,$A5      ; $A2F0
        db      $AA,$AA,$55,$56,$AA,$AA,$55                                          ; $A300
PROGRAM_IMAGE_A2BF_END:
        db      $5A,$AA,$AA                                                          ; $A307
; Direct 2-bpp object image; four-byte geometry, 11 source bytes per row, 43 rows; descriptor operand pps9:$C0F6; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A30A:
        db      $2B,$2A,$0B,$2B,$11,$22                                              ; $A30A
        db      $32,$AA,$AA,$AA,$AA,$AA,$A6,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A310
        db      $AA,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$55,$56,$AA,$AA      ; $A320
        db      $AA,$AA,$AA,$AA,$AA,$AA,$55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA      ; $A330
        db      $A5,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55      ; $A340
        db      $6A,$AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$AA      ; $A350
        db      $55,$55,$55,$55,$55,$55,$55,$6A,$AA,$AA,$A5,$55,$55,$55,$55,$55      ; $A360
        db      $55,$55,$56,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$6A,$A5      ; $A370
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$56,$A5,$55,$55,$55,$55,$55      ; $A380
        db      $55,$55,$55,$55,$56,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$6A      ; $A390
        db      $AA,$A5,$55,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$55,$55,$55      ; $A3A0
        db      $55,$55,$55,$55,$6A,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$56,$AA      ; $A3B0
        db      $AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$95,$55      ; $A3C0
        db      $55,$55,$55,$55,$55,$AA,$AA,$AA,$A9,$55,$55,$55,$55,$55,$55,$55      ; $A3D0
        db      $AA,$AA,$AA,$95,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$A9,$55,$95      ; $A3E0
        db      $55,$55,$55,$55,$55,$55,$AA,$AA,$95,$5A,$95,$55,$55,$55,$55,$55      ; $A3F0
        db      $55,$AA,$AA,$55,$AA,$A5,$55,$55,$55,$55,$55,$56,$AA,$AA,$95,$6A      ; $A400
        db      $A5,$55,$55,$55,$55,$55,$56,$AA,$AA,$A9,$5A,$A5,$55,$55,$55,$55      ; $A410
        db      $55,$56,$AA,$AA,$AA,$55,$A9,$55,$55,$55,$55,$55,$5A,$AA,$AA,$AA      ; $A420
        db      $A5,$55,$55,$55,$55,$55,$55,$5A,$AA,$AA,$AA,$A9,$55,$55,$55,$55      ; $A430
        db      $55,$55,$6A,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA      ; $A440
        db      $AA,$A9,$55,$65,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$A9,$55,$69,$55      ; $A450
        db      $55,$55,$5A,$AA,$AA,$AA,$AA,$AA,$55,$69,$55,$55,$55,$6A,$AA,$AA      ; $A460
        db      $AA,$AA,$A5,$55,$A9,$6A,$55,$69,$6A,$AA,$AA,$AA,$AA,$A9,$56,$A9      ; $A470
        db      $6A,$AA,$A9,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$6A,$AA,$A9,$5A,$AA      ; $A480
        db      $AA,$AA,$AA,$AA,$AA,$A9,$6A,$AA,$A9,$6A,$AA,$AA,$AA,$AA,$AA,$AA      ; $A490
        db      $A9,$6A,$AA,$A9,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$95,$56,$AA,$95,$56      ; $A4A0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$A5,$5A,$AA,$A5,$5A,$AA,$AA,$AA,$AA,$AA      ; $A4B0
        db      $AA,$A5,$5A,$AA,$A5,$55,$5A,$AA,$AA,$AA,$AA,$AA,$95,$56,$AA,$95      ; $A4C0
        db      $55,$56,$AA,$AA,$AA,$AA,$AA,$55,$55,$AA,$95,$55,$56,$AA,$AA,$AA      ; $A4D0
        db      $AA,$AA,$55,$55,$AA,$95,$55                                          ; $A4E0
PROGRAM_IMAGE_A30A_END:
        db      $56,$AA,$AA                                                          ; $A4E7
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 36 rows; descriptor operand pps9:$C0C3; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A4EA:
        db      $2F,$00,$0C,$24,$12,$21                                              ; $A4EA
        db      $31,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A4F0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A500
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A510
        db      $55,$95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$96,$55,$55      ; $A520
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$95,$55,$55,$55,$55,$55,$55      ; $A530
        db      $55,$55,$55,$55,$55,$A6,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A540
        db      $55,$AA,$96,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$A5,$56      ; $A550
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$99,$55,$55,$55,$55      ; $A560
        db      $55,$55,$55,$55,$55,$AA,$AA,$AA,$95,$95,$55,$55,$55,$55,$55,$55      ; $A570
        db      $55,$AA,$AA,$AA,$55,$95,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA      ; $A580
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$55,$55,$55      ; $A590
        db      $55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$A9,$55,$55,$55,$55,$55,$55      ; $A5A0
        db      $55,$AA,$AA,$AA,$AA,$AA,$99,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA      ; $A5B0
        db      $AA,$AA,$99,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$AA,$A6,$55      ; $A5C0
        db      $55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$AA,$AA,$55,$95,$55,$55,$55      ; $A5D0
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$A6,$55,$55,$55,$55,$55,$AA,$AA,$AA      ; $A5E0
        db      $AA,$AA,$AA,$A6,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A5F0
        db      $A5,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$9A,$56,$55,$55      ; $A600
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9,$55,$55,$55,$AA,$AA,$AA      ; $A610
        db      $AA,$AA,$AA,$AA,$AA,$A9,$55,$55,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A620
        db      $AA,$AA,$59,$55,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$65      ; $A630
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$65,$55,$AA,$AA,$AA      ; $A640
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$95,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A650
        db      $AA,$AA,$AA,$A6,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9      ; $A660
        db      $55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$95,$AA,$AA,$AA      ; $A670
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A680
        db      $AA,$AA,$AA,$AA,$A6,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA              ; $A690
PROGRAM_IMAGE_A4EA_END:
        db      $AA,$AA                                                              ; $A69E
        db      $A9                                                                  ; $A6A0
; Direct 2-bpp object image; four-byte geometry, 8 source bytes per row, 7 rows; descriptor operand pps9:$C0B7; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A6A1:
        db      $1B,$00,$08,$07,$12,$21,$31,$56,$99,$65,$95,$55,$55,$55,$55          ; $A6A1
        db      $AA,$A9,$9A,$55,$59,$99,$55,$55,$AA,$AA,$AA,$55,$5A,$59,$55,$55      ; $A6B0
        db      $AA,$AA,$AA,$AA,$5A,$69,$59,$55,$AA,$AA,$AA,$AA,$A9,$95,$A5,$55      ; $A6C0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$5A,$55,$AA,$AA,$AA,$AA,$AA                  ; $A6D0
PROGRAM_IMAGE_A6A1_END:
        db      $AA,$A9,$95                                                          ; $A6DD
; Direct 2-bpp object image; four-byte geometry, 8 source bytes per row, 5 rows; descriptor operand pps9:$C0AC; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A6E0:
        db      $2F,$00,$08,$05,$12,$21,$31,$55,$55,$55,$55,$55,$55,$56,$6A,$55      ; $A6E0
        db      $55,$55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$56,$66,$AA,$AA,$99      ; $A6F0
        db      $55,$55,$55,$9A,$AA,$AA,$AA,$AA,$A6,$66,$66,$AA                      ; $A700
PROGRAM_IMAGE_A6E0_END:
        db      $AA,$AA,$AA                                                          ; $A70C
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 17 rows; descriptor operand pps9:$C0A0; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A70F:
        db      $2F                                                                  ; $A70F
        db      $00,$0C,$11,$12,$21,$31,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A710
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A720
        db      $55,$55,$55,$55,$55,$55,$55,$55,$95,$55,$55,$55,$55,$55,$55,$55      ; $A730
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$59,$55,$55      ; $A740
        db      $95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$99,$A6,$55,$55      ; $A750
        db      $55,$55,$55,$55,$56,$59,$59,$9A,$AA,$AA,$55,$55,$55,$55,$56,$55      ; $A760
        db      $55,$A9,$96,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$6A,$AA,$AA      ; $A770
        db      $AA,$AA,$55,$55,$65,$55,$56,$56,$66,$6A,$AA,$AA,$AA,$AA,$55,$66      ; $A780
        db      $65,$56,$56,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$55,$56,$65,$55,$AA,$AA      ; $A790
        db      $AA,$AA,$AA,$AA,$AA,$AA,$55,$56,$A6,$6A,$AA,$AA,$AA,$AA,$AA,$AA      ; $A7A0
        db      $AA,$AA,$A6,$96,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A7B0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $A7C0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA          ; $A7D0
PROGRAM_IMAGE_A70F_END:
        db      $AA                                                                  ; $A7DF
        db      $AA,$AA                                                              ; $A7E0
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 48 rows; descriptor operand pps9:$C0D2; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_A7E2:
        db      $FF,$00,$0C,$30,$11,$22,$32,$55,$55,$55,$55,$55,$55,$5A              ; $A7E2
        db      $AA,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$AA      ; $A7F0
        db      $AA,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$AA,$55,$55,$55      ; $A800
        db      $55,$55,$55,$56,$AA,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$56      ; $A810
        db      $AA,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$A5      ; $A820
        db      $5A,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$55,$5A,$55,$55,$55      ; $A830
        db      $55,$55,$55,$55,$AA,$AA,$A5,$55,$5A,$55,$55,$55,$55,$55,$55,$55      ; $A840
        db      $6A,$AA,$55,$55,$5A,$55,$55,$55,$55,$55,$55,$55,$6A,$A5,$55,$55      ; $A850
        db      $5A,$55,$55,$55,$55,$55,$55,$55,$6A,$55,$55,$55,$AA,$55,$55,$55      ; $A860
        db      $55,$55,$55,$55,$55,$55,$55,$56,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A870
        db      $55,$55,$55,$A6,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$56,$A6      ; $A880
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$56,$5A,$A6,$AA,$55,$55,$55      ; $A890
        db      $55,$55,$55,$55,$55,$69,$69,$55,$6A,$55,$55,$55,$55,$55,$55,$55      ; $A8A0
        db      $55,$A5,$A5,$55,$5A,$55,$55,$55,$55,$55,$55,$55,$55,$96,$A5,$55      ; $A8B0
        db      $5A,$55,$55,$55,$55,$55,$55,$55,$55,$5A,$95,$55,$56,$55,$55,$55      ; $A8C0
        db      $55,$55,$55,$55,$55,$6A,$95,$55,$56,$55,$55,$55,$55,$55,$55,$55      ; $A8D0
        db      $55,$6A,$95,$55,$56,$55,$55,$55,$55,$55,$55,$55,$55,$5A,$95,$55      ; $A8E0
        db      $56,$55,$55,$55,$55,$55,$55,$55,$55,$5A,$95,$55,$56,$55,$55,$55      ; $A8F0
        db      $55,$55,$55,$55,$55,$56,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $A900
        db      $55,$56,$AA,$96,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA      ; $A910
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$6A,$9A,$AA,$55,$55,$55      ; $A920
        db      $55,$55,$55,$55,$55,$55,$6A,$A6,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A930
        db      $55,$AA,$AA,$9A,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$A6      ; $A940
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$9A,$AA,$55,$55,$55      ; $A950
        db      $55,$55,$55,$55,$55,$AA,$AA,$A6,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A960
        db      $55,$AA,$AA,$9A,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA      ; $A970
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$55,$55,$55      ; $A980
        db      $55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A990
        db      $56,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA      ; $A9A0
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$55,$55,$55      ; $A9B0
        db      $55,$55,$55,$55,$56,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A9C0
        db      $56,$AA,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$AA      ; $A9D0
        db      $6A,$55,$55,$55,$55,$55,$55,$55,$56,$AA,$AA,$99,$AA,$55,$55,$55      ; $A9E0
        db      $55,$55,$55,$55,$5A,$AA,$AA,$99,$AA,$55,$55,$55,$55,$55,$55,$55      ; $A9F0
        db      $55,$55,$55,$55,$95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AA00
        db      $5A,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$6A,$55,$55,$55      ; $AA10
        db      $55,$55,$55,$55,$55,$55                                              ; $AA20
PROGRAM_IMAGE_A7E2_END:
        db      $55,$55,$6A                                                          ; $AA26
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 48 rows; descriptor operand pps9:$C0D8; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_AA29:
        db      $2D,$00,$0C,$30,$11,$22,$32                                          ; $AA29
        db      $AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA      ; $AA30
        db      $A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$A5,$55,$55,$55      ; $AA40
        db      $55,$55,$55,$55,$AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55      ; $AA50
        db      $AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA      ; $AA60
        db      $A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$A5,$55,$55,$55      ; $AA70
        db      $55,$55,$55,$55,$AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55      ; $AA80
        db      $AA,$AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA      ; $AA90
        db      $95,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$AA,$55,$55,$55,$55      ; $AAA0
        db      $55,$55,$55,$55,$AA,$AA,$AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55      ; $AAB0
        db      $AA,$AA,$AA,$A5,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$95      ; $AAC0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$AA,$95,$55,$55,$55,$55      ; $AAD0
        db      $55,$55,$55,$55,$AA,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AAE0
        db      $AA,$AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$A5,$55      ; $AAF0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$95,$55,$55,$55,$55,$55      ; $AB00
        db      $55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AB10
        db      $AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$A9,$55,$55      ; $AB20
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$A5,$55,$55,$55,$55,$55,$55      ; $AB30
        db      $55,$55,$55,$55,$AA,$95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AB40
        db      $AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$A9,$55,$55,$55      ; $AB50
        db      $55,$55,$55,$55,$55,$55,$55,$55,$A9,$55,$55,$55,$55,$55,$55,$55      ; $AB60
        db      $55,$55,$55,$55,$A5,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AB70
        db      $95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AB80
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$A9,$55,$55,$55,$55,$55,$55      ; $AB90
        db      $55,$55,$55,$55,$AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $ABA0
        db      $AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$A9,$55,$55      ; $ABB0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$A9,$55,$55,$55,$55,$55,$55      ; $ABC0
        db      $55,$55,$55,$55,$AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $ABD0
        db      $AA,$A9,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$55,$55      ; $ABE0
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$55,$55      ; $ABF0
        db      $55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AC00
        db      $AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$55,$55      ; $AC10
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$55,$55      ; $AC20
        db      $55,$55,$55,$55,$AA,$AA,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55      ; $AC30
        db      $AA,$AA,$95,$55,$55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$95,$55      ; $AC40
        db      $55,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$95,$55,$55,$55,$55,$55      ; $AC50
        db      $55,$55,$55,$55,$AA,$AA,$95,$55,$55,$55,$55,$55,$55                  ; $AC60
PROGRAM_IMAGE_AA29_END:
        db      $55,$55,$55                                                          ; $AC6D
; Direct 2-bpp object image; four-byte geometry, 8 source bytes per row, 11 rows; descriptor operand pps9:$C0DE; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_AC70:
        db      $1C,$0B,$08,$0B,$11,$22,$32,$55,$55,$55,$55,$5A,$AA,$AA,$AA,$55      ; $AC70
        db      $55,$55,$55,$5A,$AA,$AA,$AA,$55,$55,$55,$55,$5A,$AA,$AA,$AA,$55      ; $AC80
        db      $55,$55,$55,$5A,$AA,$AA,$AA,$95,$55,$55,$55,$6A,$AA,$AA,$AA,$95      ; $AC90
        db      $55,$55,$55,$6A,$AA,$AA,$AA,$95,$55,$55,$55,$6A,$AA,$AA,$AA,$95      ; $ACA0
        db      $55,$55,$55,$6A,$AA,$AA,$6A,$95,$55,$55,$55,$6A,$A9,$55,$6A,$95      ; $ACB0
        db      $55,$55,$55,$65,$55,$55,$6A,$95,$55,$55,$55,$55                      ; $ACC0
PROGRAM_IMAGE_AC70_END:
        db      $55,$55,$6A                                                          ; $ACCC
; Direct 2-bpp object image; four-byte geometry, 7 source bytes per row, 8 rows; descriptor operand pps9:$C0E4; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_ACCF:
        db      $FF                                                                  ; $ACCF
        db      $08,$07,$08,$11,$22,$32,$AA,$AA,$AA,$AA,$AA,$95,$6A,$AA,$AA,$AA      ; $ACD0
        db      $A9,$55,$55,$6A,$AA,$AA,$A5,$55,$55,$55,$6A,$AA,$95,$55,$55,$55      ; $ACE0
        db      $55,$6A,$55,$55,$55,$55,$55,$55,$6A,$55,$55,$55,$55,$55,$55,$5A      ; $ACF0
        db      $55,$55,$55,$55,$55,$55,$5A,$55,$55,$55,$55                          ; $AD00
PROGRAM_IMAGE_ACCF_END:
        db      $55,$55,$5A                                                          ; $AD0B
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 22 rows; descriptor operand pps9:$C03F; status object helper $C032.
PROGRAM_IMAGE_AD0E:
        db      $2F,$00                                                              ; $AD0E
        db      $0C,$16,$1C,$2D,$3A,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00      ; $AD10
        db      $00,$00,$05,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$54,$2A      ; $AD20
        db      $AA,$00,$00,$00,$01,$08,$30,$00,$00,$01,$42,$AA,$AA,$A0,$00,$00      ; $AD30
        db      $01,$2A,$3C,$00,$00,$05,$2A,$AA,$AA,$AA,$00,$00,$05,$2A,$3C,$00      ; $AD40
        db      $00,$04,$AA,$AA,$AA,$AA,$80,$00,$04,$AA,$8F,$00,$00,$12,$AA,$AA      ; $AD50
        db      $AA,$AA,$A0,$00,$14,$AA,$8F,$00,$00,$12,$AA,$AA,$AA,$AA,$A0,$00      ; $AD60
        db      $12,$AA,$A3,$C0,$00,$4A,$AA,$AA,$AA,$AA,$A0,$00,$52,$AA,$A3,$C0      ; $AD70
        db      $00,$4A,$AA,$A0,$00,$00,$03,$00,$4A,$AA,$A8,$F0,$00,$4A,$AA,$A2      ; $AD80
        db      $AA,$AA,$A3,$01,$4A,$AA,$A8,$F0,$00,$4A,$AA,$A2,$AA,$AA,$A3,$01      ; $AD90
        db      $2A,$A0,$AA,$3C,$00,$0A,$AA,$A2,$A8,$00,$23,$05,$2A,$80,$2A,$3C      ; $ADA0
        db      $00,$0A,$AA,$AA,$AA,$AA,$23,$04,$AA,$A0,$AA,$8F,$00,$02,$AA,$AA      ; $ADB0
        db      $AA,$A8,$A3,$14,$AA,$AA,$A2,$8F,$00,$02,$AA,$AA,$AA,$A2,$8F,$12      ; $ADC0
        db      $AA,$AA,$A8,$A3,$C0,$00,$AA,$AA,$AA,$8A,$3C,$52,$AA,$AA,$A8,$A3      ; $ADD0
        db      $C0,$00,$2A,$AA,$A8,$28,$F0,$4A,$AA,$AA,$AA,$28,$F0,$00,$0A,$AA      ; $ADE0
        db      $AA,$83,$C1,$4A,$AA,$AA,$00,$28,$F0,$00,$00,$AA,$A8,$3F,$00,$2A      ; $ADF0
        db      $AA,$AA,$AA,$AA,$3C,$00,$0F,$00,$03,$F0,$00,$00,$00,$00,$00,$00      ; $AE00
        db      $0C,$00,$00,$FF,$FF,$00,$00,$0F,$FF,$FF                              ; $AE10
PROGRAM_IMAGE_AD0E_END:
        db      $FF,$FF,$FF                                                          ; $AE1A
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 22 rows; descriptor operand pps9:$C045; status object helper $C032.
PROGRAM_IMAGE_AE1D:
        db      $FF,$00,$0C                                                          ; $AE1D
        db      $16,$1C,$2D,$3A,$40,$00,$00,$00,$00,$00,$55,$55,$55,$55,$00,$00      ; $AE20
        db      $48,$30,$00,$00,$12,$00,$40,$00,$00,$00,$00,$00,$4A,$3C,$00,$00      ; $AE30
        db      $4A,$0C,$4A,$AA,$AA,$AA,$A0,$00,$4A,$8F,$00,$01,$2A,$3C,$4A,$AA      ; $AE40
        db      $AA,$AA,$A3,$C0,$4A,$A3,$C0,$04,$AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0      ; $AE50
        db      $4A,$A8,$F0,$12,$AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0,$4A,$AA,$3C,$4A      ; $AE60
        db      $AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0,$4A,$AA,$8F,$2A,$AA,$3C,$4A,$AA      ; $AE70
        db      $00,$00,$03,$C0,$4A,$AA,$A3,$AA,$AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0      ; $AE80
        db      $4A,$AA,$AA,$AA,$AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0,$4A,$AA,$AA,$AA      ; $AE90
        db      $AA,$3C,$4A,$AA,$AA,$AA,$A3,$C0,$4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA      ; $AEA0
        db      $AA,$AA,$A3,$C0,$4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA,$AA,$AA,$A3,$C0      ; $AEB0
        db      $4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA,$00,$00,$03,$C0,$4A,$AA,$AA,$AA      ; $AEC0
        db      $A2,$3C,$4A,$AA,$AA,$AA,$A3,$C0,$4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA      ; $AED0
        db      $AA,$AA,$A3,$C0,$4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA,$AA,$AA,$A3,$C0      ; $AEE0
        db      $4A,$AA,$AA,$AA,$A2,$3C,$4A,$AA,$AA,$AA,$23,$C0,$0A,$AA,$AA,$80      ; $AEF0
        db      $02,$3C,$0A,$AA,$80,$00,$23,$C0,$0A,$AA,$AA,$AA,$AA,$3C,$0A,$AA      ; $AF00
        db      $AA,$AA,$A3,$C0,$00,$00,$00,$00,$00,$3C,$00,$00,$00,$00,$03,$C0      ; $AF10
        db      $00,$FF,$FF,$FF,$FF,$FC,$00,$FF,$FF                                  ; $AF20
PROGRAM_IMAGE_AE1D_END:
        db      $FF,$FF,$C0                                                          ; $AF29
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 23 rows; descriptor operand pps9:$C050; status object helper $C032.
PROGRAM_IMAGE_AF2C:
        db      $2F,$00,$0C,$17                                                      ; $AF2C
        db      $1C,$2D,$3A,$00,$00,$15,$55,$00,$05,$55,$55,$55,$55,$50,$00,$00      ; $AF30
        db      $01,$40,$00,$50,$04,$00,$00,$00,$00,$00,$00,$00,$14,$2A,$AA,$00      ; $AF40
        db      $05,$2A,$AA,$AA,$AA,$AA,$00,$01,$42,$AA,$AA,$A0,$01,$2A,$AA,$AA      ; $AF50
        db      $AA,$AA,$00,$05,$2A,$AA,$AA,$AA,$01,$4A,$AA,$AA,$AA,$A8,$3C,$04      ; $AF60
        db      $AA,$AA,$AA,$AA,$80,$4A,$AA,$AA,$AA,$A8,$F0,$12,$AA,$AA,$AA,$AA      ; $AF70
        db      $80,$52,$AA,$AA,$AA,$A0,$F0,$12,$AA,$AA,$AA,$AA,$A0,$12,$AA,$AA      ; $AF80
        db      $AA,$A3,$C0,$4A,$AA,$AA,$AA,$AA,$A0,$14,$AA,$AA,$AA,$83,$C0,$4A      ; $AF90
        db      $AA,$AA,$AA,$AA,$A8,$04,$AA,$AA,$AA,$8F,$00,$4A,$AA,$A8,$2A,$AA      ; $AFA0
        db      $A8,$C5,$2A,$AA,$AA,$0F,$00,$4A,$AA,$A0,$0A,$AA,$A8,$C1,$2A,$AA      ; $AFB0
        db      $2A,$3C,$00,$4A,$AA,$A8,$2A,$AA,$A8,$C1,$4A,$AA,$28,$3C,$00,$4A      ; $AFC0
        db      $AA,$AA,$AA,$AA,$28,$C0,$4A,$A8,$A8,$F0,$00,$4A,$AA,$AA,$AA,$AA      ; $AFD0
        db      $28,$C0,$52,$A8,$A0,$F0,$00,$02,$AA,$AA,$AA,$A8,$A3,$C0,$12,$A2      ; $AFE0
        db      $A3,$C0,$00,$02,$AA,$AA,$AA,$A2,$A3,$C0,$14,$A2,$83,$C0,$00,$00      ; $AFF0
        db      $AA,$AA,$AA,$8A,$8F,$00,$04,$AA,$8F,$00,$00,$00,$2A,$AA,$A8,$2A      ; $B000
        db      $3C,$00,$05,$2A,$0F,$00,$00,$00,$02,$AA,$AA,$A0,$F0,$00,$01,$2A      ; $B010
        db      $3C,$00,$00,$00,$00,$2A,$AA,$0F,$C0,$00,$00,$08,$3C,$00,$00,$00      ; $B020
        db      $0F,$00,$00,$FC,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$FF,$FF,$00      ; $B030
        db      $00,$00,$00,$00                                                      ; $B040
PROGRAM_IMAGE_AF2C_END:
        db      $F0,$00,$00                                                          ; $B044
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 22 rows; descriptor operand pps9:$C056; status object helper $C032.
PROGRAM_IMAGE_B047:
        db      $00,$00,$0C,$16,$1C,$2D,$3A,$55,$55                                  ; $B047
        db      $55,$55,$00,$05,$55,$55,$55,$00,$00,$00,$40,$00,$00,$00,$00,$04      ; $B050
        db      $00,$00,$00,$00,$00,$00,$4A,$AA,$AA,$AA,$A0,$04,$AA,$AA,$AA,$A0      ; $B060
        db      $30,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$AA,$AA,$AA,$0C,$00,$4A,$AA      ; $B070
        db      $AA,$AA,$A3,$C4,$AA,$AA,$AA,$AA,$8F,$00,$4A,$AA,$AA,$AA,$A3,$C4      ; $B080
        db      $AA,$AA,$AA,$AA,$8F,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$A8,$AA,$AA      ; $B090
        db      $8F,$00,$4A,$AA,$00,$00,$03,$C4,$AA,$A0,$2A,$AA,$8F,$00,$4A,$AA      ; $B0A0
        db      $AA,$AA,$A3,$C4,$AA,$A8,$AA,$AA,$8F,$00,$4A,$AA,$AA,$AA,$A3,$C4      ; $B0B0
        db      $AA,$AA,$AA,$AA,$8F,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$AA,$AA,$AA      ; $B0C0
        db      $0C,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$AA,$AA,$A0,$F0,$00,$4A,$AA      ; $B0D0
        db      $AA,$AA,$A3,$C4,$AA,$AA,$A8,$03,$C0,$00,$4A,$AA,$00,$00,$03,$C4      ; $B0E0
        db      $AA,$AA,$AA,$3C,$00,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$AA,$A2,$8F      ; $B0F0
        db      $00,$00,$4A,$AA,$AA,$AA,$A3,$C4,$AA,$AA,$A8,$A3,$C0,$00,$4A,$AA      ; $B100
        db      $AA,$AA,$A3,$C4,$AA,$AA,$AA,$28,$F0,$00,$4A,$AA,$AA,$AA,$23,$C4      ; $B110
        db      $AA,$AA,$AA,$8A,$3C,$00,$0A,$AA,$80,$00,$23,$C0,$AA,$A0,$00,$02      ; $B120
        db      $8F,$00,$0A,$AA,$AA,$AA,$A3,$C0,$AA,$AA,$AA,$AA,$A3,$C0,$00,$00      ; $B130
        db      $00,$00,$03,$C0,$00,$00,$00,$00,$00,$F0,$00,$FF,$FF,$FF,$FF,$C0      ; $B140
        db      $0F,$FF,$FF                                                          ; $B150
PROGRAM_IMAGE_B047_END:
        db      $FF,$FF,$F0                                                          ; $B153
; Animation frame with four-byte geometry, 11 source bytes per row, 18 rows; frame-list descriptor pps4:$BF4A.
PROGRAM_IMAGE_B156:
        db      $29,$08,$0B,$12,$10,$22,$30,$55,$55,$5A                              ; $B156
        db      $A5,$55,$55,$55,$55,$55,$55,$55,$55,$55,$56,$A9,$55,$55,$55,$55      ; $B160
        db      $55,$55,$55,$AA,$AA,$55,$6A,$95,$59,$55,$55,$55,$55,$55,$6A,$95      ; $B170
        db      $5A,$AA,$A9,$5A,$A9,$55,$55,$55,$55,$69,$55,$55,$56,$55,$5A,$AA      ; $B180
        db      $A5,$55,$55,$55,$95,$55,$55,$55,$55,$55,$55,$55,$6A,$95,$55,$55      ; $B190
        db      $55,$55,$55,$55,$55,$55,$55,$5A,$A5,$55,$55,$55,$55,$55,$55,$55      ; $B1A0
        db      $55,$55,$55,$AA,$55,$55,$5A,$AA,$A9,$55,$55,$55,$55,$6A,$AA,$A5      ; $B1B0
        db      $55,$5A,$AA,$55,$55,$55,$55,$55,$55,$59,$55,$55,$59,$55,$55,$55      ; $B1C0
        db      $59,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$5A,$A9,$55,$55,$55      ; $B1D0
        db      $55,$55,$55,$55,$55,$55,$5A,$AA,$A5,$55,$55,$55,$AA,$55,$56,$AA      ; $B1E0
        db      $A9,$55,$55,$55,$55,$55,$55,$6A,$95,$55,$AA,$55,$55,$55,$55,$55      ; $B1F0
        db      $55,$55,$56,$A9,$55,$A5,$55,$55,$55,$55,$55,$55,$55,$AA,$AA,$96      ; $B200
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$45,$55,$55,$55,$55,$55,$55      ; $B210
PROGRAM_IMAGE_B156_END:
        db      $55,$55,$55                                                          ; $B220
; Animation frame with four-byte geometry, 11 source bytes per row, 17 rows; frame-list descriptor pps4:$BF4A.
PROGRAM_IMAGE_B223:
        db      $29,$08,$0B,$11,$12,$20,$33,$6A,$AA,$AA,$AA,$AA,$AA                  ; $B223
        db      $AA,$AA,$AA,$AA,$AA,$55,$6A,$A9,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B230
        db      $55,$55,$A9,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9,$55,$56      ; $B240
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$55,$5A,$AA,$AA      ; $B250
        db      $AA,$AA,$AA,$AA,$AA,$AA,$A9,$56,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B260
        db      $AA,$A9,$6A,$AA,$A6,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A6,$AA,$AA,$A5      ; $B270
        db      $56,$AA,$AA,$A5,$55,$5A,$AA,$AA,$AA,$AA,$A5,$55,$5A,$AA,$A9,$56      ; $B280
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9,$6A,$AA,$AA,$AA,$AA,$AA      ; $B290
        db      $AA,$AA,$AA,$AA,$A6,$AB,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B2A0
        db      $AB,$7D,$AA,$A5,$55,$5A,$AA,$AA,$AA,$AA,$AA,$A9,$55,$56,$A9,$56      ; $B2B0
        db      $AA,$AA,$AA,$AA,$9A,$AA,$AA,$AA,$AA,$A9,$6A,$AA,$AA,$AA,$AA,$95      ; $B2C0
        db      $5A,$AA,$AA,$AA,$A6,$AA,$AA,$AA,$AA,$AA,$95,$55,$6A,$AA,$AA,$AA      ; $B2D0
        db      $AA,$AA                                                              ; $B2E0
PROGRAM_IMAGE_B223_END:
        db      $AA,$AA,$AA                                                          ; $B2E2
; Animation frame with four-byte geometry, 11 source bytes per row, 21 rows; frame-list descriptor pps4:$BF4A.
PROGRAM_IMAGE_B2E5:
        db      $2A,$09,$0B,$15,$12,$20,$33,$55,$AA,$AA,$AA                          ; $B2E5
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$95,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B2F0
        db      $AA,$AA,$A9,$56,$AA,$AA,$AA,$A5,$5A,$AA,$AA,$AA,$AA,$55,$55,$6A      ; $B300
        db      $AA,$AA,$A9,$56,$AA,$AA,$AA,$AA,$AA,$A6,$AA,$55,$55,$AA,$95,$6A      ; $B310
        db      $AA,$AA,$AA,$AA,$AA,$AA,$95,$6A,$A5,$55,$56,$AA,$AA,$AA,$AA,$A5      ; $B320
        db      $5A,$96,$AA,$AA,$A9,$AA,$AA,$AA,$AA,$AA,$A9,$56,$AA,$AA,$AA,$AA      ; $B330
        db      $AA,$AA,$AA,$AA,$AA,$AA,$97,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B340
        db      $A5,$55,$56,$AA,$AA,$AA,$AA,$A9,$55,$56,$AA,$AA,$A9,$AA,$AA,$A5      ; $B350
        db      $5A,$AA,$AA,$55,$AA,$AA,$AA,$AA,$AA,$AA,$A9,$56,$AA,$AA,$5A,$AA      ; $B360
        db      $AA,$AA,$AA,$6A,$AA,$AA,$95,$6A,$A9,$AA,$AA,$AA,$AA,$AA,$55,$6A      ; $B370
        db      $A5,$55,$56,$AA,$AA,$AA,$AA,$AA,$AA,$55,$55,$AA,$A9,$AA,$AA,$AA      ; $B380
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B390
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$A5,$55,$5A,$AA,$AA,$AA,$AA,$AA,$AA      ; $B3A0
        db      $AA,$AA,$A9,$56,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9,$6A,$AA      ; $B3B0
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A6,$AA,$AA,$AA,$AA,$AA,$AA,$AA      ; $B3C0
PROGRAM_IMAGE_B2E5_END:
        db      $AA,$AA,$AA                                                          ; $B3D0
; Animation frame with four-byte geometry, 7 source bytes per row, 27 rows; frame-list descriptor pps9:$C940/$C96A.
PROGRAM_IMAGE_B3D3:
        db      $0A,$02,$07,$1B,$1D,$2F,$3C,$00,$00,$55,$50,$00,$00                  ; $B3D3
        db      $00,$00,$05,$55,$55,$00,$00,$00,$00,$55,$55,$55,$50,$00,$00,$00      ; $B3E0
        db      $65,$55,$15,$10,$00,$00,$01,$95,$54,$04,$04,$00,$00,$01,$95,$55      ; $B3F0
        db      $04,$14,$00,$00,$05,$55,$54,$04,$05,$00,$00,$05,$55,$54,$04,$05      ; $B400
        db      $00,$00,$05,$55,$55,$15,$15,$44,$00,$05,$15,$55,$55,$55,$04,$00      ; $B410
        db      $04,$55,$55,$55,$55,$04,$00,$01,$45,$51,$55,$55,$04,$00,$05,$15      ; $B420
        db      $54,$55,$54,$04,$00,$14,$55,$55,$00,$00,$2A,$00,$50,$55,$55,$55      ; $B430
        db      $52,$AA,$80,$15,$00,$01,$55,$50,$2A,$80,$01,$52,$A1,$55,$02,$AA      ; $B440
        db      $80,$00,$2A,$01,$10,$00,$AA,$00,$00,$2A,$A1,$01,$00,$00,$00,$00      ; $B450
        db      $2A,$A1,$41,$40,$00,$00,$00,$0A,$81,$04,$00,$00,$00,$00,$00,$01      ; $B460
        db      $10,$00,$00,$00,$00,$00,$31,$00,$00,$00,$00,$00,$00,$01,$00,$00      ; $B470
        db      $00,$00,$00,$00,$0C,$FF,$00,$00,$00,$00,$00,$3F,$FF,$C0,$00,$00      ; $B480
        db      $00,$00,$3F,$FF                                                      ; $B490
PROGRAM_IMAGE_B3D3_END:
        db      $C0,$00,$00                                                          ; $B494
; Animation frame with four-byte geometry, 5 source bytes per row, 26 rows; frame-list descriptor pps9:$C940.
PROGRAM_IMAGE_B497:
        db      $09,$02,$05,$1A,$1D,$2F,$3C,$00,$05                                  ; $B497
        db      $55,$00,$00,$00,$55,$55,$50,$00,$05,$95,$55,$55,$00,$06,$55,$55      ; $B4A0
        db      $45,$40,$16,$55,$55,$01,$00,$15,$55,$55,$01,$00,$55,$55,$55,$41      ; $B4B0
        db      $40,$55,$55,$55,$01,$00,$55,$45,$55,$45,$54,$55,$44,$55,$55,$50      ; $B4C0
        db      $55,$44,$55,$15,$50,$15,$44,$55,$15,$40,$15,$44,$55,$45,$40,$45      ; $B4D0
        db      $41,$15,$50,$00,$10,$54,$45,$54,$00,$04,$14,$10,$00,$00,$01,$05      ; $B4E0
        db      $0A,$80,$00,$00,$80,$2A,$A0,$00,$00,$A8,$00,$A0,$00,$00,$80,$40      ; $B4F0
        db      $A0,$00,$00,$01,$0A,$80,$00,$00,$04,$00,$00,$3C,$03,$C0,$00,$04      ; $B500
        db      $3F,$0F,$FF,$00,$04,$FF,$03,$FF,$C0,$3F,$FC,$00,$FF                  ; $B510
PROGRAM_IMAGE_B497_END:
        db      $C0,$3F,$C0                                                          ; $B51D
; Animation frame with four-byte geometry, 7 source bytes per row, 26 rows; frame-list descriptor pps9:$C940.
PROGRAM_IMAGE_B520:
        db      $0C,$02,$07,$1A,$1D,$2F,$3C,$00,$00,$15,$54,$00,$00,$00,$00,$01      ; $B520
        db      $55,$55,$40,$00,$00,$00,$16,$55,$55,$54,$00,$00,$00,$19,$55,$55      ; $B530
        db      $44,$00,$00,$00,$59,$55,$55,$41,$00,$00,$00,$55,$55,$55,$51,$00      ; $B540
        db      $00,$01,$55,$55,$55,$40,$40,$00,$01,$55,$55,$55,$50,$50,$00,$01      ; $B550
        db      $55,$55,$55,$55,$40,$00,$01,$55,$54,$55,$55,$40,$00,$01,$55,$54      ; $B560
        db      $45,$45,$40,$00,$11,$55,$54,$11,$51,$40,$00,$40,$55,$55,$04,$54      ; $B570
        db      $00,$00,$10,$55,$51,$41,$15,$00,$00,$04,$15,$51,$50,$40,$2A,$00      ; $B580
        db      $00,$01,$51,$14,$14,$AA,$80,$0A,$80,$11,$15,$00,$AA,$80,$00,$00      ; $B590
        db      $01,$00,$0A,$A0,$80,$00,$00,$01,$10,$00,$00,$00,$00,$F0,$14,$10      ; $B5A0
        db      $00,$00,$00,$03,$F1,$40,$10,$00,$00,$00,$00,$F0,$00,$10,$00,$00      ; $B5B0
        db      $00,$00,$FF,$C0,$10,$00,$00,$00,$00,$3F,$C0,$DF,$FC,$00,$00,$00      ; $B5C0
        db      $0F,$03,$FF,$FF,$00,$00,$00,$00,$00,$FF                              ; $B5D0
PROGRAM_IMAGE_B520_END:
        db      $FC,$00,$00                                                          ; $B5DA
; Animation frame with four-byte geometry, 7 source bytes per row, 26 rows; frame-list descriptor pps9:$C940.
PROGRAM_IMAGE_B5DD:
        db      $0E,$02,$07                                                          ; $B5DD
        db      $1A,$1D,$2F,$3C,$00,$00,$01,$55,$40,$00,$00,$00,$00,$15,$55,$54      ; $B5E0
        db      $00,$00,$00,$01,$65,$55,$55,$40,$00,$00,$01,$95,$55,$55,$40,$00      ; $B5F0
        db      $00,$05,$95,$55,$55,$50,$00,$00,$05,$55,$55,$55,$50,$00,$00,$15      ; $B600
        db      $55,$55,$55,$54,$00,$00,$15,$55,$55,$55,$55,$00,$55,$55,$55,$55      ; $B610
        db      $40,$00,$00,$10,$15,$55,$51,$55,$55,$00,$04,$15,$55,$54,$00,$01      ; $B620
        db      $00,$01,$15,$55,$55,$55,$41,$00,$00,$05,$55,$04,$15,$01,$00,$02      ; $B630
        db      $85,$55,$41,$04,$21,$20,$00,$81,$55,$50,$40,$A8,$28,$00,$80,$15      ; $B640
        db      $54,$10,$2A,$A8,$00,$08,$01,$55,$05,$02,$A0,$00,$A0,$00,$00,$04      ; $B650
        db      $00,$00,$00,$00,$00,$10,$10,$00,$00,$00,$00,$00,$10,$40,$00,$00      ; $B660
        db      $00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$30,$00,$00,$00,$00,$00      ; $B670
        db      $00,$FF,$F0,$00,$00,$00,$00,$00,$FF,$FC,$00,$00,$00,$00,$00,$0F      ; $B680
        db      $F0,$C0,$00,$00,$00,$00,$C0                                          ; $B690
PROGRAM_IMAGE_B5DD_END:
        db      $03,$00,$00                                                          ; $B697
; Animation frame with four-byte geometry, 6 source bytes per row, 26 rows; frame-list descriptor pps9:$C940.
PROGRAM_IMAGE_B69A:
        db      $0C,$02,$06,$1A,$1D,$2F                                              ; $B69A
        db      $3C,$00,$00,$15,$54,$00,$00,$00,$01,$55,$55,$40,$00,$00,$16,$55      ; $B6A0
        db      $55,$54,$00,$00,$19,$55,$55,$50,$00,$00,$59,$55,$55,$50,$00,$00      ; $B6B0
        db      $55,$55,$55,$50,$00,$01,$55,$55,$55,$54,$00,$01,$55,$55,$55,$55      ; $B6C0
        db      $50,$01,$55,$55,$55,$55,$40,$01,$55,$54,$55,$55,$40,$01,$55,$54      ; $B6D0
        db      $11,$51,$40,$01,$55,$55,$04,$54,$40,$10,$55,$55,$41,$15,$00,$40      ; $B6E0
        db      $55,$51,$50,$40,$08,$10,$15,$50,$44,$15,$4A,$04,$15,$54,$51,$00      ; $B6F0
        db      $0A,$01,$01,$54,$14,$40,$AA,$00,$80,$15,$05,$00,$A8,$00,$A0,$00      ; $B700
        db      $01,$00,$00,$00,$00,$01,$00,$40,$00,$00,$00,$04,$00,$40,$00,$00      ; $B710
        db      $03,$10,$00,$10,$FC,$00,$0F,$C0,$00,$10,$FF,$00,$03,$FC,$00,$03      ; $B720
        db      $FC,$00,$00,$FF,$00,$3F,$F0,$00,$00,$FF                              ; $B730
PROGRAM_IMAGE_B69A_END:
        db      $00,$3F,$00                                                          ; $B73A
; Animation frame with four-byte geometry, 5 source bytes per row, 26 rows; frame-list descriptor pps9:$C940.
PROGRAM_IMAGE_B73D:
        db      $09,$02,$05                                                          ; $B73D
        db      $1A,$1D,$2F,$3C,$00,$05,$55,$00,$00,$00,$55,$55,$50,$00,$05,$95      ; $B740
        db      $55,$55,$00,$06,$55,$54,$15,$00,$16,$55,$50,$04,$00,$15,$55,$54      ; $B750
        db      $05,$00,$55,$55,$50,$05,$00,$55,$55,$54,$05,$54,$55,$55,$55,$55      ; $B760
        db      $50,$55,$51,$55,$55,$50,$55,$44,$51,$55,$50,$55,$10,$54,$55,$50      ; $B770
        db      $14,$41,$55,$15,$40,$11,$05,$55,$40,$00,$04,$41,$55,$55,$40,$05      ; $B780
        db      $10,$05,$55,$00,$00,$4A,$81,$50,$A0,$00,$0A,$A1,$02,$80,$00,$00      ; $B790
        db      $A0,$00,$00,$3C,$4A,$A1,$00,$00,$FC,$02,$84,$00,$00,$3F,$00,$04      ; $B7A0
        db      $00,$00,$0F,$C0,$04,$00,$00,$0F,$C0,$34,$FC,$00,$00,$00,$FF,$FF      ; $B7B0
        db      $00,$00,$00                                                          ; $B7C0
PROGRAM_IMAGE_B73D_END:
        db      $3F,$FC,$00                                                          ; $B7C3
; Animation frame with four-byte geometry, 6 source bytes per row, 26 rows; frame-list descriptor pps9:$C96A.
PROGRAM_IMAGE_B7C6:
        db      $06,$01,$06,$1A,$1D,$2F,$3C,$00,$05,$54                              ; $B7C6
        db      $00,$00,$00,$00,$55,$55,$40,$00,$00,$05,$95,$55,$54,$00,$00,$06      ; $B7D0
        db      $55,$55,$04,$00,$00,$16,$55,$55,$04,$00,$00,$15,$55,$55,$01,$00      ; $B7E0
        db      $00,$55,$55,$55,$01,$40,$00,$55,$55,$55,$45,$40,$00,$55,$54,$41      ; $B7F0
        db      $55,$02,$00,$55,$54,$51,$54,$88,$80,$55,$55,$11,$52,$22,$00,$55      ; $B800
        db      $55,$14,$52,$A8,$80,$15,$55,$44,$00,$2A,$00,$15,$55,$45,$55,$28      ; $B810
        db      $00,$05,$51,$50,$00,$00,$00,$05,$51,$15,$54,$00,$00,$00,$51,$15      ; $B820
        db      $40,$00,$00,$00,$11,$15,$00,$00,$00,$00,$01,$00,$40,$00,$00,$00      ; $B830
        db      $01,$05,$00,$00,$00,$00,$01,$10,$00,$00,$00,$00,$F1,$00,$00,$00      ; $B840
        db      $00,$00,$C1,$00,$00,$00,$00,$00,$0C,$3F,$00,$00,$00,$00,$3F,$FF      ; $B850
        db      $C0,$00,$00,$00,$3F,$3F                                              ; $B860
PROGRAM_IMAGE_B7C6_END:
        db      $00,$00,$00                                                          ; $B866
; Animation frame with four-byte geometry, 5 source bytes per row, 25 rows; frame-list descriptor pps9:$C96A.
PROGRAM_IMAGE_B869:
        db      $07,$00,$05,$19,$1D,$2F,$3C                                          ; $B869
        db      $00,$05,$54,$00,$00,$00,$54,$05,$40,$00,$05,$80,$80,$54,$00,$06      ; $B870
        db      $48,$88,$54,$00,$15,$48,$88,$55,$00,$14,$08,$88,$55,$00,$54,$8A      ; $B880
        db      $A8,$55,$40,$54,$8A,$A8,$55,$40,$54,$28,$A8,$55,$40,$15,$21,$20      ; $B890
        db      $55,$00,$15,$44,$01,$55,$00,$05,$11,$55,$54,$00,$04,$45,$55,$54      ; $B8A0
        db      $00,$01,$15,$55,$40,$00,$00,$04,$44,$00,$00,$00,$00,$40,$00,$00      ; $B8B0
        db      $00,$00,$40,$00,$00,$00,$00,$50,$00,$00,$00,$00,$40,$00,$00,$00      ; $B8C0
        db      $00,$40,$00,$00,$00,$00,$40,$00,$00,$00,$00,$40,$00,$00,$00,$03      ; $B8D0
        db      $3F,$C0,$00,$00,$0F,$FF,$F0,$00,$00,$0F                              ; $B8E0
PROGRAM_IMAGE_B869_END:
        db      $CF,$C0,$00                                                          ; $B8EA
; Animation frame with four-byte geometry, 5 source bytes per row, 27 rows; frame-list descriptor pps9:$C96A.
PROGRAM_IMAGE_B8ED:
        db      $01,$02,$05                                                          ; $B8ED
        db      $1B,$1D,$2F,$3C,$00,$01,$55,$00,$00,$00,$15,$55,$50,$00,$01,$65      ; $B8F0
        db      $55,$55,$00,$01,$95,$55,$55,$00,$05,$95,$04,$15,$40,$05,$54,$82      ; $B900
        db      $05,$40,$15,$52,$08,$81,$50,$00,$52,$A2,$21,$50,$04,$52,$A8,$85      ; $B910
        db      $50,$04,$50,$AA,$15,$40,$04,$51,$28,$55,$40,$04,$44,$01,$55,$00      ; $B920
        db      $04,$11,$55,$55,$00,$04,$45,$55,$50,$00,$05,$01,$55,$00,$00,$00      ; $B930
        db      $00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$00      ; $B940
        db      $00,$00,$00,$05,$00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$00,$00      ; $B950
        db      $00,$00,$04,$00,$00,$00,$00,$04,$00,$00,$00,$00,$33,$FC,$00,$00      ; $B960
        db      $00,$FF,$FF,$00,$00,$00,$FC,$FC                                      ; $B970
PROGRAM_IMAGE_B8ED_END:
        db      $00,$00,$00                                                          ; $B978
; Animation frame with four-byte geometry, 7 source bytes per row, 24 rows; frame-list descriptor pps9:$C96A.
PROGRAM_IMAGE_B97B:
        db      $01,$FF,$07,$18,$1D                                                  ; $B97B
        db      $2F,$3C,$00,$00,$00,$00,$01,$50,$00,$00,$00,$00,$00,$15,$55,$00      ; $B980
        db      $00,$00,$00,$01,$50,$15,$50,$00,$00,$00,$01,$4A,$15,$50,$00,$00      ; $B990
        db      $00,$05,$20,$00,$14,$05,$00,$00,$04,$AA,$AA,$14,$01,$50,$00,$14      ; $B9A0
        db      $AA,$00,$15,$00,$15,$00,$00,$AA,$AA,$15,$00,$00,$50,$15,$2A,$00      ; $B9B0
        db      $15,$00,$00,$15,$40,$AA,$A8,$54,$00,$00,$00,$04,$00,$00,$54,$04      ; $B9C0
        db      $00,$00,$01,$55,$55,$50,$04,$00,$00,$01,$55,$55,$50,$04,$00,$00      ; $B9D0
        db      $00,$15,$55,$00,$04,$00,$00,$00,$01,$50,$00,$04,$00,$00,$00,$00      ; $B9E0
        db      $00,$00,$05,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00      ; $B9F0
        db      $04,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$04,$00      ; $BA00
        db      $00,$00,$00,$00,$00,$33,$FC,$00,$00,$00,$00,$00,$FF,$FF,$00,$00      ; $BA10
        db      $00,$00,$00,$FC,$FC,$00,$00                                          ; $BA20
PROGRAM_IMAGE_B97B_END:
        db      $00,$00,$00                                                          ; $BA27
; Direct 2-bpp object image; four-byte geometry, 6 source bytes per row, 21 rows; descriptor operand pps9:$CAFD; RESPONSE_DISPLAY_TASK.
PROGRAM_IMAGE_BA2A:
        db      $01,$FC,$06,$15,$1F,$2D                                              ; $BA2A
        db      $3C,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$10,$00,$0A,$00,$00      ; $BA30
        db      $00,$55,$55,$02,$A0,$00,$00,$55,$00,$00,$2A,$00,$00,$55,$55,$00      ; $BA40
        db      $00,$A0,$2A,$15,$00,$00,$00,$2A,$80,$55,$54,$00,$00,$00,$00,$00      ; $BA50
        db      $00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00      ; $BA60
        db      $00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$0A      ; $BA70
        db      $00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00      ; $BA80
        db      $00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$33,$FC,$00      ; $BA90
        db      $00,$00,$00,$FF,$FF,$00,$00,$00,$00,$FC,$FC,$00                      ; $BAA0
PROGRAM_IMAGE_BA2A_END:
        db      $00,$00,$00                                                          ; $BAAC
; Direct 2-bpp object image; four-byte geometry, 4 source bytes per row, 15 rows; descriptor operand pps9:$CAB7; RESPONSE_DISPLAY_TASK.
PROGRAM_IMAGE_BAAF:
        db      $F4                                                                  ; $BAAF
        db      $FF,$04,$0F,$1D,$20,$30,$00,$05,$40,$00,$00,$55,$54,$00,$05,$40      ; $BAB0
        db      $55,$40,$05,$00,$55,$40,$14,$00,$00,$50,$10,$00,$00,$50,$50,$00      ; $BAC0
        db      $00,$54,$00,$00,$00,$54,$00,$00,$00,$54,$00,$00,$01,$50,$10,$00      ; $BAD0
        db      $01,$50,$05,$55,$55,$40,$05,$55,$55,$40,$00,$55,$54,$00,$00          ; $BAE0
PROGRAM_IMAGE_BAAF_END:
        db      $05                                                                  ; $BAEF
        db      $40,$00                                                              ; $BAF0
; Direct 2-bpp object image; four-byte geometry, 8 source bytes per row, 25 rows; descriptor operand pps9:$CB05; RESPONSE_DISPLAY_TASK.
PROGRAM_IMAGE_BAF2:
        db      $04,$FF,$08,$19,$1F,$2D,$3C,$00,$00,$00,$00,$00,$00,$40              ; $BAF2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$02,$00      ; $BB00
        db      $00,$08,$09,$00,$00,$00,$20,$00,$00,$80,$00,$00,$00,$80,$00,$00      ; $BB10
        db      $40,$40,$80,$40,$10,$08,$08,$88,$00,$00,$00,$00,$00,$00,$00,$00      ; $BB20
        db      $00,$06,$06,$00,$00,$00,$00,$80,$00,$00,$00,$20,$02,$20,$00,$00      ; $BB30
        db      $00,$00,$00,$42,$20,$08,$88,$80,$00,$00,$00,$00,$10,$00,$00,$00      ; $BB40
        db      $00,$11,$80,$00,$00,$28,$0A,$01,$00,$00,$00,$00,$40,$00,$00,$00      ; $BB50
        db      $00,$00,$00,$00,$01,$00,$00,$00,$00,$24,$42,$40,$00,$00,$04,$00      ; $BB60
        db      $00,$00,$80,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00      ; $BB70
        db      $00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$41,$09,$00,$00,$00,$00      ; $BB80
        db      $00,$18,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00      ; $BB90
        db      $00,$00,$08,$24,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $BBA0
        db      $00,$1C,$80,$03,$40,$00,$00,$00,$00,$00,$0C,$C0,$00,$00              ; $BBB0
PROGRAM_IMAGE_BAF2_END:
        db      $00,$00                                                              ; $BBBE
        db      $00                                                                  ; $BBC0
; Direct 2-bpp object image; four-byte geometry, 4 source bytes per row, 13 rows; descriptor operand pps9:$CAC7; RESPONSE_DISPLAY_TASK.
PROGRAM_IMAGE_BBC1:
        db      $F4,$FE,$04,$0D,$1D,$20,$30,$00,$15,$00,$00,$01,$55,$50,$00          ; $BBC1
        db      $05,$55,$54,$00,$15,$55,$55,$00,$15,$55,$55,$00,$55,$55,$55,$40      ; $BBD0
        db      $55,$55,$55,$40,$55,$55,$55,$40,$15,$55,$55,$00,$15,$55,$55,$00      ; $BBE0
        db      $05,$55,$54,$00,$01,$55,$50,$00,$00                                  ; $BBF0
PROGRAM_IMAGE_BBC1_END:
        db      $15,$00,$00                                                          ; $BBF9
; Animation frame with four-byte geometry, 2 source bytes per row, 12 rows; frame-list descriptor pps9:$C90A.
PROGRAM_IMAGE_BBFC:
        db      $F7,$04,$02,$0C                                                      ; $BBFC
        db      $1F,$2D,$30,$04,$40,$04,$44,$04,$44,$45,$54,$55,$54,$15,$54,$05      ; $BC00
        db      $50,$00,$00,$00,$80,$00,$80,$00                                      ; $BC10
PROGRAM_IMAGE_BBFC_END:
        db      $80,$2A,$80                                                          ; $BC18
; Animation frame with four-byte geometry, 4 source bytes per row, 10 rows; frame-list descriptor pps9:$C90A.
PROGRAM_IMAGE_BC1B:
        db      $F6,$02,$04,$0A,$1F                                                  ; $BC1B
        db      $2D,$30,$00,$00,$04,$40,$00,$10,$11,$00,$00,$10,$44,$40,$00,$16      ; $BC20
        db      $51,$00,$00,$15,$94,$00,$00,$05,$50,$00,$00,$01,$40,$00,$00,$20      ; $BC30
        db      $00,$00,$00,$80,$00,$00,$AA                                          ; $BC40
PROGRAM_IMAGE_BC1B_END:
        db      $00,$00,$00                                                          ; $BC47
; Animation frame with four-byte geometry, 3 source bytes per row, 11 rows; frame-list descriptor pps9:$C90A.
PROGRAM_IMAGE_BC4A:
        db      $F6,$02,$03,$0B,$1F,$2D                                              ; $BC4A
        db      $30,$01,$55,$40,$04,$01,$10,$15,$10,$00,$10,$10,$00,$05,$40,$00      ; $BC50
        db      $00,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00,$AA,$00,$00          ; $BC60
PROGRAM_IMAGE_BC4A_END:
        db      $00                                                                  ; $BC6F
        db      $00,$00,$F6,$FA,$03,$07,$1D,$2F,$30,$00,$04,$00,$00,$04,$00,$00 ; $BC70
        db      $09,$40,$40,$10,$50,$11,$11,$50,$04,$10,$50,$00,$09,$40,$F6,$F9 ; $BC80
        db      $03,$07,$1F,$2D,$30,$00,$04,$00,$00,$00,$00,$80,$05,$40,$20,$20 ; $BC90
        db      $50,$0A,$15,$50,$00,$20,$50,$00,$05,$60                              ; $BCA0
; Direct 2-bpp object image; four-byte geometry, 6 source bytes per row, 26 rows; descriptor operand pps9:$C9F2/$CA0C/$CA79/$CA91; RESPONSE_DISPLAY_TASK.
PROGRAM_IMAGE_BCAA:
        db      $0C,$02,$06,$1A,$1D,$2F                                              ; $BCAA
        db      $3C,$00,$00,$15,$54,$00,$00,$00,$01,$55,$55,$40,$00,$00,$16,$55      ; $BCB0
        db      $55,$54,$00,$00,$19,$55,$15,$14,$00,$00,$59,$54,$04,$05,$00,$00      ; $BCC0
        db      $55,$54,$04,$05,$00,$01,$55,$55,$04,$15,$40,$01,$55,$54,$04,$05      ; $BCD0
        db      $40,$00,$15,$55,$15,$15,$40,$55,$55,$55,$55,$55,$40,$10,$05,$45      ; $BCE0
        db      $55,$54,$40,$04,$55,$51,$55,$51,$00,$01,$00,$14,$55,$45,$00,$00      ; $BCF0
        db      $AA,$85,$00,$14,$00,$00,$2A,$85,$55,$54,$00,$00,$00,$85,$55,$40      ; $BD00
        db      $00,$00,$2A,$01,$54,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$10      ; $BD10
        db      $04,$00,$00,$00,$00,$10,$05,$00,$00,$00,$00,$10,$04,$00,$00,$00      ; $BD20
        db      $00,$10,$04,$00,$00,$00,$00,$10,$04,$00,$00,$00,$00,$CC,$33,$FC      ; $BD30
        db      $00,$00,$03,$FF,$3F,$FF,$00,$00,$03,$FF                              ; $BD40
PROGRAM_IMAGE_BCAA_END:
        db      $3F,$3F,$00                                                          ; $BD4A
; Extended descriptor prefix; flag bit 7 set; operand $BDC9. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_BD4D:
        db      $0B,$00,$81                                                          ; $BD4D
PROGRAM_DESCRIPTOR_HEADER_BD4D_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_BD4D:
        db      $1E                     ; $BD50 frame duration
        dw      PPS3_FRAME_9C94_ADDR                ; $BD51 frame image pointer
        db      $32                     ; $BD53 frame duration
        dw      PPS3_FRAME_9B13_ADDR                ; $BD54 frame image pointer
        db      $0F                     ; $BD56 frame duration
        dw      PPS3_FRAME_9E15_ADDR                ; $BD57 frame image pointer
        db      $15                     ; $BD59 frame duration
        dw      PPS3_FRAME_9C94_ADDR                ; $BD5A frame image pointer
        db      $25                     ; $BD5C frame duration
        dw      PPS3_FRAME_9B13_ADDR                ; $BD5D frame image pointer
        db      $28                     ; $BD5F frame duration
        dw      PPS3_FRAME_9C94_ADDR                ; $BD60 frame image pointer
        db      $0A                     ; $BD62 frame duration
        dw      PPS3_FRAME_9B13_ADDR                ; $BD63 frame image pointer
        db      $0A                     ; $BD65 frame duration
        dw      PPS3_FRAME_9E15_ADDR                ; $BD66 frame image pointer
        db      $1E                     ; $BD68 frame duration
        dw      PPS3_FRAME_9B13_ADDR                ; $BD69 frame image pointer
        db      $1E                     ; $BD6B frame duration
        dw      PPS3_FRAME_9C94_ADDR                ; $BD6C frame image pointer
        db      $14                     ; $BD6E frame duration
        dw      PPS3_FRAME_9B13_ADDR                ; $BD6F frame image pointer
        db      $00                     ; $BD71 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_BD4D             ; $BD72 restart frame list
PROGRAM_FRAME_LIST_BD4D_END:
        db      $02,$00,$81,$0A,$EC,$94,$0A,$53,$3A,$00,$77,$BD                      ; $BD74
; Extended descriptor prefix; flag bit 7 set; operand $BE19. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_BD80:
        db      $06,$00,$81                                                          ; $BD80
PROGRAM_DESCRIPTOR_HEADER_BD80_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_BD80:
        db      $06                     ; $BD83 frame duration
        dw      PPS3_FRAME_9914_ADDR                ; $BD84 frame image pointer
        db      $06                     ; $BD86 frame duration
        dw      PPS3_FRAME_9715_ADDR                ; $BD87 frame image pointer
        db      $06                     ; $BD89 frame duration
        dw      PPS3_FRAME_9914_ADDR                ; $BD8A frame image pointer
        db      $06                     ; $BD8C frame duration
        dw      PPS3_FRAME_9715_ADDR                ; $BD8D frame image pointer
        db      $2D                     ; $BD8F frame duration
        dw      PPS3_FRAME_9914_ADDR                ; $BD90 frame image pointer
        db      $19                     ; $BD92 frame duration
        dw      PPS3_FRAME_9715_ADDR                ; $BD93 frame image pointer
        db      $00                     ; $BD95 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_BD80             ; $BD96 restart frame list
PROGRAM_FRAME_LIST_BD80_END:
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BD98:
        rst    $08                          ; $BD98 colon entry
        dw     XT_LIT                       ; $BD99 execution token
        dw     $4250                        ; $BD9B inline word
        dw     XT_LITbyte                   ; $BD9D execution token
        db     $10                          ; $BD9F inline byte
        dw     XT_LITbyte                   ; $BDA0 execution token
        db     $15                          ; $BDA2 inline byte
        dw     XT_0                         ; $BDA3 execution token
        dw     XT_SCREEN_INTERCEPT_DRAW_NATIVE_2D08; $BDA5 execution token
        dw     XT_RETURN                    ; $BDA7 execution token
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BDA9:
        rst    $08                          ; $BDA9 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BDAA execution token
        dw     XT_LIT                       ; $BDAC execution token
        dw     $F6E7                        ; $BDAE inline word
        dw     XT_BZERO                     ; $BDB0 execution token
        dw     XT_0                         ; $BDB2 execution token
        dw     XT_LITbyte                   ; $BDB4 execution token
        db     $48                          ; $BDB6 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BDB7 execution token
        dw     XT_SET_OBJECT_MODE_2         ; $BDB9 execution token
        dw     XT_LIT                       ; $BDBB execution token
        dw     QUESTION_RESPONSE_READY_ADDR ; $BDBD inline word
        dw     XT_Bat                       ; $BDBF execution token
        dw     XT_NOT                       ; $BDC1 execution token
        dw     XT_0BRANCH                   ; $BDC3 execution token
        dw     ROUND_TERSE_BDA9_BR1         ; $BDC5 branch target
        dw     XT_LIT                       ; $BDC7 execution token
        dw     $BD4D                        ; $BDC9 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $BDCB execution token
        dw     XT_LIT                       ; $BDCD execution token
        dw     $F6E7                        ; $BDCF inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $BDD1 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $BDD3 execution token
ROUND_TERSE_BDA9_BR1:
        dw     XT_LIT                       ; $BDD5 execution token
        dw     QUESTION_RESPONSE_LATCH_ADDR ; $BDD7 inline word
        dw     XT_Bat                       ; $BDD9 execution token
        dw     XT_NOT                       ; $BDDB execution token
        dw     XT_0BRANCH                   ; $BDDD execution token
        dw     ROUND_TERSE_BDA9_BR2         ; $BDDF branch target
        dw     ROUND_TERSE_BD98             ; $BDE1 execution token
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE ; $BDE3 execution token
ROUND_TERSE_BDA9_BR2:
        dw     XT_LIT                       ; $BDE5 execution token
        dw     $F6E6                        ; $BDE7 inline word
        dw     XT_Bat                       ; $BDE9 execution token
        dw     XT_QUESTION_MINUS_DUP        ; $BDEB execution token
        dw     XT_0BRANCH                   ; $BDED execution token
        dw     ROUND_TERSE_BDA9_BR7         ; $BDEF branch target
        dw     XT_1                         ; $BDF1 execution token
        dw     XT_equal                     ; $BDF3 execution token
        dw     XT_0BRANCH                   ; $BDF5 execution token
        dw     ROUND_TERSE_BDA9_BR3         ; $BDF7 branch target
        dw     XT_SET_OBJECT_MODE_1         ; $BDF9 execution token
ROUND_TERSE_BDA9_BR3:
        dw     XT_LIT                       ; $BDFB execution token
        dw     QUESTION_RESPONSE_LATCH_ADDR ; $BDFD inline word
        dw     XT_Bat                       ; $BDFF execution token
        dw     XT_NOT                       ; $BE01 execution token
        dw     XT_0BRANCH                   ; $BE03 execution token
        dw     ROUND_TERSE_BDA9_BR4         ; $BE05 branch target
        dw     ROUND_TERSE_BD98             ; $BE07 execution token
ROUND_TERSE_BDA9_BR4:
        dw     XT_IS_SELECTED_ANSWER_CORRECT ; $BE09 execution token
        dw     XT_0BRANCH                   ; $BE0B execution token
        dw     ROUND_TERSE_BDA9_BR5         ; $BE0D branch target
        dw     XT_LIT                       ; $BE0F execution token
        dw     $BD74                        ; $BE11 inline word
        dw     XT_BRANCH                    ; $BE13 execution token
        dw     ROUND_TERSE_BDA9_BR6         ; $BE15 branch target
ROUND_TERSE_BDA9_BR5:
        dw     XT_LIT                       ; $BE17 execution token
        dw     $BD80                        ; $BE19 inline word
ROUND_TERSE_BDA9_BR6:
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $BE1B execution token
        dw     XT_LIT                       ; $BE1D execution token
        dw     $F6E7                        ; $BE1F inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $BE21 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $BE23 execution token
ROUND_TERSE_BDA9_BR7:
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BE25 execution token
        dw     XT_RETURN                    ; $BE27 execution token
        db     $09,$67,$65,$74,$20,$72,$65  ; $BE29 original bytes
        db      $61,$64,$79,$02,$74,$6F,$10,$61,$6E,$73,$77,$65,$72,$20,$71,$75 ; $BE30
        db     $65,$73,$74,$69,$6F,$6E,$73  ; $BE40 original bytes
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BE47:
        rst    $08                          ; $BE47 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BE48 execution token
        dw     XT_SCREEN_INTERCEPT_FIXED_ARGS; $BE4A execution token
        dw     XT_LITbyte                   ; $BE4C execution token
        db     $0E                          ; $BE4E inline byte
        dw     XT_LITbyte                   ; $BE4F execution token
        db     $40                          ; $BE51 inline byte
        dw     XT_OR                        ; $BE52 execution token
        dw     XT_SET_CURRENT_OBJECT_BYTE_18 ; $BE54 execution token
        dw     $8B24                        ; $BE56 execution token
        dw     XT_LIT                       ; $BE58 execution token
        dw     $FFC8                        ; $BE5A inline word
        dw     XT_LITbyte                   ; $BE5C execution token
        db     $05                          ; $BE5E inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BE5F execution token
        dw     XT_LIT                       ; $BE61 execution token
        dw     $BE29                        ; $BE63 inline word
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW ; $BE65 execution token
        dw     XT_LITbyte                   ; $BE67 execution token
        db     $09                          ; $BE69 inline byte
        dw     XT_LITbyte                   ; $BE6A execution token
        db     $40                          ; $BE6C inline byte
        dw     XT_OR                        ; $BE6D execution token
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18; $BE6F execution token
        dw     XT_LIT                       ; $BE71 execution token
        dw     $FFF3                        ; $BE73 inline word
        dw     XT_LIT                       ; $BE75 execution token
        dw     $FFEC                        ; $BE77 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BE79 execution token
        dw     XT_LIT                       ; $BE7B execution token
        dw     $BE33                        ; $BE7D inline word
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW ; $BE7F execution token
        dw     XT_LITbyte                   ; $BE81 execution token
        db     $0D                          ; $BE83 inline byte
        dw     XT_LITbyte                   ; $BE84 execution token
        db     $40                          ; $BE86 inline byte
        dw     XT_OR                        ; $BE87 execution token
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18; $BE89 execution token
        dw     XT_LIT                       ; $BE8B execution token
        dw     $FF9E                        ; $BE8D inline word
        dw     XT_LIT                       ; $BE8F execution token
        dw     $FFCE                        ; $BE91 inline word
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BE93 execution token
        dw     XT_LIT                       ; $BE95 execution token
        dw     $BE36                        ; $BE97 inline word
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW ; $BE99 execution token
        dw     XT_LIT                       ; $BE9B execution token
        dw     $F5F0                        ; $BE9D inline word
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1 ; $BE9F execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $BEA1 execution token
        dw     XT_SCREEN_INTERCEPT_FIXED_ARGS; $BEA3 execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $BEA5 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BEA7 execution token
        dw     XT_RETURN                    ; $BEA9 execution token
ROUND_INTRO_ANIMATION_ACTIONS:
        db      $01 ; $BEAB action count
        dw      $BE47 ; $BEAC action task
        db      $00,$00 ; $BEAE remaining data
        db      $00,$00,$00,$00,$00,$00,$0F,$00,$00,$0F,$0D,$0F,$00,$00,$00,$00 ; $BEB0
        db      $0D,$0F,$00,$00,$00,$00,$03,$03,$03,$00,$0A,$0F,$0D,$00,$00,$00 ; $BEC0
        db     $0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F ; $BED0 original bytes
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BEDE:
        rst    $08                          ; $BEDE colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BEDF execution token
        dw     XT_LIT                       ; $BEE1 execution token
        dw     $00E1                        ; $BEE3 inline word
        dw     XT_SET_TASK_VECTOR_0D        ; $BEE5 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $BEE7 execution token
        dw     XT_SET_OBJ_DELAY_FROM_FEA0   ; $BEE9 execution token
        dw     XT_LITbyte                   ; $BEEB execution token
        db     $0F                          ; $BEED inline byte
        dw     XT_LIT                       ; $BEEE execution token
        dw     $F6EA                        ; $BEF0 inline word
        dw     XT_SBbang                    ; $BEF2 execution token
ROUND_TERSE_BEDE_BR1:
        dw     XT_LIT                       ; $BEF4 execution token
        dw     $F6EA                        ; $BEF6 inline word
        dw     XT_Bat                       ; $BEF8 execution token
        dw     XT_LITbyte                   ; $BEFA execution token
        db     $20                          ; $BEFC inline byte
        dw     XT_OR                        ; $BEFD execution token
        dw     XT_LIT                       ; $BEFF execution token
        dw     $FDB8                        ; $BF01 inline word
        dw     XT_SBbang                    ; $BF03 execution token
        dw     XT_LIT                       ; $BF05 execution token
        dw     $FDAF                        ; $BF07 inline word
        dw     XT_BONE                      ; $BF09 execution token
        dw     XT_LITbyte                   ; $BF0B execution token
        db     $10                          ; $BF0D inline byte
        dw     XT_SET_TASK_VECTOR_0D        ; $BF0E execution token
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5; $BF10 execution token
        dw     XT_LIT                       ; $BF12 execution token
        dw     $F6EA                        ; $BF14 inline word
        dw     XT_DUP                       ; $BF16 execution token
        dw     XT_1minusBbang               ; $BF18 execution token
        dw     XT_Bat                       ; $BF1A execution token
        dw     XT_LIT                       ; $BF1C execution token
        dw     $00FF                        ; $BF1E inline word
        dw     XT_equal                     ; $BF20 execution token
        dw     XT_0BRANCH                   ; $BF22 execution token
        dw     ROUND_TERSE_BEDE_BR1         ; $BF24 branch target
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $BF26 execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BF28 execution token
        dw     XT_RETURN                    ; $BF2A execution token
        db     $01,$DE,$BE,$03              ; $BF2C original bytes
        db      $00,$81,$28,$A4,$A1,$0F,$E7,$A1,$14,$1B,$A2,$00,$32,$BF              ; $BF30
; Extended descriptor prefix; flag bit 7 set; operand pps9:$C178. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_BF3E:
        db      $02,$00                                                              ; $BF3E
        db      $81                                                                  ; $BF40
PROGRAM_DESCRIPTOR_HEADER_BF3E_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_BF3E:
        db      $0C                     ; $BF41 frame duration
        dw      PROGRAM_IMAGE_A268                  ; $BF42 frame image pointer
        db      $0C                     ; $BF44 frame duration
        dw      PROGRAM_IMAGE_A2BF                  ; $BF45 frame image pointer
        db      $00                     ; $BF47 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_BF3E             ; $BF48 restart frame list
PROGRAM_FRAME_LIST_BF3E_END:
; Extended descriptor prefix; flag bit 7 set; operand $BFA4. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_BF4A:
        db      $04,$00,$81                                                          ; $BF4A
PROGRAM_DESCRIPTOR_HEADER_BF4A_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_BF4A:
        db      $06                     ; $BF4D frame duration
        dw      PROGRAM_IMAGE_B156                  ; $BF4E frame image pointer
        db      $06                     ; $BF50 frame duration
        dw      PROGRAM_IMAGE_B223                  ; $BF51 frame image pointer
        db      $06                     ; $BF53 frame duration
        dw      PROGRAM_IMAGE_B2E5                  ; $BF54 frame image pointer
        db      $06                     ; $BF56 frame duration
        dw      PROGRAM_IMAGE_B223                  ; $BF57 frame image pointer
        db      $00                     ; $BF59 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_BF4A             ; $BF5A restart frame list
PROGRAM_FRAME_LIST_BF4A_END:
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BF5C:
        rst    $08                          ; $BF5C colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BF5D execution token
        dw     XT_SET_OBJECT_MODE_2         ; $BF5F execution token
        dw     XT_LIT                       ; $BF61 execution token
        dw     $FFF5                        ; $BF63 inline word
        dw     XT_LITbyte                   ; $BF65 execution token
        db     $4B                          ; $BF67 inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BF68 execution token
        dw     XT_LIT                       ; $BF6A execution token
        dw     $A017                        ; $BF6C inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $BF6E execution token
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE ; $BF70 execution token
        dw     XT_DRAW_CURRENT_OBJECT       ; $BF72 execution token
        dw     XT_LIT                       ; $BF74 execution token
        dw     $FFC4                        ; $BF76 inline word
        dw     $1D6B                        ; $BF78 execution token
        dw     XT_LIT                       ; $BF7A execution token
        dw     $FFBC                        ; $BF7C inline word
        dw     XT_STORE_CONVERTED_OBJ_WORD_23; $BF7E execution token
        dw     XT_LIT                       ; $BF80 execution token
        dw     $FFE2                        ; $BF82 inline word
        dw     XT_SET_CURRENT_OBJECT_AXIS_B ; $BF84 execution token
        dw     XT_0                         ; $BF86 execution token
        dw     $1C51                        ; $BF88 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $BF8A execution token
        dw     XT_CLEAR_OBJ_WORDS_23_25_27_29; $BF8C execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $BF8E execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BF90 execution token
        dw     XT_RETURN                    ; $BF92 execution token
; Reachable question-round TERSE word; decoded from original ROM bytes.
ROUND_TERSE_BF94:
        rst    $08                          ; $BF94 colon entry
        dw     XT_ENTER_ACTION_TASK         ; $BF95 execution token
        dw     XT_SET_OBJECT_MODE_2         ; $BF97 execution token
        dw     XT_LIT                       ; $BF99 execution token
        dw     $FFA0                        ; $BF9B inline word
        dw     XT_LITbyte                   ; $BF9D execution token
        db     $4F                          ; $BF9F inline byte
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR ; $BFA0 execution token
        dw     XT_LIT                       ; $BFA2 execution token
        dw     $BF4A                        ; $BFA4 inline word
        dw     XT_APPLY_OBJECT_DESCRIPTOR   ; $BFA6 execution token
        dw     XT_LIT                       ; $BFA8 execution token
        dw     $00BE                        ; $BFAA inline word
        dw     XT_STORE_CONVERTED_OBJ_WORD_23; $BFAC execution token
        dw     XT_LIT                       ; $BFAE execution token
        dw     $0090                        ; $BFB0 inline word
        dw     XT_SET_CURRENT_OBJECT_AXIS_A ; $BFB2 execution token
        dw     XT_0                         ; $BFB4 execution token
        dw     XT_SET_OBJECT_FLAGS_0F_10_BIT3; $BFB6 execution token
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5; $BFB8 execution token
        dw     XT_RENDER_CURRENT_OBJECT     ; $BFBA execution token
        dw     XT_WAIT_FOR_CHILD_ACTIONS    ; $BFBC execution token
        dw     XT_CLEAR_TASK_ACTIVE_BIT     ; $BFBE execution token
        dw     XT_RETURN                    ; $BFC0 execution token
ROUND_MESSAGE_ANIMATION_ACTIONS:
        db      $03 ; $BFC2 action count
        dw      $BF5C ; $BFC3 action task
        dw      $BF94 ; $BFC5 action task
        dw      $BEDE ; $BFC7 action task
TERSE_COLON_BFC9:
        rst     $08                             ; $BFC9 colon entry
        dw      XT_LIT                  ; $BFCA _LIT
        dw      $0324                ; $BFCC inline word
        dw      XT_LITbyte              ; $BFCE _LITbyte
        db      $47                  ; $BFD0 inline byte
        dw      XT_LITbyte              ; $BFD1 _LITbyte
        db      $56                  ; $BFD3 inline byte
        dw      XT_LITbyte              ; $BFD4 _LITbyte
        db      $02                  ; $BFD6 inline byte
        dw      XT_SCREEN_INTERCEPT_DRAW_ACTION; $BFD7 execution token
        dw      XT_RETURN               ; $BFD9 _RETURN
TERSE_COLON_BFDB:
        rst     $08                             ; $BFDB colon entry
        dw      XT_0                    ; $BFDC _0
        dw      XT_LITbyte              ; $BFDE _LITbyte
        db      $4F                  ; $BFE0 inline byte
        dw      XT_LIT                  ; $BFE1 _LIT
        dw      $00C8                ; $BFE3 inline word
        dw      XT_LITbyte              ; $BFE5 _LITbyte
        db      $01                  ; $BFE7 inline byte
        dw      XT_SCREEN_INTERCEPT_DRAW_ACTION; $BFE8 execution token
        dw      XT_RETURN               ; $BFEA _RETURN
        db      $B6,$81,$B6,$81,$80,$80,$70,$80,$F6,$81,$C0,$80,$80,$80,$C0,$80 ; $BFEC
        db      $40,$81,$40,$81                                                 ; $BFFC
