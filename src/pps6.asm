; Professor Pac-Man program ROM PPS6
; Bank configuration 1, CPU address $6000-$7FFF
; Configuration-1 operator/self-test control, tables and ROM tail.
; Native mnemonics, threaded tokens, structured records and addressed data.

        include "src/profpac_common.include"

        org     $6000

        db      $01,$88,$13,$09,$01,$E8,$03,$8D,$03,$FF,$02,$96,$45,$05,$04,$02
        db      $20,$6B,$EA,$44,$8F,$46,$2A,$45,$B8,$02,$25,$01,$98,$E1,$4C,$01
        db      $96,$45,$1E,$44,$8A,$02,$86,$46,$12,$45,$12,$01,$0A,$90,$01,$09
        db      $01,$88,$13,$09,$01,$E8,$03,$8D,$03,$FF,$02,$96,$45,$05,$04,$04
        db      $20,$6B,$20,$2B,$EA,$44,$8F,$46,$2A,$45,$12,$01,$09,$25,$01,$98
        db      $E1,$4C,$01,$96,$45,$34,$44,$1E,$44,$FA,$44,$2A,$01,$25,$01,$98
        db      $E1,$F7,$5D,$2C,$49,$FD,$00
TERSE_COLON_6067:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $E198
        dw      CFG1_ALIAS_ZERO_XT    ; ALIAS_ZERO
        dw      XT_LOOP
        dw      XT_LIT
        dw      $E196
        dw      CFG1_ALIAS_ZERO_XT    ; ALIAS_ZERO
        dw      CFG1_DISPLAY_SCORE_INDEX_XT
        dw      XT_RETURN
        db      $0F,$63,$69,$72,$63,$75,$69,$74,$72,$79,$20,$74,$65,$73,$74,$73
        db      $11,$76,$69,$64,$65,$6F,$20,$74,$65,$73,$74,$2F,$61,$64,$6A,$75
        db      $73,$74,$10,$61,$75,$64,$69,$6F,$2F,$6D,$65,$63,$68,$61,$6E,$69
        db      $63,$61,$6C,$0A,$73,$74,$61,$74,$69,$73,$74,$69,$63,$73,$0D,$67
        db      $61,$6D,$65,$20,$73,$65,$74,$74,$69,$6E,$67,$73,$83,$60,$93,$60
        db      $A5,$60,$B6,$60,$C1,$60,$09,$72,$61,$6D,$20,$74,$65,$73,$74,$73
        db      $09,$72,$6F,$6D,$20,$74,$65,$73,$74,$73,$14,$31,$36,$20,$63,$6F
        db      $6C,$6F,$72,$20,$62,$6F,$61,$72,$64,$20,$74,$65,$73,$74,$73,$0F
        db      $63,$6F,$6E,$74,$69,$6E,$75,$6F,$75,$73,$20,$74,$65,$73,$74,$ED
        db      $60,$D9,$60,$E3,$60,$02,$61,$0B,$63,$72,$6F,$73,$73,$2D,$68,$61
        db      $74,$63,$68,$0A,$63,$6F,$6C,$6F,$72,$2D,$62,$61,$72,$73,$0B,$67
        db      $72,$65,$79,$20,$6C,$65,$76,$65,$6C,$73,$06,$70,$75,$72,$69,$74
        db      $79,$1A,$61,$26,$61,$31,$61,$3D,$61,$06,$73,$6F,$75,$6E,$64,$73
        db      $08,$73,$77,$69,$74,$63,$68,$65,$73,$07,$64,$65,$76,$69,$63,$65
        db      $73,$4C,$61,$53,$61,$5C,$61,$11,$74,$69,$6D,$65,$20,$69,$6E,$64
        db      $65,$78,$20,$31,$2D,$70,$6C,$79,$72,$11,$74,$69,$6D,$65,$20,$69
        db      $6E,$64,$65,$78,$20,$32,$2D,$70,$6C,$79,$72,$0B,$73,$63,$6F,$72
        db      $65,$20,$69,$6E,$64,$65,$78,$10,$63,$6C,$65,$61,$72,$20,$73,$74
        db      $61,$74,$69,$73,$74,$69,$63,$73,$6A,$61,$7C,$61,$8E,$61,$9A,$61
        db      $0C,$63,$6C,$65,$61,$72,$20,$31,$2D,$70,$6C,$79,$72,$0C,$63,$6C
        db      $65,$61,$72,$20,$32,$2D,$70,$6C,$79,$72,$0B,$63,$6C,$65,$61,$72
        db      $20,$73,$63,$6F,$72,$65,$B3,$61,$C0,$61,$CD,$61,$09,$63,$6F,$69
        db      $6E,$63,$6E,$74,$72,$31,$09,$63,$6F,$69,$6E,$63,$6E,$74,$72,$32
        db      $05,$6C,$65,$64,$20,$31,$05,$6C,$65,$64,$20,$32,$0C,$6C,$65,$66
        db      $74,$20,$6C,$61,$6D,$70,$20,$61,$20,$0C,$6C,$65,$66,$74,$20,$6C
        db      $61,$6D,$70,$20,$62,$20,$0C,$6C,$65,$66,$74,$20,$6C,$61,$6D,$70
        db      $20,$63,$20,$0D,$72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$61
        db      $20,$0D,$72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$63,$20,$0D
        db      $72,$69,$67,$68,$74,$20,$6C,$61,$6D,$70,$20,$62,$20,$DF,$61,$E9
        db      $61,$F3,$61,$F9,$61,$FF,$61,$0C,$62,$19,$62,$26,$62,$42,$62,$34
        db      $62,$0B,$77,$72,$69,$74,$65,$20,$6D,$6F,$64,$65,$73,$09,$69,$6E
        db      $74,$65,$72,$63,$65,$70,$74,$64,$62,$70,$62,$0F,$73,$75,$70,$65
        db      $72,$20,$67,$61,$6D,$65,$20,$63,$61,$72,$64,$08,$31,$36,$6B,$20
        db      $63,$61,$72,$64,$7E,$62,$8E,$62,$0A,$73,$63,$72,$65,$65,$6E,$20
        db      $72,$61,$6D,$0B,$73,$63,$72,$61,$74,$63,$68,$20,$70,$61,$64,$0D
        db      $77,$72,$69,$74,$65,$20,$70,$72,$6F,$74,$65,$63,$74,$9B,$62,$A6
        db      $62,$B2,$62,$0E,$73,$74,$61,$72,$74,$20,$6E,$65,$77,$20,$74,$65
        db      $73,$74,$16,$63,$6F,$6E,$74,$69,$6E,$75,$65,$20,$70,$72,$65,$76
        db      $69,$6F,$75,$73,$20,$74,$65,$73,$74,$C6,$62,$D5,$62,$09,$66,$72
        db      $65,$65,$20,$70,$6C,$61,$79,$0C,$73,$68,$69,$6C,$6C,$20,$73,$6F
        db      $75,$6E,$64,$73,$0A,$2D,$2D,$64,$65,$66,$61,$75,$6C,$74,$73,$0B
        db      $64,$6F,$6F,$72,$31,$2D,$63,$6F,$2F,$63,$72,$0B,$64,$6F,$6F,$72
        db      $32,$2D,$63,$6F,$2F,$63,$72,$0B,$62,$6F,$6E,$75,$73,$20,$65,$76
        db      $65,$72,$79,$07,$23,$66,$72,$75,$69,$74,$73,$0D,$73,$74,$61,$72
        db      $74,$69,$6E,$67,$20,$64,$69,$66,$66,$10,$69,$6E,$63,$72,$65,$6D
        db      $65,$6E,$74,$61,$6C,$20,$64,$69,$66,$66,$FA,$62,$F0,$62,$12,$63
        db      $1E,$63,$36,$63,$2A,$63,$3E,$63,$4C,$63,$07,$63,$CF,$60,$12,$61
        db      $44,$61,$64,$61,$AB,$61,$5D,$63,$50,$62,$D9,$61,$7A,$62,$C0,$62
        db      $97,$62,$EC,$62
TERSE_COLON_6387:
        rst     $08
        dw      $47DC
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0C,$20,$20,$20,$20,$20,$73,$6F,$75,$6E,$64,$73,$20    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $0B
        dw      CFG1_XT_DIAG_STORE_FEA8
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0B,$32,$20,$63,$68,$61,$6E,$6E,$65,$6C,$73,$20    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $13,$33,$20,$6E,$6F,$74,$65,$73,$20,$70,$65,$72,$20,$63,$68,$61,$6E,$6E,$65,$6C    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      $451A
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $10,$61,$74,$20,$65,$71,$75,$61,$6C,$20,$76,$6F,$6C,$75,$6D,$65,$73    ; counted string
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
        dw      $46E7
        dw      $492C
        dw      CFG1_SELFTEST_HARDWARE_RESET_XT    ; SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
NATIVE_6430:
        exx
        pop bc
        in d,(c)
        ld b,$00
        ld hl,$fee4
        add hl,bc
        ld e,(hl)
        ld (hl),d
        ld a,d
        xor e
        jp nz,L6448
        ld hl,$0000
        push hl
        jp L644D
L6448:
        ld e,$00
        push de
        ld d,a
        push de
L644D:
        exx
        jp (iy)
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
        dw      $4D7F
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
        dw      $4408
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
        dw      $4413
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
        dw      $4408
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
        dw      $47DC
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_BARRAY
        dw      $FEE4
        dw      XT_LITbyte
        db      $10
        dw      CFG1_XT_BFILL    ; _BFILL
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $0C,$69,$6E,$70,$75,$74,$20,$70,$6F,$72,$74,$73,$20    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      XT_Aquote
        db      $04,$70,$6F,$72,$74    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      XT_Aquote
        db      $0D,$20,$20,$20,$20,$20,$20,$20,$64,$65,$76,$69,$63,$65    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $10
        dw      $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$20,$20    ; counted string
        dw      XT_Aquote
        db      $02,$20,$20    ; counted string
        dw      XT_Aquote
        db      $02,$32,$70    ; counted string
        dw      XT_Aquote
        db      $02,$31,$70    ; counted string
        dw      XT_Aquote
        db      $02,$73,$6C    ; counted string
        dw      XT_Aquote
        db      $02,$74,$73    ; counted string
        dw      XT_Aquote
        db      $02,$63,$32    ; counted string
        dw      XT_Aquote
        db      $02,$63,$31    ; counted string
        dw      TERSE_COLON_64A5
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $11
        dw      $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$20,$20    ; counted string
        dw      XT_Aquote
        db      $02,$72,$63    ; counted string
        dw      XT_Aquote
        db      $02,$72,$62    ; counted string
        dw      XT_Aquote
        db      $02,$72,$61    ; counted string
        dw      XT_Aquote
        db      $02,$20,$20    ; counted string
        dw      XT_Aquote
        db      $02,$6C,$63    ; counted string
        dw      XT_Aquote
        db      $02,$6C,$62    ; counted string
        dw      XT_Aquote
        db      $02,$6C,$61    ; counted string
        dw      TERSE_COLON_64A5
        dw      CFG1_XT_DIAG_NEXT_ROW_POSITION_0200
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $13
        dw      $4576
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      CFG1_XT_DIAG_TEXT_POSITION_0B40
        dw      XT_Aquote
        db      $02,$73,$38    ; counted string
        dw      XT_Aquote
        db      $02,$73,$37    ; counted string
        dw      XT_Aquote
        db      $02,$73,$36    ; counted string
        dw      XT_Aquote
        db      $02,$72,$6D    ; counted string
        dw      XT_Aquote
        db      $02,$62,$70    ; counted string
        dw      XT_Aquote
        db      $02,$6C,$6B    ; counted string
        dw      XT_Aquote
        db      $02,$72,$73    ; counted string
        dw      XT_Aquote
        db      $02,$63,$74    ; counted string
        dw      TERSE_COLON_64A5
        dw      TERSE_COLON_64E7
L661F:
        dw      TERSE_COLON_64FF
        dw      $45FB
        dw      XT_0BRANCH
        dw      L661F
        dw      XT_LITbyte
        db      $40
        dw      XT_0
        dw      XT_DO
        dw      TERSE_COLON_64FF
        dw      XT_LOOP
        dw      $45FB
        dw      XT_0BRANCH
        dw      L661F
        dw      CFG1_XT_DIAG_STORE_FEA8_08
        dw      $4911
        dw      XT_RETURN
TERSE_COLON_663E:
        rst     $08
        dw      XT_LIT
        dw      $0400
        dw      $46E7
        dw      XT_0
        dw      XT_LIT
        dw      $0100
        dw      XT_0
        dw      XT_DO
        dw      $43B7
        dw      $432E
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
        exx
        pop bc
        in a,(c)
        exx
        jp (iy)
TERSE_COLON_666B:
        rst     $08
        dw      XT_LIT
        dw      $0600
        dw      $46E7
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
        dw      $46E7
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
        db      $09,$20,$20,$20,$71,$75,$65,$73,$74,$73
TERSE_COLON_6700:
        rst     $08
        dw      $4A30
L6703:
        dw      $4A4E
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
        dw      $4A0D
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
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6739:
        rst     $08
        dw      $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F2
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1F2
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6750:
        rst     $08
        dw      $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F1
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1F1
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_6767:
        rst     $08
        dw      $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1EE
        dw      XT_Bat
        dw      TERSE_COLON_6700
        dw      XT_LIT
        dw      $E1EE
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_677E:
        rst     $08
        dw      $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F9
        dw      XT_Bat
        dw      XT_LIT
        dw      $E1FB
        dw      XT_Bat
        dw      $4B19
        dw      $4B79
        dw      XT_LIT
        dw      $E1F6
        dw      CFG1_ALIAS_bang_XT    ; ALIAS_bang
        dw      XT_LIT
        dw      $E1FB
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_LIT
        dw      $E1F9
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_0
        dw      XT_RETURN
TERSE_COLON_67A9:
        rst     $08
        dw      $4A1C
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F8
        dw      XT_Bat
        dw      XT_LIT
        dw      $E1FA
        dw      XT_Bat
        dw      $4B19
        dw      $4B79
        dw      XT_LIT
        dw      $E1F4
        dw      CFG1_ALIAS_bang_XT    ; ALIAS_bang
        dw      XT_LIT
        dw      $E1FA
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
        dw      XT_LIT
        dw      $E1F8
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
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
        dw      $4A45
        dw      XT_LIT
        dw      $401C
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $E1FB
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F8
        dw      XT_Bat
        dw      $4A45
        dw      XT_LIT
        dw      $401C
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $E1FA
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1EE
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $66F6
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F3
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F2
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_ADVANCE_TEXT_ROW
        dw      CFG1_XT_DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $E1F1
        dw      XT_Bat
        dw      $4A45
        dw      CFG1_XT_DIAG_STORE_FEA8_0A
        dw      XT_RETURN
TERSE_COLON_6847:
        rst     $08
        dw      $446A
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      $46A8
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
        db      $06,$72,$65,$74,$75,$72,$6E    ; counted string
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
        dw      $4782
        dw      XT_LIT
        dw      $0500
        dw      $46E7
L693D:
        dw      $432E
        dw      $43B7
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
        dw      $46E7
        dw      $432E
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
        dw      CFG1_ALIAS_SBbang_XT    ; ALIAS_SBbang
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
        dw      $4770
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_6847
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $08,$64,$65,$76,$69,$63,$65,$73,$20    ; counted string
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
        dw      $6A84    ; CASES table end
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
        dw      $4782
        dw      XT_0BRANCH
        dw      L6A57
        dw      XT_DROP
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      $4911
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
        dw      $4698
        dw      XT_LITbyte
        db      $0A
        dw      CFG1_XT_DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $03,$73,$65,$74    ; counted string
        dw      CFG1_XT_DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $1000
        dw      $46E7
        dw      $4698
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
        dw      $6B0C    ; CASES table end
        dw      TERSE_COLON_6387
        dw      TERSE_COLON_6529
        dw      TERSE_COLON_6A38
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6AEE
        dw      XT_DROP
        dw      $4911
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
        dw      $6B39    ; CASES table end
        dw      CFG1_WRITE_MODES_CIRCUIT_TEST_XT
        dw      CFG1_INTERCEPT_CIRCUIT_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6B1D
        dw      XT_DROP
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      $4911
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
        dw      L6B74    ; CASES table end
        dw      CFG1_SUPER_GAME_CARD_ROM_TEST_XT
        dw      CFG1_EPROM_16K_CARD_TEST_XT
        dw      XT_1
L6B74:
        dw      XT_0BRANCH
        dw      L6B4A
        dw      XT_DROP
        dw      $4911
        dw      XT_RETURN
TERSE_COLON_6B7E:
        rst     $08
        dw      XT_LIT
        dw      $E1D9
        dw      CFG1_ALIAS_BONE_XT    ; ALIAS_BONE
L6B85:
        dw      XT_LIT
        dw      $FEAA
        dw      XT_BONE
        dw      $4828
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C15
        dw      XT_LIT
        dw      $4000
        dw      $46E7
        dw      $4770
        dw      XT_LITbyte
        db      $08
        dw      $47BA
        dw      CFG1_WRITE_MODES_CIRCUIT_TEST_XT
        dw      CFG1_INTERCEPT_CIRCUIT_TEST_XT
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      XT_LITbyte
        db      $09
        dw      $47BA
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
        dw      $47BA
        dw      TERSE_COLON_6387
        dw      TERSE_COLON_6529
        dw      $4770
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_6847
        dw      XT_LIT
        dw      $FEAC
        dw      XT_BZERO
        dw      $4792
        dw      $4782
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
        dw      CFG1_ALIAS_1plusbang_XT    ; ALIAS_1plusbang
        dw      XT_BRANCH
        dw      L6B85
L6C15:
        dw      XT_RETURN
TERSE_COLON_6C17:
        rst     $08
        dw      XT_LIT
        dw      $E1D7
        dw      CFG1_ALIAS_ZERO_XT    ; ALIAS_ZERO
        dw      XT_LIT
        dw      $E1DB
        dw      CFG1_ALIAS_ZERO_XT    ; ALIAS_ZERO
        dw      XT_LIT
        dw      $E1DA
        dw      CFG1_ALIAS_BZERO_XT    ; ALIAS_BZERO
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
        dw      $6C4F    ; CASES table end
        dw      TERSE_COLON_6C17
        dw      TERSE_COLON_6B7E
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C33
        dw      XT_DROP
        dw      $4911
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
        dw      $6C7C    ; CASES table end
        dw      CFG1_SCREEN_RAM_TEST_XT
        dw      CFG1_SCRATCHPAD_RAM_TEST_XT
        dw      CFG1_WRITE_PROTECT_RAM_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C5E
        dw      XT_DROP
        dw      $4911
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
        dw      $6CA9    ; CASES table end
        dw      TERSE_COLON_6B16
        dw      TERSE_COLON_6C59
        dw      TERSE_COLON_6B45
        dw      TERSE_COLON_6C2E
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6C8B
        dw      XT_DROP
        dw      $4911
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
        dw      $6CD8    ; CASES table end
        dw      CFG1_VIDEO_CROSSHATCH_TEST_XT
        dw      CFG1_VIDEO_COLOR_BARS_TEST_XT
        dw      CFG1_VIDEO_GREY_LEVELS_TEST_XT
        dw      CFG1_VIDEO_PURITY_TEST_XT
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6CB8
        dw      XT_DROP
        dw      $4911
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
        dw      $6D05    ; CASES table end
        dw      CFG1_CLEAR_ONE_PLAYER_TIME_INDEX_XT
        dw      CFG1_CLEAR_TWO_PLAYER_TIME_INDEX_XT
        dw      TERSE_COLON_6067
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6CE7
        dw      XT_DROP
        dw      $4911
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
        dw      $6D34    ; CASES table end
        dw      CFG1_DISPLAY_ONE_PLAYER_TIME_INDEX_XT
        dw      CFG1_DISPLAY_TWO_PLAYER_TIME_INDEX_XT
        dw      CFG1_DISPLAY_SCORE_INDEX_XT
        dw      TERSE_COLON_6CE2
        dw      XT_1
        dw      XT_0BRANCH
        dw      L6D14
        dw      XT_DROP
        dw      $4911
        dw      XT_RETURN
TERSE_COLON_6D3E:
        rst     $08
        dw      $4770
        dw      CFG1_XT_DIAG_INCREMENT_FEAA
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_6847
        dw      CFG1_XT_DIAG_SET_HALF_ROW_POSITION
        dw      CFG1_XT_DIAG_TEXT_POSITION_13B0
        dw      CFG1_XT_DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $15,$70,$72,$6F,$67,$72,$61,$6D,$6D,$61,$62,$6C,$65,$20,$6F,$70,$74,$69,$6F,$6E,$73,$20    ; counted string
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
        dw      $6D97    ; CASES table end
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
        dw      $4782
        dw      XT_0BRANCH
        dw      L6D6C
        dw      XT_DROP
        dw      $4911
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
        dw      $6DC9    ; CASES table end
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
        dw      CFG1_ALIAS_BZERO_XT    ; ALIAS_BZERO
        dw      $47C5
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
        dw      CFG1_ALIAS_BZERO_XT    ; ALIAS_BZERO
        dw      CFG1_XT_DIAG_SET_FEA9_ONE
        dw      CFG1_XT_DIAG_STORE_FEA8_0A
        dw      CFG1_SELFTEST_HARDWARE_RESET_XT    ; SELFTEST_HARDWARE_RESET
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
        dw      CFG1_ALIAS_BONE_XT    ; ALIAS_BONE
        dw      CFG1_COLD_RESTART_XT    ; COLD_RESTART_WORD
        db      $FD,$00,$FF,$FF,$46,$12,$01,$00,$36,$01,$36,$01,$09,$01,$AA,$FE
        db      $32,$05,$C3,$6D,$09,$01,$ED,$E1,$73,$40,$FA,$45,$FD,$00,$FF,$FF
; Contiguous $FF-valued tail through physical device end; observed fill, use not inferred.
PROGRAM_FF_TAIL_6E33:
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
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
PROGRAM_FF_TAIL_6E33_END:
