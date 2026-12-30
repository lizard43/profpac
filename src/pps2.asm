; Professor Pac-Man program ROM PPS2
; Fixed CPU address $2000-$3FFF
; Fixed native and TERSE object, numeric, memory and I/O services.
; Native mnemonics, threaded tokens, structured records and addressed data.

        include "src/profpac_common.include"

        org     $2000

        db      $27    ; final byte of PPS1 $1FFF SLA A
        sla a
GLYPH_HORIZONTAL_SCALE:
        bit 6,(iy+24)
        jp z,L200C
        sla a
L200C:
        ld b,a
        ld c,$00
        sra b
        rr c
        sra b
        rr c
        ld h,(iy+28)
        ld l,(iy+27)
        push hl
        or a
        sbc hl,bc
        call FIXED_DRAW_POSITIONED_GLYPH_ROW
        pop hl
        ld (iy+28),h
        ld (iy+27),l
        pop de
        ld a,($fdaa)
        or a
        jp nz,L2035
        dec de
        ld a,(de)
L2035:
        bit 7,(iy+24)
        jp z,L2040
        sla a
        sla a
L2040:
        bit 6,(iy+24)
        jp z,L2049
        sla a
L2049:
        ld e,a
        ld d,$00
        ld a,($fda9)
        ld l,a
        ld h,$00
        add hl,de
        ld h,l
        ld l,$00
        sra h
        rr l
        sra h
        rr l
        ld d,(iy+26)
        ld e,(iy+25)
        add hl,de
        ld (iy+26),h
        ld (iy+25),l
        pop hl
        ex af,af'
        dec a
        jp nz,FIXED_GLYPH_NEXT_CHARACTER
        pop hl
        ld (iy+29),l
        ld (iy+30),h
        pop ix
        pop bc
        pop iy
        ret
; Render the current glyph string, then resume the threaded interpreter.
DRAW_CURRENT_GLYPH_STRING:
        call FIXED_RENDER_CURRENT_GLYPH_STRING
        jp (iy)
; Refresh glyph/render state for the current object ( -- ); calls fixed-ROM $1FC4 and restores its object value-1 field.
REFRESH_CURRENT_OBJECT_GLYPH:
        push iy
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld h,(iy+26)
        ld l,(iy+25)
        push hl
        call FIXED_RENDER_CURRENT_GLYPH_STRING
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        pop hl
        ld (iy+26),h
        ld (iy+25),l
        pop iy
        jp (iy)
FETCH_TWO_ADJACENT_WORDS:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        jp (iy)
NATIVE_20AE:
        pop de
        pop hl
        ex (sp),hl
        ex de,hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_20BC:
        pop de
        exx
        pop de
        exx
        pop hl
        exx
        pop hl
        exx
        exx
        add hl,de
        exx
        adc hl,de
        exx
        push hl
        exx
        push hl
        jp (iy)
NATIVE_20CF:
        pop de
        exx
        pop de
        exx
        pop hl
        exx
        pop hl
        exx
        exx
        or a
        sbc hl,de
        exx
        sbc hl,de
        exx
        push hl
        exx
        push hl
        jp (iy)
        db      $01,$00,$00,$00,$0A,$00,$00,$00,$64,$00,$00,$00,$E8,$03,$00,$00
        db      $10,$27,$00,$00,$A0,$86,$01,$00,$40,$42,$0F,$00,$80,$96,$98,$00
        db      $00,$E1,$F5,$05,$00,$CA,$9A,$3B,$AF,$84,$3E,$2B,$F2,$28,$21,$11
        db      $00,$00,$D9,$11,$00,$00,$D9,$EB,$D9,$EB,$D9,$D9,$B7,$ED,$52,$D9
        db      $ED,$52,$3E,$2D,$FD,$77,$00,$FD,$23,$11,$E0,$20,$C5,$DD,$E1,$DD
        db      $29,$DD,$29,$DD,$19,$DD,$56,$03,$DD,$5E,$02,$D9,$DD,$56,$01,$DD
        db      $5E,$00,$D9,$3E,$30,$06,$0A,$D9,$B7,$ED,$52,$D9,$ED,$52,$FA,$59
        db      $21,$3C,$10,$F3,$3D,$D9,$19,$D9,$ED,$5A,$FD,$77,$00,$FD,$23,$11
        db      $FC,$FF,$DD,$19,$0D,$C2,$39,$21,$C9,$D9,$C1,$D1,$E1,$D9,$E1,$C5
        db      $DD,$E5,$FD,$E5,$D9,$D5,$FD,$E1,$CD,$0C,$21,$FD,$E1,$DD,$E1,$C1
        db      $FD,$E9
BLANK_LEADING_ASCII_ZEROES:
        pop hl
        ld e,(hl)
        inc hl
L2189:
        ld a,e
        cp $01
        jp z,L219D
        ld a,(hl)
        cp $30
        jp nz,L219C
        ld (hl),$20
        inc hl
        dec e
        jp L219D
L219C:
        xor a
L219D:
        jp nz,L2189
        jp (iy)
NATIVE_21A2:
        exx
        pop bc
        pop hl
        pop de
L21A6:
        ld (hl),e
        cpi
        jp pe,L21A6
        exx
        jp (iy)
TERSE_COLON_21AF:
        rst     $08
        dw      XT_LIT
        dw      CURRENT_OBJECT_PTR_ADDR
        dw      XT_at
        dw      XT_LITbyte
        db      $44
        dw      XT_plus
        dw      XT_RETURN
NATIVE_21BD:
        ld de,(CURRENT_OBJECT_PTR_ADDR)
        ld hl,$0044
        add hl,de
        ld a,(hl)
        ret
NATIVE_21C7:
        ld a,($fd85)
        and a
        jr nz,L21D2
        ld hl,$fd88
        jr L21D5
L21D2:
        ld hl,$fd87
L21D5:
        ret
        db      $D9,$AF,$32,$85,$FD,$3E,$09,$32,$86,$FD,$CD,$C7,$21,$7E,$A7,$06
        db      $08,$1F,$38,$0A,$78,$ED,$44,$C6,$08,$32,$86,$FD,$06,$01,$10,$F1
        db      $3A,$86,$FD,$A7,$DE,$09,$28,$2F,$3A,$85,$FD,$A7,$28,$07,$3A,$86
        db      $FD,$C6,$08,$18,$03,$3A,$86,$FD,$11,$00,$00,$5F,$21,$89,$FD,$19
        db      $19,$5E,$23,$56,$D5,$CD,$C7,$21,$11,$00,$00,$3A,$86,$FD,$5F,$CD
        db      $77,$1A,$B6,$77,$D9,$FD,$E9,$21,$85,$FD,$34,$20,$AD
NATIVE_2233:
        call NATIVE_21BD
        ld de,$0000
        and a
        sbc a,$08
        jp m,L2249
        ld e,a
        ld hl,$fd87
        call FIXED_MAKE_BIT_MASK_FROM_INDEX
        jp L2253
L2249:
        call NATIVE_21BD
        ld e,a
        ld hl,$fd88
        call FIXED_MAKE_BIT_MASK_FROM_INDEX
L2253:
        ret
        db      $CD,$33,$22,$EE,$FF,$A6,$77,$FD,$E9
NATIVE_225D:
        call NATIVE_2233
        or (hl)
        ld (hl),a
        jp (iy)
NATIVE_2264:
        exx
        xor a
        ld ($fd84),a
        ld ($fd85),a
L226C:
        call NATIVE_21C7
        ld a,(hl)
        and a
        ld b,$08
L2273:
        rra
        jr c,L227A
        ld hl,$fd84
        inc (hl)
L227A:
        djnz L2273
        ld hl,$fd85
        inc (hl)
        ld a,(hl)
        cp $02
        jr nz,L226C
        ld de,$0000
        ld a,($fd84)
        ld e,a
        push de
        exx
        jp (iy)
TERSE_COLON_2290:
        rst     $08
        dw      XT_DUP
        dw      XT_LITbyte
        db      $44
        dw      XT_plus
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_ROT
        dw      XT_0
        dw      XT_SWAP
        dw      XT_LITbyte
        db      $51
        dw      NATIVE_21A2
        dw      XT_Bbang
        dw      XT_RETURN
; Select a free presentation slot when one is available.
ASSIGN_AVAILABLE_PRESENTATION_SLOT:
        rst     $08
        dw      NATIVE_2264
        dw      XT_0BRANCH,ASSIGN_AVAILABLE_SLOT_DONE
        dw      $21D6
        dw      XT_DUP,TERSE_COLON_2290
ASSIGN_AVAILABLE_SLOT_DONE:
        dw      XT_RETURN
_EXECUTE:
        ret
TERSE_COLON_22BB:
        rst     $08
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $47
        dw      XT_plus
        dw      XT_2DUP
        dw      XT_plusBbang
        dw      XT_SWAP
        dw      XT_LITbyte
        db      $02
        dw      XT_star
        dw      XT_LITbyte
        db      $03
        dw      XT_PICK
        dw      XT_plus
        dw      XT_1plus
        dw      XT_ROT
        dw      XT_1plus
        dw      XT_DO
        dw      ASSIGN_AVAILABLE_PRESENTATION_SLOT
        dw      XT_DUP
        dw      XT_LITbyte
        db      $45
        dw      XT_plus
        dw      XT_LITbyte
        db      $03
        dw      XT_PICK
        dw      XT_SWAP
        dw      XT_bang
        dw      XT_I
        dw      XT_at
        dw      _EXECUTE
        dw      XT_LITbyte
        db      $02
        dw      XT_plusLOOP
        dw      XT_DROP
        dw      XT_RETURN
        db      $CF,$0E,$1F,$12,$01,$45,$5A,$01,$4C,$01,$36,$01,$36,$01,$44,$05
        db      $53,$01,$47,$02,$EA,$03,$25,$23,$12,$01,$47,$60,$01,$08,$16,$E2
        db      $03,$27,$23,$43,$01,$FD,$00
TERSE_COLON_2329:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $47
        dw      XT_plus
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_RETURN
NATIVE_2337:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0048
        add hl,de
        ld a,(hl)
        ld (hl),c
        ld c,a
        inc hl
        ld a,(hl)
        ld (hl),b
        ld b,a
        jp (iy)
TERSE_COLON_2347:
        rst     $08
        dw      $1C0A
        dw      XT_TEST_CURRENT_OBJ_FLAG11_BIT2
        dw      XT_OR
        dw      XT_RETURN
TERSE_COLON_2350:
        rst     $08
        dw      XT_TEST_CURRENT_OBJ_FLAG11_BIT4
        dw      XT_RETURN
TERSE_COLON_2355:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $11
        dw      XT_plus
        dw      $1A90
        dw      XT_RETURN
