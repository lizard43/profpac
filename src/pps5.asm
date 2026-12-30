; Professor Pac-Man program ROM PPS5
; Bank configuration 1, CPU address $4000-$5FFF
; Configuration-1 diagnostics, self-test, display and hardware exercisers.
; Native mnemonics, threaded tokens, structured records and addressed data.

        include "src/profpac_common.include"

        org     $4000

        db      $40,$22,$44,$88,$00,$26,$66,$00,$0B,$20,$20,$71,$75,$65,$73,$74
        db      $69,$6F,$6E,$73,$07,$20,$20,$20,$78,$31,$30,$30,$03,$20,$2F,$20
        db      $03,$6F,$6E,$20,$03,$6F,$66,$66,$04,$65,$78,$69,$74,$06,$72,$65
        db      $70,$65,$61,$74,$05,$04,$04,$03,$04,$09,$0A,$03,$02,$03,$02,$02
        db      $00,$00,$00,$14,$14,$14,$2A,$2A,$2A,$3F,$3F,$3F,$4F,$40,$40,$50
        db      $5F,$50,$60,$60,$6F,$7F,$7C,$70,$80,$8A,$8F,$9F,$9C,$99,$AF,$A7
        db      $A0,$B0,$BF,$BC,$C3,$C3,$C9,$DF,$DF,$D4,$EF,$E8,$E8,$F8,$FD,$F5
ALIAS_SBbang:
        jp XT_SBbang
ALIAS_BONE:
        jp XT_BONE
ALIAS_BZERO:
        jp XT_BZERO
ALIAS_1minusBbang:
        jp XT_1minusBbang
ALIAS_1plusBbang:
        jp XT_1plusBbang
ALIAS_plusBbang:
        jp XT_plusBbang
ALIAS_minusBbang:
        jp XT_minusBbang
ALIAS_MOVE:
        jp XT_MOVE
ALIAS_Bbang:
        jp XT_Bbang
ALIAS_bang:
        jp XT_bang
ALIAS_ONE:
        jp XT_ONE
ALIAS_ZERO:
        jp XT_ZERO
ALIAS_1minusbang:
        jp XT_1minusbang
ALIAS_1plusbang:
        jp XT_1plusbang
ALIAS_plusbang:
        jp XT_plusbang
ALIAS_minusbang:
        jp XT_minusbang
ALIAS_Sbang:
        jp XT_Sbang
; Advance byte at pointer - 1; image geometry at pointer; character codes $41. Consumer $1FC4 and $2034.
GLYPH_RECORD_40A4:
        db      $06,$00,$00,$01,$0A,$78,$CC,$CC,$CC,$CC,$FC,$CC,$CC,$CC,$CC
GLYPH_RECORD_40A4_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $42. Consumer $1FC4 and $2034.
GLYPH_RECORD_40B3:
        db      $06
        db      $00,$00,$01,$0A,$F8,$CC,$CC,$CC,$F8,$CC,$CC,$CC,$CC,$F8
GLYPH_RECORD_40B3_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $43. Consumer $1FC4 and $2034.
GLYPH_RECORD_40C2:
        db      $06,$00
        db      $00,$01,$0A,$78,$CC,$CC,$C0,$C0,$C0,$C0,$CC,$CC,$78
GLYPH_RECORD_40C2_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $44. Consumer $1FC4 and $2034.
GLYPH_RECORD_40D1:
        db      $06,$00,$00
        db      $01,$0A,$F8,$CC,$CC,$CC,$CC,$CC,$CC,$CC,$CC,$F8
GLYPH_RECORD_40D1_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $45. Consumer $1FC4 and $2034.
GLYPH_RECORD_40E0:
        db      $06,$00,$00,$01
        db      $0A,$FC,$C0,$C0,$C0,$FC,$C0,$C0,$C0,$C0,$FC
GLYPH_RECORD_40E0_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $46. Consumer $1FC4 and $2034.
GLYPH_RECORD_40EF:
        db      $06,$00,$00,$01,$0A
        db      $FC,$C0,$C0,$C0,$FC,$C0,$C0,$C0,$C0,$C0
GLYPH_RECORD_40EF_END:
; Native pattern-mover setup and transfer. B/C select mode, IX supplies
; source, HL destination, D/E size/stride. Drives $19, $C3, $C5,
; $0C, and pattern ports $7A-$7E. Returns through RET.
PROGRAM_PATTERN_MOVER_TRANSFER:
        ld a,b
        and $0f
        jr z,L4108
        add a,$10
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$04
L4108:
        out (PORT_EXPAND_COLOR),a
        ld a,($fea7)
        bit 4,c
        jr z,L4135
        bit 5,c
        jr z,L4125
        or a
        jr z,L4121
        ld a,$3c
        ld ($fea7),a
        ld a,$33
        jr L4123
L4121:
        ld a,$3f
L4123:
        jr L4133
L4125:
        or a
        jr z,L4131
        ld a,$2c
        ld ($fea7),a
        ld a,$23
        jr L4133
L4131:
        ld a,$2f
L4133:
        jr L4157
L4135:
        bit 5,c
        jr z,L4149
        or a
        jr z,L4145
        ld a,$1c
        ld ($fea7),a
        ld a,$13
        jr L4147
L4145:
        ld a,$1f
L4147:
        jr L4157
L4149:
        or a
        jr z,L4155
        ld a,$0c
        ld ($fea7),a
        ld a,$03
        jr L4157
L4155:
        ld a,$0f
L4157:
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,$cf
        and c
        ld c,a
        res 2,a
        out (PORT_VIDEO_CONFIG),a
        ld a,$24
        bit 7,c
        jr z,L4169
        set 4,a
L4169:
        bit 6,c
        jr z,L416F
        res 5,a
L416F:
        bit 3,c
        jr z,L4177
        set 1,a
        jr L4179
L4177:
        set 3,a
L4179:
        bit 2,c
        jr z,L4182
        inc e
        res 2,a
        set 3,a
L4182:
        ld b,a
        out (PORT_PATTERN_MODE),a
        push hl
        push ix
        pop hl
        ld a,l
        out (PORT_PATTERN_SOURCE_LO),a
        ld a,h
        out (PORT_PATTERN_SOURCE_HI),a
        pop hl
        ld a,l
        out (PORT_PATTERN_SKIP),a
        ld ($fea5),a
        ld a,h
        out (PORT_PATTERN_DEST_LO),a
        ld ($fea4),a
        ld h,e
        bit 3,c
        jr z,L41A3
        rlc h
L41A3:
        bit 3,b
        jr z,L41A8
        inc h
L41A8:
        dec h
        bit 7,c
        jr z,L41BB
        bit 6,c
        jr z,L41B6
        ld a,$b0
        add a,h
        jr L41B9
L41B6:
        ld a,$b0
        sub h
L41B9:
        jr L41C7
L41BB:
        bit 6,c
        jr z,L41C4
        ld a,$50
        add a,h
        jr L41C7
L41C4:
        ld a,$50
        sub h
L41C7:
        out (PORT_PATTERN_SKIP),a
        ld ($fea6),a
        ld a,h
        out (PORT_PATTERN_DEST_HI),a
        ld a,d
        dec a
        out (PORT_PATTERN_LENGTH),a
        ld a,($fea7)
        or a
        jr z,L41F5
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,b
        out (PORT_PATTERN_MODE),a
        ld a,($fea5)
        out (PORT_PATTERN_SKIP),a
        ld a,($fea4)
        out (PORT_PATTERN_DEST_LO),a
        ld a,($fea6)
        out (PORT_PATTERN_SKIP),a
        xor a
        ld ($fea7),a
        ld a,d
        dec a
        out (PORT_PATTERN_LENGTH),a
L41F5:
        ret
_BFILL:
        exx
        pop bc
        pop hl
        pop de
L41FA:
        ld (hl),e
        cpi
        jp pe,L41FA
        exx
        jp (iy)
TERSE_COLON_4203:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_INP
        dw      XT_DROP
        dw      XT_0
        dw      XT_LIT
        dw      $00C3
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00C5
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LIT
        dw      $4000
        dw      XT_LIT
        dw      $4000
        dw      _BFILL
        dw      XT_RETURN
; TERSE primitive: rotate low byte of top stack word by 4 bits;
; high byte preserved. Returns to TERSE NEXT through IY.
ROTATE_NIBBLES_IN_WORD_LOW_BYTE:
        pop hl
        ld a,l
        rrca
        rrca
        rrca
        rrca
        ld l,a
        push hl
        jp (iy)
; Native TERSE drawing entry: set video intercept, pop draw operands,
; preserve interpreter BC/IX, and call pattern mover at $40FD.
DRAW_PATTERN_WORD_SET_MODE:
        ld d,l
DRAW_PATTERN_WORD:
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
        ld ix,$4234
        ld bc,$0006
        ld a,$0f
        out (PORT_SCREEN_WRITE_MASK),a
        call PROGRAM_PATTERN_MOVER_TRANSFER
        pop ix
        pop bc
        jp (iy)
TERSE_COLON_4256:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $4F
        dw      XT_LIT
        dw      $00CD
        dw      XT_0
        dw      DRAW_PATTERN_WORD
        dw      XT_RETURN
TERSE_COLON_4266:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_INP
        dw      XT_DROP
        dw      XT_LITbyte
        db      $0F
        dw      XT_AND
        dw      XT_LITbyte
        db      $10
        dw      XT_OR
        dw      XT_LIT
        dw      $00C3
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00C5
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $55
        dw      XT_LIT
        dw      $4000
        dw      XT_LIT
        dw      $4000
        dw      _BFILL
        dw      XT_RETURN
; Native helper converting coordinate inputs into packed raster
; destination address for text drawing. Returns result in HL.
COMPUTE_TEXT_RASTER_ADDRESS:
        add hl,hl
        add hl,hl
        ld l,h
        ld h,$00
        push de
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld e,l
        ld d,h
        add hl,hl
        add hl,hl
        add hl,de
        ex de,hl
        pop hl
        ld a,l
        rlca
        rlca
        and $03
        ld l,h
        ld h,$00
        add hl,de
        ret
; Native text raster copy: duplicate each source byte horizontally,
; advance output rows by $50, using E column and D row counts.
COPY_EXPANDED_TEXT_RASTER:
        ld a,b
        and $0f
        add a,$10
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$04
        out (PORT_EXPAND_COLOR),a
        ld a,($fea3)
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,$cf
        and c
        out (PORT_VIDEO_CONFIG),a
        push ix
        pop bc
TEXT_RASTER_ROW_LOOP:
        push de
        push hl
TEXT_RASTER_PIXEL_PAIR_LOOP:
        ld a,(bc)
        ld (hl),a
        inc hl
        ld (hl),a
        inc hl
        inc bc
        dec e
        jr nz,TEXT_RASTER_PIXEL_PAIR_LOOP
        ld (hl),e
        inc hl
        ld (hl),e
        pop hl
        ld de,$0050
        add hl,de
        pop de
        dec d
        jr nz,TEXT_RASTER_ROW_LOOP
        ld e,$01
        ret
DRAW_TEXT_WORD:
        pop hl
        push bc
        ld c,(hl)
        inc hl
        ld b,(hl)
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        push hl
        ex (sp),ix
        push de
        push bc
        push af
        ld a,b
        neg
        add a,$0a
        sub d
        ld b,a
        ld c,$00
        srl b
        rr c
        srl b
        rr c
        ld hl,($fe9f)
        add hl,bc
        ex de,hl
        pop af
        pop bc
        ld b,c
        ld c,$00
        srl b
        rr c
        srl b
        rr c
        ld hl,($fea1)
        add hl,bc
        ex de,hl
        call COMPUTE_TEXT_RASTER_ADDRESS
        pop de
        or $08
        ld c,a
        ld a,($fea8)
        ld b,a
        call COPY_EXPANDED_TEXT_RASTER
        pop ix
        pop bc
        jp (iy)
