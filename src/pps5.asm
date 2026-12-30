; Professor Pac-Man program ROM PPS5
; Bank configuration 1, CPU address $4000-$5FFF
; Configuration-1 diagnostics, self-test, display and hardware exercisers.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $4000

        db      $40,$22,$44,$88,$00,$26,$66,$00,$0B,$20,$20,$71,$75,$65,$73,$74 ; $4000
        db      $69,$6F,$6E,$73,$07,$20,$20,$20,$78,$31,$30,$30,$03,$20,$2F,$20 ; $4010
        db      $03,$6F,$6E,$20,$03,$6F,$66,$66,$04,$65,$78,$69,$74,$06,$72,$65 ; $4020
        db      $70,$65,$61,$74,$05,$04,$04,$03,$04,$09,$0A,$03,$02,$03,$02,$02 ; $4030
        db      $00,$00,$00,$14,$14,$14,$2A,$2A,$2A,$3F,$3F,$3F,$4F,$40,$40,$50 ; $4040
        db      $5F,$50,$60,$60,$6F,$7F,$7C,$70,$80,$8A,$8F,$9F,$9C,$99,$AF,$A7 ; $4050
        db      $A0,$B0,$BF,$BC,$C3,$C3,$C9,$DF,$DF,$D4,$EF,$E8,$E8,$F8,$FD,$F5 ; $4060
ALIAS_SBbang:
        jp XT_SBbang                    ; $4070
ALIAS_BONE:
        jp XT_BONE                      ; $4073
ALIAS_BZERO:
        jp XT_BZERO                     ; $4076
ALIAS_1minusBbang:
        jp XT_1minusBbang               ; $4079
ALIAS_1plusBbang:
        jp XT_1plusBbang                ; $407C
ALIAS_plusBbang:
        jp XT_plusBbang                 ; $407F
ALIAS_minusBbang:
        jp XT_minusBbang                ; $4082
ALIAS_MOVE:
        jp XT_MOVE                      ; $4085
ALIAS_Bbang:
        jp XT_Bbang                     ; $4088
ALIAS_bang:
        jp XT_bang                      ; $408B
ALIAS_ONE:
        jp XT_ONE                       ; $408E
ALIAS_ZERO:
        jp XT_ZERO                      ; $4091
ALIAS_1minusbang:
        jp XT_1minusbang                ; $4094
ALIAS_1plusbang:
        jp XT_1plusbang                 ; $4097
ALIAS_plusbang:
        jp XT_plusbang                  ; $409A
ALIAS_minusbang:
        jp XT_minusbang                 ; $409D
ALIAS_Sbang:
        jp XT_Sbang                     ; $40A0
; Advance byte at pointer - 1; image geometry at pointer; character codes $41. Consumer $1FC4 and $2034.
GLYPH_RECORD_40A4:
        db      $06,$00,$00,$01,$0A,$78,$CC,$CC,$CC,$CC,$FC,$CC,$CC,$CC,$CC          ; $40A3
GLYPH_RECORD_40A4_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $42. Consumer $1FC4 and $2034.
GLYPH_RECORD_40B3:
        db      $06
        db      $00,$00,$01,$0A,$F8,$CC,$CC,$CC,$F8,$CC,$CC,$CC,$CC,$F8              ; $40B3
GLYPH_RECORD_40B3_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $43. Consumer $1FC4 and $2034.
GLYPH_RECORD_40C2:
        db      $06,$00                                                              ; $40C1
        db      $00,$01,$0A,$78,$CC,$CC,$C0,$C0,$C0,$C0,$CC,$CC,$78                  ; $40C3
GLYPH_RECORD_40C2_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $44. Consumer $1FC4 and $2034.
GLYPH_RECORD_40D1:
        db      $06,$00,$00                                                          ; $40D0
        db      $01,$0A,$F8,$CC,$CC,$CC,$CC,$CC,$CC,$CC,$CC,$F8                      ; $40D3
GLYPH_RECORD_40D1_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $45. Consumer $1FC4 and $2034.
GLYPH_RECORD_40E0:
        db      $06,$00,$00,$01                                                      ; $40DF
        db      $0A,$FC,$C0,$C0,$C0,$FC,$C0,$C0,$C0,$C0,$FC                          ; $40E3
GLYPH_RECORD_40E0_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $46. Consumer $1FC4 and $2034.
GLYPH_RECORD_40EF:
        db      $06,$00,$00,$01,$0A                                                  ; $40EE
        db      $FC,$C0,$C0,$C0,$FC,$C0,$C0,$C0,$C0,$C0                              ; $40F3
GLYPH_RECORD_40EF_END:
; Native pattern-mover setup and transfer. B/C select mode, IX supplies
; source, HL destination, D/E size/stride. Drives $19, $C3, $C5,
; $0C, and pattern ports $7A-$7E. Returns through RET.
PROGRAM_PATTERN_MOVER_TRANSFER:
        ld a,b                          ; $40FD
        and $0f                         ; $40FE
        jr z,L4108                      ; $4100
        add a,$10                       ; $4102
        out (PORT_SCREEN_INTERCEPT),a   ; $4104
        ld a,$04                        ; $4106
L4108:
        out (PORT_EXPAND_COLOR),a       ; $4108
        ld a,($fea7)                    ; $410A
        bit 4,c                         ; $410D
        jr z,L4135                      ; $410F
        bit 5,c                         ; $4111
        jr z,L4125                      ; $4113
        or a                            ; $4115
        jr z,L4121                      ; $4116
        ld a,$3c                        ; $4118
        ld ($fea7),a                    ; $411A
        ld a,$33                        ; $411D
        jr L4123                        ; $411F
L4121:
        ld a,$3f                        ; $4121
L4123:
        jr L4133                        ; $4123
L4125:
        or a                            ; $4125
        jr z,L4131                      ; $4126
        ld a,$2c                        ; $4128
        ld ($fea7),a                    ; $412A
        ld a,$23                        ; $412D
        jr L4133                        ; $412F
L4131:
        ld a,$2f                        ; $4131
L4133:
        jr L4157                        ; $4133