TERSE_COLON_2364:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $11
        dw      XT_plus
        dw      $1A99
        dw      XT_RETURN
TERSE_COLON_2373:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $11
        dw      XT_plus
        dw      XT_BZERO
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $12
        dw      XT_plus
        dw      XT_BZERO
        dw      XT_RETURN
NATIVE_2388:
        exx
        pop hl
        ld l,(hl)
        ld a,l
        rla
        ld a,$00
        sbc a,$00
        ld h,a
        push hl
        exx
        jp (iy)
TERSE_COLON_2396:
        rst     $08
        dw      XT_DUP
        dw      XT_1plus
        dw      XT_SWAP
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_23A1:
        rst     $08
        dw      XT_DUP
        dw      XT_1plus
        dw      XT_SWAP
        dw      NATIVE_2388
        dw      XT_RETURN
TERSE_COLON_23AC:
        rst     $08
        dw      XT_DUP
        dw      XT_2plus
        dw      XT_SWAP
        dw      XT_at
        dw      XT_RETURN
TERSE_COLON_23B7:
        rst     $08
        dw      XT_1minus
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_23C0:
        rst     $08
        dw      XT_2minus
        dw      XT_DUP
        dw      XT_at
        dw      XT_RETURN
        db      $CF,$0E,$1F,$65,$1A,$96,$23,$36,$01,$EA,$03,$B4,$24,$6B,$1A,$5F
        db      $1A,$73,$23,$0E,$1F,$65,$1A,$AC,$23,$36,$01,$FD,$1B,$46,$01,$96
        db      $23,$D4,$1B,$5F,$1A,$E0,$1D,$EA,$03,$0C,$24,$F2,$1B,$E9,$19,$47
        db      $23,$EA,$03,$04,$24,$30,$01,$E2,$03,$08,$24,$37,$23,$2A,$01,$EA
        db      $03,$F4,$23,$0E,$1F,$65,$1A,$AC,$23,$0E,$1F,$9B,$1D,$5A,$01,$5F
        db      $1C,$AC,$23,$0E,$1F,$AA,$1D,$5A,$01,$71,$1C,$AC,$23,$36,$01,$5B
        db      $1D,$46,$01,$AC,$23,$36,$01,$6B,$1D,$46,$01,$5F,$1A,$88,$01,$EA
        db      $03,$84,$24,$50,$23,$EA,$03,$46,$24,$64,$23,$37,$23,$73,$23,$0E
        db      $1F,$B9,$1D,$B3,$01,$0E,$1F,$C7,$1D,$B3,$01,$1C,$02,$EA,$03,$60
        db      $24,$43,$1C,$E2,$03,$62,$24,$51,$1C,$E9,$19,$47,$23,$EA,$03,$7C
        db      $24,$0E,$1F,$96,$1C,$0E,$1F,$A5,$1C,$54,$1D,$34,$1E,$30,$01,$E2
        db      $03,$80,$24,$37,$23,$2A,$01,$EA,$03,$48,$24,$0E,$1F,$71,$1A,$30
        db      $01,$E5,$01,$50,$23,$79,$01,$EA,$03,$9A,$24,$64,$23,$37,$23,$73
        db      $23,$0E,$1F,$71,$1A,$90,$01,$36,$01,$6B,$1A,$E3,$01,$EA,$03,$DA
        db      $23,$55,$23,$37,$23,$73,$23,$E2,$03,$CA,$23,$FB,$02,$55,$23,$37
        db      $23,$2A,$01,$EA,$03,$B6,$24,$FD,$00,$CF,$12,$01,$08,$5A,$01,$5F
        db      $1A,$09,$01,$C9,$23,$95,$01,$59,$1A,$FD,$00,$CF,$36,$01,$12,$01
        db      $03,$5A,$01,$4C,$01,$24,$1D,$36,$01,$12,$01,$05,$5A,$01,$4C,$01
        db      $3C,$1D,$36,$01,$12,$01,$07,$5A,$01,$53,$01,$D4,$1B,$12,$01,$08
        db      $5A,$01,$5F,$1A,$09,$01,$C9,$23,$95,$01,$59,$1A,$FD,$00,$A7,$ED
        db      $52,$F5,$30,$07,$7C,$2F,$67,$7D,$2F,$6F,$23,$AF,$29,$17,$29,$17
        db      $6C,$67,$F1,$C9,$38,$07,$08,$30,$07,$01,$B0,$FF,$C9,$08,$30,$F9
        db      $01,$50,$00,$C9,$D5,$29,$E5,$A7,$ED,$52,$E5,$A7,$ED,$52,$EB,$E1
        db      $C1,$D9,$E1,$23,$FD,$7E,$18,$E6,$0F,$F6,$10,$D3,$C3,$3E,$40,$57
        db      $08,$5F,$FD,$7E,$17,$CB,$67,$28,$0C,$CB,$6F,$28,$04,$3E,$3F,$18
        db      $02,$3E,$2F,$18,$0A,$CB,$6F,$28,$04,$3E,$1F,$18,$02,$3E,$0F,$D3
        db      $C5,$AF,$08,$C9,$7B,$08,$B3,$D3,$0C,$E6,$30,$08,$DD,$72,$00,$D9
        db      $CB,$7C,$20,$0B,$3C,$FE,$04,$38,$03,$AF,$DD,$23,$19,$18,$01,$09
        db      $D9,$5F,$DD,$09,$2B,$7C,$B5,$20,$DB,$C9,$7B,$08,$B3,$D3,$0C,$E6
        db      $30,$08,$DD,$72,$00,$D9,$CB,$7C,$20,$07,$D9,$DD,$09,$D9,$19,$18
        db      $01,$09,$D9,$3C,$FE,$04,$38,$03,$DD,$23,$AF,$5F,$2B,$7C,$B5,$20
; The preceding $25B9 EXX/RET terminates an adjacent native helper.
        db      $D9,$C9
; PPS2 masked object renderer. Own prologue saves BC and IY, balanced by
; POP IX / POP IY / POP BC and EI / JP (IY) at $2627–$262E.
; Its data-stack effect is ( -- ); register/CPU control context is preserved.
NATIVE_OBJECT_MASKED_DRAW_25BB:
        di
        push bc
        push iy
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld h,(iy+55)
        ld l,(iy+54)
        db      $FD,$56,$1C,$FD,$5E,$1B,$D9,$FD,$66,$35,$FD,$6E,$34,$FD,$56,$1A
        db      $FD,$5E,$19,$D9,$DD,$E5,$7D,$E6,$C0,$6F,$7B,$E6,$C0,$5F,$E5,$CD
        db      $07,$25,$E3,$D9,$08,$7D,$E6,$C0,$6F,$7B,$E6,$C0,$5F,$E5,$CD,$07
        db      $25,$E3,$D9,$CD,$1D,$25,$08,$38,$01,$EB,$E5,$D9,$30,$01,$EB,$E1
        db      $CD,$A1,$0D,$08,$E5,$DD,$E1,$D1,$E1,$E5,$A7,$ED,$52,$E1,$38,$09
        db      $EB,$CD,$2D,$25,$CD,$6D,$25,$18,$06,$CD,$2D,$25,$CD,$93,$25,$DD
        db      $E1,$FD,$E1,$C1,$FB,$FD,$E9
; ( -- ) Draw the current object, fetch axes A and B and save the value pair.
DRAW_OBJECT_AND_SAVE_AXES:
        rst     $08
        dw      XT_OBJECT_MASKED_DRAW
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_A
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_OBJECT_AXIS_B
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_RETURN
NATIVE_263F:
        ld ($fe8d),iy
        jp (iy)
TERSE_COLON_2645:
        rst     $08
        dw      $0C95
        dw      XT_LIT
        dw      $0D32
        dw      XT_LIT
        dw      $FE83
        dw      XT_bang
        dw      XT_LIT
        dw      CURRENT_OBJECT_PTR_ADDR
        dw      XT_ZERO
        dw      NATIVE_263F
        dw      XT_LIT
        dw      $12B6
        dw      XT_LIT
        dw      $FEA4
        dw      XT_bang
        dw      XT_LIT
        dw      $006C
        dw      XT_LIT
        dw      $FEA1
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FE97
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE96
        dw      XT_BZERO
        dw      XT_LIT
        dw      ALTERNATE_VIDEO_INTERRUPT_ADDR
        dw      XT_LIT
        dw      $FEA8
        dw      XT_bang
        dw      XT_LIT
        dw      $00D0
        dw      XT_LIT
        dw      $FEA3
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FE98
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE95
        dw      XT_BZERO
        dw      XT_LIT
        dw      $14AB
        dw      XT_LIT
        dw      $FEA6
        dw      XT_bang
        dw      XT_LITbyte
        db      $3A
        dw      XT_LIT
        dw      $FEA2
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FE93
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $19
        dw      XT_LIT
        dw      $FE99
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FEA0
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE92
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE91
        dw      XT_BZERO
        dw      XT_LIT
        dw      $0D3A
        dw      $0C3F
        dw      XT_LIT
        dw      $0D3E
        dw      $0C3F
        dw      XT_LIT
        dw      $0D42
        dw      $0C3F
        dw      XT_LIT
        dw      $0D46
        dw      $0C3F
        dw      XT_1
        dw      XT_LITbyte
        db      $08
        dw      XT_OUTP
        dw      XT_CLEAR_RENDER_CONTROL_FDAA
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      $FDA9
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FE9C
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE9F
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE86
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE9E
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE9D
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE9A
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FE9B
        dw      XT_BZERO
        dw      XT_LIT
        dw      $00C8
        dw      XT_LITbyte
        db      $0A
        dw      XT_OUTP
        dw      $1F52
        dw      XT_0
        dw      XT_LIT
        dw      $00BF
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $35
        dw      XT_LITbyte
        db      $09
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00C5
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LITbyte
        db      $0C
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $07
        dw      XT_LITbyte
        db      $04
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LIT
        dw      $00C4
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LIT
        dw      $00C3
        dw      XT_OUTP
        dw      XT_INSTALL_INTERRUPT_HANDLER
        dw      XT_RETURN
TERSE_COLON_2770:
        rst     $08
        dw      XT_RETURN
TERSE_COLON_2773:
        rst     $08
        dw      XT_RETURN
TERSE_COLON_2776:
        rst     $08
        dw      XT_RETURN
; Invoke the initialization hooks and install the interrupt handler.
INSTALL_APPLICATION_INTERRUPTS:
        rst     $08
        dw      TERSE_COLON_2773,XT_INSTALL_INTERRUPT_HANDLER,XT_SAVE_TERSE_THREAD_AND_DISPATCH,TERSE_COLON_2776
        dw      XT_RETURN