; TERSE primitive: poll active-low primary and button ports ($10/$11),
; fold controls into bit mask 08/04/02/01/10, push HL result.
READ_SERVICE_INPUT_BITS:
        ld de,$0000
        ld hl,$0000
        in a,(PORT_INPUT_PRIMARY)
        in a,(PORT_INPUT_PRIMARY)
        bit 4,a
        jr nz,SERVICE_CHECK_SECOND_PRIMARY_BIT
        ld d,$08
        jr SERVICE_READ_BUTTON_PORT
SERVICE_CHECK_SECOND_PRIMARY_BIT:
        bit 5,a
        jr nz,SERVICE_READ_BUTTON_PORT
        ld d,$04
SERVICE_READ_BUTTON_PORT:
        in a,(PORT_INPUT_BUTTONS)
        bit 6,a
        jr nz,SERVICE_CHECK_SECOND_BUTTON_BIT
        ld e,$02
        jr SERVICE_CHECK_LOCKOUT_STATE
SERVICE_CHECK_SECOND_BUTTON_BIT:
        bit 4,a
        jr nz,SERVICE_CHECK_LOCKOUT_STATE
        ld e,$01
SERVICE_CHECK_LOCKOUT_STATE:
        bit 5,a
        jr nz,SERVICE_READ_CONTROL_OVERRIDE
        ld l,$10
SERVICE_READ_CONTROL_OVERRIDE:
        ld a,($e1d9)
        or a
        jr z,SERVICE_COMBINE_INPUT_BITS
        ld l,$10
SERVICE_COMBINE_INPUT_BITS:
        ld a,d
        or e
        or l
        ld l,a
        push hl
        jp (iy)
; TERSE primitive (mask -- ): output low byte to screen mask port $C5.
SET_SCREEN_WRITE_MASK_WORD:
        pop hl
        ld a,l
        out (PORT_SCREEN_WRITE_MASK),a
        jp (iy)
; TERSE primitive (value -- ): output low byte to intercept port $C3.
SET_SCREEN_INTERCEPT_WORD:
        pop hl
        ld a,l
        out (PORT_SCREEN_INTERCEPT),a
        jp (iy)
; TERSE primitive (page -- ): output low byte to page select port $BF.
SET_SCREEN_PAGE_WORD:
        pop hl
        ld a,l
        out (PORT_SCREEN_PAGE),a
        jp (iy)
NATIVE_437D:
        nop
        ld d,l
        xor d
        rst $38
        pop de
        ld hl,$437d
        add hl,de
        ld a,(hl)
        out (PORT_SCREEN_PAGE),a
        jp (iy)
TERSE_COLON_438B:
        rst     $08
        dw      XT_LIT
        dw      $FEA3
        dw      XT_Bat
        dw      XT_LIT
        dw      $FE9E
        dw      XT_SBbang
        dw      XT_DUP
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LIT
        dw      $FEA3
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_43A4:
        rst     $08
        dw      XT_LIT
        dw      $FE9E
        dw      XT_Bat
        dw      XT_DUP
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LIT
        dw      $FEA3
        dw      XT_SBbang
        dw      XT_RETURN
NATIVE_43B7:
        in a,(PORT_INPUT_PRIMARY)
        jp (iy)
NATIVE_43BB:
        exx
        pop bc
L43BD:
        ld l,$7b
L43BF:
        dec l
        jp nz,L43BF
        jp L43C6
L43C6:
        in a,(PORT_INPUT_PRIMARY)
        cpi
        jp pe,L43BD
        exx
        jp (iy)
TERSE_COLON_43D0:
        rst     $08
        dw      NATIVE_43B7
        dw      XT_LITbyte
        db      $0F
        dw      XT_AND
        dw      SET_SCREEN_INTERCEPT_WORD
        dw      XT_LITbyte
        db      $0F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00C4
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $12
        dw      NATIVE_43BB
        dw      XT_0
        dw      XT_LIT
        dw      $00C4
        dw      XT_OUTP
        dw      XT_LIT
        dw      $FEA3
        dw      XT_Bat
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_RETURN
TERSE_COLON_43FF:
        rst     $08
        dw      XT_LIT
        dw      $E1D4
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_4408:
        rst     $08
        dw      NATIVE_43B7
        dw      XT_LIT
        dw      $FEA1
        dw      XT_plusbang
        dw      XT_RETURN
TERSE_COLON_4413:
        rst     $08
        dw      NATIVE_43B7
        dw      XT_LIT
        dw      $FEA1
        dw      XT_bang
        dw      XT_RETURN
DIAG_ADVANCE_TEXT_ROW:
        rst     $08
        dw      XT_LIT
        dw      $0340
        dw      XT_LIT
        dw      $FE9F
        dw      XT_plusbang
        dw      XT_RETURN
DIAG_TEXT_POSITION_0200:
        rst     $08
        dw      XT_LIT
        dw      $0200
        dw      TERSE_COLON_4413
        dw      XT_RETURN
DIAG_NEXT_ROW_POSITION_0200:
        rst     $08
        dw      DIAG_TEXT_POSITION_0200
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_RETURN
DIAG_SET_HALF_ROW_POSITION:
        rst     $08
        dw      XT_LIT
        dw      $0340
        dw      XT_2slash
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      DIAG_TEXT_POSITION_0200
        dw      XT_RETURN
TERSE_COLON_444C:
        rst     $08
        dw      DIAG_SET_HALF_ROW_POSITION
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L445D
        dw      XT_0
        dw      XT_DO
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LOOP
L445D:
        dw      XT_RETURN
TERSE_COLON_445F:
        rst     $08
        dw      XT_LIT
        dw      $E1D9
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_RETURN
TERSE_COLON_446A:
        rst     $08
        dw      TERSE_COLON_445F
        dw      XT_0BRANCH
        dw      L4477
        dw      TERSE_COLON_4203
        dw      XT_BRANCH
        dw      L447B
L4477:
        dw      XT_0
        dw      TERSE_COLON_43D0
L447B:
        dw      DIAG_SET_HALF_ROW_POSITION
        dw      XT_RETURN
TERSE_COLON_447F:
        rst     $08
        dw      XT_DUP
        dw      XT_LITbyte
        db      $20
        dw      XT_equal
        dw      XT_SWAP
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_LIT
        dw      $4D60
        dw      XT_gt_equal
        dw      XT_0BRANCH
        dw      L449B
        dw      DIAG_NEXT_ROW_POSITION_0200
L449B:
        dw      XT_LIT
        dw      $FE9F
        dw      XT_at
        dw      XT_LIT
        dw      $3100
        dw      XT_gt_equal
        dw      XT_0BRANCH
        dw      L44AD
        dw      TERSE_COLON_446A
L44AD:
        dw      $0980
        dw      XT_DUP
        dw      DRAW_TEXT_WORD
        dw      XT_1minus
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_0BRANCH
        dw      L44C8
        dw      XT_DROP
        dw      XT_0
        dw      XT_LITbyte
        db      $09
        dw      XT_BRANCH
        dw      L44CB
L44C8:
        dw      XT_LITbyte
        db      $03
L44CB:
        dw      XT_plus
        dw      XT_SWAB
        dw      XT_2slash
        dw      XT_2slash
        dw      TERSE_COLON_4408
        dw      XT_RETURN
TERSE_COLON_44D7:
        rst     $08
        dw      XT_OVER
        dw      XT_plus
        dw      XT_SWAP
        dw      XT_DO
        dw      XT_I
        dw      XT_Bat
        dw      TERSE_COLON_447F
        dw      XT_LOOP
        dw      XT_RETURN
DIAG_DRAW_COUNTED_TEXT:
        rst     $08
        dw      XT_Bat_inc7
        dw      TERSE_COLON_44D7
        dw      XT_RETURN
DIAG_STORE_FEA8:
        rst     $08
        dw      XT_LIT
        dw      $FEA8
        dw      XT_SBbang
        dw      XT_RETURN
DIAG_STORE_FEA8_07:
        rst     $08
        dw      XT_LITbyte
        db      $07
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
DIAG_STORE_FEA8_08:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
DIAG_STORE_FEA8_05:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
TERSE_COLON_4512:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
TERSE_COLON_451A:
        rst     $08
        dw      XT_LITbyte
        db      $06
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
DIAG_STORE_FEA8_09:
        rst     $08
        dw      XT_LITbyte
        db      $09
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
DIAG_STORE_FEA8_0A:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      DIAG_STORE_FEA8
        dw      XT_RETURN
TERSE_COLON_4532:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_AND
        dw      XT_DUP
        dw      XT_LITbyte
        db      $0A
        dw      XT_gt_equal
        dw      XT_0BRANCH
        dw      L454A
        dw      XT_LITbyte
        db      $37
        dw      XT_BRANCH
        dw      L454D
L454A:
        dw      XT_LITbyte
        db      $30
L454D:
        dw      XT_plus
        dw      TERSE_COLON_447F
        dw      XT_RETURN
TERSE_COLON_4553:
        rst     $08
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_SWAP
        dw      TERSE_COLON_4532
        dw      XT_LIT
        dw      $0240
        dw      XT_plus
        dw      XT_DUP
        dw      TERSE_COLON_4413
        dw      XT_LIT
        dw      $4D60
        dw      XT_gt_equal
        dw      XT_0BRANCH
        dw      L4574
        dw      DIAG_NEXT_ROW_POSITION_0200
L4574:
        dw      XT_RETURN
TERSE_COLON_4576:
        rst     $08
        dw      XT_DUP
        dw      ROTATE_NIBBLES_IN_WORD_LOW_BYTE
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4553
        dw      XT_RETURN
TERSE_COLON_4581:
        rst     $08
        dw      XT_LITbyte
        db      $20
        dw      TERSE_COLON_447F
        dw      XT_RETURN
TERSE_COLON_4589:
        rst     $08
        dw      XT_LIT
        dw      $0240
        dw      XT_LIT
        dw      $FEA1
        dw      XT_minusbang
        dw      XT_RETURN
TERSE_COLON_4596:
        rst     $08
        dw      TERSE_COLON_4589
        dw      XT_LITbyte
        db      $0A
        dw      XT_slashMOD
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L45A6
        dw      TERSE_COLON_4596
L45A6:
        dw      TERSE_COLON_4553
        dw      XT_RETURN
TERSE_COLON_45AA:
        rst     $08
        dw      TERSE_COLON_4589
        dw      XT_DUP
        dw      XT_0less
        dw      XT_0BRANCH
        dw      L45BC
        dw      XT_LITbyte
        db      $2D
        dw      XT_BRANCH
        dw      L45BF
L45BC:
        dw      XT_LITbyte
        db      $20
L45BF:
        dw      XT_LIT
        dw      $FE9D
        dw      XT_SBbang
        dw      XT_ABS
        dw      XT_LIT
        dw      $FFFF
        dw      XT_SWAP
L45CD:
        dw      TERSE_COLON_4589
        dw      XT_LITbyte
        db      $0A
        dw      XT_slashMOD
        dw      XT_minusDUP
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L45CD
        dw      XT_LIT
        dw      $FE9D
        dw      XT_Bat
        dw      TERSE_COLON_447F
L45E4:
        dw      XT_DUP
        dw      XT_LIT
        dw      $FFFF
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      L45F6
        dw      TERSE_COLON_4553
        dw      XT_BRANCH
        dw      L45E4
L45F6:
        dw      XT_DROP
        dw      XT_RETURN
COLD_RESTART_WORD:
        rst $00
TERSE_COLON_45FB:
        rst     $08
        dw      READ_SERVICE_INPUT_BITS
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      NATIVE_43B7
        dw      XT_RETURN
TERSE_COLON_4607:
        rst     $08
L4608:
        dw      TERSE_COLON_45FB
        dw      XT_0BRANCH
        dw      L4608
        dw      XT_RETURN
SELFTEST_HARDWARE_RESET:
        in a,(PORT_INPUT_PRIMARY)
        exx
        xor a
        out (PORT_COLOR_REGISTER_4),a
        out (PORT_VIDEO_CONFIG),a
        out (PORT_SCREEN_INTERCEPT),a
        out (PORT_SCREEN_WRITE_MODE),a
        out (PORT_SCREEN_WRITE_MASK),a
        out (PORT_SCREEN_PAGE),a
        ld hl,$4040
        ld bc,$30bf
L4626:
        inc c
        outi
        inc c
        outi
        inc c
        outi
        ld c,$bf
        jp nz,L4626
        ld bc,$0818
L4637:
        out (c),a
        djnz L4637
        ld bc,$0858
L463E:
        out (c),a
        djnz L463E
        ld a,$07
        out (PORT_COLOR_REGISTER_4),a
        ld a,$28
        out (PORT_VIDEO_COLOR),a
        ld a,$cd
        out (PORT_VIDEO_VERTICAL),a
        ld a,$0f
        out (PORT_SCREEN_WRITE_MASK),a
        ld ($fea3),a
        exx
        jp (iy)
; TERSE primitive: push inverse of low bit of option byte E1D4.
READ_INVERTED_GAME_OPTION_BIT:
        ld a,($e1d4)
        and $01
        xor $01
        ld l,a
        ld h,$00
        push hl
        jp (iy)
; TERSE primitive: pop 4 stack words; rotate low byte of first by
; four bits and OR into other three, output to ports $C2/$C1/$C0.
WRITE_THREE_SCREEN_CONTROL_REGS:
        pop hl
        ld a,l
        rlca
        rlca
        rlca
        rlca
        ld l,a
        pop de
        ld a,e
        or l
        out (PORT_SCREEN_CONTROL_2),a
        pop de
        ld a,e
        or l
        out (PORT_SCREEN_CONTROL_1),a
        pop de
        ld a,e
        or l
        out (PORT_SCREEN_CONTROL_0),a
        jp (iy)
DIAG_TEXT_POSITION_0B40:
        rst     $08
        dw      XT_LIT
        dw      $0B40
        dw      TERSE_COLON_4413
        dw      XT_RETURN
DIAG_TEXT_POSITION_13B0:
        rst     $08
        dw      XT_LIT
        dw      $13B0
        dw      TERSE_COLON_4413
        dw      XT_RETURN
DIAG_TEXT_POSITION_3640:
        rst     $08
        dw      XT_LIT
        dw      $3640
        dw      TERSE_COLON_4413
        dw      XT_RETURN
TERSE_COLON_4698:
        rst     $08
        dw      XT_LIT
        dw      $4140
        dw      TERSE_COLON_4413
        dw      XT_RETURN
TERSE_COLON_46A1:
        rst     $08
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_TEXT_POSITION_0B40
        dw      XT_RETURN
TERSE_COLON_46A8:
        rst     $08
        dw      XT_LIT
        dw      $FE9F
        dw      XT_at
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_LIT
        dw      $2F00
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      XT_Aquote
        db      $06,$6C,$65,$76,$65,$6C,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $FEAA
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LITbyte
        db      $03
        dw      XT_plus
        dw      DIAG_STORE_FEA8
        dw      TERSE_COLON_4532
        dw      TERSE_COLON_4413
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      XT_RETURN
TERSE_COLON_46E7:
        rst     $08
        dw      XT_0
        dw      XT_DO
        dw      NATIVE_43B7
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_46F2:
        rst     $08
        dw      TERSE_COLON_43FF
        dw      XT_LITbyte
        db      $08
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4706
        dw      XT_2DROP
        dw      XT_2DROP
        dw      XT_BRANCH
        dw      L4742
L4706:
        dw      XT_LIT
        dw      $00FF
        dw      XT_LITbyte
        db      $16
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $10
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $11
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $12
        dw      XT_OUTP
        dw      TERSE_COLON_46E7
        dw      XT_0
        dw      XT_LITbyte
        db      $16
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LITbyte
        db      $10
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LITbyte
        db      $11
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LITbyte
        db      $12
        dw      XT_OUTP
        dw      XT_LIT
        dw      $0200
        dw      TERSE_COLON_46E7
L4742:
        dw      XT_RETURN
TERSE_COLON_4744:
        rst     $08
        dw      XT_LIT
        dw      $E1DB
        dw      ALIAS_1plusbang
        dw      XT_LIT
        dw      $0A00
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00E0
        dw      XT_LITbyte
        db      $44
        dw      TERSE_COLON_46F2
        dw      XT_RETURN
TERSE_COLON_475E:
        rst     $08
        dw      XT_LIT
        dw      $0500
        dw      XT_LITbyte
        db      $30
        dw      XT_LITbyte
        db      $60
        dw      XT_LITbyte
        db      $30
        dw      TERSE_COLON_46F2
        dw      XT_RETURN
TERSE_COLON_4770:
        rst     $08
        dw      XT_LIT
        dw      $FEA9
        dw      XT_BZERO
        dw      XT_RETURN
DIAG_SET_FEA9_ONE:
        rst     $08
        dw      XT_LIT
        dw      $FEA9
        dw      XT_BONE
        dw      XT_RETURN
TERSE_COLON_4782:
        rst     $08
        dw      DIAG_TEXT_POSITION_0B40
        dw      DIAG_STORE_FEA8_08
        dw      XT_Aquote
        db      $02,$60,$7C    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_STORE_FEA8_0A
        dw      XT_RETURN
TERSE_COLON_4792:
        rst     $08
        dw      XT_LIT
        dw      $FEAC
        dw      XT_Bat
        dw      XT_1plus
        dw      XT_LIT
        dw      $FEA9
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L47AB
        dw      XT_2splat
        dw      XT_BRANCH
        dw      L47AD
L47AB:
        dw      XT_1plus
L47AD:
        dw      TERSE_COLON_444C
        dw      DIAG_TEXT_POSITION_0200
        dw      XT_RETURN
TERSE_COLON_47B3:
        rst     $08
        dw      SELFTEST_HARDWARE_RESET
        dw      XT_DROP
        dw      XT_RETURN
TERSE_COLON_47BA:
        rst     $08
        dw      XT_LIT
        dw      $FEAC
        dw      XT_BZERO
        dw      TERSE_COLON_47B3
        dw      XT_RETURN
TERSE_COLON_47C5:
        rst     $08
        dw      XT_LITbyte
        db      $13
        dw      XT_INP
        dw      XT_LIT
        dw      $E1D4
        dw      ALIAS_SBbang
        dw      XT_RETURN
DIAG_INCREMENT_FEAA:
        rst     $08
        dw      XT_LIT
        dw      $FEAA
        dw      XT_1plusBbang
        dw      XT_RETURN
TERSE_COLON_47DC:
        rst     $08
        dw      TERSE_COLON_446A
        dw      XT_LIT
        dw      $FEAA
        dw      XT_1plusBbang
        dw      TERSE_COLON_46A8
        dw      XT_RETURN
TERSE_COLON_47E9:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_INP
        dw      XT_LITbyte
        db      $04
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4806
        dw      XT_LIT
        dw      $E1ED
        dw      ALIAS_BONE
        dw      XT_LIT
        dw      $E1D9
        dw      ALIAS_BZERO
        dw      COLD_RESTART_WORD
L4806:
        dw      XT_RETURN
DIAG_DRAW_THREE_SPACES:
        rst     $08
        dw      XT_Aquote
        db      $03,$20,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_RETURN
DIAG_CLEAR_FIELD_AND_ADVANCE:
        rst     $08
        dw      XT_DROP
        dw      TERSE_COLON_4792
        dw      DIAG_TEXT_POSITION_0B40
        dw      DIAG_DRAW_THREE_SPACES
        dw      XT_LIT
        dw      $FEAC
        dw      XT_1plusBbang
        dw      TERSE_COLON_4792
        dw      TERSE_COLON_4782
        dw      XT_RETURN
TERSE_COLON_4828:
        rst     $08
        dw      DIAG_STORE_FEA8_07
        dw      SELFTEST_HARDWARE_RESET
        dw      TERSE_COLON_446A
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_LIT
        dw      $1000
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      XT_Aquote
        db      $15,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$70,$61,$73,$73,$20,$20,$20,$20,$20,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_LIT
        dw      $E1D7
        dw      XT_at
        dw      DIAG_STORE_FEA8_09
        dw      TERSE_COLON_4596
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_Aquote
        db      $07,$23,$65,$72,$72,$6F,$72,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_DUP
        dw      TERSE_COLON_4413
        dw      DIAG_STORE_FEA8_09
        dw      XT_LIT
        dw      $E1DB
        dw      XT_at
        dw      TERSE_COLON_4596
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_Aquote
        db      $09,$23,$72,$65,$73,$74,$61,$72,$74,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4413
        dw      DIAG_STORE_FEA8_09
        dw      XT_LIT
        dw      $E1D5
        dw      XT_at
        dw      TERSE_COLON_4596
        dw      XT_LIT
        dw      $4000
        dw      TERSE_COLON_46E7
        dw      XT_RETURN
TERSE_COLON_48B1:
        rst     $08
        dw      TERSE_COLON_47C5
        dw      XT_LIT
        dw      $E1DA
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L48E8
        dw      XT_LIT
        dw      $6000
        dw      TERSE_COLON_46E7
        dw      TERSE_COLON_43FF
        dw      XT_LITbyte
        db      $04
        dw      XT_AND
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L48E4
L48D1:
        dw      NATIVE_43B7
        dw      READ_SERVICE_INPUT_BITS
        dw      XT_LITbyte
        db      $0F
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L48D1
        dw      XT_LIT
        dw      $0600
        dw      TERSE_COLON_46E7
L48E4:
        dw      XT_BRANCH
        dw      L48EE
L48E8:
        dw      XT_LIT
        dw      $1000
        dw      TERSE_COLON_46E7
L48EE:
        dw      XT_LIT
        dw      $E1DA
        dw      ALIAS_BZERO
        dw      XT_LIT
        dw      $FEAA
        dw      XT_1minusBbang
        dw      XT_LIT
        dw      $FEAC
        dw      XT_1plusBbang
        dw      READ_SERVICE_INPUT_BITS
        dw      XT_LITbyte
        db      $08
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L490D
        dw      TERSE_COLON_4828
L490D:
        dw      TERSE_COLON_47E9
        dw      XT_RETURN
TERSE_COLON_4911:
        rst     $08
        dw      TERSE_COLON_47C5
        dw      TERSE_COLON_445F
        dw      XT_0BRANCH
        dw      L4928
        dw      TERSE_COLON_47E9
        dw      XT_LIT
        dw      $FEAA
        dw      XT_1minusBbang
        dw      XT_0
        dw      XT_BRANCH
        dw      L492A
L4928:
        dw      TERSE_COLON_48B1
L492A:
        dw      XT_RETURN