L4135:
        bit 5,c                         ; $4135
        jr z,L4149                      ; $4137
        or a                            ; $4139
        jr z,L4145                      ; $413A
        ld a,$1c                        ; $413C
        ld ($fea7),a                    ; $413E
        ld a,$13                        ; $4141
        jr L4147                        ; $4143
L4145:
        ld a,$1f                        ; $4145
L4147:
        jr L4157                        ; $4147
L4149:
        or a                            ; $4149
        jr z,L4155                      ; $414A
        ld a,$0c                        ; $414C
        ld ($fea7),a                    ; $414E
        ld a,$03                        ; $4151
        jr L4157                        ; $4153
L4155:
        ld a,$0f                        ; $4155
L4157:
        out (PORT_SCREEN_WRITE_MASK),a  ; $4157
        ld a,$cf                        ; $4159
        and c                           ; $415B
        ld c,a                          ; $415C
        res 2,a                         ; $415D
        out (PORT_VIDEO_CONFIG),a       ; $415F
        ld a,$24                        ; $4161
        bit 7,c                         ; $4163
        jr z,L4169                      ; $4165
        set 4,a                         ; $4167
L4169:
        bit 6,c                         ; $4169
        jr z,L416F                      ; $416B
        res 5,a                         ; $416D
L416F:
        bit 3,c                         ; $416F
        jr z,L4177                      ; $4171
        set 1,a                         ; $4173
        jr L4179                        ; $4175
L4177:
        set 3,a                         ; $4177
L4179:
        bit 2,c                         ; $4179
        jr z,L4182                      ; $417B
        inc e                           ; $417D
        res 2,a                         ; $417E
        set 3,a                         ; $4180
L4182:
        ld b,a                          ; $4182
        out (PORT_PATTERN_MODE),a       ; $4183
        push hl                         ; $4185
        push ix                         ; $4186
        pop hl                          ; $4188
        ld a,l                          ; $4189
        out (PORT_PATTERN_SOURCE_LO),a  ; $418A
        ld a,h                          ; $418C
        out (PORT_PATTERN_SOURCE_HI),a  ; $418D
        pop hl                          ; $418F
        ld a,l                          ; $4190
        out (PORT_PATTERN_SKIP),a       ; $4191
        ld ($fea5),a                    ; $4193
        ld a,h                          ; $4196
        out (PORT_PATTERN_DEST_LO),a    ; $4197
        ld ($fea4),a                    ; $4199
        ld h,e                          ; $419C
        bit 3,c                         ; $419D
        jr z,L41A3                      ; $419F
        rlc h                           ; $41A1
L41A3:
        bit 3,b                         ; $41A3
        jr z,L41A8                      ; $41A5
        inc h                           ; $41A7
L41A8:
        dec h                           ; $41A8
        bit 7,c                         ; $41A9
        jr z,L41BB                      ; $41AB
        bit 6,c                         ; $41AD
        jr z,L41B6                      ; $41AF
        ld a,$b0                        ; $41B1
        add a,h                         ; $41B3
        jr L41B9                        ; $41B4
L41B6:
        ld a,$b0                        ; $41B6
        sub h                           ; $41B8
L41B9:
        jr L41C7                        ; $41B9
L41BB:
        bit 6,c                         ; $41BB
        jr z,L41C4                      ; $41BD
        ld a,$50                        ; $41BF
        add a,h                         ; $41C1
        jr L41C7                        ; $41C2
L41C4:
        ld a,$50                        ; $41C4
        sub h                           ; $41C6
L41C7:
        out (PORT_PATTERN_SKIP),a       ; $41C7
        ld ($fea6),a                    ; $41C9
        ld a,h                          ; $41CC
        out (PORT_PATTERN_DEST_HI),a    ; $41CD
        ld a,d                          ; $41CF
        dec a                           ; $41D0
        out (PORT_PATTERN_LENGTH),a     ; $41D1
        ld a,($fea7)                    ; $41D3
        or a                            ; $41D6
        jr z,L41F5                      ; $41D7
        out (PORT_SCREEN_WRITE_MASK),a  ; $41D9
        ld a,b                          ; $41DB
        out (PORT_PATTERN_MODE),a       ; $41DC
        ld a,($fea5)                    ; $41DE
        out (PORT_PATTERN_SKIP),a       ; $41E1
        ld a,($fea4)                    ; $41E3
        out (PORT_PATTERN_DEST_LO),a    ; $41E6
        ld a,($fea6)                    ; $41E8
        out (PORT_PATTERN_SKIP),a       ; $41EB
        xor a                           ; $41ED
        ld ($fea7),a                    ; $41EE
        ld a,d                          ; $41F1
        dec a                           ; $41F2
        out (PORT_PATTERN_LENGTH),a     ; $41F3
L41F5:
        ret                             ; $41F5
_BFILL:
        exx                             ; $41F6
        pop bc                          ; $41F7
        pop hl                          ; $41F8
        pop de                          ; $41F9
L41FA:
        ld (hl),e                       ; $41FA
        cpi                             ; $41FB
        jp pe,L41FA                     ; $41FD
        exx                             ; $4200
        jp (iy)                         ; $4201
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
        pop hl                          ; $422A
        ld a,l                          ; $422B
        rrca                            ; $422C
        rrca                            ; $422D
        rrca                            ; $422E
        rrca                            ; $422F
        ld l,a                          ; $4230
        push hl                         ; $4231
        jp (iy)                         ; $4232
; Native TERSE drawing entry: set video intercept, pop draw operands,
; preserve interpreter BC/IX, and call pattern mover at $40FD.
DRAW_PATTERN_WORD_SET_MODE:
        ld d,l                          ; $4234
DRAW_PATTERN_WORD:
        pop hl                          ; $4235
        ld a,$10                        ; $4236
        or l                            ; $4238
        out (PORT_SCREEN_INTERCEPT),a   ; $4239
        pop hl                          ; $423B
        ld d,l                          ; $423C
        pop hl                          ; $423D
        ld e,l                          ; $423E
        pop hl                          ; $423F
        push bc                         ; $4240
        push ix                         ; $4241
        ld ix,$4234                     ; $4243
        ld bc,$0006                     ; $4247
        ld a,$0f                        ; $424A
        out (PORT_SCREEN_WRITE_MASK),a  ; $424C
        call PROGRAM_PATTERN_MOVER_TRANSFER                ; $424E
        pop ix                          ; $4251
        pop bc                          ; $4253
        jp (iy)                         ; $4254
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
        add hl,hl                       ; $4296
        add hl,hl                       ; $4297
        ld l,h                          ; $4298
        ld h,$00                        ; $4299
        push de                         ; $429B
        add hl,hl                       ; $429C
        add hl,hl                       ; $429D
        add hl,hl                       ; $429E
        add hl,hl                       ; $429F
        ld e,l                          ; $42A0
        ld d,h                          ; $42A1
        add hl,hl                       ; $42A2
        add hl,hl                       ; $42A3
        add hl,de                       ; $42A4
        ex de,hl                        ; $42A5
        pop hl                          ; $42A6
        ld a,l                          ; $42A7
        rlca                            ; $42A8
        rlca                            ; $42A9
        and $03                         ; $42AA
        ld l,h                          ; $42AC
        ld h,$00                        ; $42AD
        add hl,de                       ; $42AF
        ret                             ; $42B0
; Native text raster copy: duplicate each source byte horizontally,
; advance output rows by $50, using E column and D row counts.
COPY_EXPANDED_TEXT_RASTER:
        ld a,b                          ; $42B1
        and $0f                         ; $42B2
        add a,$10                       ; $42B4
        out (PORT_SCREEN_INTERCEPT),a   ; $42B6
        ld a,$04                        ; $42B8
        out (PORT_EXPAND_COLOR),a       ; $42BA
        ld a,($fea3)                    ; $42BC
        out (PORT_SCREEN_WRITE_MASK),a  ; $42BF
        ld a,$cf                        ; $42C1
        and c                           ; $42C3
        out (PORT_VIDEO_CONFIG),a       ; $42C4
        push ix                         ; $42C6
        pop bc                          ; $42C8
TEXT_RASTER_ROW_LOOP:
        push de                         ; $42C9
        push hl                         ; $42CA
TEXT_RASTER_PIXEL_PAIR_LOOP:
        ld a,(bc)                       ; $42CB
        ld (hl),a                       ; $42CC
        inc hl                          ; $42CD
        ld (hl),a                       ; $42CE
        inc hl                          ; $42CF
        inc bc                          ; $42D0
        dec e                           ; $42D1
        jr nz,TEXT_RASTER_PIXEL_PAIR_LOOP                     ; $42D2
        ld (hl),e                       ; $42D4
        inc hl                          ; $42D5
        ld (hl),e                       ; $42D6
        pop hl                          ; $42D7
        ld de,$0050                     ; $42D8
        add hl,de                       ; $42DB
        pop de                          ; $42DC
        dec d                           ; $42DD
        jr nz,TEXT_RASTER_ROW_LOOP                     ; $42DE
        ld e,$01                        ; $42E0
        ret                             ; $42E2
DRAW_TEXT_WORD:
        pop hl                          ; $42E3
        push bc                         ; $42E4
        ld c,(hl)                       ; $42E5
        inc hl                          ; $42E6
        ld b,(hl)                       ; $42E7
        inc hl                          ; $42E8
        ld e,(hl)                       ; $42E9
        inc hl                          ; $42EA
        ld d,(hl)                       ; $42EB
        inc hl                          ; $42EC
        push hl                         ; $42ED
        ex (sp),ix                      ; $42EE
        push de                         ; $42F0
        push bc                         ; $42F1
        push af                         ; $42F2
        ld a,b                          ; $42F3
        neg                             ; $42F4
        add a,$0a                       ; $42F6
        sub d                           ; $42F8
        ld b,a                          ; $42F9
        ld c,$00                        ; $42FA
        srl b                           ; $42FC
        rr c                            ; $42FE
        srl b                           ; $4300
        rr c                            ; $4302
        ld hl,($fe9f)                   ; $4304
        add hl,bc                       ; $4307
        ex de,hl                        ; $4308
        pop af                          ; $4309
        pop bc                          ; $430A
        ld b,c                          ; $430B
        ld c,$00                        ; $430C
        srl b                           ; $430E
        rr c                            ; $4310
        srl b                           ; $4312
        rr c                            ; $4314
        ld hl,($fea1)                   ; $4316
        add hl,bc                       ; $4319
        ex de,hl                        ; $431A
        call COMPUTE_TEXT_RASTER_ADDRESS                ; $431B
        pop de                          ; $431E
        or $08                          ; $431F
        ld c,a                          ; $4321
        ld a,($fea8)                    ; $4322
        ld b,a                          ; $4325
        call COPY_EXPANDED_TEXT_RASTER                ; $4326
        pop ix                          ; $4329
        pop bc                          ; $432B
        jp (iy)                         ; $432C
; TERSE primitive: poll active-low primary and button ports ($10/$11),
; fold controls into bit mask 08/04/02/01/10, push HL result.
READ_SERVICE_INPUT_BITS:
        ld de,$0000                     ; $432E
        ld hl,$0000                     ; $4331
        in a,(PORT_INPUT_PRIMARY)       ; $4334
        in a,(PORT_INPUT_PRIMARY)       ; $4336
        bit 4,a                         ; $4338
        jr nz,SERVICE_CHECK_SECOND_PRIMARY_BIT                     ; $433A
        ld d,$08                        ; $433C
        jr SERVICE_READ_BUTTON_PORT                        ; $433E
SERVICE_CHECK_SECOND_PRIMARY_BIT:
        bit 5,a                         ; $4340
        jr nz,SERVICE_READ_BUTTON_PORT                     ; $4342
        ld d,$04                        ; $4344
SERVICE_READ_BUTTON_PORT:
        in a,(PORT_INPUT_BUTTONS)       ; $4346
        bit 6,a                         ; $4348
        jr nz,SERVICE_CHECK_SECOND_BUTTON_BIT                     ; $434A
        ld e,$02                        ; $434C
        jr SERVICE_CHECK_LOCKOUT_STATE                        ; $434E
SERVICE_CHECK_SECOND_BUTTON_BIT:
        bit 4,a                         ; $4350
        jr nz,SERVICE_CHECK_LOCKOUT_STATE                     ; $4352
        ld e,$01                        ; $4354
SERVICE_CHECK_LOCKOUT_STATE:
        bit 5,a                         ; $4356
        jr nz,SERVICE_READ_CONTROL_OVERRIDE                     ; $4358
        ld l,$10                        ; $435A
SERVICE_READ_CONTROL_OVERRIDE:
        ld a,($e1d9)                    ; $435C
        or a                            ; $435F
        jr z,SERVICE_COMBINE_INPUT_BITS                      ; $4360
        ld l,$10                        ; $4362
SERVICE_COMBINE_INPUT_BITS:
        ld a,d                          ; $4364
        or e                            ; $4365
        or l                            ; $4366
        ld l,a                          ; $4367
        push hl                         ; $4368
        jp (iy)                         ; $4369
; TERSE primitive (mask -- ): output low byte to screen mask port $C5.
SET_SCREEN_WRITE_MASK_WORD:
        pop hl                          ; $436B
        ld a,l                          ; $436C
        out (PORT_SCREEN_WRITE_MASK),a  ; $436D
        jp (iy)                         ; $436F
; TERSE primitive (value -- ): output low byte to intercept port $C3.
SET_SCREEN_INTERCEPT_WORD:
        pop hl                          ; $4371
        ld a,l                          ; $4372
        out (PORT_SCREEN_INTERCEPT),a   ; $4373
        jp (iy)                         ; $4375
; TERSE primitive (page -- ): output low byte to page select port $BF.
SET_SCREEN_PAGE_WORD:
        pop hl                          ; $4377
        ld a,l                          ; $4378
        out (PORT_SCREEN_PAGE),a        ; $4379
        jp (iy)                         ; $437B
NATIVE_437D:
        nop                             ; $437D
        ld d,l                          ; $437E
        xor d                           ; $437F
        rst $38
        pop de                          ; $4381
        ld hl,$437d                     ; $4382
        add hl,de                       ; $4385
        ld a,(hl)                       ; $4386
        out (PORT_SCREEN_PAGE),a        ; $4387
        jp (iy)                         ; $4389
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
        in a,(PORT_INPUT_PRIMARY)       ; $43B7
        jp (iy)                         ; $43B9
NATIVE_43BB:
        exx                             ; $43BB
        pop bc                          ; $43BC
L43BD:
        ld l,$7b                        ; $43BD
L43BF:
        dec l                           ; $43BF
        jp nz,L43BF                     ; $43C0
        jp L43C6                        ; $43C3
L43C6:
        in a,(PORT_INPUT_PRIMARY)       ; $43C6
        cpi                             ; $43C8
        jp pe,L43BD                     ; $43CA
        exx                             ; $43CD
        jp (iy)                         ; $43CE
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
        dw      $0980                ; $44AD execution token $0980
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
        in a,(PORT_INPUT_PRIMARY)       ; $4610
        exx                             ; $4612
        xor a                           ; $4613
        out (PORT_COLOR_REGISTER_4),a   ; $4614
        out (PORT_VIDEO_CONFIG),a       ; $4616
        out (PORT_SCREEN_INTERCEPT),a   ; $4618
        out (PORT_SCREEN_WRITE_MODE),a  ; $461A
        out (PORT_SCREEN_WRITE_MASK),a  ; $461C
        out (PORT_SCREEN_PAGE),a        ; $461E
        ld hl,$4040                     ; $4620
        ld bc,$30bf                     ; $4623
L4626:
        inc c                           ; $4626
        outi                            ; $4627
        inc c                           ; $4629
        outi                            ; $462A
        inc c                           ; $462C
        outi                            ; $462D
        ld c,$bf                        ; $462F
        jp nz,L4626                     ; $4631
        ld bc,$0818                     ; $4634
L4637:
        out (c),a                       ; $4637
        djnz L4637                      ; $4639
        ld bc,$0858                     ; $463B
L463E:
        out (c),a                       ; $463E
        djnz L463E                      ; $4640
        ld a,$07                        ; $4642
        out (PORT_COLOR_REGISTER_4),a   ; $4644
        ld a,$28                        ; $4646
        out (PORT_VIDEO_COLOR),a        ; $4648
        ld a,$cd                        ; $464A
        out (PORT_VIDEO_VERTICAL),a     ; $464C
        ld a,$0f                        ; $464E
        out (PORT_SCREEN_WRITE_MASK),a  ; $4650
        ld ($fea3),a                    ; $4652
        exx                             ; $4655
        jp (iy)                         ; $4656
; TERSE primitive: push inverse of low bit of option byte E1D4.
READ_INVERTED_GAME_OPTION_BIT:
        ld a,($e1d4)                    ; $4658
        and $01                         ; $465B
        xor $01                         ; $465D
        ld l,a                          ; $465F
        ld h,$00                        ; $4660
        push hl                         ; $4662
        jp (iy)                         ; $4663
; TERSE primitive: pop 4 stack words; rotate low byte of first by
; four bits and OR into other three, output to ports $C2/$C1/$C0.
WRITE_THREE_SCREEN_CONTROL_REGS:
        pop hl                          ; $4665
        ld a,l                          ; $4666
        rlca                            ; $4667
        rlca                            ; $4668
        rlca                            ; $4669
        rlca                            ; $466A
        ld l,a                          ; $466B
        pop de                          ; $466C
        ld a,e                          ; $466D
        or l                            ; $466E
        out (PORT_SCREEN_CONTROL_2),a   ; $466F
        pop de                          ; $4671
        ld a,e                          ; $4672
        or l                            ; $4673
        out (PORT_SCREEN_CONTROL_1),a   ; $4674
        pop de                          ; $4676
        ld a,e                          ; $4677
        or l                            ; $4678
        out (PORT_SCREEN_CONTROL_0),a   ; $4679
        jp (iy)                         ; $467B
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
        db      $06,$6C,$65,$76,$65,$6C,$20                                     ; $46C3 counted string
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
        db      $02,$60,$7C                                                     ; $4789 counted string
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
        db      $03,$20,$20,$20                                                 ; $480B counted string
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
        db      $15,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$70,$61,$73,$73,$20,$20,$20,$20,$20,$20,$20 ; $483D counted string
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
        db      $07,$23,$65,$72,$72,$6F,$72,$73                                 ; $486F counted string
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
        db      $09,$23,$72,$65,$73,$74,$61,$72,$74,$73                         ; $4891 counted string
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
        exx                             ; $4945
        ld hl,($fe9f)                   ; $4946
        ld de,($fea1)                   ; $4949
        call COMPUTE_TEXT_RASTER_ADDRESS                ; $494D
        ld a,$cf                        ; $4950
        out (PORT_VIDEO_CONFIG),a       ; $4952
        xor a                           ; $4954
        out (PORT_SCREEN_INTERCEPT),a   ; $4955
        out (PORT_EXPAND_COLOR),a       ; $4957
        ld a,($fea3)                    ; $4959
        out (PORT_SCREEN_WRITE_MASK),a  ; $495C
        ld a,$0a                        ; $495E
        pop bc                          ; $4960
        inc bc                          ; $4961
L4962:
        push bc                         ; $4962
        push hl                         ; $4963
        ex de,hl                        ; $4964
        ldir                            ; $4965
        pop hl                          ; $4967
        ld de,$0050                     ; $4968
        add hl,de                       ; $496B
        pop bc                          ; $496C
        dec a                           ; $496D
        jp nz,L4962                     ; $496E
        exx                             ; $4971
        jp (iy)                         ; $4972
NATIVE_4974:
        exx                             ; $4974
        ld hl,($fea1)                   ; $4975
        ld de,$0243                     ; $4978
        pop bc                          ; $497B
        ld b,c                          ; $497C
L497D:
        add hl,de                       ; $497D
        djnz L497D                      ; $497E
        ld ($fea1),hl                   ; $4980
        exx                             ; $4983
        jp (iy)                         ; $4984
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
        in a,(PORT_INPUT_PRIMARY)       ; $4998
        pop hl                          ; $499A
        ex (sp),hl                      ; $499B
        ex de,hl                        ; $499C
        ld hl,$df00                     ; $499D
        add hl,de                       ; $49A0
        add hl,de                       ; $49A1
        add hl,de                       ; $49A2
        ld a,(hl)                       ; $49A3
        inc hl                          ; $49A4
        ld e,(hl)                       ; $49A5
        inc hl                          ; $49A6
        ld d,(hl)                       ; $49A7
        pop hl                          ; $49A8
        push bc                         ; $49A9
        jp FIXED_SELECT_8K_CHECKSUM_LENGTH                        ; $49AA
CHECKSUM_SELECTED_PROGRAM_BANK:
        in a,(PORT_INPUT_PRIMARY)       ; $49AD
        pop hl                          ; $49AF
        ex (sp),hl                      ; $49B0
        ex de,hl                        ; $49B1
        ld a,e                          ; $49B2
        or $80                          ; $49B3
        ld hl,$df38                     ; $49B5
        ld d,$00                        ; $49B8
        add hl,de                       ; $49BA
        add hl,de                       ; $49BB
        ld e,(hl)                       ; $49BC
        inc hl                          ; $49BD
        ld d,(hl)                       ; $49BE
        pop hl                          ; $49BF
        push bc                         ; $49C0
        jp FIXED_CHECK_BANKED_ROM       ; $49C1
COUNT_BYTE_MISMATCHES:
        exx                             ; $49C4
        in a,(PORT_INPUT_PRIMARY)       ; $49C5
        pop de                          ; $49C7
        ld a,e                          ; $49C8
        pop hl                          ; $49C9
        pop bc                          ; $49CA
        ld de,$0000                     ; $49CB
L49CE:
        ld (hl),a                       ; $49CE
        cpi                             ; $49CF
        jr z,L49D4                      ; $49D1
        inc de                          ; $49D3
L49D4:
        jp pe,L49CE                     ; $49D4
        push de                         ; $49D7
        exx                             ; $49D8
        jp (iy)                         ; $49D9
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
        exx                             ; $4B9A
        ld a,$ff                        ; $4B9B
        pop hl                          ; $4B9D
        ld bc,$0050                     ; $4B9E
L4BA1:
        ld (hl),a                       ; $4BA1
        cpi                             ; $4BA2
        jp pe,L4BA1                     ; $4BA4
        push hl                         ; $4BA7
        exx                             ; $4BA8
        jp (iy)                         ; $4BA9
NATIVE_4BAB:
        exx                             ; $4BAB
        pop hl                          ; $4BAC
        ld a,$c0                        ; $4BAD
        ld b,$10                        ; $4BAF
L4BB1:
        ld (hl),a                       ; $4BB1
        ld de,$0005                     ; $4BB2
        add hl,de                       ; $4BB5
        djnz L4BB1                      ; $4BB6
        dec hl                          ; $4BB8
        ld a,$03                        ; $4BB9
        ld (hl),a                       ; $4BBB
        inc hl                          ; $4BBC
        push hl                         ; $4BBD
        exx                             ; $4BBE
        jp (iy)                         ; $4BBF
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
        ld a,$ff                        ; $4C93
L4C95:
        out (PORT_SCREEN_CONTROL_0),a   ; $4C95
        out (PORT_SCREEN_CONTROL_1),a   ; $4C97
        out (PORT_SCREEN_CONTROL_2),a   ; $4C99
        sub $11                         ; $4C9B
        jp nc,L4C95                     ; $4C9D
        jp (iy)                         ; $4CA0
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
        ld a,($fee3)                    ; $4CD4
        ld de,$fed2                     ; $4CD7
        rla                             ; $4CDA
        jp nc,L4CE4                     ; $4CDB
        ld hl,$000f                     ; $4CDE
        add hl,de                       ; $4CE1
        ld (hl),$01                     ; $4CE2
L4CE4:
        rla                             ; $4CE4
        jp nc,L4CEE                     ; $4CE5
        ld hl,$000e                     ; $4CE8
        add hl,de                       ; $4CEB
        ld (hl),$01                     ; $4CEC
L4CEE:
        rla                             ; $4CEE
        jp nc,L4CF8                     ; $4CEF
        ld hl,$000b                     ; $4CF2
        add hl,de                       ; $4CF5
        ld (hl),$01                     ; $4CF6
L4CF8:
        rla                             ; $4CF8
        jp nc,L4D02                     ; $4CF9
        ld hl,$000a                     ; $4CFC
        add hl,de                       ; $4CFF
        ld (hl),$01                     ; $4D00
L4D02:
        rla                             ; $4D02
        jp nc,L4D0C                     ; $4D03
        ld hl,$0007                     ; $4D06
        add hl,de                       ; $4D09
        ld (hl),$01                     ; $4D0A
L4D0C:
        rla                             ; $4D0C
        jp nc,L4D16                     ; $4D0D
        ld hl,$0006                     ; $4D10
        add hl,de                       ; $4D13
        ld (hl),$01                     ; $4D14
L4D16:
        rla                             ; $4D16
        jp nc,L4D20                     ; $4D17
        ld hl,$0003                     ; $4D1A
        add hl,de                       ; $4D1D
        ld (hl),$01                     ; $4D1E
L4D20:
        rla                             ; $4D20
        jp nc,L4D2A                     ; $4D21
        ld hl,$0002                     ; $4D24
        add hl,de                       ; $4D27
        ld (hl),$01                     ; $4D28
L4D2A:
        ld a,($fee2)                    ; $4D2A
        rla                             ; $4D2D
        jp nc,L4D37                     ; $4D2E
        ld hl,$000d                     ; $4D31
        add hl,de                       ; $4D34
        ld (hl),$01                     ; $4D35
L4D37:
        rla                             ; $4D37
        jp nc,L4D41                     ; $4D38
        ld hl,$000c                     ; $4D3B
        add hl,de                       ; $4D3E
        ld (hl),$01                     ; $4D3F
L4D41:
        rla                             ; $4D41
        jp nc,L4D4B                     ; $4D42
        ld hl,$0009                     ; $4D45
        add hl,de                       ; $4D48
        ld (hl),$01                     ; $4D49
L4D4B:
        rla                             ; $4D4B
        jp nc,L4D55                     ; $4D4C
        ld hl,$0008                     ; $4D4F
        add hl,de                       ; $4D52
        ld (hl),$01                     ; $4D53
L4D55:
        rla                             ; $4D55
        jp nc,L4D5F                     ; $4D56
        ld hl,$0005                     ; $4D59
        add hl,de                       ; $4D5C
        ld (hl),$01                     ; $4D5D
L4D5F:
        rla                             ; $4D5F
        jp nc,L4D69                     ; $4D60
        ld hl,$0004                     ; $4D63
        add hl,de                       ; $4D66
        ld (hl),$01                     ; $4D67
L4D69:
        rla                             ; $4D69
        jp nc,L4D73                     ; $4D6A
        ld hl,$0001                     ; $4D6D
        add hl,de                       ; $4D70
        ld (hl),$01                     ; $4D71
L4D73:
        rla                             ; $4D73
        jp nc,L4D7D                     ; $4D74
        ld hl,$0000                     ; $4D77
        add hl,de                       ; $4D7A
        ld (hl),$01                     ; $4D7B
L4D7D:
        jp (iy)                         ; $4D7D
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
        db      $06,$70,$69,$78,$65,$6C,$20                                     ; $4DAE counted string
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
        db      $05,$67,$6F,$6F,$64,$20                                         ; $4DF9 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $04
        dw      TERSE_COLON_4D7F
        dw      XT_Aquote
        db      $04,$62,$61,$64,$20                                             ; $4E0A counted string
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
        db      $0B,$73,$63,$72,$65,$65,$6E,$20,$72,$61,$6D,$20                 ; $4EA7 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $06
        dw      TERSE_COLON_4986
        dw      XT_Aquote
        db      $0A,$62,$69,$74,$20,$70,$6C,$61,$6E,$65,$73                     ; $4EC2 counted string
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
        in a,(PORT_INPUT_PRIMARY)       ; $4EFF
        pop de                          ; $4F01
        ld hl,$5f68                     ; $4F02
        ld (hl),e                       ; $4F05
        jp (iy)                         ; $4F06
NATIVE_4F08:
        pop hl                          ; $4F08
        ld a,l                          ; $4F09
        out (PORT_SCREEN_INTERCEPT),a   ; $4F0A
        pop hl                          ; $4F0C
        ld a,l                          ; $4F0D
        out (PORT_SCREEN_WRITE_MASK),a  ; $4F0E
        jp READ_PRIMARY_INPUT           ; $4F10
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
        pop hl                          ; $4F20
        pop de                          ; $4F21
        ld a,l                          ; $4F22
        xor e                           ; $4F23
        jp z,L4F4D                      ; $4F24
        ld e,a                          ; $4F27
        ld hl,$feca                     ; $4F28
        and $03                         ; $4F2B
        jp z,L4F32                      ; $4F2D
        ld (hl),$01                     ; $4F30
L4F32:
        inc hl                          ; $4F32
        ld a,e                          ; $4F33
        and $0c                         ; $4F34
        jp z,L4F3B                      ; $4F36
        ld (hl),$01                     ; $4F39
L4F3B:
        inc hl                          ; $4F3B
        ld a,e                          ; $4F3C
        and $30                         ; $4F3D
        jp z,L4F44                      ; $4F3F
        ld (hl),$01                     ; $4F42
L4F44:
        inc hl                          ; $4F44
        ld a,e                          ; $4F45
        and $c0                         ; $4F46
        jp z,L4F4D                      ; $4F48
        ld (hl),$01                     ; $4F4B
L4F4D:
        jp (iy)                         ; $4F4D
        db      $00,$01,$02,$04,$08,$0F                                         ; $4F4F
TERSE_COLON_4F55:
        rst     $08
        dw      DIAG_STORE_FEA8_08
        dw      XT_Aquote
        db      $04,$2D,$6F,$6B,$20                                             ; $4F5A counted string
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
        db      $05,$2D,$62,$61,$64,$20                                         ; $4F6F counted string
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
        db      $03,$78,$20,$20                                                 ; $4F8A counted string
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
        db      $02,$6F,$6B                                                     ; $4FAF counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_BRANCH
        dw      L4FC4
L4FB8:
        dw      TERSE_COLON_4512
        dw      XT_Aquote
        db      $03,$62,$61,$64                                                 ; $4FBC counted string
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
        pop hl                          ; $4FE1
L4FE2:
        ld e,l                          ; $4FE2
        ld d,h                          ; $4FE3
        add hl,hl                       ; $4FE4
        add hl,de                       ; $4FE5
        push hl                         ; $4FE6
        jp (iy)                         ; $4FE7
NATIVE_4FE9:
        pop hl                          ; $4FE9
        add hl,hl                       ; $4FEA
        jp L4FE2                        ; $4FEB
TERSE_COLON_4FEE:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      DIAG_TEXT_POSITION_13B0
        dw      DIAG_STORE_FEA8_07
        dw      XT_LITbyte
        db      $12
        dw      XT_Aquote
        db      $0C,$73,$74,$61,$74,$69,$63,$20,$72,$61,$6D,$73,$20             ; $4FFA counted string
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
        pop hl                          ; $5041
        pop de                          ; $5042
        ld (hl),e                       ; $5043
        inc hl                          ; $5044
        ld (hl),d                       ; $5045
        jp (iy)                         ; $5046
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
        db      $01,$7E                                                         ; $506F counted string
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
        db      $02,$77,$70                                                     ; $5089 counted string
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
        db      $02,$68,$69                                                     ; $50BB counted string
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
        db      $02,$6C,$6F                                                     ; $50CF counted string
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
        db      $04,$70,$61,$73,$74                                             ; $50E3 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4F9A
        dw      XT_RETURN
TERSE_COLON_50EE:
        rst     $08
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $0E,$77,$72,$69,$74,$65,$20,$70,$72,$6F,$74,$65,$63,$74,$20     ; $50F7 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      DIAG_STORE_FEA8_08
        dw      TERSE_COLON_46A1
        dw      XT_Aquote
        db      $05,$77,$72,$6F,$74,$65                                         ; $5110 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $1F40
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$72,$65,$61,$64                                             ; $5120 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $3100
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$62,$79,$74,$65                                             ; $512F counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_LIT
        dw      $40C0
        dw      TERSE_COLON_4413
        dw      XT_Aquote
        db      $04,$70,$61,$73,$73                                             ; $513E counted string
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
        ld a,($e1d4)                    ; $51FD
        cpl                             ; $5200
        and $10                         ; $5201
        ld l,a                          ; $5203
        ld h,$00                        ; $5204
        push hl                         ; $5206
        jp (iy)                         ; $5207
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
        db      $06,$2D,$65,$6D,$70,$74,$79                                     ; $5283 counted string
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
        db      $05,$64,$6F,$6E,$65,$20                                         ; $5307 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_RETURN
TERSE_COLON_5311:
        rst     $08
        dw      DIAG_NEXT_ROW_POSITION_0200
        dw      XT_LITbyte
        db      $0D
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $11,$70,$72,$65,$73,$73,$20,$62,$20,$66,$6F,$72,$20,$6D,$6F,$72,$65,$20 ; $531B counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      DIAG_STORE_FEA8_05
        dw      XT_Aquote
        db      $0C,$2D,$20,$63,$20,$74,$6F,$20,$65,$78,$69,$74,$20             ; $5333 counted string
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
        db      $0D,$33,$32,$6B,$20,$72,$6F,$6D,$20,$63,$61,$72,$64,$20         ; $537F counted string
        dw      XT_BRANCH
        dw      L53B1
L5391:
        dw      XT_Aquote
        db      $1D,$36,$34,$30,$6B,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$31,$36,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20 ; $5393 counted string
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
        db      $0B,$2D,$6E,$6F,$74,$20,$72,$65,$61,$64,$79,$20                 ; $53F6 counted string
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
        db      $08,$2D,$63,$6F,$70,$79,$63,$61,$74                             ; $5449 counted string
        dw      XT_BRANCH
        dw      L5465
L5456:
        dw      XT_LITbyte
        db      $0E
        dw      DIAG_STORE_FEA8
        dw      XT_Aquote
        db      $07,$2D,$65,$6D,$70,$74,$79,$20                                 ; $545D counted string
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
        db      $22,$73,$75,$70,$65,$72,$20,$67,$61,$6D,$65,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$38,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20 ; $547F counted string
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
        db      $1D,$36,$34,$30,$6B,$20,$6D,$65,$6D,$6F,$72,$79,$20,$63,$61,$72,$64,$20,$2D,$31,$36,$6B,$20,$65,$70,$72,$6F,$6D,$73,$20 ; $5594 counted string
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
        db      $0D,$33,$32,$6B,$20,$72,$6F,$6D,$20,$63,$61,$72,$64,$20         ; $566E counted string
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
        db      $09,$38,$6B,$20,$65,$70,$72,$6F,$6D,$20                         ; $56E1 counted string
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
        db      $0B,$2D,$6E,$6F,$74,$20,$72,$65,$61,$64,$79,$20                 ; $5789 counted string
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
        ld bc,$1004                     ; $580D
        ld b,b                          ; $5810
        nop                             ; $5811
        ld bc,$0302                     ; $5812
        inc b                           ; $5815
        ex af,af'                       ; $5816
        rrca                            ; $5817
SET_BIT_4:
        pop hl                          ; $5818
        ld a,$10                        ; $5819
        or l                            ; $581B
        ld l,a                          ; $581C
        push hl                         ; $581D
        jp (iy)                         ; $581E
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
        nop                             ; $583C
        nop                             ; $583D
        nop                             ; $583E
        nop                             ; $583F
        nop                             ; $5840
        nop                             ; $5841
        nop                             ; $5842
        nop                             ; $5843
        nop                             ; $5844
        nop                             ; $5845
        nop                             ; $5846
        nop                             ; $5847
        nop                             ; $5848
        nop                             ; $5849
        nop                             ; $584A
        nop                             ; $584B
        ld bc,$0001                     ; $584C
        nop                             ; $584F
        nop                             ; $5850
        ld bc,$0000                     ; $5851
        nop                             ; $5854
        ld (bc),a                       ; $5855
        ld (bc),a                       ; $5856
        ld (bc),a                       ; $5857
        ld (bc),a                       ; $5858
        ld (bc),a                       ; $5859
        nop                             ; $585A
        inc b                           ; $585B
        inc b                           ; $585C
        inc b                           ; $585D
        inc b                           ; $585E
        inc b                           ; $585F
        nop                             ; $5860
        inc b                           ; $5861
        inc b                           ; $5862
        inc b                           ; $5863
        inc b                           ; $5864
        inc b                           ; $5865
        in a,(PORT_SCREEN_INTERCEPT)    ; $5866
        and $07                         ; $5868
        ld l,a                          ; $586A
        ld h,$00                        ; $586B
        push hl                         ; $586D
        jp (iy)                         ; $586E
        db      $CF,$66,$58,$2A,$01,$71,$43,$56,$02,$FD,$00                     ; $5870
NATIVE_587B:
        pop hl                          ; $587B
        ld de,$fead                     ; $587C
        add hl,de                       ; $587F
        pop de                          ; $5880
        bit 0,e                         ; $5881
        jp z,L5888                      ; $5883
        ld (hl),$01                     ; $5886
L5888:
        inc hl                          ; $5888
        bit 1,e                         ; $5889
        jp z,L5890                      ; $588B
        ld (hl),$01                     ; $588E
L5890:
        inc hl                          ; $5890
        bit 2,e                         ; $5891
        jp z,L5898                      ; $5893
        ld (hl),$01                     ; $5896
L5898:
        jp (iy)                         ; $5898
NATIVE_589A:
        exx                             ; $589A
        ld hl,$1324                     ; $589B
        ld e,$38                        ; $589E
L58A0:
        ld c,$c3                        ; $58A0
        out (c),e                       ; $58A2
        out (c),h                       ; $58A4
        out (c),l                       ; $58A6
        exx                             ; $58A8
        jp (iy)                         ; $58A9
NATIVE_58AB:
        exx                             ; $58AB
        ld hl,$142f                     ; $58AC
        ld e,$37                        ; $58AF
        jr L58A0                        ; $58B1
        db      $CF,$12,$01,$0F,$6B,$43,$2A,$01,$12,$01,$02,$2A,$01,$6F,$02,$12 ; $58B3
        db      $01,$40,$2A,$01,$6F,$02,$9A,$58,$12,$01,$1B,$FF,$4E,$2A,$01,$71 ; $58C3
        db      $43,$AB,$58,$12,$01,$1B,$FF,$4E,$B8,$02,$71,$43,$66,$58,$EA,$03 ; $58D3
        db      $E7,$58,$95,$01,$8A,$02,$8A,$02,$FD,$00                         ; $58E3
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
        dw      $5870                ; $5946 execution token $5870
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
        dw      $58B3                ; $596D execution token $58B3
        dw      SELFTEST_HARDWARE_RESET
        dw      TERSE_COLON_47DC
        dw      DIAG_STORE_FEA8_07
        dw      DIAG_TEXT_POSITION_13B0
        dw      XT_Aquote
        db      $09,$69,$6E,$74,$65,$72,$63,$65,$70,$74                         ; $5979 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_Aquote
        db      $04,$62,$69,$74,$23                                             ; $598D counted string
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
        db      $09,$70,$69,$78,$65,$6C,$2F,$70,$6C,$61                         ; $59A6 counted string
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
        db      $04,$6E,$6F,$74,$20                                             ; $5A14 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
L5A1B:
        dw      XT_Aquote
        db      $16,$61,$6C,$6C,$20,$76,$61,$6C,$75,$65,$73,$20,$63,$6C,$65,$61,$72,$20,$66,$6C,$61,$67,$73 ; $5A1D counted string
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
        db      $10,$77,$72,$69,$74,$65,$20,$66,$75,$6E,$63,$74,$69,$6F,$6E,$73,$20 ; $5D23 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      TERSE_COLON_4DED
        dw      DIAG_STORE_FEA8_0A
        dw      TERSE_COLON_4DCC
        dw      XT_LITbyte
        db      $07
        dw      TERSE_COLON_4986
        dw      XT_Aquote
        db      $09,$70,$69,$78,$65,$6C,$2F,$70,$6C,$61                         ; $5D43 counted string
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
        db      $05,$70,$6C,$6F,$70,$20                                         ; $5D71 counted string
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
        db      $05,$78,$6F,$72,$20,$20                                         ; $5D92 counted string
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
        db      $05,$74,$72,$61,$6E,$73                                         ; $5DB3 counted string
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
        db      $05,$72,$65,$76,$65,$72                                         ; $5DD4 counted string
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
        db      $06,$74,$6F,$74,$61,$6C,$20                                     ; $5E1A counted string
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
        db      $13,$73,$65,$63,$6F,$6E,$64,$73,$20,$20,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73 ; $5E55 counted string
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
        db      $06,$20,$2D,$20,$20,$20,$20                                     ; $5E85 counted string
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
        db      $02,$20,$2B                                                     ; $5EBD counted string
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
        db      $13,$73,$65,$63,$6F,$6E,$64,$73,$20,$20,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73 ; $5F0E counted string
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
        db      $06,$20,$2D,$20,$20,$20,$20                                     ; $5F40 counted string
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
        db      $02,$20,$2B                                                     ; $5F7C counted string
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
        db      $10,$73,$63,$6F,$72,$65,$73,$20,$20,$20,$20,$20,$67,$61,$6D,$65,$73 ; $5FBE counted string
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
        db      $06,$20,$6B,$2D,$20,$20,$20                                     ; $5FF2 counted string
        dw      DIAG_DRAW_COUNTED_TEXT
        dw      XT_I
        dw      XT_1plus
        db      $09