TERSE_COLON_2784:
        rst     $08
        dw      INSTALL_APPLICATION_INTERRUPTS
        dw      XT_RETURN
TERSE_COLON_2789:
        rst     $08
        dw      XT_LIT
        dw      $FE91
        dw      XT_BONE
        dw      XT_RETURN
        db      $FD,$E5,$E1,$19,$35,$C2,$2D,$28,$23,$7E,$2B,$77,$23,$23,$CB,$46
        db      $C8,$4E,$23,$CB,$51,$20,$61,$CB,$59,$28,$39,$23,$23,$23,$AF,$BE
        db      $28,$19,$35,$20,$16,$CB,$81,$11,$06,$00,$B7,$ED,$52,$36,$00,$CB
        db      $69,$28,$04,$FD,$36,$13,$01,$23,$23,$71,$C9,$2B,$2B,$2B,$CB,$99
        db      $CB,$49,$20,$05,$AF,$96,$77,$18,$0B,$2B,$71,$CB,$61,$23,$23,$28
        db      $01,$23,$46,$C9,$78,$86,$47,$23,$BE,$30,$06,$CB,$E1,$CB,$D9,$18
        db      $11,$20,$06,$CB,$E1,$CB,$D9,$18,$09,$23,$BE,$38,$04,$CB,$A1,$CB
        db      $D9,$2B,$2B,$2B,$71,$C9,$18,$20,$23,$E5,$7E,$23,$96,$ED,$44,$3C
        db      $5F,$16,$00,$CD,$23,$1B,$7D,$E1,$86,$47,$2B,$5E,$1D,$28,$09,$1C
        db      $93,$30,$FD,$83,$90,$ED,$44,$47,$C3,$30,$28,$23,$23,$4E,$C9,$AF
        db      $FD,$BE,$13,$C2,$FB,$28,$FD,$BE,$12,$C2,$FB,$28,$FD,$34,$12,$FD
        db      $6E,$10,$FD,$66,$11,$7D,$B4,$28,$11,$11,$01,$00,$ED,$52,$20,$04
        db      $FD,$36,$13,$01,$FD,$74,$11,$FD,$75,$10,$AF,$FD,$BE,$E4,$28,$0D
        db      $FD,$46,$07,$11,$E4,$FF,$CD,$92,$27,$FD,$70,$07,$AF,$FD,$BE,$F9
        db      $28,$44,$3C,$FD,$BE,$F9,$20,$31,$FD,$7E,$0F,$B7,$28,$2B,$FD,$7E
        db      $FA,$07,$07,$07,$07,$E6,$0F,$3C,$FD,$77,$F3,$FD,$7E,$01,$3D,$FD
        db      $7E,$F7,$28,$06,$5F,$0F,$0F,$0F,$0F,$B3,$FD,$77,$08,$FD,$36,$F8
        db      $01,$FD,$36,$F2,$01,$FD,$36,$F4,$03,$FD,$46,$0E,$11,$F9,$FF,$CD
        db      $92,$27,$FD,$70,$0E,$AF,$FD,$BE,$F2,$28,$28,$FD,$7E,$08,$E6,$0F
        db      $47,$11,$F2,$FF,$CD,$92,$27,$FD,$6E,$01,$2D,$78,$28,$05,$0F,$0F
        db      $0F,$0F,$B0,$FD,$77,$08,$2C,$20,$09,$FD,$7E,$09,$E6,$F0,$B0,$FD
        db      $77,$09,$AF,$FD,$BE,$EB,$28,$0D,$FD,$46,$0A,$11,$EB,$FF,$CD,$92
        db      $27,$FD,$70,$0A,$AF,$AF,$FD,$77,$12,$FD,$4E,$00,$FD,$E5,$E1,$11
        db      $07,$00,$19,$06,$08,$ED,$B3,$C9
; Reset channel state and output eight cleared sound registers. DE points
; to channel state in the alternate register set; EXX restores caller context.
SOUND_RESET_CHANNEL_STATE_AND_REGISTERS:
        push de
        ld hl,$0000
        add hl,de
        ld c,(hl)
        ld b,$08
        push bc
        ld hl,$0006
        add hl,de
        ld bc,$000c
        push hl
        push hl
        pop de
        ld (hl),$00
        inc de
        ldir
        pop hl
        pop bc
        otir
        pop hl
        dec hl
        push hl
        pop de
        dec de
        ld bc,$001b
        ld (hl),$00
        lddr
        exx
        ret
        db      $21,$00,$00,$19,$77,$21,$04,$00,$19,$AF,$77,$23,$77,$C3
        db      $0A,$29,$3E,$18,$D9,$11,$6D,$FD,$18,$E8,$3E,$58,$D9,$11,$3D,$FD
        db      $18,$E0,$CD,$44,$29,$CD,$4C,$29,$FD,$E9,$3A,$FF,$E1,$B7,$28,$0A
        db      $E5,$21,$E7,$E1,$5E,$1C,$CD,$EA,$05,$E1,$EB,$2A,$EB,$E1,$19,$08
        db      $3E,$09,$BC,$30,$03,$21,$00,$09,$EB,$21,$EB,$E1,$CD,$DD,$05,$1E
        db      $0A,$21,$EA,$E1,$C3,$EA,$05,$E6,$77,$EE,$77,$28,$03,$32,$83,$FD
        db      $C9,$2E,$00,$ED,$78,$67,$A2,$BB,$28,$03,$2C,$06,$01,$10,$F4,$7D
        db      $B7,$C9,$0E,$14,$3A,$EA,$E1,$B7,$20,$05,$05,$ED,$78,$AF,$C9,$FE
        db      $0A,$20,$02,$ED,$40,$B7,$C9,$3A,$FF,$E1,$B7,$28,$0B,$3A,$83,$FD
        db      $B7,$20,$05,$DB,$11,$CD,$89,$29,$DB,$10,$CB,$5F,$20,$18,$CD,$73
        db      $06,$21,$EC,$E1,$7E,$B7,$28,$01,$3D,$5F,$CD,$EA,$05,$F3,$3E,$A0
        db      $ED,$B1,$3D,$20,$FB,$C7,$CB,$57,$20,$02,$18,$F1,$01,$10,$00,$3A
        db      $E6,$E1,$EE,$FF,$F5,$16,$01,$A2,$5F,$CD,$93,$29,$20,$24,$21,$E6
        db      $E1,$7E,$CB,$43,$20,$08,$CB,$87,$5F,$CD,$EA,$05,$18,$14,$CB,$C7
        db      $5F,$CD,$EA,$05,$2A,$F6,$E1,$CD,$5C,$29,$21,$E9,$E1,$5E,$1C,$CD
        db      $EA,$05,$01,$10,$00,$F1,$16,$02,$A2,$5F,$CD,$93,$29,$20,$41,$21
        db      $E6,$E1,$7E,$CB,$4B,$20,$08,$CB,$8F,$5F,$CD,$EA,$05,$18,$31,$CB
        db      $CF,$5F,$CD,$EA,$05,$D9,$2A,$F6,$E1,$ED,$5B,$F4,$E1,$ED,$52,$D9
        db      $28,$10,$2A,$F4,$E1,$CD,$5C,$29,$21,$E8,$E1,$5E,$1C,$CD,$EA,$05
        db      $18,$0E,$2A,$F6,$E1,$CD,$5C,$29,$21,$E9,$E1,$5E,$1C,$CD,$EA,$05
        db      $06,$00,$21,$E9,$E1,$7E,$B7,$28,$0C,$06,$01,$CD,$A4,$29,$20,$05
        db      $5E,$1D,$CD,$EA,$05,$21,$E8,$E1,$7E,$B7,$28,$0E,$78,$F6,$02,$47
        db      $CD,$A4,$29,$20,$05,$5E,$1D,$CD,$EA,$05,$21,$EA,$E1,$5E,$1D,$CD
        db      $EA,$05,$3A,$F8,$FE,$3C,$FE,$3C,$20,$08,$2A,$F9,$FE,$23,$22,$F9
        db      $FE,$AF,$21,$F8,$FE,$77,$C9,$F5,$C5,$D5,$E5,$D9,$08,$F5,$C5,$D5
        db      $E5,$FD,$E5,$DD,$E5,$3A,$83,$FD,$B7,$28,$0E,$FD,$21,$6D,$FD,$CD
        db      $31,$28,$FD,$21,$3D,$FD,$CD,$31,$28,$CD,$B9,$29,$C3,$C5,$12
; Indexed Astrocade sound-port write. $FD81 points at per-channel state;
; B selects a register-offset slot, HL supplies the output byte.
; The helper fetches the effective output port from channel state,
; writes the byte with OUT (C),A and returns to its native caller.
WRITE_INDEXED_IO_REGISTER:
        ld de,(CURRENT_SOUND_CHANNEL_PTR_ADDR)
        ld c,l
        ld hl,$0000
        add hl,de
        ld a,(hl)
        sub b
        ld l,c
        ld c,a
        ld a,l
        out (c),a
        ret
; Sound writer formerly embedded in a raw DB span. Same 15 instruction bytes.
; (value -- ) Output register offset 8, then update state offset +$0E.
SOUND_WRITE_REGISTER_08:
        exx
        pop hl
        ld b,$08
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$000e
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_01:
        exx
        pop hl
        ld b,$01
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$0007
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_02:
        exx
        pop hl
        ld b,$02
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$0008
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_03:
        exx
        pop hl
        ld b,$03
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$0009
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_PAIR_02_03:
        rst     $08
        dw      SOUND_WRITE_REGISTER_02
        dw      SOUND_WRITE_REGISTER_03
        dw      XT_RETURN
SOUND_WRITE_REGISTER_04:
        exx
        pop hl
        ld b,$04
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$000a
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_07:
        exx
        pop hl
        ld b,$07
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$000d
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_06:
        exx
        pop hl
        ld b,$06
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$000c
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_05:
        exx
        pop hl
        ld b,$05
        call WRITE_INDEXED_IO_REGISTER
        ld hl,$000b
        add hl,de
        ld (hl),a
        exx
        jp (iy)
SOUND_WRITE_REGISTER_TRIO_05_07:
        rst     $08
        dw      SOUND_WRITE_REGISTER_05
        dw      SOUND_WRITE_REGISTER_06
        dw      SOUND_WRITE_REGISTER_07
        dw      XT_RETURN
; Sound-channel state helper: store BC to state offsets +2/+3
; and clear the update flag at +$13.
NATIVE_2B7A:
        ld hl,$0002
        ld de,(CURRENT_SOUND_CHANNEL_PTR_ADDR)
        add hl,de
        ld (hl),c
        inc hl
        ld (hl),b
        ld hl,$0013
        add hl,de
        ld (hl),$00
        ret
