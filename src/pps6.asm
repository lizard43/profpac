; Professor Pac-Man program ROM PPS6
; Bank configuration 1, CPU address $6000-$7FFF
; Configuration-1 operator/self-test control, tables and ROM tail.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $6000

        db      $01,$88,$13,$09,$01,$E8,$03,$8D,$03,$FF,$02,$96,$45,$05,$04,$02 ; $6000
        db      $20,$6B,$EA,$44,$8F,$46,$2A,$45,$B8,$02,$25,$01,$98,$E1,$4C,$01 ; $6010
        db      $96,$45,$1E,$44,$8A,$02,$86,$46,$12,$45,$12,$01,$0A,$90,$01,$09 ; $6020
        db      $01,$88,$13,$09,$01,$E8,$03,$8D,$03,$FF,$02,$96,$45,$05,$04,$04 ; $6030
        db      $20,$6B,$20,$2B,$EA,$44,$8F,$46,$2A,$45,$12,$01,$09,$25,$01,$98 ; $6040
        db      $E1,$4C,$01,$96,$45,$34,$44,$1E,$44,$FA,$44,$2A,$01,$25,$01,$98 ; $6050
        db      $E1,$F7,$5D,$2C,$49,$FD,$00                                     ; $6060
TERSE_COLON_6067:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $E198
        dw      CFG1_ALIAS_ZERO_XT      ; $6075 ALIAS_ZERO
        dw      XT_LOOP
        dw      XT_LIT
        dw      $E196
        dw      CFG1_ALIAS_ZERO_XT      ; $607D ALIAS_ZERO
        dw      CFG1_DISPLAY_SCORE_INDEX_XT
        dw      XT_RETURN
        db      $0F,$63,$69,$72,$63,$75,$69,$74,$72,$79,$20,$74,$65,$73,$74,$73 ; $6083
        db      $11,$76,$69,$64,$65,$6F,$20,$74,$65,$73,$74,$2F,$61,$64,$6A,$75 ; $6093
        db      $73,$74,$10,$61,$75,$64,$69,$6F,$2F,$6D,$65,$63,$68,$61,$6E,$69 ; $60A3
        db      $63,$61,$6C,$0A,$73,$74,$61,$74,$69,$73,$74,$69,$63,$73,$0D,$67 ; $60B3
        db      $61,$6D,$65,$20,$73,$65,$74,$74,$69,$6E,$67,$73,$83,$60,$93,$60 ; $60C3
        db      $A5,$60,$B6,$60,$C1,$60,$09,$72,$61,$6D,$20,$74,$65,$73,$74,$73 ; $60D3
        db      $09,$72,$6F,$6D,$20,$74,$65,$73,$74,$73,$14,$31,$36,$20,$63,$6F ; $60E3
        db      $6C,$6F,$72,$20,$62,$6F,$61,$72,$64,$20,$74,$65,$73,$74,$73,$0F ; $60F3
        db      $63,$6F,$6E,$74,$69,$6E,$75,$6F,$75,$73,$20,$74,$65,$73,$74,$ED ; $6103
        db      $60,$D9,$60,$E3,$60,$02,$61,$0B,$63,$72,$6F,$73,$73,$2D,$68,$61 ; $6113
        db      $74,$63,$68,$0A,$63,$6F,$6C,$6F,$72,$2D,$62,$61,$72,$73,$0B,$67 ; $6123
        db      $72,$65,$79,$20,$6C,$65,$76,$65,$6C,$73,$06,$70,$75,$72,$69,$74 ; $6133
        db      $79,$1A,$61,$26,$61,$31,$61,$3D,$61,$06,$73,$6F,$75,$6E,$64,$73 ; $6143
        db      $08,$73,$77,$69,$74,$63,$68,$65,$73,$07,$64,$65,$76,$69,$63,$65 ; $6153
        db      $73,$4C,$61,$53,$61,$5C,$61,$11,$74,$69,$6D,$65,$20,$69,$6E,$64 ; $6163
        db      $65,$78,$20,$31,$2D,$70,$6C,$79,$72,$11,$74,$69,$6D,$65,$20,$69 ; $6173
        db      $6E,$64,$65,$78,$20,$32,$2D,$70,$6C,$79,$72,$0B,$73,$63,$6F,$72 ; $6183
        db      $65,$20,$69,$6E,$64,$65,$78,$10,$63,$6C,$65,$61,$72,$20,$73,$74 ; $6193
        db      $61,$74,$69,$73,$74,$69,$63,$73,$6A,$61,$7C,$61,$8E,$61,$9A,$61 ; $61A3
        db      $0C,$63,$6C,$65,$61,$72,$20,$31,$2D,$70,$6C,$79,$72,$0C,$63,$6C ; $61B3
        db      $65,$61,$72,$20,$32,$2D,$70,$6C,$79,$72,$0B,$63,$6C,$65,$61,$72 ; $61C3
        db      $20,$73,$63,$6F,$72,$65,$B3,$61,$C0,$61,$CD,$61,$09,$63,$6F,$69 ; $61D3
        db      $6E,$63,$6E,$74,$72,$31,$09,$63,$6F,$69,$6E,$63,$6E,$74,$72,$32 ; $61E3
        db      $05,$6C,$65,$64,$20,$31,$05,$6C,$65,$64,$20,$32,$0C,$6C,$65,$66 ; $61F3
        db      $74,$20,$6C,$61,$6D,$70,$20,$61,$20,$0C,$6C,$65,$66,$74,$20,$6C ; $6203
        db      $61,$6D,$70,$20,$62,$20,$0C,$6C,$65,$66,$74,$20,$6C,$61,$6D,$70 ; $6213
        db      $20,$63,$20,$0D,$72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$61 ; $6223
        db      $20,$0D,$72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$63,$20,$0D ; $6233
        db      $72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$62,$20,$DF,$61,$E9 ; $6243
        db      $61,$F3,$61,$F9,$61,$FF,$61,$0C,$62,$19,$62,$26,$62,$42,$62,$34 ; $6253
        db      $62,$0B,$77,$72,$69,$74,$65,$20,$6D,$6F,$64,$65,$73,$09,$69,$6E ; $6263
        db      $74,$65,$72,$63,$65,$70,$74,$64,$62,$70,$62,$0F,$73,$75,$70,$65 ; $6273
        db      $72,$20,$67,$61,$6D,$65,$20,$63,$61,$72,$64,$08,$31,$36,$6B,$20 ; $6283
        db      $63,$61,$72,$64,$7E,$62,$8E,$62,$0A,$73,$63,$72,$65,$65,$6E,$20 ; $6293
        db      $72,$61,$6D,$0B,$73,$63,$72,$61,$74,$63,$68,$20,$70,$61,$64,$0D ; $62A3
        db      $77,$72,$69,$74,$65,$20,$70,$72,$6F,$74,$65,$63,$74,$9B,$62,$A6 ; $62B3
        db      $62,$B2,$62,$0E,$73,$74,$61,$72,$74,$20,$6E,$65,$77,$20,$74,$65 ; $62C3
        db      $73,$74,$16,$63,$6F,$6E,$74,$69,$6E,$75,$65,$20,$70,$72,$65,$76 ; $62D3
        db      $69,$6F,$75,$73,$20,$74,$65,$73,$74,$C6,$62,$D5,$62,$09,$66,$72 ; $62E3
        db      $65,$65,$20,$70,$6C,$61,$79,$0C,$73,$68,$69,$6C,$6C,$20,$73,$6F ; $62F3
        db      $75,$6E,$64,$73,$0A,$2D,$2D,$64,$65,$66,$61,$75,$6C,$74,$73,$0B ; $6303
        db      $64,$6F,$6F,$72,$31,$2D,$63,$6F,$2F,$63,$72,$0B,$64,$6F,$6F,$72 ; $6313
        db      $32,$2D,$63,$6F,$2F,$63,$72,$0B,$62,$6F,$6E,$75,$73,$20,$65,$76 ; $6323
        db      $65,$72,$79,$07,$23,$66,$72,$75,$69,$74,$73,$0D,$73,$74,$61,$72 ; $6333
        db      $74,$69,$6E,$67,$20,$64,$69,$66,$66,$10,$69,$6E,$63,$72,$65,$6D ; $6343
        db      $65,$6E,$74,$61,$6C,$20,$64,$69,$66,$66,$FA,$62,$F0,$62,$12,$63 ; $6353
        db      $1E,$63,$36,$63,$2A,$63,$3E,$63,$4C,$63,$07,$63,$CF,$60,$12,$61 ; $6363
        db      $44,$61,$64,$61,$AB,$61,$5D,$63,$50,$62,$D9,$61,$7A,$62,$C0,$62 ; $6373
        db      $97,$62,$EC,$62                                                 ; $6383