TERSE_COLON_492C:
        rst     $08
        dw      TERSE_COLON_445F
        dw      XT_0BRANCH
        dw      L4941
        dw      TERSE_COLON_4607
        dw      XT_LIT
        dw      $FEAA
        dw      XT_1minusBbang
        dw      XT_0
        dw      XT_BRANCH
        dw      L4943
L4941:
        dw      TERSE_COLON_48B1
L4943:
        dw      XT_RETURN
NATIVE_4945:
        exx
        ld hl,($fe9f)
        ld de,($fea1)
        call COMPUTE_TEXT_RASTER_ADDRESS
        ld a,$cf
        out (PORT_VIDEO_CONFIG),a
        xor a
        out (PORT_SCREEN_INTERCEPT),a
        out (PORT_EXPAND_COLOR),a
        ld a,($fea3)
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,$0a
        pop bc
        inc bc
L4962:
        push bc
        push hl
        ex de,hl
        ldir
        pop hl
        ld de,$0050
        add hl,de
        pop bc
        dec a
        jp nz,L4962
        exx
        jp (iy)
NATIVE_4974:
        exx
        ld hl,($fea1)
        ld de,$0243
        pop bc
        ld b,c
L497D:
        add hl,de
        djnz L497D
        ld ($fea1),hl
        exx
        jp (iy)
TERSE_COLON_4986:
        rst     $08
        dw      XT_DUP
        dw      XT_LITbyte
        db      $09
        dw      XT_star
        dw      XT_2slash
        dw      XT_2slash
        dw      NATIVE_4945
        dw      NATIVE_4974
        dw      XT_RETURN
CHECKSUM_SELECTED_QUESTION_BANK:
        in a,(PORT_INPUT_PRIMARY)
        pop hl
        ex (sp),hl
        ex de,hl
        ld hl,$df00
        add hl,de
        add hl,de
        add hl,de
        ld a,(hl)
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        pop hl
        push bc
        jp FIXED_SELECT_8K_CHECKSUM_LENGTH
CHECKSUM_SELECTED_PROGRAM_BANK:
        in a,(PORT_INPUT_PRIMARY)
        pop hl
        ex (sp),hl
        ex de,hl
        ld a,e
        or $80
        ld hl,$df38
        ld d,$00
        add hl,de
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        pop hl
        push bc
        jp FIXED_CHECK_BANKED_ROM
COUNT_BYTE_MISMATCHES:
        exx
        in a,(PORT_INPUT_PRIMARY)
        pop de
        ld a,e
        pop hl
        pop bc
        ld de,$0000
L49CE:
        ld (hl),a
        cpi
        jr z,L49D4
        inc de
L49D4:
        jp pe,L49CE
        push de
        exx
        jp (iy)
TERSE_COLON_49DB:
        rst     $08
        dw      XT_1
        dw      XT_1lessFRAME
        dw      XT_1LOCAL
        dw      XT_ZERO
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_DO
        dw      XT_3PARAMat
        dw      XT_2PARAMat
        dw      XT_1PARAMat
        dw      COUNT_BYTE_MISMATCHES
        dw      XT_1LOCAL
        dw      XT_plusbang
        dw      NATIVE_43B7
        dw      XT_1PARAMat
        dw      XT_2splat
        dw      XT_1PARAM
        dw      XT_bang
        dw      XT_LOOP
        dw      XT_1LOCALat
        dw      XT_3PARAM
        dw      XT_bang
        dw      XT_2FRAMEgt
        dw      XT_RETURN
TERSE_COLON_4A0D:
        rst     $08
        dw      XT_LIT
        dw      $FE9B
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FE9C
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_4A1C:
        rst     $08
        dw      XT_1
        dw      XT_LITbyte
        db      $09
        dw      TERSE_COLON_4A0D
        dw      XT_RETURN
TERSE_COLON_4A26:
        rst     $08
        dw      XT_1
        dw      XT_LITbyte
        db      $63
        dw      TERSE_COLON_4A0D
        dw      XT_RETURN
TERSE_COLON_4A30:
        rst     $08
        dw      XT_LIT
        dw      $FE9A
        dw      XT_BONE
        dw      XT_RETURN
TERSE_COLON_4A39:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $FE9A
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_4A45:
        rst     $08
        dw      TERSE_COLON_4581
        dw      TERSE_COLON_4581
        dw      TERSE_COLON_4596
        dw      XT_RETURN
TERSE_COLON_4A4E:
        rst     $08
        dw      XT_LIT
        dw      $FE9B
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_LIT
        dw      $FE9C
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_OR
        dw      XT_0BRANCH
        dw      L4A67
        dw      TERSE_COLON_4A1C
L4A67:
        dw      XT_LIT
        dw      $FE9A
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L4A75
        dw      TERSE_COLON_4A30
L4A75:
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_OVER
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4A45
        dw      XT_0lessFRAME
L4A83:
        dw      XT_LIT
        dw      $0600
        dw      TERSE_COLON_46E7
        dw      XT_1PARAMat
        dw      TERSE_COLON_4413
        dw      READ_SERVICE_INPUT_BITS
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_LITbyte
        db      $01
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4AC0
        dw      XT_2PARAMat
        dw      XT_LIT
        dw      $FE9A
        dw      XT_Bat
        dw      XT_plus
        dw      XT_DUP
        dw      XT_LIT
        dw      $FE9B
        dw      XT_Bat
        dw      XT_gt
        dw      XT_0BRANCH
        dw      L4ABC
        dw      XT_DROP
        dw      XT_LIT
        dw      $FE9C
        dw      XT_Bat
L4ABC:
        dw      XT_2PARAM
        dw      XT_bang
L4AC0:
        dw      XT_LITbyte
        db      $02
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4AED
        dw      XT_2PARAMat
        dw      XT_LIT
        dw      $FE9A
        dw      XT_Bat
        dw      XT_minussign
        dw      XT_DUP
        dw      XT_LIT
        dw      $FE9C
        dw      XT_Bat
        dw      XT_less
        dw      XT_0BRANCH
        dw      L4AE9
        dw      XT_DROP
        dw      XT_LIT
        dw      $FE9B
        dw      XT_Bat
L4AE9:
        dw      XT_2PARAM
        dw      XT_bang
L4AED:
        dw      XT_DUP
        dw      XT_LITbyte
        db      $03
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4AFC
        dw      XT_2PARAMat
        dw      TERSE_COLON_4A45
L4AFC:
        dw      XT_LITbyte
        db      $1C
        dw      XT_AND
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L4A83
        dw      XT_1PARAMat
        dw      TERSE_COLON_4413
        dw      XT_2PARAMat
        dw      DIAG_STORE_FEA8_05
        dw      TERSE_COLON_4A45
        dw      XT_1PARAM
        dw      XT_bang
        dw      XT_0FRAMEgt
        dw      XT_RETURN
TERSE_COLON_4B19:
        rst     $08
        dw      DIAG_STORE_FEA8_05
        dw      TERSE_COLON_4A30
        dw      TERSE_COLON_4A1C
        dw      XT_2lessFRAME
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_1LOCAL
        dw      XT_bang
        dw      XT_1PARAMat
        dw      TERSE_COLON_4A45
        dw      XT_LIT
        dw      $401C
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_2LOCAL
        dw      XT_bang
        dw      XT_2PARAMat
        dw      TERSE_COLON_4A45
        dw      XT_LITbyte
        db      $04
L4B47:
        dw      XT_LITbyte
        db      $04
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4B5A
        dw      XT_1PARAM
        dw      XT_1PARAMat
        dw      XT_1LOCALat
        dw      XT_BRANCH
        dw      L4B60
L4B5A:
        dw      XT_2PARAM
        dw      XT_2PARAMat
        dw      XT_2LOCALat
L4B60:
        dw      TERSE_COLON_4413
        dw      TERSE_COLON_4A4E
        dw      XT_SWAP
        dw      XT_ROT
        dw      XT_bang
        dw      XT_DUP
        dw      XT_LITbyte
        db      $10
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L4B47
        dw      XT_0FRAMEgt
        dw      XT_RETURN
TERSE_COLON_4B79:
        rst     $08
        dw      XT_DUP
        dw      XT_0BRANCH
        dw      L4B96
        dw      XT_2DUP
        dw      XT_SWAP
        dw      XT_SWAB
        dw      XT_SWAP
        dw      XT_slashMOD
        dw      XT_SWAP
        dw      XT_0BRANCH
        dw      L4B92
        dw      XT_1plus
L4B92:
        dw      XT_BRANCH
        dw      L4B98
L4B96:
        dw      XT_0
L4B98:
        dw      XT_RETURN
NATIVE_4B9A:
        exx
        ld a,$ff
        pop hl
        ld bc,$0050
L4BA1:
        ld (hl),a
        cpi
        jp pe,L4BA1
        push hl
        exx
        jp (iy)
NATIVE_4BAB:
        exx
        pop hl
        ld a,$c0
        ld b,$10
L4BB1:
        ld (hl),a
        ld de,$0005
        add hl,de
        djnz L4BB1
        dec hl
        ld a,$03
        ld (hl),a
        inc hl
        push hl
        exx
        jp (iy)
TERSE_COLON_4BC1:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      XT_LIT
        dw      $0140
        dw      TERSE_COLON_4408
        dw      XT_LIT
        dw      $00CC
        dw      XT_LITbyte
        db      $0A
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $30
        dw      XT_plus
        dw      XT_LIT
        dw      $00C3
        dw      XT_OUTP
        dw      XT_0
        dw      XT_LITbyte
        db      $0C
        dw      XT_OUTP
        dw      XT_LITbyte
        db      $3F
        dw      TERSE_COLON_438B
        dw      XT_LIT
        dw      $4000
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      NATIVE_4B9A
        dw      XT_LITbyte
        db      $13
        dw      XT_0
        dw      XT_DO
        dw      NATIVE_4BAB
        dw      XT_LOOP
        dw      XT_LOOP
        dw      NATIVE_4B9A
        dw      XT_DROP
        dw      TERSE_COLON_43A4
        dw      TERSE_COLON_492C
        dw      SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
TERSE_COLON_4C15:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      XT_LITbyte
        db      $1E
        dw      TERSE_COLON_438B
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LITbyte
        db      $2F
        dw      XT_star
        dw      XT_DUP
        dw      XT_LITbyte
        db      $14
        dw      XT_plus
        dw      XT_2slash
        dw      XT_2slash
        dw      XT_SWAB
        dw      XT_LIT
        dw      $FE9F
        dw      XT_bang
        dw      XT_LITbyte
        db      $50
        dw      XT_star
        dw      XT_J
        dw      XT_LITbyte
        db      $14
        dw      XT_star
        dw      XT_DUP
        dw      XT_LITbyte
        db      $06
        dw      XT_plus
        dw      XT_SWAB
        dw      TERSE_COLON_4413
        dw      XT_plus
        dw      XT_LITbyte
        db      $13
        dw      XT_J
        dw      XT_LITbyte
        db      $03
        dw      XT_equal
        dw      XT_minussign
        dw      XT_LITbyte
        db      $2F
        dw      XT_J
        dw      XT_LITbyte
        db      $04
        dw      XT_star
        dw      XT_I
        dw      XT_plus
        dw      DRAW_PATTERN_WORD
        dw      DIAG_DRAW_THREE_SPACES
        dw      XT_J
        dw      XT_LITbyte
        db      $04
        dw      XT_star
        dw      XT_I
        dw      XT_plus
        dw      TERSE_COLON_4596
        dw      XT_LOOP
        dw      XT_LOOP
        dw      TERSE_COLON_492C
        dw      TERSE_COLON_43A4
        dw      XT_RETURN