; State update helper formerly encoded as two raw DB rows.
; Refresh the channel state, inspect the saved word at +$04, and flag it
; when the saved word is nonzero; return through the TERSE dispatcher.
SOUND_REFRESH_CHANNEL_STATE:
        call NATIVE_2B7A
        call SOUND_RESET_CHANNEL_STATE_AND_REGISTERS
        ld de,$0004
        ld hl,(CURRENT_SOUND_CHANNEL_PTR_ADDR)
        add hl,de
        ld c,(hl)
        inc hl
        ld b,(hl)
        ld a,b
        or c
        jr z,SOUND_REFRESH_CHANNEL_DONE
        call NATIVE_2B7A
        ld (hl),$01
SOUND_REFRESH_CHANNEL_DONE:
        pop bc
        jp (iy)
; Sound-channel state setup: save BC at offset +$10,
; call common state initialization and resume TERSE.
SOUND_SET_CHANNEL_WORD_10:
        exx
        pop bc
        ld hl,(CURRENT_SOUND_CHANNEL_PTR_ADDR)
        ld de,$0010
        add hl,de
        ld (hl),c
        inc hl
        ld (hl),b
        exx
        call NATIVE_2B7A
        pop bc
        jp (iy)
; Load six consecutive stack-provided bytes into the sound-channel
; state buffer (backwards from state offset +5).
SOUND_LOAD_SIX_STATE_BYTES:
        pop de
        ld hl,(CURRENT_SOUND_CHANNEL_PTR_ADDR)
        add hl,de
        ld de,$0005
        add hl,de
        ld a,$06
L2BC6:
        pop de
        ld (hl),e
        dec hl
        dec a
        jr nz,L2BC6
        jp (iy)
; Native sound-state helper, byte-decoded from the $2BCE raw DB area.
; Compare the new state value in L to cached (IY+6); when the threshold
; permits, refresh channel state offsets +$13/+6/+2/+3 through $290A.
SOUND_UPDATE_CHANNEL_BOUNDS:
        push iy
        push de
        pop iy
        ld a,l
        cp (iy+6)
        jr c,SOUND_CHANNEL_RESTORE_IY
        push de
        exx
        pop de
        call SOUND_RESET_CHANNEL_STATE_AND_REGISTERS
        ld (iy+19),$01
        ld (iy+6),l
        ld (iy+2),c
        ld (iy+3),b
SOUND_CHANNEL_RESTORE_IY:
        pop iy
        ret
; Native TERSE entry: consume two stack operands, update channel state,
; restore BC threaded IP from IX control stack and dispatch via IY.
SOUND_RECORD_CHANNEL_STATE:
        pop de
        pop hl
        call SOUND_UPDATE_CHANNEL_BOUNDS
        ld c,(ix+0)
        inc ix
        ld b,(ix+0)
        inc ix
        jp (iy)
; Fixed-ROM TERSE sound-state setup. Both branches share the native
; channel recorder ($2BEF) and state refresh ($2B8C), using different
; RAM control blocks ($FD6D and $FD3D).
SOUND_SETUP_CHANNEL_FD6D:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $FD6D    ; inline state pointer
        dw      SOUND_RECORD_CHANNEL_STATE
        dw      SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
SOUND_SETUP_CHANNEL_FD3D:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $FD3D    ; inline state pointer
        dw      SOUND_RECORD_CHANNEL_STATE
        dw      SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
SOUND_SETUP_BOTH_CHANNELS:
        rst     $08
        dw      $2954
        dw      SOUND_SETUP_CHANNEL_FD6D
        dw      SOUND_SETUP_CHANNEL_FD3D
        dw      XT_RETURN
NATIVE_2C23:
        ld a,($fd80)
        or a
        jr z,L2C34
        push bc
        ld bc,($fd6f)
        ld hl,$fd6d
        ld (CURRENT_SOUND_CHANNEL_PTR_ADDR),hl
L2C34:
        jp (iy)
NATIVE_2C36:
        ld a,($fd50)
        or a
        jr z,L2C47
        push bc
        ld bc,($fd3f)
        ld hl,$fd3d
        ld (CURRENT_SOUND_CHANNEL_PTR_ADDR),hl
L2C47:
        jp (iy)
        db      $CF,$99,$15,$09,$01,$83,$FD,$53,$01,$EA,$03,$5A,$2C,$23,$2C,$36
        db      $2C,$E7,$15,$2A,$01,$EA,$03,$4C,$2C,$FD,$00,$CF,$09,$01,$B9,$2A
        db      $09,$01,$A4,$FE,$61,$05,$2A,$01,$09,$01,$0A,$FD,$12,$01,$17,$A2
        db      $21,$09,$01,$0A,$FD,$49,$2C,$54,$29,$00,$2C,$0D,$2C,$32,$0C,$FD
        db      $00
TERSE_COLON_2C8A:
        rst     $08
        dw      XT_LIT
        dw      $FDA9
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_2C93:
        rst     $08
        dw      $1E72
        dw      XT_0
        dw      XT_DUP
        dw      XT_LIT
        dw      $00C3
        dw      XT_OUTP
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_RETURN
TERSE_COLON_2CA4:
        rst     $08
        dw      XT_LIT
        dw      $FDA9
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_BONE
        dw      XT_SET_OBJECT_MODE_2
        dw      REFRESH_CURRENT_OBJECT_GLYPH
        dw      TERSE_COLON_2C8A
        dw      XT_RETURN
SWAP_LOW_BYTE_NIBBLES:
        pop hl
        ld a,l
        rrca
        rrca
        rrca
        rrca
        ld l,a
        push hl
        jp (iy)
TERSE_COLON_2CC3:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_SELECTED_SLOT_ADDR
        dw      XT_Bat
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_Bat
        dw      XT_equal
        dw      XT_RETURN
FETCH_BYTE_F727:
        rst     $08
        dw      XT_LIT
        dw      $F727
        dw      XT_Bat
        dw      XT_RETURN
SET_OBJ_WORD_48_INCREMENTED:
        rst     $08
        dw      XT_1plus
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $48
        dw      XT_plus
        dw      XT_bang
        dw      XT_RETURN
TERSE_COLON_2CEB:
        rst     $08
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_RETURN
TERSE_COLON_2CF2:
        rst     $08
        dw      TERSE_COLON_2CEB
        dw      XT_RETURN
TERSE_COLON_2CF7:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_RETURN
SET_OBJ_WORD_1D_INIT_DRAW:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      TERSE_COLON_2CA4
        dw      XT_RETURN
NATIVE_2D07:
        ld d,l
SCREEN_INTERCEPT_DRAW_NATIVE_2D08:
        ; ( four arguments -- ): configure screen intercept/masked drawing.
        di
        pop hl
        ld a,$10
        or l
        out (PORT_SCREEN_INTERCEPT),a
        pop hl
        ld d,l
        pop hl
        ld e,l
        pop hl
        push bc
        push ix
        ld ix,$2d07
        ld bc,$0006
        ld a,$0f
        out (PORT_SCREEN_WRITE_MASK),a
        call FIXED_CONFIGURE_INTERCEPT_AND_EXPANSION
        pop ix
        pop bc
        ei
        jp (iy)
; Stage 5: display-intercept action; invoked by normal application at PPS8:$BBF4.
; Sets up a four-parameter screen masked-write native entry at $2D08.
SCREEN_INTERCEPT_ACTION_2D2B:
        rst     $08
        dw      XT_0    ; zero
        dw      XT_LITbyte    ; byte literal
        db      $4F    ; source value
        dw      XT_LIT    ; word literal
        dw      $00C8    ; source value
        dw      XT_0    ; zero
        dw      SCREEN_INTERCEPT_DRAW_NATIVE_2D08    ; native drawing action
        dw      XT_RETURN
; ( four arguments -- ) Threaded entry to native screen intercept drawing.
SCREEN_INTERCEPT_DRAW_ACTION:
        rst     $08
        dw      SCREEN_INTERCEPT_DRAW_NATIVE_2D08
        dw      XT_RETURN
; Load a fixed four-argument draw operation, then invoke the native service.
SCREEN_INTERCEPT_FIXED_ARGS:
        rst     $08
        dw      XT_LIT
        dw      $10E1
        dw      XT_LITbyte
        db      $4C
        dw      XT_LIT
        dw      $0090
        dw      XT_0
        dw      SCREEN_INTERCEPT_DRAW_NATIVE_2D08
        dw      XT_RETURN
TERSE_COLON_2D52:
        rst     $08
        dw      XT_DO
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_I
        dw      XT_LIT
        dw      $FDB0
        dw      XT_plus
        dw      XT_SBbang
        dw      XT_1plus
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_RETURN
TERSE_COLON_2D6B:
        rst     $08
        dw      XT_LITbyte
        db      $0C
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_2D52
        dw      XT_LIT
        dw      $FDAF
        dw      XT_BONE
        dw      XT_RETURN
LOAD_PRESENTATION_30_AND_SET_FDAF:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_0
        dw      TERSE_COLON_2D52
        dw      XT_LIT
        dw      $FDAF
        dw      XT_BONE
        dw      XT_RETURN
; Fixed presentation pattern, also selected from question ROMs.
FIXED_PRESENTATION_PATTERN_DATA:
        db      $0D,$00,$00,$00,$00,$0C,$0F,$0D,$00