TERSE_COLON_6387:
        rst     $08
        dw      $47DC                ; $6388 execution token $47DC
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0C,$20,$20,$20,$20,$20,$73,$6F,$75,$6E,$64,$73,$20             ; $6390 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $0B
        dw      CFG1_XT_DIAG_STORE_FEA8
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0B,$32,$20,$63,$68,$61,$6E,$6E,$65,$6C,$73,$20                 ; $63AC counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $13,$33,$20,$6E,$6F,$74,$65,$73,$20,$70,$65,$72,$20,$63,$68,$61,$6E,$6E,$65,$6C ; $63C4 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      $451A                ; $63DA execution token $451A
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $10,$61,$74,$20,$65,$71,$75,$61,$6C,$20,$76,$6F,$6C,$75,$6D,$65,$73 ; $63E4 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $08
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_BARRAY
        dw      $4000
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_I
        dw      XT_LITbyte
        db      $10
        dw      XT_plus
        dw      XT_OUTP
        dw      XT_I
        dw      XT_LITbyte
        db      $50
        dw      XT_plus
        dw      XT_OUTP
        dw      XT_LOOP
        dw      XT_LITbyte
        db      $41
        dw      XT_LITbyte
        db      $50
        dw      XT_OUTP
        dw      XT_LIT
        dw      $0500
        dw      $46E7                ; $6428 execution token $46E7
        dw      $492C                ; $642A execution token $492C
        dw      CFG1_SELFTEST_HARDWARE_RESET_XT ; $642C SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
NATIVE_6430:
        exx                             ; $6430
        pop bc                          ; $6431
        in d,(c)                        ; $6432
        ld b,$00                        ; $6434
        ld hl,$fee4                     ; $6436
        add hl,bc                       ; $6439
        ld e,(hl)                       ; $643A
        ld (hl),d                       ; $643B
        ld a,d                          ; $643C
        xor e                           ; $643D
        jp nz,L6448                     ; $643E
        ld hl,$0000                     ; $6441
        push hl                         ; $6444
        jp L644D                        ; $6445
L6448:
        ld e,$00                        ; $6448
        push de                         ; $644A
        ld d,a                          ; $644B
        push de                         ; $644C
L644D:
        exx                             ; $644D
        jp (iy)                         ; $644E
TERSE_COLON_6450:
        rst     $08
        dw      XT_LIT
        dw      $0080
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6462
        dw      XT_LITbyte
        db      $04
        dw      XT_BRANCH
        dw      L6465
L6462:
        dw      XT_LITbyte
        db      $05
L6465:
        dw      $4D7F                ; $6465 execution token $4D7F
        dw      XT_RETURN
TERSE_COLON_6469:
        rst     $08
        dw      NATIVE_6430
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L64A3
        dw      XT_LITbyte
        db      $08
        dw      XT_0
        dw      XT_DO
        dw      XT_SWAP
        dw      XT_2slash
        dw      XT_SWAP
        dw      XT_2slash
        dw      XT_DUP
        dw      XT_LIT
        dw      $0080
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6499
        dw      XT_OVER
        dw      TERSE_COLON_6450
        dw      XT_LIT
        dw      $0200
        dw      XT_BRANCH
        dw      L649D
L6499:
        dw      XT_LIT
        dw      $0700
L649D:
        dw      $4408                ; $649D execution token $4408
        dw      XT_LOOP
        dw      XT_2DROP
L64A3:
        dw      XT_RETURN
TERSE_COLON_64A5:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_0
        dw      XT_DO
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_SWAP
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $0700
        dw      XT_plus
        dw      $4413                ; $64BD execution token $4413
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_64C3:
        rst     $08
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_INP
        dw      XT_SWAB
        dw      XT_LITbyte
        db      $08
        dw      XT_0
        dw      XT_DO
        dw      XT_2slash
        dw      XT_DUP
        dw      TERSE_COLON_6450
        dw      XT_LIT
        dw      $0200
        dw      $4408                ; $64DF execution token $4408
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_RETURN
TERSE_COLON_64E7:
        rst     $08
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_LITbyte
        db      $10
        dw      TERSE_COLON_64C3
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_64C3
        dw      XT_LITbyte
        db      $13
        dw      TERSE_COLON_64C3
        dw      XT_RETURN
TERSE_COLON_64FF:
        rst     $08
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_LITbyte
        db      $10
        dw      TERSE_COLON_6469
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_6469
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_LITbyte
        db      $13
        dw      TERSE_COLON_6469
        dw      XT_RETURN
TERSE_COLON_6529:
        rst     $08
        dw      $47DC                ; $652A execution token $47DC
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_BARRAY
        dw      $FEE4
        dw      XT_LITbyte
        db      $10
        dw      CFG1_XT_BFILL           ; $6538 _BFILL
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $0C,$69,$6E,$70,$75,$74,$20,$70,$6F,$72,$74,$73,$20             ; $6540 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_Aquote
        db      $04,$70,$6F,$72,$74                                             ; $6557 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      XT_Aquote
        db      $0D,$20,$20,$20,$20,$20,$20,$20,$64,$65,$76,$69,$63,$65         ; $6564 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $10
        dw      $4576                ; $657B execution token $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$20,$20                                                     ; $6583 counted string
        dw      XT_Aquote
        db      $02,$20,$20                                                     ; $6588 counted string
        dw      XT_Aquote
        db      $02,$32,$70                                                     ; $658D counted string
        dw      XT_Aquote
        db      $02,$31,$70                                                     ; $6592 counted string
        dw      XT_Aquote
        db      $02,$73,$6C                                                     ; $6597 counted string
        dw      XT_Aquote
        db      $02,$74,$73                                                     ; $659C counted string
        dw      XT_Aquote
        db      $02,$63,$32                                                     ; $65A1 counted string
        dw      XT_Aquote
        db      $02,$63,$31                                                     ; $65A6 counted string
        dw      TERSE_COLON_64A5
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $11
        dw      $4576                ; $65B4 execution token $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$20,$20                                                     ; $65BC counted string
        dw      XT_Aquote
        db      $02,$72,$63                                                     ; $65C1 counted string
        dw      XT_Aquote
        db      $02,$72,$62                                                     ; $65C6 counted string
        dw      XT_Aquote
        db      $02,$72,$61                                                     ; $65CB counted string
        dw      XT_Aquote
        db      $02,$20,$20                                                     ; $65D0 counted string
        dw      XT_Aquote
        db      $02,$6C,$63                                                     ; $65D5 counted string
        dw      XT_Aquote
        db      $02,$6C,$62                                                     ; $65DA counted string
        dw      XT_Aquote
        db      $02,$6C,$61                                                     ; $65DF counted string
        dw      TERSE_COLON_64A5
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $13
        dw      $4576                ; $65ED execution token $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$73,$38                                                     ; $65F5 counted string
        dw      XT_Aquote
        db      $02,$73,$37                                                     ; $65FA counted string
        dw      XT_Aquote
        db      $02,$73,$36                                                     ; $65FF counted string
        dw      XT_Aquote
        db      $02,$72,$6D                                                     ; $6604 counted string
        dw      XT_Aquote
        db      $02,$62,$70                                                     ; $6609 counted string
        dw      XT_Aquote
        db      $02,$6C,$6B                                                     ; $660E counted string
        dw      XT_Aquote
        db      $02,$72,$73                                                     ; $6613 counted string
        dw      XT_Aquote
        db      $02,$63,$74                                                     ; $6618 counted string
        dw      TERSE_COLON_64A5
        dw      TERSE_COLON_64E7