SELFTEST_SCREEN_CONTROL:
        ld a,$ff
L4C95:
        out (PORT_SCREEN_CONTROL_0),a
        out (PORT_SCREEN_CONTROL_1),a
        out (PORT_SCREEN_CONTROL_2),a
        sub $11
        jp nc,L4C95
        jp (iy)
TERSE_COLON_4CA2:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $04
        dw      XT_OUTP
        dw      TERSE_COLON_4256
        dw      SELFTEST_SCREEN_CONTROL
        dw      XT_LITbyte
        db      $07
        dw      XT_LITbyte
        db      $04
        dw      XT_OUTP
        dw      TERSE_COLON_4C15
        dw      SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
TERSE_COLON_4CBC:
        rst     $08
        dw      DIAG_INCREMENT_FEAA
        dw      TERSE_COLON_46A8
        dw      XT_LITbyte
        db      $0F
        dw      XT_0
        dw      XT_0
        dw      XT_0
        dw      WRITE_THREE_SCREEN_CONTROL_REGS
        dw      TERSE_COLON_4203
        dw      TERSE_COLON_492C
        dw      SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
NATIVE_4CD4:
        ld a,($fee3)
        ld de,$fed2
        rla
        jp nc,L4CE4
        ld hl,$000f
        add hl,de
        ld (hl),$01
L4CE4:
        rla
        jp nc,L4CEE
        ld hl,$000e
        add hl,de
        ld (hl),$01
L4CEE:
        rla
        jp nc,L4CF8
        ld hl,$000b
        add hl,de
        ld (hl),$01
L4CF8:
        rla
        jp nc,L4D02
        ld hl,$000a
        add hl,de
        ld (hl),$01
L4D02:
        rla
        jp nc,L4D0C
        ld hl,$0007
        add hl,de
        ld (hl),$01
L4D0C:
        rla
        jp nc,L4D16
        ld hl,$0006
        add hl,de
        ld (hl),$01
L4D16:
        rla
        jp nc,L4D20
        ld hl,$0003
        add hl,de
        ld (hl),$01
L4D20:
        rla
        jp nc,L4D2A
        ld hl,$0002
        add hl,de
        ld (hl),$01
L4D2A:
        ld a,($fee2)
        rla
        jp nc,L4D37
        ld hl,$000d
        add hl,de
        ld (hl),$01
L4D37:
        rla
        jp nc,L4D41
        ld hl,$000c
        add hl,de
        ld (hl),$01
L4D41:
        rla
        jp nc,L4D4B
        ld hl,$0009
        add hl,de
        ld (hl),$01
L4D4B:
        rla
        jp nc,L4D55
        ld hl,$0008
        add hl,de
        ld (hl),$01
L4D55:
        rla
        jp nc,L4D5F
        ld hl,$0005
        add hl,de
        ld (hl),$01
L4D5F:
        rla
        jp nc,L4D69
        ld hl,$0004
        add hl,de
        ld (hl),$01
L4D69:
        rla
        jp nc,L4D73
        ld hl,$0001
        add hl,de
        ld (hl),$01
L4D73:
        rla
        jp nc,L4D7D
        ld hl,$0000
        add hl,de
        ld (hl),$01
L4D7D:
        jp (iy)
TERSE_COLON_4D7F:
        rst     $08
        dw      SET_SCREEN_INTERCEPT_WORD
        dw      TERSE_COLON_4581
        dw      XT_LIT
        dw      $02C0
        dw      TERSE_COLON_4408
        dw      XT_0
        dw      SET_SCREEN_INTERCEPT_WORD
        dw      DIAG_STORE_FEA8_08
        dw      XT_RETURN
TERSE_COLON_4D92:
        rst     $08
        dw      XT_0BRANCH
        dw      L4DA2
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4D7F
        dw      TERSE_COLON_4744
        dw      XT_BRANCH
        dw      L4DA9
L4DA2:
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_4D7F
        dw      TERSE_COLON_475E
L4DA9:
        dw      XT_RETURN
TERSE_COLON_4DAB:
        rst     $08
        dw      XT_Aquote
        db      $06,$70,$69,$78,$65,$6C,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4553
        dw      XT_LIT
        dw      $0080
        dw      TERSE_COLON_4408
        dw      XT_RETURN
TERSE_COLON_4DC1:
        rst     $08
        dw      TERSE_COLON_4581
        dw      XT_LIT
        dw      $0080
        dw      TERSE_COLON_4408
        dw      XT_RETURN
TERSE_COLON_4DCC:
        rst     $08
        dw      TERSE_COLON_46A1
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $FE9F
        dw      XT_plusbang
        dw      TERSE_COLON_43FF
        dw      XT_LITbyte
        db      $08
        dw      XT_AND
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L4DEB
        dw      XT_LIT
        dw      $0400
        dw      TERSE_COLON_46E7
L4DEB:
        dw      XT_RETURN
TERSE_COLON_4DED:
        rst     $08
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_4D7F
        dw      XT_Aquote
        db      $05,$67,$6F,$6F,$64,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4D7F
        dw      XT_Aquote
        db      $04,$62,$61,$64,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      XT_RETURN
TERSE_COLON_4E15:
        rst     $08
        dw      XT_DUP
        dw      TERSE_COLON_43D0
        dw      XT_COMPARE_SCREEN_AND_BANK
        dw      XT_RETURN
TERSE_COLON_4E1E:
        rst     $08
        dw      DIAG_STORE_FEA8_08
        dw      TERSE_COLON_4DCC
        dw      XT_DUP
        dw      TERSE_COLON_4DAB
        dw      XT_LITbyte
        db      $04
        dw      XT_star
        dw      XT_DUP
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      XT_SWAP
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $FED2
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_4E47:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $FED2
        dw      XT_LITbyte
        db      $10
        dw      _BFILL
        dw      XT_LIT
        dw      $FEE3
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FEE2
        dw      XT_BZERO
        dw      XT_LIT
        dw      $0100
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $00BF
        dw      XT_OUTP
        dw      XT_0
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $08
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $0F
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $0E
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $0D
        dw      TERSE_COLON_4E15
        dw      XT_LITbyte
        db      $0B
        dw      TERSE_COLON_4E15
        dw      TERSE_COLON_446A
        dw      XT_LITbyte
        db      $55
        dw      XT_plusLOOP
        dw      NATIVE_4CD4
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0B,$73,$63,$72,$65,$65,$6E,$20,$72,$61,$6D,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_4986
        dw      XT_Aquote
        db      $0A,$62,$69,$74,$20,$70,$6C,$61,$6E,$65,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_4986
        dw      XT_0
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4DC1
        dw      XT_1
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4DC1
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4DC1
        dw      XT_LITbyte
        db      $03
        dw      TERSE_COLON_4553
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_4E1E
        dw      XT_LOOP
        dw      TERSE_COLON_492C
        dw      XT_RETURN
READ_PRIMARY_INPUT:
        in a,(PORT_INPUT_PRIMARY)
        pop de
        ld hl,$5f68
        ld (hl),e
        jp (iy)
NATIVE_4F08:
        pop hl
        ld a,l
        out (PORT_SCREEN_INTERCEPT),a
        pop hl
        ld a,l
        out (PORT_SCREEN_WRITE_MASK),a
        jp READ_PRIMARY_INPUT
TERSE_COLON_4F13:
        rst     $08
        dw      XT_LITbyte
        db      $55
        dw      XT_LITbyte
        db      $0F
        dw      XT_ROT
        dw      NATIVE_4F08
        dw      XT_RETURN
NATIVE_4F20:
        pop hl
        pop de
        ld a,l
        xor e
        jp z,L4F4D
        ld e,a
        ld hl,$feca
        and $03
        jp z,L4F32
        ld (hl),$01
L4F32:
        inc hl
        ld a,e
        and $0c
        jp z,L4F3B
        ld (hl),$01
L4F3B:
        inc hl
        ld a,e
        and $30
        jp z,L4F44
        ld (hl),$01
L4F44:
        inc hl
        ld a,e
        and $c0
        jp z,L4F4D
        ld (hl),$01
L4F4D:
        jp (iy)
        db      $00,$01,$02,$04,$08,$0F
TERSE_COLON_4F55:
        rst     $08
        dw      DIAG_STORE_FEA8_08
        dw      XT_Aquote
        db      $04,$2D,$6F,$6B,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_RETURN
TERSE_COLON_4F63:
        rst     $08
        dw      XT_LITbyte
        db      $0E
        dw      DIAG_STORE_FEA8
        dw      XT_0BRANCH
        dw      L4F7D
        dw      XT_Aquote
        db      $05,$2D,$62,$61,$64,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4744
        dw      XT_BRANCH
        dw      L4F7F
L4F7D:
        dw      TERSE_COLON_4F55
L4F7F:
        dw      XT_RETURN
TERSE_COLON_4F81:
        rst     $08
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_TEXT_POSITION_13B0
        dw      DIAG_STORE_FEA8_0A
        dw      XT_Aquote
        db      $03,$78,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_OVER
        dw      TERSE_COLON_4596
        dw      TERSE_COLON_4F63
        dw      XT_1plus
        dw      XT_RETURN
TERSE_COLON_4F9A:
        rst     $08
        dw      XT_LIT
        dw      $40C0
        dw      TERSE_COLON_4413
        dw      XT_LIT
        dw      $FED1
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L4FB8
        dw      DIAG_STORE_FEA8_05
        dw      XT_Aquote
        db      $02,$6F,$6B    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_BRANCH
        dw      L4FC4
L4FB8:
        dw      TERSE_COLON_4512
        dw      XT_Aquote
        db      $03,$62,$61,$64    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4744
L4FC4:
        dw      XT_RETURN
TERSE_COLON_4FC6:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $FECA
        dw      XT_LITbyte
        db      $04
        dw      _BFILL
        dw      TERSE_COLON_446A
        dw      XT_RETURN
TERSE_COLON_4FD6:
        rst     $08
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $1900
        dw      TERSE_COLON_4413
        dw      XT_RETURN
NATIVE_4FE1:
        pop hl
L4FE2:
        ld e,l
        ld d,h
        add hl,hl
        add hl,de
        push hl
        jp (iy)
NATIVE_4FE9:
        pop hl
        add hl,hl
        jp L4FE2
TERSE_COLON_4FEE:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      DIAG_TEXT_POSITION_13B0
        dw      DIAG_STORE_FEA8_07
        dw      XT_LITbyte
        db      $12
        dw      XT_Aquote
        db      $0C,$73,$74,$61,$74,$69,$63,$20,$72,$61,$6D,$73,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      $0700
        dw      XT_LIT
        dw      $E800
        dw      TERSE_COLON_49DB
        dw      TERSE_COLON_4F81
        dw      XT_LIT
        dw      $0800
        dw      XT_LIT
        dw      $F000
        dw      TERSE_COLON_49DB
        dw      TERSE_COLON_4F81
        dw      XT_LIT
        dw      $0400
        dw      XT_LIT
        dw      $F800
        dw      TERSE_COLON_49DB
        dw      TERSE_COLON_4F81
        dw      XT_LIT
        dw      $0400
        dw      XT_LIT
        dw      $E400
        dw      TERSE_COLON_49DB
        dw      TERSE_COLON_4F81
        dw      XT_DROP
        dw      TERSE_COLON_492C
        dw      XT_RETURN
NATIVE_5041:
        pop hl
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
TERSE_COLON_5048:
        rst     $08
        dw      XT_at
        dw      XT_LIT
        dw      $F00F
        dw      XT_equal
        dw      XT_LIT
        dw      $FED1
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_5059:
        rst     $08
        dw      XT_at
        dw      XT_0
        dw      XT_equal
        dw      XT_LIT
        dw      $FED1
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_5068:
        rst     $08
        dw      XT_0BRANCH
        dw      L5077
        dw      XT_Aquote
        db      $01,$7E    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_BRANCH
        dw      L5079
L5077:
        dw      TERSE_COLON_4581
L5079:
        dw      XT_0
        dw      TERSE_COLON_4553
        dw      XT_RETURN
TERSE_COLON_507F:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      DIAG_STORE_FEA8
        dw      TERSE_COLON_46A1
        dw      XT_Aquote
        db      $02,$77,$70    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_5068
        dw      XT_RETURN
TERSE_COLON_5092:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      DIAG_STORE_FEA8
        dw      TERSE_COLON_46A1
        dw      TERSE_COLON_5068
        dw      XT_RETURN
TERSE_COLON_509E:
        rst     $08
        dw      XT_LITbyte
        db      $0D
        dw      DIAG_STORE_FEA8
        dw      XT_LIT
        dw      $2180
        dw      TERSE_COLON_4413
        dw      XT_at
        dw      TERSE_COLON_5068
        dw      XT_RETURN
TERSE_COLON_50B0:
        rst     $08
        dw      DIAG_STORE_FEA8_0A
        dw      XT_LIT
        dw      $3340
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $02,$68,$69    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4F9A
        dw      XT_RETURN
TERSE_COLON_50C4:
        rst     $08
        dw      DIAG_STORE_FEA8_0A
        dw      XT_LIT
        dw      $3340
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $02,$6C,$6F    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4F9A
        dw      XT_RETURN
TERSE_COLON_50D8:
        rst     $08
        dw      DIAG_STORE_FEA8_0A
        dw      XT_LIT
        dw      $3100
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$70,$61,$73,$74    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4F9A
        dw      XT_RETURN
TERSE_COLON_50EE:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0E,$77,$72,$69,$74,$65,$20,$70,$72,$6F,$74,$65,$63,$74,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      DIAG_STORE_FEA8_08
        dw      TERSE_COLON_46A1
        dw      XT_Aquote
        db      $05,$77,$72,$6F,$74,$65    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $1F40
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$72,$65,$61,$64    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $3100
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$62,$79,$74,$65    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $40C0
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$70,$61,$73,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LIT
        dw      $E14E
        dw      ALIAS_ZERO
        dw      XT_0
        dw      TERSE_COLON_507F
        dw      XT_LIT
        dw      $E14E
        dw      XT_DUP
        dw      TERSE_COLON_5059
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50B0
        dw      XT_0
        dw      TERSE_COLON_507F
        dw      XT_LIT
        dw      $E04F
        dw      XT_DUP
        dw      TERSE_COLON_5059
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50C4
        dw      XT_LIT
        dw      $F00F
        dw      XT_LIT
        dw      $E14E
        dw      ALIAS_bang
        dw      XT_1
        dw      TERSE_COLON_507F
        dw      XT_LIT
        dw      $E14E
        dw      XT_DUP
        dw      TERSE_COLON_5048
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50B0
        dw      XT_1
        dw      TERSE_COLON_507F
        dw      XT_LIT
        dw      $E04F
        dw      XT_DUP
        dw      TERSE_COLON_5048
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50C4
        dw      XT_0
        dw      XT_LIT
        dw      $E14E
        dw      NATIVE_5041
        dw      XT_0
        dw      TERSE_COLON_5092
        dw      XT_LIT
        dw      $E14E
        dw      XT_DUP
        dw      TERSE_COLON_5048
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50B0
        dw      XT_0
        dw      XT_LIT
        dw      $E04F
        dw      NATIVE_5041
        dw      XT_0
        dw      TERSE_COLON_5092
        dw      XT_LIT
        dw      $E04F
        dw      XT_DUP
        dw      TERSE_COLON_5048
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50C4
        dw      XT_LIT
        dw      $F00F
        dw      XT_LIT
        dw      $E200
        dw      NATIVE_5041
        dw      XT_1
        dw      TERSE_COLON_5092
        dw      XT_LIT
        dw      $E200
        dw      XT_DUP
        dw      TERSE_COLON_5048
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50D8
        dw      XT_0
        dw      XT_LIT
        dw      $E200
        dw      NATIVE_5041
        dw      XT_0
        dw      TERSE_COLON_5092
        dw      XT_LIT
        dw      $E200
        dw      XT_DUP
        dw      TERSE_COLON_5059
        dw      TERSE_COLON_509E
        dw      TERSE_COLON_50D8
        dw      TERSE_COLON_492C
        dw      XT_RETURN
NATIVE_51FD:
        ld a,($e1d4)
        cpl
        and $10
        ld l,a
        ld h,$00
        push hl
        jp (iy)
TERSE_COLON_5209:
        rst     $08
        dw      XT_DUP
        dw      XT_SWAB
        dw      TERSE_COLON_4576
        dw      TERSE_COLON_4576
        dw      XT_RETURN
TERSE_COLON_5214:
        rst     $08
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      DIAG_STORE_FEA8_05
        dw      XT_LIT
        dw      $FED0
        dw      XT_Bat
        dw      TERSE_COLON_447F
        dw      XT_LIT
        dw      $0340
        dw      XT_plus
        dw      TERSE_COLON_4413
        dw      XT_RETURN
TERSE_COLON_522F:
        rst     $08
        dw      XT_LIT
        dw      $FED0
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LIT
        dw      $0069
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L524E
        dw      XT_1plus
        dw      XT_LIT
        dw      $FED0
        dw      XT_1plusBbang
L524E:
        dw      XT_LIT
        dw      $006F
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L525E
        dw      XT_LIT
        dw      $FED0
        dw      XT_1plusBbang
L525E:
        dw      XT_LIT
        dw      $FECF
        dw      XT_1plusBbang
        dw      XT_RETURN
TERSE_COLON_5266:
        rst     $08
        dw      XT_LIT
        dw      $FEA1
        dw      XT_at
        dw      XT_LIT
        dw      $FE98
        dw      XT_bang
        dw      TERSE_COLON_5214
        dw      XT_DUP
        dw      XT_LIT
        dw      $E000
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L5294
        dw      XT_Aquote
        db      $06,$2D,$65,$6D,$70,$74,$79    ; counted string
        dw      TERSE_COLON_451A
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_DROP
        dw      XT_BRANCH
        dw      L52B9
L5294:
        dw      XT_DUP
        dw      TERSE_COLON_4F63
        dw      TERSE_COLON_4581
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L52B9
        dw      XT_MINUS
        dw      DIAG_STORE_FEA8_09
        dw      XT_LIT
        dw      $FE98
        dw      XT_at
        dw      XT_LIT
        dw      $0240
        dw      XT_LITbyte
        db      $06
        dw      XT_star
        dw      XT_plus
        dw      TERSE_COLON_4413
        dw      TERSE_COLON_5209
L52B9:
        dw      DIAG_STORE_FEA8_0A
        dw      DIAG_TEXT_POSITION_3640
        dw      XT_LIT
        dw      $0240
        dw      XT_LIT
        dw      $FEA1
        dw      XT_minusbang
        dw      TERSE_COLON_522F
        dw      XT_RETURN
TERSE_COLON_52CB:
        rst     $08
        dw      TERSE_COLON_5266
        dw      XT_RETURN
TERSE_COLON_52D0:
        rst     $08
        dw      XT_LIT
        dw      $FECF
        dw      XT_Bat
        dw      DIAG_STORE_FEA8_08
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_4986
        dw      TERSE_COLON_4596
        dw      TERSE_COLON_4581
        dw      XT_RETURN
TERSE_COLON_52E4:
        rst     $08
        dw      TERSE_COLON_52D0
        dw      TERSE_COLON_5266
        dw      XT_RETURN
TERSE_COLON_52EB:
        rst     $08
        dw      XT_plus
        dw      TERSE_COLON_52E4
        dw      XT_RETURN
TERSE_COLON_52F2:
        rst     $08
        dw      XT_plus
        dw      XT_plus
        dw      XT_plus
        dw      TERSE_COLON_52E4
        dw      XT_RETURN
TERSE_COLON_52FD:
        rst     $08
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      XT_LITbyte
        db      $0D
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $05,$64,$6F,$6E,$65,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_RETURN
TERSE_COLON_5311:
        rst     $08
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      XT_LITbyte
        db      $0D
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $11,$70,$72,$65,$73,$73,$20,$62,$20,$66,$6F,$72,$20,$6D,$6F,$72,$65,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_STORE_FEA8_05
        dw      XT_Aquote
        db      $0C,$2D,$20,$63,$20,$74,$6F,$20,$65,$78,$69,$74,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
L5342:
        dw      READ_SERVICE_INPUT_BITS
        dw      XT_DUP
        dw      XT_LITbyte
        db      $02
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L5355
        dw      XT_LIT
        dw      $FECE
        dw      XT_BONE
L5355:
        dw      XT_LITbyte
        db      $02
        dw      XT_LITbyte
        db      $10
        dw      XT_OR
        dw      XT_AND
        dw      XT_0BRANCH
        dw      L5342
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L53B5
        dw      TERSE_COLON_446A
        dw      TERSE_COLON_46A8
        dw      DIAG_STORE_FEA8_07
        dw      NATIVE_51FD
        dw      XT_0BRANCH
        dw      L5391
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0D,$33,$32,$6B,$20,$72,$6F,$6D,$20,$63,$61,$72,$64,$20    ; counted string
        dw      XT_BRANCH
        dw      L53B1
L5391:
        dw      XT_Aquote
        db      $1D,$36,$34,$30,$6B,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$31,$36,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20    ; counted string
L53B1:
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
L53B5:
        dw      XT_RETURN
TERSE_COLON_53B7:
        rst     $08
        dw      XT_LIT
        dw      $0080
        dw      XT_OR
        dw      XT_LIT
        dw      $4000
        dw      XT_FETCH_BANKED_WORD
        dw      XT_DUP
        dw      XT_0
        dw      XT_equal
        dw      XT_SWAP
        dw      XT_LIT
        dw      $FFFF
        dw      XT_equal
        dw      XT_OR
        dw      XT_RETURN
TERSE_COLON_53D6:
        rst     $08
        dw      XT_OVER
        dw      TERSE_COLON_53B7
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L53E9
        dw      CHECKSUM_SELECTED_PROGRAM_BANK
        dw      TERSE_COLON_52E4
        dw      XT_BRANCH
        dw      L5408
L53E9:
        dw      XT_2DROP
        dw      TERSE_COLON_52D0
        dw      TERSE_COLON_5214
        dw      XT_LITbyte
        db      $0A
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $0B,$2D,$6E,$6F,$74,$20,$72,$65,$61,$64,$79,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_522F
        dw      DIAG_TEXT_POSITION_3640
L5408:
        dw      NATIVE_43B7
        dw      XT_RETURN
TERSE_COLON_540C:
        rst     $08
        dw      XT_slashMOD
        dw      XT_0BRANCH
        dw      L541F
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L541B
        dw      TERSE_COLON_5311
L541B:
        dw      XT_BRANCH
        dw      L5421
L541F:
        dw      XT_DROP
L5421:
        dw      XT_RETURN
TERSE_COLON_5423:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      TERSE_COLON_540C
        dw      XT_RETURN
TERSE_COLON_542B:
        rst     $08
        dw      XT_LITbyte
        db      $0C
        dw      TERSE_COLON_540C
        dw      XT_RETURN
TERSE_COLON_5433:
        rst     $08
        dw      DIAG_STORE_FEA8_09
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_4986
        dw      TERSE_COLON_4596
        dw      TERSE_COLON_53B7
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L5456
        dw      TERSE_COLON_4512
        dw      XT_Aquote
        db      $08,$2D,$63,$6F,$70,$79,$63,$61,$74    ; counted string
        dw      XT_BRANCH
        dw      L5465
L5456:
        dw      XT_LITbyte
        db      $0E
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $07,$2D,$65,$6D,$70,$74,$79,$20    ; counted string
L5465:
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_RETURN
TERSE_COLON_5469:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      XT_LITbyte
        db      $61
        dw      XT_LIT
        dw      $FED0
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FECF
        dw      XT_BONE
        dw      DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $22,$73,$75,$70,$65,$72,$20,$67,$61,$6D,$65,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$38,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_0
        dw      XT_LITbyte
        db      $00
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_1
        dw      XT_LIT
        dw      $2000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $06
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $07
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $08
        dw      XT_LIT
        dw      $C000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $0B
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $0C
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $0D
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $0E
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52CB
        dw      TERSE_COLON_52FD
        dw      TERSE_COLON_46A8
        dw      TERSE_COLON_492C
        dw      XT_RETURN
TERSE_COLON_5576:
        rst     $08
        dw      XT_LIT
        dw      $FECE
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FECF
        dw      XT_BONE
        dw      XT_LITbyte
        db      $61
        dw      XT_LIT
        dw      $FED0
        dw      XT_SBbang
        dw      TERSE_COLON_446A
        dw      DIAG_INCREMENT_FEAA
        dw      DIAG_STORE_FEA8_07
        dw      XT_Aquote
        db      $1D,$36,$34,$30,$6B,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$31,$36,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $DF35
        dw      XT_Bat
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_542B
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L55D2
        dw      XT_LEAVE
        dw      XT_BRANCH
        dw      L55E8
L55D2:
        dw      TERSE_COLON_4DCC
        dw      XT_I
        dw      XT_LIT
        dw      $4000
        dw      TERSE_COLON_53D6
        dw      TERSE_COLON_4DCC
        dw      XT_I
        dw      XT_1plus
        dw      XT_LIT
        dw      $4000
        dw      TERSE_COLON_53D6
L55E8:
        dw      XT_LITbyte
        db      $02
        dw      XT_plusLOOP
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L5638
        dw      TERSE_COLON_5311
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $DF35
        dw      XT_Bat
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_5423
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L561A
        dw      XT_LEAVE
        dw      XT_BRANCH
        dw      L5636
L561A:
        dw      XT_I
        dw      XT_1
        dw      XT_AND
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L562C
        dw      TERSE_COLON_4DCC
        dw      XT_BRANCH
        dw      L562E
L562C:
        dw      DIAG_TEXT_POSITION_3640
L562E:
        dw      XT_I
        dw      XT_DUP
        dw      XT_1plus
        dw      TERSE_COLON_5433
L5636:
        dw      XT_LOOP
L5638:
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L5648
        dw      TERSE_COLON_4911
        dw      XT_BRANCH
        dw      L564E
L5648:
        dw      TERSE_COLON_52FD
        dw      TERSE_COLON_46A8
        dw      TERSE_COLON_492C
L564E:
        dw      XT_RETURN
TERSE_COLON_5650:
        rst     $08
        dw      XT_LIT
        dw      $FECE
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $61
        dw      XT_LIT
        dw      $FED0
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FECF
        dw      XT_BONE
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0D,$33,$32,$6B,$20,$72,$6F,$6D,$20,$63,$61,$72,$64,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      TERSE_COLON_4DCC
        dw      XT_0
        dw      XT_LITbyte
        db      $00
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_1
        dw      XT_LIT
        dw      $2000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52F2
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $06
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $07
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52F2
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $08
        dw      XT_LIT
        dw      $C000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52E4
        dw      XT_LITbyte
        db      $0A
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $09,$38,$6B,$20,$65,$70,$72,$6F,$6D,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $0B
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $0C
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52F2
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $0D
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $0E
        dw      XT_LIT
        dw      $6000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $8000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $A000
        dw      CHECKSUM_SELECTED_QUESTION_BANK
        dw      TERSE_COLON_52F2
        dw      TERSE_COLON_5311
        dw      XT_LIT
        dw      $DF35
        dw      XT_Bat
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_5423
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L575D
        dw      XT_LEAVE
        dw      XT_BRANCH
        dw      L579B
L575D:
        dw      TERSE_COLON_4DCC
        dw      XT_I
        dw      TERSE_COLON_53B7
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L5781
        dw      XT_I
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_PROGRAM_BANK
        dw      XT_I
        dw      XT_1plus
        dw      XT_LIT
        dw      $4000
        dw      CHECKSUM_SELECTED_PROGRAM_BANK
        dw      TERSE_COLON_52EB
        dw      XT_BRANCH
        dw      L579B
L5781:
        dw      TERSE_COLON_52D0
        dw      TERSE_COLON_5214
        dw      DIAG_STORE_FEA8_0A
        dw      XT_Aquote
        db      $0B,$2D,$6E,$6F,$74,$20,$72,$65,$61,$64,$79,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_TEXT_POSITION_3640
        dw      TERSE_COLON_522F
L579B:
        dw      XT_LITbyte
        db      $02
        dw      XT_plusLOOP
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L57AE
        dw      TERSE_COLON_5311
L57AE:
        dw      XT_LIT
        dw      $FECE
        dw      XT_Bat
        dw      XT_NOT
        dw      XT_0BRANCH
        dw      L5805
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $DF35
        dw      XT_Bat
        dw      XT_DO
        dw      XT_I
        dw      XT_1
        dw      XT_AND
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L57F9
        dw      XT_LIT
        dw      $FECF
        dw      XT_Bat
        dw      XT_1
        dw      XT_AND
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      L57E7
        dw      TERSE_COLON_4DCC
        dw      XT_BRANCH
        dw      L57E9
L57E7:
        dw      DIAG_TEXT_POSITION_3640
L57E9:
        dw      XT_I
        dw      XT_LIT
        dw      $FECF
        dw      XT_Bat
        dw      TERSE_COLON_5433
        dw      XT_LIT
        dw      $FECF
        dw      XT_1plusBbang
L57F9:
        dw      XT_LOOP
        dw      TERSE_COLON_52FD
        dw      TERSE_COLON_46A8
        dw      TERSE_COLON_492C
        dw      XT_BRANCH
        dw      L580B
L5805:
        dw      TERSE_COLON_52FD
        dw      TERSE_COLON_46A8
        dw      TERSE_COLON_4911
L580B:
        dw      XT_RETURN
NATIVE_580D:
        ld bc,$1004
        ld b,b
        nop
        ld bc,$0302
        inc b
        ex af,af'
        rrca
SET_BIT_4:
        pop hl
        ld a,$10
        or l
        ld l,a
        push hl
        jp (iy)
TERSE_COLON_5820:
        rst     $08
        dw      XT_BARRAY
        dw      $580D
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FEB9
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5811
        dw      XT_Bat
        dw      SET_BIT_4
        dw      NATIVE_4F08
        dw      XT_RETURN
SELFTEST_INTERCEPT:
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        ld bc,$0001
        nop
        nop
        ld bc,$0000
        nop
        ld (bc),a
        ld (bc),a
        ld (bc),a
        ld (bc),a
        ld (bc),a
        nop
        inc b
        inc b
        inc b
        inc b
        inc b
        nop
        inc b
        inc b
        inc b
        inc b
        inc b
        in a,(PORT_SCREEN_INTERCEPT)
        and $07
        ld l,a
        ld h,$00
        push hl
        jp (iy)
        db      $CF,$66,$58,$2A,$01,$71,$43,$56,$02,$FD,$00
NATIVE_587B:
        pop hl
        ld de,$fead
        add hl,de
        pop de
        bit 0,e
        jp z,L5888
        ld (hl),$01
L5888:
        inc hl
        bit 1,e
        jp z,L5890
        ld (hl),$01
L5890:
        inc hl
        bit 2,e
        jp z,L5898
        ld (hl),$01
L5898:
        jp (iy)
NATIVE_589A:
        exx
        ld hl,$1324
        ld e,$38
L58A0:
        ld c,$c3
        out (c),e
        out (c),h
        out (c),l
        exx
        jp (iy)
NATIVE_58AB:
        exx
        ld hl,$142f
        ld e,$37
        jr L58A0
        db      $CF,$12,$01,$0F,$6B,$43,$2A,$01,$12,$01,$02,$2A,$01,$6F,$02,$12
        db      $01,$40,$2A,$01,$6F,$02,$9A,$58,$12,$01,$1B,$FF,$4E,$2A,$01,$71
        db      $43,$AB,$58,$12,$01,$1B,$FF,$4E,$B8,$02,$71,$43,$66,$58,$EA,$03
        db      $E7,$58,$95,$01,$8A,$02,$8A,$02,$FD,$00
TERSE_COLON_58ED:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $FEAD
        dw      XT_LITbyte
        db      $0C
        dw      _BFILL
        dw      TERSE_COLON_446A
        dw      XT_0
        dw      SET_SCREEN_INTERCEPT_WORD
        dw      XT_LITbyte
        db      $28
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_LIT
        dw      $FEB9
        dw      XT_BZERO
L5913:
        dw      XT_LITbyte
        db      $06
        dw      XT_0
        dw      XT_DO
        dw      XT_J
        dw      TERSE_COLON_5820
        dw      XT_I
        dw      XT_BARRAY
        dw      $4F4F
        dw      XT_Bat
        dw      SET_BIT_4
        dw      SET_SCREEN_INTERCEPT_WORD
        dw      XT_J
        dw      XT_BARRAY
        dw      $580D
        dw      XT_Bat
        dw      READ_PRIMARY_INPUT
        dw      XT_LIT
        dw      $FEB9
        dw      XT_Bat
        dw      NATIVE_4FE9
        dw      XT_I
        dw      XT_plus
        dw      XT_BARRAY
        dw      $583C
        dw      XT_Bat
        dw      $5870
        dw      XT_minusDUP
        dw      XT_0BRANCH
        dw      L5954
        dw      XT_J
        dw      NATIVE_4FE1
        dw      NATIVE_587B
L5954:
        dw      XT_LOOP
        dw      XT_LIT
        dw      $FEB9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L5913
        dw      XT_LOOP
        dw      XT_LOOP
        dw      $58B3
        dw      SELFTEST_HARDWARE_RESET
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $09,$69,$6E,$74,$65,$72,$63,$65,$70,$74    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $04,$62,$69,$74,$23    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $0B
        dw      DIAG_STORE_FEA8
        dw      XT_LITbyte
        db      $02
        dw      TERSE_COLON_4986
        dw      XT_LIT
        dw      $0080
        dw      TERSE_COLON_4408
        dw      XT_Aquote
        db      $09,$70,$69,$78,$65,$6C,$2F,$70,$6C,$61    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_4986
        dw      XT_LIT
        dw      $00C0
        dw      TERSE_COLON_4408
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4DC1
        dw      XT_LOOP
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      TERSE_COLON_4DCC
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4581
        dw      XT_I
        dw      TERSE_COLON_4553
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4986
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LITbyte
        db      $03
        dw      XT_star
        dw      XT_J
        dw      XT_plus
        dw      XT_LIT
        dw      $FEAD
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      XT_LOOP
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      TERSE_COLON_4DCC
        dw      XT_DUP
        dw      TERSE_COLON_4D92
        dw      TERSE_COLON_4DC1
        dw      XT_0BRANCH
        dw      L5A1B
        dw      XT_Aquote
        db      $04,$6E,$6F,$74,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
L5A1B:
        dw      XT_Aquote
        db      $16,$61,$6C,$6C,$20,$76,$61,$6C,$75,$65,$73,$20,$63,$6C,$65,$61,$72,$20,$66,$6C,$61,$67,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_492C
        dw      XT_RETURN
TERSE_COLON_5A3A:
        rst     $08
        dw      TERSE_COLON_4FC6
        dw      XT_LITbyte
        db      $28
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_4F13
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      XT_LITbyte
        db      $55
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      XT_0
        dw      NATIVE_4F20
        dw      XT_LITbyte
        db      $12
        dw      TERSE_COLON_4F13
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      XT_LIT
        dw      $00AA
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      XT_0
        dw      NATIVE_4F20
        dw      XT_LITbyte
        db      $14
        dw      TERSE_COLON_4F13
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      XT_0
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      XT_LITbyte
        db      $55
        dw      NATIVE_4F20
        dw      XT_LITbyte
        db      $18
        dw      TERSE_COLON_4F13
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      XT_0
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      XT_LIT
        dw      $00AA
        dw      NATIVE_4F20
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_5A92:
        rst     $08
        dw      XT_LITbyte
        db      $1F
        dw      TERSE_COLON_4F13
        dw      XT_LITbyte
        db      $1F
        dw      XT_SWAP
        dw      NATIVE_4F08
        dw      XT_RETURN
TERSE_COLON_5AA1:
        rst     $08
        dw      READ_PRIMARY_INPUT
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      XT_LIT
        dw      $00FF
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      XT_LIT
        dw      $00FF
        dw      NATIVE_4F20
        dw      XT_RETURN
TERSE_COLON_5AB6:
        rst     $08
        dw      XT_READ_SCREEN_WINDOW_BYTE
        dw      NATIVE_4F20
        dw      XT_READ_SCREEN_WINDOW_MODE_10
        dw      NATIVE_4F20
        dw      TERSE_COLON_5AA1
        dw      XT_RETURN
TERSE_COLON_5AC3:
        rst     $08
        dw      TERSE_COLON_4FC6
        dw      XT_LITbyte
        db      $28
        dw      XT_0
        dw      XT_DO
        dw      XT_1
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_5A92
        dw      XT_1
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00FE
        dw      TERSE_COLON_5AB6
        dw      XT_1
        dw      XT_LITbyte
        db      $12
        dw      TERSE_COLON_5A92
        dw      XT_1
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00FD
        dw      TERSE_COLON_5AB6
        dw      XT_1
        dw      XT_LITbyte
        db      $14
        dw      TERSE_COLON_5A92
        dw      XT_1
        dw      XT_LIT
        dw      $00FE
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_1
        dw      XT_LITbyte
        db      $18
        dw      TERSE_COLON_5A92
        dw      XT_1
        dw      XT_LIT
        dw      $00FD
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $04
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00FB
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $04
        dw      XT_LITbyte
        db      $12
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00F7
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $04
        dw      XT_LITbyte
        db      $14
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $00FB
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $04
        dw      XT_LITbyte
        db      $18
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $00F7
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00EF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $12
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00DF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $14
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $00EF
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $18
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $00DF
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $11
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $00BF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $12
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $007F
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $14
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $00BF
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $18
        dw      TERSE_COLON_5A92
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $007F
        dw      XT_LIT
        dw      $00FF
        dw      TERSE_COLON_5AB6
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_5C19:
        rst     $08
        dw      TERSE_COLON_4FC6
        dw      XT_LITbyte
        db      $28
        dw      XT_0
        dw      XT_DO
        dw      XT_1
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $2F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $54
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $04
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $2F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $51
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $2F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $45
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $2F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $15
        dw      TERSE_COLON_5AA1
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_5C7A:
        rst     $08
        dw      TERSE_COLON_4FC6
        dw      XT_LITbyte
        db      $28
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $55
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $3F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $54
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $55
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $3F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $51
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $55
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $3F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $45
        dw      TERSE_COLON_5AA1
        dw      XT_LITbyte
        db      $55
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $1F
        dw      NATIVE_4F08
        dw      XT_LITbyte
        db      $3F
        dw      SET_SCREEN_WRITE_MASK_WORD
        dw      XT_LITbyte
        db      $15
        dw      TERSE_COLON_5AA1
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_5CDC:
        rst     $08
        dw      SELFTEST_HARDWARE_RESET
        dw      TERSE_COLON_5A3A
        dw      XT_LIT
        dw      $FECA
        dw      XT_LIT
        dw      $FEC6
        dw      XT_LITbyte
        db      $04
        dw      XT_MOVE
        dw      TERSE_COLON_5AC3
        dw      XT_LIT
        dw      $FECA
        dw      XT_LIT
        dw      $FEC2
        dw      XT_LITbyte
        db      $04
        dw      XT_MOVE
        dw      TERSE_COLON_5C19
        dw      XT_LIT
        dw      $FECA
        dw      XT_LIT
        dw      $FEBE
        dw      XT_LITbyte
        db      $04
        dw      XT_MOVE
        dw      TERSE_COLON_5C7A
        dw      XT_LIT
        dw      $FECA
        dw      XT_LIT
        dw      $FEBA
        dw      XT_LITbyte
        db      $04
        dw      XT_MOVE
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $10,$77,$72,$69,$74,$65,$20,$66,$75,$6E,$63,$74,$69,$6F,$6E,$73,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_4986
        dw      XT_Aquote
        db      $09,$70,$69,$78,$65,$6C,$2F,$70,$6C,$61    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_4986
        dw      XT_LIT
        dw      $0180
        dw      TERSE_COLON_4408
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_4553
        dw      TERSE_COLON_4DC1
        dw      XT_LOOP
        dw      DIAG_STORE_FEA8_08
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $05,$70,$6C,$6F,$70,$20    ; counted string
        dw      TERSE_COLON_4FD6
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $FEC6
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $05,$78,$6F,$72,$20,$20    ; counted string
        dw      TERSE_COLON_4FD6
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $FEC2
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $05,$74,$72,$61,$6E,$73    ; counted string
        dw      TERSE_COLON_4FD6
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $FEBE
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $05,$72,$65,$76,$65,$72    ; counted string
        dw      TERSE_COLON_4FD6
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_LIT
        dw      $FEBA
        dw      XT_plus
        dw      XT_Bat
        dw      TERSE_COLON_4D92
        dw      XT_LOOP
        dw      TERSE_COLON_492C
        dw      SELFTEST_HARDWARE_RESET
        dw      XT_RETURN
TERSE_COLON_5DF7:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      XT_OVER
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_plus
        dw      XT_LOOP
        dw      XT_LITbyte
        db      $05
        dw      TERSE_COLON_444C
        dw      TERSE_COLON_4698
        dw      DIAG_STORE_FEA8_05
        dw      XT_Aquote
        db      $06,$74,$6F,$74,$61,$6C,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_444C
        dw      TERSE_COLON_4698
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4986
        dw      XT_LITbyte
        db      $0D
        dw      DIAG_STORE_FEA8
        dw      TERSE_COLON_4596
        dw      XT_DROP
        dw      XT_RETURN
TERSE_COLON_5E3A:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      XT_LITbyte
        db      $03
        dw      DIAG_STORE_FEA8
        dw      XT_LIT
        dw      $13B0
        dw      XT_LIT
        dw      $0240
        dw      XT_LITbyte
        db      $03
        dw      XT_star
        dw      XT_minussign
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $13,$73,$65,$63,$6F,$6E,$64,$73,$20,$20,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_DO
        dw      DIAG_STORE_FEA8_09
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_I
        dw      XT_LITbyte
        db      $5A
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      XT_Aquote
        db      $06,$20,$2D,$20,$20,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_I
        dw      XT_1plus
        dw      XT_LITbyte
        db      $5A
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      DIAG_TEXT_POSITION_3640
        dw      DIAG_STORE_FEA8_0A
        dw      XT_I
        dw      XT_ARRAY
        dw      $E1C0
        dw      XT_at
        dw      TERSE_COLON_4596
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LOOP
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_LITbyte
        db      $0A
        dw      XT_1minus
        dw      XT_LITbyte
        db      $5A
        dw      XT_star
        dw      TERSE_COLON_4512
        dw      TERSE_COLON_4596
        dw      XT_Aquote
        db      $02,$20,$2B    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_TEXT_POSITION_3640
        dw      XT_LITbyte
        db      $09
        dw      XT_ARRAY
        dw      $E1C0
        dw      XT_at
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4596
        dw      XT_0
        dw      XT_ARRAY
        dw      $E1C0
        dw      TERSE_COLON_5DF7
        dw      TERSE_COLON_492C
        dw      XT_RETURN
TERSE_COLON_5EDD:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $E1C0
        dw      ALIAS_ZERO
        dw      XT_LOOP
        dw      TERSE_COLON_5E3A
        dw      XT_RETURN
TERSE_COLON_5EF3:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      XT_LITbyte
        db      $03
        dw      DIAG_STORE_FEA8
        dw      XT_LIT
        dw      $13B0
        dw      XT_LIT
        dw      $0240
        dw      XT_LITbyte
        db      $03
        dw      XT_star
        dw      XT_minussign
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $13,$73,$65,$63,$6F,$6E,$64,$73,$20,$20,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_DO
        dw      DIAG_STORE_FEA8_09
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_I
        dw      XT_LITbyte
        db      $5A
        dw      XT_2splat
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      XT_Aquote
        db      $06,$20,$2D,$20,$20,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_I
        dw      XT_1plus
        dw      XT_LITbyte
        db      $5A
        dw      XT_2splat
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      DIAG_TEXT_POSITION_3640
        dw      DIAG_STORE_FEA8_0A
        dw      XT_I
        dw      XT_ARRAY
        dw      $E1AC
        dw      XT_at
        dw      TERSE_COLON_4596
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LOOP
        dw      DIAG_TEXT_POSITION_13B0
        dw      TERSE_COLON_4512
        dw      XT_LITbyte
        db      $0A
        dw      XT_1minus
        dw      XT_LITbyte
        db      $5A
        dw      XT_2splat
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      XT_Aquote
        db      $02,$20,$2B    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_TEXT_POSITION_3640
        dw      DIAG_STORE_FEA8_0A
        dw      XT_LITbyte
        db      $09
        dw      XT_ARRAY
        dw      $E1AC
        dw      XT_at
        dw      TERSE_COLON_4596
        dw      XT_0
        dw      XT_ARRAY
        dw      $E1AC
        dw      TERSE_COLON_5DF7
        dw      TERSE_COLON_492C
        dw      XT_RETURN
TERSE_COLON_5F9C:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $E1AC
        dw      ALIAS_ZERO
        dw      XT_LOOP
        dw      TERSE_COLON_5EF3
        dw      XT_RETURN
TERSE_COLON_5FB2:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      XT_LITbyte
        db      $03
        dw      DIAG_STORE_FEA8
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $10,$73,$63,$6F,$72,$65,$73,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      DIAG_ADVANCE_TEXT_ROW
        dw      XT_LITbyte
        db      $09
        dw      XT_0
        dw      XT_DO
        dw      DIAG_STORE_FEA8_09
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_I
        dw      XT_LIT
        dw      $1388
        dw      XT_LIT
        dw      $03E8
        dw      XT_slash
        dw      XT_star
        dw      TERSE_COLON_4596
        dw      XT_Aquote
        db      $06,$20,$6B,$2D,$20,$20,$20    ; counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_I
        dw      XT_1plus
        db      $09