FIXED_PRESENTATION_RESTORE_DATA:
        db      $00,$00,$00,$0D,$06,$06,$0F
        db      $03,$07,$00,$0F,$00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$06,$00
        db      $00,$08,$00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B
        db      $0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F,$00,$00,$04,$0D,$1E,$2A,$3F
        db      $00,$00,$05,$00,$00,$01,$54,$00,$00,$04,$10,$00,$0A,$10,$10,$00
        db      $2E,$08,$40,$00,$AA,$A0,$40,$00,$AA,$88,$28,$00,$AA,$2E,$AA,$00
        db      $AA,$2A,$AA,$00,$2A,$2A,$AA,$00,$0A,$2A,$AA,$00,$00,$0A,$A8,$00
        db      $00,$02,$A0,$00,$00,$00,$04,$0D,$1B,$2A,$3F,$00,$14,$00,$00,$01
        db      $92,$40,$00,$04,$44,$60,$00,$24,$64,$98,$00,$2E,$AA,$AC,$00,$2A
        db      $BA,$E8,$00,$2B,$AA,$A8,$00,$0A,$AE,$B0,$00,$0A,$EA,$A0,$00,$02
        db      $AA,$C0,$00,$00,$BA,$00,$00,$00,$AA,$00,$00,$00,$2C,$00,$00,$00
        db      $00,$04,$0D,$1B,$2E,$3D,$15,$08,$54,$00,$45,$48,$50,$00,$05,$48
        db      $A8,$00,$2E,$10,$BE,$00,$BF,$AA,$FF,$80,$BF,$FF,$FF,$80,$BF,$FF
        db      $FF,$80,$BF,$FF,$FF,$80,$BF,$FF,$FF,$80,$3F,$FF,$FE,$00,$2F,$FF
        db      $FA,$00,$0B,$FF,$E8,$00,$00,$AB,$80,$00,$00,$00,$04,$0D,$1B,$2A
        db      $3F,$15,$24,$28,$00,$45,$44,$56,$00,$2A,$10,$AA,$80,$AA,$AA,$AA
        db      $80,$AA,$AA,$AA,$80,$AA,$AA,$AA,$80,$AA,$AA,$AA,$80,$AA,$AA,$AA
        db      $80,$AA,$AA,$AA,$80,$2A,$AA,$AA,$00,$2A,$AA,$AA,$00,$0A,$AA,$A8
        db      $00,$02,$E2,$E0,$00,$00,$00,$04,$0D,$1E,$2B,$3F,$11,$54,$82,$C0
        db      $00,$12,$BA,$80,$02,$06,$A2,$00,$0A,$C0,$80,$80,$22,$20,$2C,$C0
        db      $AC,$AE,$A8,$00,$A8,$A8,$C2,$00,$22,$22,$A3,$00,$0A,$C0,$2C,$00
        db      $0A,$88,$A8,$00,$02,$2B,$20,$00,$00,$2A,$00,$00,$00,$08,$00,$00
        db      $00,$00,$03,$0D,$1E,$2D,$3F,$14,$00,$00,$51,$00,$00,$08,$B4,$00
        db      $CA,$2A,$40,$86,$C2,$A0,$86,$A4,$68,$61,$AA,$05,$28,$5A,$80,$1A
        db      $06,$E0,$06,$81,$64,$01,$64,$19,$00,$59,$00,$00,$06,$90,$00,$00
        db      $04,$0D,$1D,$2E,$3F,$00,$56,$80,$00,$01,$55,$A0,$00,$07,$55,$68
        db      $00,$05,$55,$68,$00,$07,$55,$58,$00,$07,$55,$68,$00,$05,$55,$68
        db      $00,$07,$55,$98,$00,$1A,$AA,$AA,$00,$DD,$DD,$56,$80,$00,$00,$00
        db      $00,$01,$A0,$00,$00,$00,$80,$00,$00,$00,$00,$04,$0D,$19,$2A,$3D
        db      $10,$08,$01,$00,$14,$2A,$05,$00,$14,$AA,$85,$00,$1E,$AA,$AD,$00
        db      $1F,$BB,$BD,$00,$17,$FB,$F5,$00,$05,$CC,$D4,$00,$01,$4C,$50,$00
        db      $00,$4C,$40,$00,$00,$0C,$00,$00,$00,$0C,$00,$00,$00,$0C,$00,$00
        db      $00,$0C,$00,$00,$00,$00,$04,$0D,$19,$2F,$30,$00,$55,$00,$00,$05
        db      $41,$50,$00,$15,$41,$54,$00,$15,$55,$54,$00,$05,$55,$50,$00,$00
        db      $8A,$00,$00,$00,$88,$00,$00,$00,$82,$00,$00,$00,$88,$00,$00,$00
        db      $82,$00,$00,$00,$88,$00,$00,$00,$22,$00,$00,$00,$08,$00,$00
; Direct 2-bpp object image; four-byte geometry, 4 source bytes per row, 13 rows; descriptor operand pps9:$C87E.
PROGRAM_IMAGE_2FCB:
        db      $00
        db      $00,$04,$0D,$1A,$2D,$3E,$00,$00,$00,$00,$1B,$C0,$BD,$00,$60,$73
        db      $43,$40,$C0,$33,$00,$C0,$D0,$3F,$01,$C0,$F0,$11,$03,$C0,$70,$2E
        db      $03,$40,$34,$3F,$07,$00,$01,$C0,$D0,$00,$1F,$0C,$35,$00,$2C,$33
        db      $0E,$00,$03,$C0,$F0,$00,$00
PROGRAM_IMAGE_2FCB_END:
        db      $00,$00,$00,$00,$FF,$03,$0B,$1E,$2B
        db      $3A,$15,$55,$54,$55,$55,$55,$55,$55,$55,$00,$00,$00,$99,$29,$8A
        db      $00,$00,$00,$DD,$DD,$DD,$CC,$CC,$F3,$00,$00,$00,$55,$55,$55,$37
        db      $77,$74,$00,$00,$04,$0D,$1E,$2D,$3A,$06,$66,$64,$00,$A4,$00,$06
        db      $40,$40,$DB,$C0,$80,$0F,$BF,$58,$00,$3E,$DD,$BF,$00,$07,$FD,$D8
        db      $00,$0F,$9F,$7C,$00,$02,$F5,$F0,$00,$03,$DE,$70,$00,$00,$FD,$C0
        db      $00,$00,$1F,$00,$00,$00,$3F,$00,$00,$00,$0C,$00,$00,$00,$00,$04
        db      $0C,$1E,$2F,$3A,$00,$65,$90,$00,$0E,$56,$E7,$00,$05,$99,$96,$00
        db      $39,$90,$19,$00,$25,$C0,$09,$80,$16,$00,$06,$40,$25,$00,$05,$80
        db      $16,$C0,$39,$40,$27,$B0,$E6,$C0,$09,$65,$59,$00,$01,$96,$64,$00
        db      $00,$59,$90,$00,$00,$00,$04,$0D,$1D,$2E,$3C,$00,$04,$00,$00,$00
        db      $60,$00,$00,$06,$01,$00,$00,$10,$16,$80,$00,$41,$A2,$60,$00,$06
        db      $26,$28,$00,$26,$58,$AA,$00,$20,$29,$99,$40,$2F,$00,$00,$00,$2C
        db      $CC,$CC,$C0,$2F,$33,$33,$00,$0A,$0F,$FF,$C0,$00,$AA,$AA,$80,$00
        db      $00,$04,$0D,$1F,$2D,$3E,$00,$55,$40,$00,$01,$55,$50,$00,$02,$66
        db      $60,$00,$05,$55,$54,$00,$00,$00,$00,$00,$02,$BB,$B0,$00,$00,$CF
        db      $C0,$00,$02,$EE,$E0,$00,$00,$03,$00,$00,$00,$EF,$C0,$00,$00,$FF
        db      $C0,$00,$00,$EF,$C0,$00,$00,$FF,$C0,$00,$00,$00,$04,$0D,$1F,$2E
        db      $3D,$00,$11,$00,$00,$00,$00,$00,$00,$02,$7F,$60,$00,$0B,$00,$38
        db      $00,$0C,$33,$00,$00,$0B,$22,$00,$00,$02,$7F,$60,$00,$00,$00,$38
        db      $00,$00,$33,$0C,$00,$0F,$22,$38,$00,$02,$7F,$60,$00,$00,$00,$00
        db      $00,$00,$22,$00,$00,$00,$00,$04,$0C,$1A,$20,$30,$15,$40,$55,$00
        db      $55,$51,$55,$40,$55,$55,$55,$40,$55,$55,$55,$40,$55,$55,$55,$40
        db      $15,$55,$55,$00,$15,$55,$55,$00,$05,$55,$54,$00,$01,$55,$50,$00
        db      $00,$55,$40,$00,$00,$15,$00,$00,$00,$04,$00,$00,$C5,$2D,$00,$2E
        db      $3B,$2E,$76,$2E,$B1,$2E,$EC,$2E,$CB,$2F,$06,$30,$2E,$30,$69,$30
        db      $A0,$30,$DB,$30,$1A,$2F,$55,$2F,$90,$2F,$16,$31,$51,$31
; Direct 2-bpp object image; four-byte geometry, 6 source bytes per row, 21 rows; descriptor operand pps9:$C6DC.
PROGRAM_IMAGE_31AA:
        db      $00,$00
        db      $06,$15,$1A,$2C,$3D,$00,$00,$29,$40,$00,$00,$00,$00,$A0,$50,$00
        db      $00,$00,$00,$8F,$10,$00,$00,$00,$02,$8F,$14,$00,$00,$00,$02,$3F
        db      $C4,$00,$00,$00,$0A,$3F,$C5,$00,$00,$00,$08,$FF,$F1,$00,$00,$00
        db      $28,$FF,$F1,$40,$00,$00,$23,$FF,$FC,$40,$00,$00,$A3,$FF,$FC,$50
        db      $00,$00,$8F,$F0,$FF,$10,$00,$02,$8F,$F0,$FF,$14,$00,$02,$3F,$F0
        db      $FF,$C4,$00,$0A,$3F,$FF,$FC,$C5,$00,$08,$FF,$FF,$FF,$31,$00,$28
        db      $FF,$FF,$FF,$31,$40,$23,$FF,$FF,$FF,$CC,$40,$A3,$FF,$FF,$C0,$0C
        db      $50,$8F,$FF,$FF,$FF,$FF,$10,$00,$00,$00,$00,$00,$10,$01,$55,$55
PROGRAM_IMAGE_31AA_END:
        db      $55,$55,$50
; Direct 2-bpp object image; four-byte geometry, 5 source bytes per row, 20 rows; descriptor operand pps9:$C6EC.
PROGRAM_IMAGE_322F:
        db      $00,$00,$05,$14,$1A,$2C,$3D,$AA,$AA,$AA,$80,$00,$80
        db      $00,$00,$00,$40,$8F,$FF,$FF,$FC,$14,$8F,$FF,$FF,$FF,$C5,$8F,$FF
        db      $FF,$FF,$F1,$8F,$FF,$0F,$FF,$F1,$8F,$FF,$0F,$FF,$F1,$8F,$FF,$FF
        db      $FF,$C5,$8F,$FF,$FF,$FF,$14,$8F,$FF,$FF,$F0,$40,$8F,$FF,$FF,$FF
        db      $14,$8F,$FF,$FF,$FF,$C5,$8F,$FF,$0F,$FF,$F1,$8F,$FF,$0F,$FC,$F1
        db      $8F,$FF,$FF,$FC,$F1,$8F,$FF,$FF,$F3,$F1,$8F,$FF,$F0,$0F,$C5,$0F
        db      $FF,$FF,$FC,$14,$00,$00,$00,$00,$50,$01,$55
PROGRAM_IMAGE_322F_END:
        db      $55,$55,$00
; Direct 2-bpp object image; four-byte geometry, 6 source bytes per row, 22 rows; descriptor operand pps8:$B4D6.
PROGRAM_IMAGE_329A:
        db      $00,$00
        db      $06,$16,$1A,$2C,$3D,$00,$00,$2A,$AA,$00,$00,$00,$02,$80,$00,$A0
        db      $00,$00,$28,$3F,$FF,$00,$00,$00,$83,$FF,$FF,$F0,$00,$02,$3F,$FF
        db      $FF,$FF,$00,$08,$FF,$FF,$FF,$FF,$C0,$23,$FF,$FF,$FF,$FC,$00,$23
        db      $FF,$FF,$FF,$C1,$40,$8F,$FF,$FF,$F0,$14,$00,$8F,$FF,$FF,$01,$40
        db      $00,$0F,$FF,$F0,$14,$00,$00,$0F,$FF,$FF,$00,$00,$00,$0F,$FF,$FF
        db      $F0,$00,$00,$0F,$FF,$FC,$3F,$C0,$00,$03,$FF,$FF,$C0,$FC,$00,$03
        db      $FF,$FF,$FF,$03,$C0,$00,$FF,$FF,$FF,$CF,$00,$00,$3F,$FF,$FC,$3C
        db      $50,$00,$0F,$FF,$FF,$C1,$40,$00,$00,$FF,$FC,$15,$00,$00,$05,$00
        db      $01,$50,$00,$00,$00,$55
PROGRAM_IMAGE_329A_END:
        db      $55,$00,$00
; Advance byte at pointer - 1; image geometry at pointer; character codes $47. Consumer $1FC4 and $2034.
GLYPH_RECORD_3326:
        db      $03,$00,$00,$01,$05,$40,$A0
        db      $A0,$A0,$40
GLYPH_RECORD_3326_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $48. Consumer $1FC4 and $2034.
GLYPH_RECORD_3330:
        db      $01,$00,$00,$01,$05,$40,$40,$40,$40,$40
GLYPH_RECORD_3330_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $49. Consumer $1FC4 and $2034.
GLYPH_RECORD_333A:
        db      $03,$00,$00
        db      $01,$05,$E0,$20,$E0,$80,$E0
GLYPH_RECORD_333A_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4A. Consumer $1FC4 and $2034.
GLYPH_RECORD_3344:
        db      $03,$00,$00,$01,$05,$E0,$20,$60,$20
        db      $E0
GLYPH_RECORD_3344_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4B. Consumer $1FC4 and $2034.
GLYPH_RECORD_334E:
        db      $03,$00,$00,$01,$05,$A0,$A0,$E0,$20,$20
GLYPH_RECORD_334E_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4C. Consumer $1FC4 and $2034.
GLYPH_RECORD_3358:
        db      $03,$00,$00,$01,$05
        db      $E0,$80,$C0,$20,$C0
GLYPH_RECORD_3358_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4D. Consumer $1FC4 and $2034.
GLYPH_RECORD_3362:
        db      $03,$00,$00,$01,$05,$E0,$80,$E0,$A0,$E0
GLYPH_RECORD_3362_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4E. Consumer $1FC4 and $2034.
GLYPH_RECORD_336C:
        db      $03
        db      $00,$00,$01,$05,$E0,$20,$40,$40,$40
GLYPH_RECORD_336C_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $4F. Consumer $1FC4 and $2034.
GLYPH_RECORD_3376:
        db      $03,$00,$00,$01,$05,$E0,$A0
        db      $E0,$A0,$E0
GLYPH_RECORD_3376_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $50. Consumer $1FC4 and $2034.
GLYPH_RECORD_3380:
        db      $03,$00,$00,$01,$05,$E0,$A0,$E0,$20,$E0
GLYPH_RECORD_3380_END:
        db      $03,$50,$47
        db      $47,$03,$4F,$47,$47,$03,$4E,$47,$47,$03,$4D,$47,$47,$03,$4C,$47
        db      $47,$03,$4B,$47,$47,$03,$4A,$47,$47,$03,$49,$47,$47,$03,$48,$47
        db      $47,$01,$47,$01,$2E
TERSE_COLON_33B1:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_RETURN
TERSE_COLON_33BC:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LIT
        dw      $FF70
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $F6EA
        dw      XT_BZERO
L33D3:
        dw      XT_LIT
        dw      $F6EA
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LIT
        dw      $3389
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      REFRESH_CURRENT_OBJECT_GLYPH
        dw      XT_LITbyte
        db      $0A
        dw      TERSE_COLON_33B1
        dw      XT_LITbyte
        db      $24
        dw      XT_less
        dw      XT_0BRANCH
        dw      L3407
        dw      XT_LITbyte
        db      $08
        dw      TERSE_COLON_33B1
        dw      XT_LIT
        dw      $33AF
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      REFRESH_CURRENT_OBJECT_GLYPH
        dw      XT_LITbyte
        db      $08
        dw      TERSE_COLON_33B1
        dw      REFRESH_CURRENT_OBJECT_GLYPH
L3407:
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_33B1
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $F6EA
        dw      XT_plusBbang
        dw      XT_LIT
        dw      $F6EA
        dw      XT_Bat
        dw      XT_LITbyte
        db      $27
        dw      XT_gt
        dw      XT_0BRANCH
        dw      L33D3
        dw      XT_RETURN
; Advance byte at pointer - 1; image geometry at pointer; character codes $3F. Consumer $1FC4 and $2034.
GLYPH_RECORD_3427:
        db      $06,$00,$00,$01,$0A,$78,$FC,$CC,$0C,$3C,$38,$30,$30,$00,$30
GLYPH_RECORD_3427_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $25. Consumer $1FC4 and $2034.
GLYPH_RECORD_3436:
        db      $06
        db      $00,$00,$01,$0A,$E4,$A4,$EC,$18,$30,$60,$C0,$DC,$94,$9C
GLYPH_RECORD_3436_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $21, $5D. Consumer $1FC4 and $2034.
GLYPH_RECORD_3445:
        db      $08,$00
        db      $00,$01,$0A,$0F,$09,$1A,$14,$28,$30,$60,$00,$C0,$C0
GLYPH_RECORD_3445_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $3A. Consumer $1FC4 and $2034.
GLYPH_RECORD_3454:
        db      $02,$00,$02
        db      $01,$05,$C0,$C0,$00,$C0,$C0
GLYPH_RECORD_3454_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $2C. Consumer $1FC4 and $2034.
GLYPH_RECORD_345E:
        db      $02,$00,$FF,$01,$03,$C0,$C0,$80
GLYPH_RECORD_345E_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $22. Consumer $1FC4 and $2034.
GLYPH_RECORD_3466:
        db      $05
        db      $00,$07,$01,$03,$D8,$D8,$D8
GLYPH_RECORD_3466_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $26. Consumer $1FC4 and $2034.
GLYPH_RECORD_346E:
        db      $06,$00,$00,$01,$0A,$60,$90,$90,$90
        db      $60,$60,$94,$98,$9C,$74
GLYPH_RECORD_346E_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $27. Consumer $1FC4 and $2034.
GLYPH_RECORD_347D:
        db      $02,$00,$07,$01,$03,$40,$C0,$80
GLYPH_RECORD_347D_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $3D. Consumer $1FC4 and $2034.
GLYPH_RECORD_3485:
        db      $05,$00
        db      $00,$01,$0A,$00,$00,$00,$F8,$00,$F8,$00,$00,$00,$00
GLYPH_RECORD_3485_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $3B. Consumer $1FC4 and $2034.
GLYPH_RECORD_3494:
        db      $02,$00,$FF
        db      $01,$07,$C0,$C0,$00,$C0,$C0,$80,$80
GLYPH_RECORD_3494_END:
        db      $E1,$7D,$B4,$28,$01,$E5,$E5
        db      $FD,$E9
TERSE_COLON_34A8:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_MODE_FLAGS_ADDR
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_34B1:
        rst     $08
        dw      TERSE_COLON_2645
        dw      XT_LITbyte
        db      $15
        dw      XT_READ_PORT_AND_DISCARD
        dw      XT_LIT
        dw      $2D95
        dw      LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      $2C64
        dw      XT_RETURN
TERSE_COLON_34C3:
        rst     $08
        dw      XT_LIT
        dw      $F758
        dw      XT_LITbyte
        db      $10
        dw      XT_0
        dw      XT_DO
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_I
        dw      XT_ARRAY
        dw      $FD89
        dw      XT_bang
        dw      XT_LITbyte
        db      $44
        dw      XT_plus
        dw      XT_I
        dw      XT_Bbang
        dw      XT_LITbyte
        db      $51
        dw      XT_plus
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_LIT
        dw      $FD87
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FD88
        dw      XT_BZERO
        dw      XT_RETURN
TERSE_COLON_34FB:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_SELECTED_SLOT_ADDR
        dw      XT_Bat
        dw      XT_LITbyte
        db      $04
        dw      XT_less
        dw      XT_RETURN
        db      $CF,$12,$01,$03,$2A,$01,$6F,$02,$B8,$02,$25,$01,$F4,$F6,$4C,$01
        db      $B8,$02,$09,$01,$26,$F7,$53,$01,$CF,$01,$EA,$03,$2D,$35,$08,$16
        db      $E2,$03,$52,$35,$12,$01,$44,$5A,$01,$53,$01,$36,$01,$12,$01,$08
        db      $08,$02,$EA,$03,$47,$35,$09,$01,$88,$FD,$E2,$03,$50,$35,$12,$01
        db      $08,$60,$01,$09,$01,$87,$FD,$99,$1A,$8A,$02,$FB,$34,$E3,$01,$EA
        db      $03,$62,$35,$09,$01,$FA,$F6,$3A,$05,$FD,$00,$CF,$09,$01,$FB,$F6
        db      $4C,$01,$FB,$34,$EA,$03,$77,$35,$08,$16,$E2,$03,$9D,$35,$12,$01
        db      $44,$5A,$01,$53,$01,$36,$01,$12,$01,$08,$08,$02,$EA,$03,$91,$35
        db      $09,$01,$88,$FD,$E2,$03,$95,$35,$09,$01,$87,$FD,$99,$1A,$09,$01
        db      $FA,$F6,$3A,$05,$FD,$00,$CF,$12,$01,$4A,$3C,$1D,$93,$2C,$DC,$1E
        db      $D4,$2C,$EA,$03,$BF,$35,$09,$01,$41,$E1,$09,$01,$23,$F7,$09,$01
        db      $8C,$00,$E2,$03,$CB,$35,$09,$01,$40,$E1,$09,$01,$22,$F7,$09,$01
        db      $67,$FF,$24,$1D,$53,$01,$36,$01,$12,$01,$10,$1C,$02,$EA,$03,$DF
        db      $35,$43,$01,$12,$01,$10,$25,$01,$88,$31,$4C,$01,$8E,$1E,$0C,$1E
        db      $12,$01,$4E,$3C,$1D,$09,$01,$FD,$F6,$36,$01,$B4,$1C,$46,$01,$53
        db      $01,$2A,$01,$12,$01,$03,$F1,$02,$12,$01,$02,$6D,$21,$12,$01,$02
        db      $CA,$02,$32,$05,$86,$21,$12,$01,$0D,$7D,$1E,$83,$20,$93,$2C,$FD
        db      $00,$CF,$30,$01,$09,$01,$6D,$FD,$EF,$2B,$12,$01,$00,$12,$01,$00
        db      $2E,$2B,$12,$01,$10,$A8,$2B,$09,$01,$88,$00,$35,$2B,$12,$01,$0F
        db      $12,$01,$00,$2E,$2B,$12,$01,$40,$F2,$2A,$09,$01,$80,$00,$12,$01
        db      $40,$12,$01,$60,$71,$2B,$12,$01,$03,$12,$01,$02,$12,$01,$03,$09
        db      $01,$F9,$FF,$12,$01,$00,$12,$01,$60,$09,$01,$F9,$FF,$BB,$2B,$12
        db      $01,$10,$A8,$2B,$8C,$2B,$FD,$00,$CF,$30,$01,$09,$01,$3D,$FD,$EF
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$16,$A8,$2B,$09,$01
        db      $88,$00,$35,$2B,$12,$01,$0F,$12,$01,$00,$2E,$2B,$12,$01,$40,$F2
        db      $2A,$09,$01,$80,$00,$12,$01,$40,$12,$01,$60,$71,$2B,$12,$01,$03
        db      $12,$01,$02,$12,$01,$03,$09,$01,$F9,$FF,$12,$01,$00,$12,$01,$60
        db      $09,$01,$F9,$FF,$BB,$2B,$12,$01,$10,$A8,$2B,$8C,$2B,$FD,$00
TERSE_COLON_36C8:
        rst     $08
        dw      XT_LIT
        dw      $FD83
        dw      XT_BONE
        dw      $361A
        dw      $3671
        dw      XT_RETURN
TERSE_COLON_36D5:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $0D
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF64
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FF9C
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $009C
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FF9C
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $009C
        dw      XT_DUP
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LITbyte
        db      $2D
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LITbyte
        db      $2E
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $2E
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_LIT
        dw      $FF64
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FF63
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FF63
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FF9C
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      TERSE_COLON_2C93
        dw      XT_RETURN
; Direct 2-bpp object image; four-byte geometry, 3 source bytes per row, 10 rows; descriptor operand pps9:$CAD3.
PROGRAM_IMAGE_3732:
        db      $07,$00,$03,$0A,$0F,$00,$00,$3F,$C0,$00,$7F,$E0,$00,$FF,$F0,$00
        db      $FF,$F0,$00,$FF,$F0,$00,$FF,$F0,$00,$7F,$E0,$00,$3F,$C0,$00,$0F
        db      $00,$00
PROGRAM_IMAGE_3732_END:
; Animation frame with four-byte geometry, 3 source bytes per row, 10 rows; frame-list descriptor pps2:$3798.
PROGRAM_IMAGE_3754:
        db      $06,$00,$03,$0A,$1E,$00,$00,$7F,$80,$00,$1F,$C0,$00,$0F
        db      $E0,$00,$07,$E0,$00,$07,$E0,$00,$0F,$E0,$00,$1F,$C0,$00,$7F,$80
        db      $00,$1E,$00,$00
PROGRAM_IMAGE_3754_END:
; Animation frame with four-byte geometry, 3 source bytes per row, 10 rows; frame-list descriptor pps2:$3798.
PROGRAM_IMAGE_3776:
        db      $06,$00,$03,$0A,$1E,$00,$00,$7F,$80,$00,$FF,$C0
        db      $00,$1F,$E0,$00,$03,$E0,$00,$03,$E0,$00,$1F,$E0,$00,$FF,$C0,$00
        db      $7F,$80,$00,$1E,$00,$00
PROGRAM_IMAGE_3776_END:
; Extended descriptor prefix; flag bit 7 set; operand pps9:$CD3D. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_3798:
        db      $03,$00,$81
PROGRAM_DESCRIPTOR_HEADER_3798_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_3798:
        db      $04    ; frame duration
        dw      PROGRAM_IMAGE_3754    ; frame image pointer
        db      $03    ; frame duration
        dw      PROGRAM_IMAGE_3776    ; frame image pointer
        db      $03    ; frame duration
        dw      PROGRAM_IMAGE_3732    ; frame image pointer
        db      $00    ; zero-duration redirect
        dw      PROGRAM_FRAME_LIST_3798    ; restart frame list
PROGRAM_FRAME_LIST_3798_END:
; Direct 2-bpp object image; four-byte geometry, 8 source bytes per row, 32 rows; descriptor operand $3CE1.
PROGRAM_IMAGE_37A7:
        db      $20,$F8,$08,$20,$1E,$2A,$3B,$00,$40,$00,$00
        db      $00,$00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$05,$50,$00,$00
        db      $00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$05,$55,$55,$55
        db      $55,$55,$55,$55,$05,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$05,$80,$00,$00
        db      $00,$00,$00,$00,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$8F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$05,$8F,$FF,$FF,$FF,$FF,$FF,$FF,$05,$80,$00,$00
        db      $00,$00,$00,$00,$05,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$05,$55,$55,$55
        db      $55,$55,$55,$55,$05,$55,$55,$55,$55,$55,$55,$55,$05,$00,$00,$00
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$55,$50,$00,$00,$00
PROGRAM_IMAGE_37A7_END:
        db      $00,$00,$00
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 10 rows; descriptor operand pps9:$C76C.
PROGRAM_IMAGE_38AE:
        db      $1A,$00,$0D,$0A
        db      $1F,$20,$30,$15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $55,$00,$01,$41,$54,$10,$00,$14,$10,$55,$55,$41,$55,$55,$05,$50
        db      $41,$54,$10,$55,$04,$10,$55,$55,$01,$55,$55,$05,$50,$41,$54,$10
        db      $55,$04,$10,$55,$55,$41,$55,$55,$05,$50,$41,$54,$10,$55,$04,$10
        db      $55,$55,$41,$55,$55,$00,$01,$41,$54,$10,$00,$14,$10,$55,$55,$41
        db      $55,$55,$05,$55,$41,$54,$10,$55,$54,$10,$55,$55,$41,$55,$55,$05
        db      $55,$41,$54,$10,$55,$54,$10,$55,$55,$41,$55,$55,$05,$55,$50,$00
        db      $50,$55,$54,$10,$00,$55,$41,$55,$15,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55
PROGRAM_IMAGE_38AE_END:
        db      $55,$55,$54
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 10 rows; descriptor operand pps9:$C71C.
PROGRAM_IMAGE_3937:
        db      $1A,$00,$0D,$0A,$1F,$20,$30,$15,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54,$55,$00,$01,$41,$54,$10,$00
        db      $14,$10,$55,$54,$00,$55,$55,$05,$50,$41,$54,$10,$55,$04,$10,$55
        db      $50,$54,$15,$55,$05,$50,$41,$54,$10,$55,$04,$10,$55,$50,$54,$15
        db      $55,$05,$50,$41,$54,$10,$55,$04,$10,$55,$55,$54,$15,$55,$00,$01
        db      $41,$54,$10,$00,$14,$10,$55,$54,$00,$55,$55,$05,$55,$41,$54,$10
        db      $55,$54,$10,$55,$50,$55,$55,$55,$05,$55,$41,$54,$10,$55,$54,$10
        db      $55,$50,$55,$55,$55,$05,$55,$50,$00,$50,$55,$54,$10,$00,$50,$00
        db      $15,$15,$55,$55,$55,$55,$55,$55,$55,$55,$55
PROGRAM_IMAGE_3937_END:
        db      $55,$55,$54
; Direct 2-bpp object image; four-byte geometry, 10 source bytes per row, 14 rows; descriptor operand pps8:$B040.
PROGRAM_IMAGE_39C0:
        db      $12,$FF
        db      $0A,$0E,$1E,$2C,$3D,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55
        db      $55,$54,$00,$05,$55,$55,$55,$55,$55,$55,$55,$54,$00,$05,$55,$55
        db      $55,$55,$55,$55,$55,$54,$00,$05,$55,$55,$55,$55,$55,$55,$55,$54
        db      $00,$05,$55,$55,$55,$55,$55,$55,$55,$54,$00,$05,$55,$55,$55,$55
        db      $55,$55,$55,$54,$00,$05,$55,$55,$55,$55,$55,$55,$55,$54,$00,$05
        db      $55,$55,$55,$55,$55,$55,$55,$54,$00,$05,$55,$55,$55,$55,$55,$55
        db      $55,$54,$00,$05,$55,$55,$55,$55,$55,$55,$55,$54,$00,$05,$40,$00
        db      $00,$00,$00,$00,$00,$54,$00,$05,$40,$00,$00,$00,$00,$00
PROGRAM_IMAGE_39C0_END:
        db      $00,$54
        db      $00
; Direct 2-bpp object image; four-byte geometry, 13 source bytes per row, 21 rows; descriptor operand pps8:$B038.
PROGRAM_IMAGE_3A53:
        db      $1C,$14,$0D,$15,$AF,$11,$01,$00,$00,$00,$00,$00,$00,$05,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$00,$01,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$50,$00,$00,$14,$04,$00,$00,$00,$80,$00,$00,$00
        db      $05,$01,$55,$55,$01,$41,$40,$00,$00,$20,$00,$00,$00,$50,$14,$00
        db      $00,$50,$14,$10,$00,$00,$08,$00,$00,$05,$00,$45,$59,$95,$44,$01
        db      $00,$03,$C0,$02,$00,$00,$50,$01,$14,$15,$50,$51,$00,$10,$01,$40
        db      $00,$83,$45,$00,$04,$53,$C5,$4F,$14,$40,$01,$41,$40,$03,$F3,$D0
        db      $00,$12,$4C,$31,$30,$C6,$10,$10,$00,$34,$0F,$01,$70,$00,$06,$4C
        db      $31,$30,$C6,$40,$00,$10,$0F,$1C,$FC,$70,$00,$25,$8C,$31,$30,$C9
        db      $60,$54,$17,$FF,$1F,$C0,$74,$00,$15,$60,$01,$00,$25,$50,$10,$41
        db      $40,$0F,$3F,$34,$00,$15,$1F,$F4,$7F,$D1,$51,$00,$17,$FD,$07,$F0
        db      $30,$00,$15,$65,$55,$55,$65,$51,$01,$01,$40,$01,$FD,$C0,$01,$25
        db      $55,$58,$95,$55,$61,$05,$17,$F4,$00,$57,$05,$05,$25,$05,$55,$55
        db      $41,$62,$56,$05,$50,$00,$00,$09,$16,$05,$40,$00,$00,$05,$40,$58
        db      $00,$00,$00,$00,$02,$58,$09,$50,$2A,$A0,$15,$80,$20,$00,$00,$00
        db      $00,$02,$60,$02,$56,$00,$02,$56,$00,$00,$00,$00,$00,$00,$00,$80
        db      $00,$95,$55,$55,$58,$00
PROGRAM_IMAGE_3A53_END:
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0A
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AF,$E8,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$FF,$FE,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$AF,$FF,$FF,$E8,$38,$00,$00,$00,$C0,$00,$00
        db      $00,$0A,$FE,$AA,$AA,$FE,$8E,$B0,$00,$00,$30,$00,$00,$00,$AF,$EB
        db      $FF,$FF,$AF,$E8,$20,$00,$00,$0C,$00,$00,$0A,$FF,$BF,$FF,$FF,$FB
        db      $FE,$30,$03,$C0,$03,$00,$00,$AF,$FE,$FC,$3F,$F0,$FE,$FF,$20,$02
        db      $80,$00,$C3,$8A,$FF,$FB,$F3,$CF,$CF,$3F,$BF,$32,$82,$80,$03,$F3
        db      $E3,$FF,$EF,$CC,$33,$30,$CF,$E3,$23,$03,$38,$0F,$42,$B0,$3F,$3F
        db      $CC,$33,$30,$CF,$F3,$30,$20,$0F,$2D,$FC,$B0,$03,$FF,$CC,$33,$30
        db      $CF,$FC,$A8,$2B,$FF,$2F,$C0,$B8,$00,$3F,$F0,$03,$00,$3F,$F0,$2C
        db      $82,$83,$0F,$3F,$38,$00,$3F,$EF,$FB,$BF,$EF,$F3,$30,$2B,$FE,$0B
        db      $F0,$30,$00,$3F,$FA,$AF,$EA,$BF,$F3,$03,$02,$83,$02,$FE,$C0,$03
        db      $3F,$FF,$FC,$FF,$FF,$F3,$0F,$2B,$F8,$00,$AB,$0F,$0F,$3F,$0F,$FF
        db      $FF,$C3,$F3,$FF,$0A,$A0,$00,$00,$0F,$3F,$0F,$C0,$00,$00,$0F,$C0
        db      $FC,$00,$00,$00,$00,$03,$FC,$0F,$F0,$2A,$A0,$3F,$C0,$30,$00,$00
        db      $00,$00,$03,$F0,$03,$FF,$00,$03,$FF,$00,$00,$00,$00,$00,$00,$00
        db      $C0,$00,$FF,$FF,$FF,$FC,$00,$00,$00,$00,$1A,$00,$0D,$07,$1B,$20
        db      $30,$15,$01,$01,$05,$54,$05,$40,$55,$41,$01,$50,$10,$10,$40,$41
        db      $01,$04,$00,$10,$10,$04,$01,$04,$04,$14,$10,$40,$41,$01,$04,$00
        db      $10,$00,$04,$01,$04,$04,$14,$10,$40,$41,$01,$05,$54,$05,$40,$04
        db      $01,$04,$04,$11,$10,$40,$41,$01,$04,$00,$00,$10,$04,$01,$04,$04
        db      $10,$50,$41,$41,$01,$04,$00,$10,$10,$04,$01,$04,$04,$10,$50,$15
        db      $40,$54,$05,$54,$05,$40,$04,$01,$01,$50,$10,$10
DRAW_DESCRIPTOR_37A7_TWO_MODES:
        rst     $08
        dw      XT_LIT
        dw      $37A7
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_RETURN
READ_PORT_SET_TASK_VECTOR_0B:
        rst     $08
        dw      XT_READ_PORT_AND_DISCARD
        dw      XT_LITbyte
        db      $0B
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_RETURN
TERSE_COLON_3CF9:
        rst     $08
        dw      XT_LIT
        dw      $F6E2
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_LIT
        dw      $F6DF
        dw      XT_Bat
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_LIT
        dw      $F6E5
        dw      XT_Bat
        dw      XT_plus
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_3D1C:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_3CF9
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_3CF9
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_3CF9
        dw      SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN
TERSE_COLON_3D30:
        rst     $08
        dw      XT_LIT
        dw      $F6E0
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_LIT
        dw      $F6DE
        dw      XT_Bat
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_LIT
        dw      $F6E4
        dw      XT_Bat
        dw      XT_plus
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_3D53:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_3D30
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_3D30
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_3D30
        dw      SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN
; Decoded TERSE colon word, formerly 16-byte DB rows ($3d67-$3de6).
; Moves state via F6xx RAM words, updates indexed Astrocade audio
; registers and refreshes the per-channel state structure.
; Cross references and inline operands retained at their original CPU addresses.
SOUND_UPDATE_STATE_F6E2:
        rst     $08
        dw      XT_LIT
        dw      $F6E2
        dw      XT_bang
        dw      XT_0
        dw      XT_LIT
        dw      $FD6D
        dw      SOUND_RECORD_CHANNEL_STATE    ; native audio state entry
        dw      XT_LIT
        dw      $F6DD
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F6E2
        dw      XT_at
        dw      XT_LITbyte
        db      $09
        dw      XT_plus
        dw      XT_Bat
        dw      SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F6E2
        dw      XT_at
        dw      XT_1plus
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_1plus
        dw      XT_Bat
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F6DF
        dw      XT_BZERO
SOUND_UPDATE_STATE_F6E2_BRANCH_1:
        dw      XT_LIT
        dw      $F6E5
        dw      XT_BZERO
SOUND_UPDATE_STATE_F6E2_BRANCH_2:
        dw      $3D1C
        dw      XT_LITbyte
        db      $04
        dw      SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F6E5
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0F
        dw      XT_gt
        dw      XT_0BRANCH
        dw      SOUND_UPDATE_STATE_F6E2_BRANCH_2
        dw      XT_LIT
        dw      $F6DF
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LIT
        dw      $F6E2
        dw      XT_at
        dw      XT_Bat
        dw      XT_equal
        dw      XT_0BRANCH
        dw      SOUND_UPDATE_STATE_F6E2_BRANCH_1
        dw      XT_LIT
        dw      $F6DD
        dw      XT_BONE
        dw      SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
; Decoded TERSE colon word, formerly 16-byte DB rows ($3de7-$3e72).
; Moves state via F6xx RAM words, updates indexed Astrocade audio
; registers and refreshes the per-channel state structure.
; Cross references and inline operands retained at their original CPU addresses.
SOUND_UPDATE_STATE_F6E0:
        rst     $08
        dw      XT_LIT
        dw      $F6E0
        dw      XT_bang
        dw      XT_0
        dw      XT_LIT
        dw      $FD3D
        dw      SOUND_RECORD_CHANNEL_STATE    ; native audio state entry
        dw      XT_LIT
        dw      $F6DC
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F6E0
        dw      XT_at
        dw      XT_LITbyte
        db      $09
        dw      XT_plus
        dw      XT_Bat
        dw      SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F6E0
        dw      XT_at
        dw      XT_1plus
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_1plus
        dw      XT_Bat
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F6DE
        dw      XT_BZERO
SOUND_UPDATE_STATE_F6E0_BRANCH_1:
        dw      XT_LIT
        dw      $F6E4
        dw      XT_BZERO
SOUND_UPDATE_STATE_F6E0_BRANCH_2:
        dw      $3D53
        dw      XT_LITbyte
        db      $04
        dw      SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F6E4
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0F
        dw      XT_gt
        dw      XT_0BRANCH
        dw      SOUND_UPDATE_STATE_F6E0_BRANCH_2
        dw      XT_LIT
        dw      $F6DE
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LIT
        dw      $F6E0
        dw      XT_at
        dw      XT_Bat
        dw      XT_equal
        dw      XT_0BRANCH
        dw      SOUND_UPDATE_STATE_F6E0_BRANCH_1
        dw      XT_LIT
        dw      $F6DC
        dw      XT_BONE
        dw      SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
SOUND_LOAD_STATE_PROFILE_03:
        rst     $08
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN
;*****************************************************************************
; SOUND REGISTER PROFILES
;
; Load the specified register groups and initialize the six-byte sound
; state used by the channel update routine. These words are also called
; by banked question presentation tasks.
;*****************************************************************************
SOUND_PROFILE_REG8_4A:
        rst     $08
        dw      XT_LITbyte
        db      $4A
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $00FE
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LIT
        dw      $0088
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LIT
        dw      $0087
        dw      XT_LIT
        dw      $0088
        dw      XT_LIT
        dw      $0089
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

SOUND_PROFILE_TRIO_80_40_20:
        rst     $08
        dw      XT_LIT
        dw      $0080
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $0080
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $03
        dw      XT_1
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN

SOUND_PROFILE_TRIO_80_40_60:
        rst     $08
        dw      XT_LIT
        dw      $0080
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $60
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      XT_LITbyte
        db      $02
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFC
        dw      XT_0
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN

TERSE_COLON_3F20:
        rst     $08
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFEB
        dw      SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN
;*****************************************************************************
; ADDITIONAL SOUND REGISTER PROFILES
;
; These fixed words are invoked by several question-bank presentation
; threads. Their names identify the register values actually installed.
;*****************************************************************************
SOUND_PROFILE_PAIR_00_0F_TRIO_80:
        rst     $08
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0080
        dw      XT_LIT
        dw      $0080
        dw      XT_LIT
        dw      $0080
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

SOUND_PROFILE_REG4_88_PAIR_0F:
        rst     $08
        dw      XT_LIT
        dw      $0080
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $60
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0088
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

SOUND_REG4_A0_PAIR_0F:
        rst     $08
        dw      XT_LIT
        dw      $00A0
        dw      SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $0F
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
; Set register 8, the three-register profile, then the frequency pair.
SOUND_PROFILE_TRIO_80_60_40:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0080
        dw      XT_LITbyte
        db      $60
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

SOUND_PAIR_17_DD:
        rst     $08
        dw      XT_LITbyte
        db      $17
        dw      XT_LIT
        dw      $00DD
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_0F_0F:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_DUP
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_00_F0:
        rst     $08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00F0
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_0F_F0:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00F0
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_00_0F:
        rst     $08
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $0F
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_0F_00:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $00
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_00_00:
        rst     $08
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
TERSE_COLON_3FF4:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