L661F:
        dw      TERSE_COLON_64FF
        dw      $45FB                ; $6621 execution token $45FB
        dw      XT_0BRANCH
        dw      L661F
        dw      XT_LITbyte
        db      $40
        dw      XT_0
        dw      XT_DO
        dw      TERSE_COLON_64FF
        dw      XT_LOOP
        dw      $45FB                ; $6632 execution token $45FB
        dw      XT_0BRANCH
        dw      L661F
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      $4911                ; $663A execution token $4911
        dw      XT_RETURN
TERSE_COLON_663E:
        rst     $08
        dw      XT_LIT
        dw      $0400
        dw      $46E7                ; $6643 execution token $46E7
        dw      XT_0
        dw      XT_LIT
        dw      $0100
        dw      XT_0
        dw      XT_DO
        dw      $43B7                ; $664F execution token $43B7
        dw      $432E                ; $6651 execution token $432E
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6660
        dw      XT_1plus
        dw      XT_LEAVE
L6660:
        dw      XT_LOOP
        dw      XT_RETURN
NATIVE_6664:
        exx                             ; $6664
        pop bc                          ; $6665
        in a,(c)                        ; $6666
        exx                             ; $6668
        jp (iy)                         ; $6669
TERSE_COLON_666B:
        rst     $08
        dw      XT_LIT
        dw      $0600
        dw      $46E7                ; $6670 execution token $46E7
L6672:
        dw      XT_DUP
        dw      NATIVE_6664
        dw      TERSE_COLON_663E
        dw      XT_OVER
        dw      XT_LIT
        dw      $00FF
        dw      XT_AND
        dw      NATIVE_6664
        dw      XT_minusDUP
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L668C
        dw      TERSE_COLON_663E
L668C:
        dw      XT_0BRANCH
        dw      L6672
        dw      XT_DROP
        dw      XT_LIT
        dw      $0600
        dw      $46E7                ; $6696 execution token $46E7
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_669C:
        rst     $08
        dw      XT_LIT
        dw      $0114
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66A5:
        rst     $08
        dw      XT_LIT
        dw      $0214
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66AE:
        rst     $08
        dw      XT_LIT
        dw      $0414
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66B7:
        rst     $08
        dw      XT_LIT
        dw      $0814
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66C0:
        rst     $08
        dw      XT_LIT
        dw      $0115
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66C9:
        rst     $08
        dw      XT_LIT
        dw      $0215
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66D2:
        rst     $08
        dw      XT_LIT
        dw      $0415
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66DB:
        rst     $08
        dw      XT_LIT
        dw      $1015
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66E4:
        rst     $08
        dw      XT_LIT
        dw      $2015
        dw      TERSE_COLON_666B
        dw      XT_RETURN
TERSE_COLON_66ED:
        rst     $08
        dw      XT_LIT
        dw      $4015
        dw      TERSE_COLON_666B
        dw      XT_RETURN
        db      $09,$20,$20,$20,$71,$75,$65,$73,$74,$73                         ; $66F6
TERSE_COLON_6700:
        rst     $08
        dw      $4A30                ; $6701 execution token $4A30
L6703:
        dw      $4A4E                ; $6703 execution token $4A4E
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6703
        dw      XT_RETURN
TERSE_COLON_6712:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_LITbyte
        db      $06
        dw      $4A0D                ; $6719 execution token $4A0D
        dw      CFG1_XT_DIAG_STORE_FEA8_05
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $66F6
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F3
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1F3
        dw      CFG1_ALIAS_SBbang_XT    ; $6733 ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6739:
        rst     $08
        dw      $4A1C                ; $673A execution token $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F2
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1F2
        dw      CFG1_ALIAS_SBbang_XT    ; $674A ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6750:
        rst     $08
        dw      $4A1C                ; $6751 execution token $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F1
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1F1
        dw      CFG1_ALIAS_SBbang_XT    ; $6761 ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6767:
        rst     $08
        dw      $4A1C                ; $6768 execution token $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1EE
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1EE
        dw      CFG1_ALIAS_SBbang_XT    ; $6778 ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_677E:
        rst     $08
        dw      $4A1C                ; $677F execution token $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F9
        dw      XT_Bat
        dw      XT_LIT
        dw      $E1FB
        dw      XT_Bat
        dw      $4B19                ; $678F execution token $4B19
        dw      $4B79                ; $6791 execution token $4B79
        dw      XT_LIT
        dw      $E1F6
        dw      CFG1_ALIAS_bang_XT      ; $6797 ALIAS_bang
        dw      XT_LIT
        dw      $E1FB
        dw      CFG1_ALIAS_SBbang_XT    ; $679D ALIAS_SBbang
        dw      XT_LIT
        dw      $E1F9
        dw      CFG1_ALIAS_SBbang_XT    ; $67A3 ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_67A9:
        rst     $08
        dw      $4A1C                ; $67AA execution token $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F8
        dw      XT_Bat
        dw      XT_LIT
        dw      $E1FA
        dw      XT_Bat
        dw      $4B19                ; $67BA execution token $4B19
        dw      $4B79                ; $67BC execution token $4B79
        dw      XT_LIT
        dw      $E1F4
        dw      CFG1_ALIAS_bang_XT      ; $67C2 ALIAS_bang
        dw      XT_LIT
        dw      $E1FA
        dw      CFG1_ALIAS_SBbang_XT    ; $67C8 ALIAS_SBbang
        dw      XT_LIT
        dw      $E1F8
        dw      CFG1_ALIAS_SBbang_XT    ; $67CE ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_67D4:
        rst     $08
        dw      CFG1_XT_DIAG_STORE_FEA8_05
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F9
        dw      XT_Bat
        dw      $4A45                ; $67E1 execution token $4A45
        dw      XT_LIT
        dw      $401C
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $E1FB
        dw      XT_Bat
        dw      $4A45                ; $67EF execution token $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F8
        dw      XT_Bat
        dw      $4A45                ; $67FB execution token $4A45
        dw      XT_LIT
        dw      $401C
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $E1FA
        dw      XT_Bat
        dw      $4A45                ; $6809 execution token $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1EE
        dw      XT_Bat
        dw      $4A45                ; $6815 execution token $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $66F6
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F3
        dw      XT_Bat
        dw      $4A45                ; $6829 execution token $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F2
        dw      XT_Bat
        dw      $4A45                ; $6835 execution token $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F1
        dw      XT_Bat
        dw      $4A45                ; $6841 execution token $4A45
        dw      CFG1_XT_DIAG_STORE_FEA8_0A
        dw      XT_RETURN
TERSE_COLON_6847:
        rst     $08
        dw      $446A                ; $6848 execution token $446A
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      $46A8                ; $684C execution token $46A8
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L685C
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
L685C:
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $636F
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $4034
        dw      XT_Bat
        dw      XT_2splat
        dw      XT_0
        dw      XT_DO
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L6882
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
L6882:
        dw      XT_DUP
        dw      XT_I
        dw      XT_plus
        dw      XT_at
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $02
        dw      XT_plusLOOP
        dw      XT_DROP
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L68A3
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
L68A3:
        dw      XT_LIT
        dw      $FEA8
        dw      XT_Bat
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      XT_LITbyte
        db      $10
        dw      XT_INP
        dw      XT_LITbyte
        db      $04
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L68C1
        dw      XT_LIT
        dw      $4028
        dw      XT_BRANCH
        dw      L68DE
L68C1:
        dw      XT_LIT
        dw      $FEAA
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L68D5
        dw      XT_LIT
        dw      $402D
        dw      XT_BRANCH
        dw      L68DE
L68D5:
        dw      XT_Aquote
        db      $06,$72,$65,$74,$75,$72,$6E                                     ; $68D7 counted string
L68DE:
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_STORE_FEA8
        dw      XT_RETURN
TERSE_COLON_68E4:
        rst     $08
        dw      XT_LIT
        dw      $FEAC
        dw      XT_SBbang
        dw      XT_LIT
        dw      $0340
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L68FB
        dw      XT_2splat
L68FB:
        dw      XT_RETURN
TERSE_COLON_68FD:
        rst     $08
        dw      XT_BARRAY
        dw      $4034
        dw      XT_Bat
        dw      XT_1plus
        dw      XT_LIT
        dw      $FEAB
        dw      XT_SBbang
L690C:
        dw      XT_DUP
        dw      XT_LIT
        dw      $FEAC
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L6920
        dw      XT_2splat
L6920:
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $0340
        dw      XT_star
        dw      XT_LIT
        dw      $FE9F
        dw      XT_plusbang
L6933:
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      $4782                ; $6935 execution token $4782
        dw      XT_LIT
        dw      $0500
        dw      $46E7                ; $693B execution token $46E7
L693D:
        dw      $432E                ; $693D execution token $432E
        dw      $43B7                ; $693F execution token $43B7
        dw      XT_LITbyte
        db      $13
        dw      XT_AND
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L693D
        dw      XT_DUP
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6961
        dw      XT_DROP
        dw      XT_1
        dw      XT_1
        dw      XT_BRANCH
        dw      L69CE
L6961:
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      CFG1_XT_DIAG_DRAW_THREE_SPACES
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_LITbyte
        db      $01
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L69AC
        dw      XT_1minus
        dw      XT_DUP
        dw      XT_0less
        dw      XT_0BRANCH
        dw      L6994
        dw      XT_DROP
        dw      XT_LIT
        dw      $FEAB
        dw      XT_Bat
        dw      XT_1minus
        dw      XT_0
        dw      XT_1
        dw      XT_BRANCH
        dw      L69A8
L6994:
        dw      TERSE_COLON_68E4
        dw      XT_LIT
        dw      $FE9F
        dw      XT_at
        dw      XT_SWAP
        dw      XT_minussign
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      XT_0
L69A8:
        dw      XT_BRANCH
        dw      L69CE
L69AC:
        dw      XT_1plus
        dw      XT_LIT
        dw      $FEAB
        dw      XT_Bat
        dw      XT_MOD
        dw      XT_DUP
        dw      XT_0BRANCH
        dw      L69CA
        dw      TERSE_COLON_68E4
        dw      XT_LIT
        dw      $FE9F
        dw      XT_plusbang
        dw      XT_0
        dw      XT_BRANCH
        dw      L69CE
L69CA:
        dw      XT_0
        dw      XT_1
L69CE:
        dw      XT_0BRANCH
        dw      L6933
        dw      XT_0BRANCH
        dw      L690C
        dw      XT_RETURN
TERSE_COLON_69D8:
        rst     $08
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      CFG1_XT_DIAG_DRAW_THREE_SPACES
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_0BRANCH
        dw      L69ED
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LIT
        dw      $4020
        dw      XT_BRANCH
        dw      L69F3
L69ED:
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      XT_LIT
        dw      $4024
L69F3:
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_STORE_FEA8_05
        dw      XT_RETURN
TERSE_COLON_69F9:
        rst     $08
        dw      XT_0lessFRAME
L69FC:
        dw      XT_LIT
        dw      $0500
        dw      $46E7                ; $6A00 execution token $46E7
        dw      $432E                ; $6A02 execution token $432E
        dw      XT_DUP
        dw      XT_LITbyte
        db      $03
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L6A1E
        dw      XT_DUP
        dw      XT_LITbyte
        db      $01
        dw      XT_AND
        dw      XT_DUP
        dw      TERSE_COLON_69D8
        dw      XT_1PARAMat
        dw      CFG1_ALIAS_SBbang_XT    ; $6A1C ALIAS_SBbang
L6A1E:
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L69FC
        dw      XT_1FRAMEgt
        dw      XT_RETURN
TERSE_COLON_6A2B:
        rst     $08
        dw      XT_DUP
        dw      XT_Bat
        dw      TERSE_COLON_69D8
        dw      TERSE_COLON_69F9
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6A38:
        rst     $08
        dw      $4770                ; $6A39 execution token $4770
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_6847
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $08,$64,$65,$76,$69,$63,$65,$73,$20                             ; $6A4A counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_0
L6A57:
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      CFG1_XT_DIAG_DRAW_THREE_SPACES
        dw      XT_CASES
        dw      $6A84                ; $6A6C CASES table end
        dw      TERSE_COLON_669C
        dw      TERSE_COLON_66A5
        dw      TERSE_COLON_66AE
        dw      TERSE_COLON_66B7
        dw      TERSE_COLON_66C0
        dw      TERSE_COLON_66C9
        dw      TERSE_COLON_66D2
        dw      TERSE_COLON_66DB
        dw      TERSE_COLON_66E4
        dw      TERSE_COLON_66ED
        dw      XT_1
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      $4782                ; $6A86 execution token $4782
        dw      XT_0BRANCH
        dw      L6A57
        dw      XT_DROP
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      $4911                ; $6A90 execution token $4911
        dw      XT_RETURN
TERSE_COLON_6A94:
        rst     $08
        dw      XT_LIT
        dw      $E1F0
        dw      TERSE_COLON_6A2B
        dw      XT_RETURN
TERSE_COLON_6A9D:
        rst     $08
        dw      XT_LIT
        dw      $E1EF
        dw      TERSE_COLON_6A2B
        dw      XT_RETURN
TERSE_COLON_6AA6:
        rst     $08
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      $E1EF
        dw      XT_Bat
        dw      TERSE_COLON_69D8
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      FREE_PLAY_FLAG_ADDR
        dw      XT_Bat
        dw      TERSE_COLON_69D8
        dw      TERSE_COLON_67D4
        dw      XT_RETURN
TERSE_COLON_6AC3:
        rst     $08
        dw      XT_READ_AND_VALIDATE_CONFIGURATION
        dw      TERSE_COLON_6AA6
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      $4698                ; $6ACA execution token $4698
        dw      XT_LITbyte
        db      $0A
        dw      CFG1_XT_DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $03,$73,$65,$74                                                 ; $6AD3 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $1000
        dw      $46E7                ; $6ADD execution token $46E7
        dw      $4698                ; $6ADF execution token $4698
        dw      CFG1_XT_DIAG_DRAW_THREE_SPACES
        dw      XT_0
        dw      CFG1_XT_DIAG_STORE_FEA8_0A
        dw      XT_RETURN
TERSE_COLON_6AE9:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6AEE:
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6B0C                ; $6B02 CASES table end
        dw      TERSE_COLON_6387
        dw      TERSE_COLON_6529
        dw      TERSE_COLON_6A38
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6AEE
        dw      XT_DROP
        dw      $4911                ; $6B12 execution token $4911
        dw      XT_RETURN
TERSE_COLON_6B16:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      XT_0
L6B1D:
        dw      XT_LITbyte
        db      $08
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $08
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6B39                ; $6B31 CASES table end
        dw      CFG1_WRITE_MODES_CIRCUIT_TEST_XT
        dw      CFG1_INTERCEPT_CIRCUIT_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6B1D
        dw      XT_DROP
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      $4911                ; $6B41 execution token $4911
        dw      XT_RETURN
TERSE_COLON_6B45:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6B4A:
        dw      CFG1_USE_32K_ROM_CARD_LAYOUT_XT
        dw      XT_0BRANCH
        dw      L6B58
        dw      CFG1_ROM_32K_CARD_TEST_XT
        dw      XT_1plus
        dw      XT_BRANCH
        dw      L6B74
L6B58:
        dw      XT_LITbyte
        db      $0A
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $0A
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      L6B74                ; $6B6C CASES table end
        dw      CFG1_SUPER_GAME_CARD_ROM_TEST_XT
        dw      CFG1_EPROM_16K_CARD_TEST_XT
        dw      XT_1
L6B74:
        dw      XT_0BRANCH
        dw      L6B4A
        dw      XT_DROP
        dw      $4911                ; $6B7A execution token $4911
        dw      XT_RETURN
TERSE_COLON_6B7E:
        rst     $08
        dw      XT_LIT
        dw      $E1D9
        dw      CFG1_ALIAS_BONE_XT      ; $6B83 ALIAS_BONE
L6B85:
        dw      XT_LIT
        dw      $FEAA
        dw      XT_BONE
        dw      $4828                ; $6B8B execution token $4828
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C15
        dw      XT_LIT
        dw      $4000
        dw      $46E7                ; $6B97 execution token $46E7
        dw      $4770                ; $6B99 execution token $4770
        dw      XT_LITbyte
        db      $08
        dw      $47BA                ; $6B9E execution token $47BA
        dw      CFG1_WRITE_MODES_CIRCUIT_TEST_XT
        dw      CFG1_INTERCEPT_CIRCUIT_TEST_XT
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      XT_LITbyte
        db      $09
        dw      $47BA                ; $6BA9 execution token $47BA
        dw      CFG1_SCREEN_RAM_TEST_XT
        dw      CFG1_SCRATCHPAD_RAM_TEST_XT
        dw      CFG1_WRITE_PROTECT_RAM_TEST_XT
        dw      CFG1_USE_32K_ROM_CARD_LAYOUT_XT
        dw      XT_0BRANCH
        dw      L6BBD
        dw      CFG1_ROM_32K_CARD_TEST_XT
        dw      XT_BRANCH
        dw      L6BC1
L6BBD:
        dw      CFG1_SUPER_GAME_CARD_ROM_TEST_XT
        dw      CFG1_EPROM_16K_CARD_TEST_XT
L6BC1:
        dw      CFG1_VIDEO_CROSSHATCH_TEST_XT
        dw      CFG1_VIDEO_COLOR_BARS_TEST_XT
        dw      CFG1_VIDEO_GREY_LEVELS_TEST_XT
        dw      CFG1_VIDEO_PURITY_TEST_XT
        dw      XT_LITbyte
        db      $03
        dw      $47BA                ; $6BCC execution token $47BA
        dw      TERSE_COLON_6387
        dw      TERSE_COLON_6529
        dw      $4770                ; $6BD2 execution token $4770
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_6847
        dw      XT_LIT
        dw      $FEAC
        dw      XT_BZERO
        dw      $4792                ; $6BDF execution token $4792
        dw      $4782                ; $6BE1 execution token $4782
        dw      TERSE_COLON_669C
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66A5
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66AE
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66B7
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66C0
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66C9
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66D2
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66DB
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66E4
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      TERSE_COLON_66ED
        dw      CFG1_XT_DIAG_CLEAR_FIELD_AND_ADVANCE
        dw      XT_LIT
        dw      $E1D7
        dw      CFG1_ALIAS_1plusbang_XT ; $6C0F ALIAS_1plusbang
        dw      XT_BRANCH
        dw      L6B85
L6C15:
        dw      XT_RETURN
TERSE_COLON_6C17:
        rst     $08
        dw      XT_LIT
        dw      $E1D7
        dw      CFG1_ALIAS_ZERO_XT      ; $6C1C ALIAS_ZERO
        dw      XT_LIT
        dw      $E1DB
        dw      CFG1_ALIAS_ZERO_XT      ; $6C22 ALIAS_ZERO
        dw      XT_LIT
        dw      $E1DA
        dw      CFG1_ALIAS_BZERO_XT     ; $6C28 ALIAS_BZERO
        dw      TERSE_COLON_6B7E
        dw      XT_RETURN
TERSE_COLON_6C2E:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6C33:
        dw      XT_LITbyte
        db      $0B
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $0B
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6C4F                ; $6C47 CASES table end
        dw      TERSE_COLON_6C17
        dw      TERSE_COLON_6B7E
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C33
        dw      XT_DROP
        dw      $4911                ; $6C55 execution token $4911
        dw      XT_RETURN
TERSE_COLON_6C59:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6C5E:
        dw      XT_LITbyte
        db      $09
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $09
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6C7C                ; $6C72 CASES table end
        dw      CFG1_SCREEN_RAM_TEST_XT
        dw      CFG1_SCRATCHPAD_RAM_TEST_XT
        dw      CFG1_WRITE_PROTECT_RAM_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C5E
        dw      XT_DROP
        dw      $4911                ; $6C82 execution token $4911
        dw      XT_RETURN
TERSE_COLON_6C86:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6C8B:
        dw      XT_1
        dw      TERSE_COLON_6847
        dw      XT_1
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6CA9                ; $6C9D CASES table end
        dw      TERSE_COLON_6B16
        dw      TERSE_COLON_6C59
        dw      TERSE_COLON_6B45
        dw      TERSE_COLON_6C2E
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C8B
        dw      XT_DROP
        dw      $4911                ; $6CAF execution token $4911
        dw      XT_RETURN
TERSE_COLON_6CB3:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6CB8:
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6CD8                ; $6CCC CASES table end
        dw      CFG1_VIDEO_CROSSHATCH_TEST_XT
        dw      CFG1_VIDEO_COLOR_BARS_TEST_XT
        dw      CFG1_VIDEO_GREY_LEVELS_TEST_XT
        dw      CFG1_VIDEO_PURITY_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6CB8
        dw      XT_DROP
        dw      $4911                ; $6CDE execution token $4911
        dw      XT_RETURN
TERSE_COLON_6CE2:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6CE7:
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6D05                ; $6CFB CASES table end
        dw      CFG1_CLEAR_ONE_PLAYER_TIME_INDEX_XT
        dw      CFG1_CLEAR_TWO_PLAYER_TIME_INDEX_XT
        dw      TERSE_COLON_6067
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6CE7
        dw      XT_DROP
        dw      $4911                ; $6D0B execution token $4911
        dw      XT_RETURN
TERSE_COLON_6D0F:
        rst     $08
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_0
L6D14:
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_6847
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6D34                ; $6D28 CASES table end
        dw      CFG1_DISPLAY_ONE_PLAYER_TIME_INDEX_XT
        dw      CFG1_DISPLAY_TWO_PLAYER_TIME_INDEX_XT
        dw      CFG1_DISPLAY_SCORE_INDEX_XT
        dw      TERSE_COLON_6CE2
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6D14
        dw      XT_DROP
        dw      $4911                ; $6D3A execution token $4911
        dw      XT_RETURN
TERSE_COLON_6D3E:
        rst     $08
        dw      $4770                ; $6D3F execution token $4770
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_6847
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $15,$70,$72,$6F,$67,$72,$61,$6D,$6D,$61,$62,$6C,$65,$20,$6F,$70,$74,$69,$6F,$6E,$73,$20 ; $6D50 counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_6AA6
        dw      XT_0
L6D6C:
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      CFG1_XT_DIAG_DRAW_THREE_SPACES
        dw      XT_CASES
        dw      $6D97                ; $6D81 CASES table end
        dw      TERSE_COLON_6A9D
        dw      TERSE_COLON_6A94
        dw      TERSE_COLON_677E
        dw      TERSE_COLON_67A9
        dw      TERSE_COLON_6767
        dw      TERSE_COLON_6712
        dw      TERSE_COLON_6739
        dw      TERSE_COLON_6750
        dw      TERSE_COLON_6AC3
        dw      XT_1
        dw      CFG1_XT_DIAG_TEXT_POSITION_0200
        dw      $4782                ; $6D99 execution token $4782
        dw      XT_0BRANCH
        dw      L6D6C
        dw      XT_DROP
        dw      $4911                ; $6DA1 execution token $4911
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      XT_RETURN
TERSE_COLON_6DA7:
        rst     $08
L6DA8:
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      TERSE_COLON_6847
        dw      TERSE_COLON_68FD
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_CASES
        dw      $6DC9                ; $6DBB CASES table end
        dw      TERSE_COLON_6C86
        dw      TERSE_COLON_6CB3
        dw      TERSE_COLON_6AE9
        dw      TERSE_COLON_6D0F
        dw      TERSE_COLON_6D3E
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6DA8
        dw      XT_DROP
        dw      XT_RETURN
INITIAL_THREAD_WORD:
        rst     $08
INITIAL_THREAD:
        dw      XT_VALIDATE_BATTERY_RAM
        dw      XT_LIT
        dw      $E1DA
        dw      CFG1_ALIAS_BZERO_XT     ; $6DD8 ALIAS_BZERO
        dw      $47C5                ; $6DDA execution token $47C5
        dw      XT_LIT
        dw      $E1D9
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L6DF0
        dw      TERSE_COLON_6B7E
        dw      XT_BRANCH
        dw      L6E0B
L6DF0:
        dw      XT_LIT
        dw      $E1D9
        dw      CFG1_ALIAS_BZERO_XT     ; $6DF4 ALIAS_BZERO
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      CFG1_XT_DIAG_STORE_FEA8_0A
        dw      CFG1_SELFTEST_HARDWARE_RESET_XT ; $6DFA SELFTEST_HARDWARE_RESET
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_LIT
        dw      $FEAA
        dw      XT_SBbang
        dw      TERSE_COLON_6DA7
L6E0B:
        dw      XT_LIT
        dw      $E1ED
        dw      CFG1_ALIAS_BONE_XT      ; $6E0F ALIAS_BONE
        dw      CFG1_COLD_RESTART_XT    ; $6E11 COLD_RESTART_WORD
        db      $FD,$00,$FF,$FF,$46,$12,$01,$00,$36,$01,$36,$01,$09,$01,$AA,$FE ; $6E13
        db      $32,$05,$C3,$6D,$09,$01,$ED,$E1,$73,$40,$FA,$45,$FD,$00,$FF,$FF ; $6E23
; Contiguous $FF-valued tail through physical device end; observed fill, use not inferred.
PROGRAM_FF_TAIL_6E33:
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6E93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6EA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6EB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6EC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6ED3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6EE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6EF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6F93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $6FF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7003
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7013
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7023
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7033
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7043
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7053
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7063
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7073
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7083
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7093
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $70F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7103
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7113
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7123
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7133
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7143
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7153
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7163
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7173
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7183
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7193
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $71F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7203
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7213
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7223
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7233
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7243
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7253
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7263
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7273
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7283
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7293
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $72F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7303
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7313
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7323
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7333
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7343
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7353
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7363
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7373
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7383
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7393
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $73F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7403
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7413
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7423
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7433
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7443
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7453
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7463
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7473
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7483
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7493
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $74F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7503
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7513
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7523
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7533
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7543
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7553
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7563
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7573
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7583
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7593
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $75F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7603
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7613
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7623
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7633
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7643
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7653
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7663
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7673
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7683
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7693
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $76F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7703
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7713
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7723
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7733
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7743
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7753
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7763
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7773
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7783
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7793
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $77F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7803
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7813
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7823
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7833
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7843
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7853
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7863
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7873
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7883
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7893
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $78F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7903
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7913
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7923
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7933
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7943
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7953
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7963
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7973
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7983
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7993
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79A3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79B3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79C3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79D3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79E3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $79F3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7A93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7AF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7B93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7BF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7C93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7CF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7D93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7DF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7E93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7EA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7EB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7EC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7ED3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7EE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7EF3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F03
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F13
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F23
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F73
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F83
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7F93
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7FA3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7FB3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7FC3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7FD3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF      ; $7FE3
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF                  ; $7FF3
PROGRAM_FF_TAIL_6E33_END:
