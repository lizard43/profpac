; Professor Pac-Man program ROM PPS1
; Fixed CPU address $0000-$1FFF
; Reset, TERSE kernel, interrupts, native scheduler, rendering and object engine.
; Native mnemonics, threaded tokens, structured records and addressed data.

        include "src/profpac_common.include"

        org     $0000

; Reset vector $0000: disable interrupts and enter COLD_START.
RESET_ENTRY:
        nop
        nop
        di
        jp COLD_START
        db      $25,$00
TERSE_COLON_ENTRY:
        ; RST $08 leaves the nested body address on SP. Preserve the caller's
        ; threaded IP on the downward-growing IX control stack, load the new
        ; IP into BC, and resume through the cached dispatcher in IY.
        dec ix
        ld (ix+0),b
        dec ix
        ld (ix+0),c
        pop bc
        jp (iy)
; Cold-start hardware initialization: clear I/O, set video registers, install
; TERSE stacks, probe screen RAM and select diagnostic/normal context.
COLD_START:
        di
        im 0
        ld bc,$00f4
COLD_CLEAR_IO_PORT_LOOP:
        out (c),b
        ld a,c
        sub $01
        ld c,a
        jp nc,COLD_CLEAR_IO_PORT_LOOP
        ld a,$01
        out (PORT_VIDEO_MODE),a
        ld bc,$0015
        in a,(c)
        ld c,$14
        in a,(c)
        ld a,$f0
        out ($f8),a
        ld a,$40
        out ($f9),a
        ld a,$0f
        out ($fa),a
        ld a,$0f
        out ($fb),a
        ld a,$03
        out ($ff),a
        ld ix,TERSE_CONTROL_STACK_TOP
        ld sp,TERSE_PARAMETER_STACK_TOP
        ld a,$a5
        ld c,$10
        ld hl,$e280
COLD_RAM_PROBE_RESTART:
        ld de,$0000
COLD_RAM_PROBE:
        in b,(c)
        ld (hl),a
        cp (hl)
        jr z,COLD_RAM_COMPLEMENT
        dec e
        jp nz,COLD_RAM_PROBE
        dec d
        jp nz,COLD_RAM_PROBE
        jp SCREEN_CONTROL_1_FAILURE
COLD_RAM_COMPLEMENT:
        cpl
        cp $a5
        jp nz,COLD_RAM_PROBE_RESTART
; Select self-test when the active-low cabinet service switch is asserted.
CHECK_SERVICE_SWITCH:
        in a,(PORT_INPUT_PRIMARY)
        bit 2,a
        jp nz,SERVICE_THREAD_ENTRY
        ld a,$20
        out (PORT_BANK_SELECT),a
        jr CHECK_FIXED_ROM
SCREEN_CONTROL_FAILURE:
        ld c,$c0
SCREEN_CONTROL_LOCK:
        ld de,$000f
        ld a,$07
        out (PORT_COLOR_REGISTER_4),a
        ld a,$28
        out (PORT_VIDEO_COLOR),a
SCREEN_FAILURE_STROBE_LOOP:
        out (c),e
        out (c),d
        jr SCREEN_FAILURE_STROBE_LOOP
SCREEN_CONTROL_2_FAILURE:
        ld c,$c2
        jr SCREEN_CONTROL_LOCK
SCREEN_CONTROL_1_FAILURE:
        ld c,$c1
        jr SCREEN_CONTROL_LOCK
CHECK_BANKED_ROM:
        ld bc,$4000
        jp CHECKSUM_SELECTED_ROM
CHECK_FIXED_ROM:
        ld hl,$0000
        ld de,$0000
        xor a
SELECT_8K_CHECKSUM_LENGTH:
        ld bc,$2000
; Sum the selected ROM window and compare against the stored checksum;
; caller supplies bank selection and extent. Output: status through flags.
CHECKSUM_SELECTED_ROM:
        out (PORT_BANK_SELECT),a
        ld a,d
        or a
        push af
        push de
        ld de,$0000
CHECKSUM_BYTE_LOOP:
        ld a,(hl)
        add a,e
        ld e,a
        ld a,$00
        adc a,d
        ld d,a
        cpi
        jp pe,CHECKSUM_BYTE_LOOP
        pop bc
        ex de,hl
        add hl,bc
        inc hl
        ld a,$20
        out (PORT_BANK_SELECT),a
        ld a,d
        cp $20
        jp z,CHECKSUM_FINAL_SEGMENT
        pop af
CHECKSUM_RETURN_TO_TERSE:
        pop bc
        push hl
        jp (iy)
CHECKSUM_FINAL_SEGMENT:
        pop af
        jr nz,CHECKSUM_RETURN_TO_TERSE
        ld a,l
        or a
        jp nz,SCREEN_CONTROL_FAILURE
INITIALIZE_WORK_RAM:
        ld a,$01
        ld d,$09
WORK_RAM_FILL_PASS:
        ld bc,$0100
        ld hl,$efff
WORK_RAM_FILL_BYTE:
        ld (hl),a
        cpd
        jp pe,WORK_RAM_FILL_BYTE
        rla
        dec d
        jr nz,WORK_RAM_FILL_PASS
        ld bc,INITIAL_THREAD_IP
        jp TERSE_INIT
SERVICE_THREAD_ENTRY:
        ld bc,SERVICE_THREAD_IP
TERSE_INIT:
        ld iy,TERSE_NEXT
; Interpreter inner loop: BC -> 16-bit execution token, jump through HL;
; IY caches this entry for native words and control words.
TERSE_NEXT:
        ; Direct-threaded NEXT: fetch the little-endian execution token at BC,
        ; advance BC past it, and jump directly to the native implementation.
        ld a,(bc)
        inc bc
        ld l,a
        ld a,(bc)
        inc bc
        ld h,a
        jp (hl)
_RETURN:
        ; Restore the caller's threaded IP and release its IX control cell.
        ld c,(ix+0)
        inc ix
        ld b,(ix+0)
        inc ix
        jp (iy)
_LIT:
        ld a,(bc)
        inc bc
        ld l,a
        ld a,(bc)
        inc bc
        ld h,a
        push hl
        jp (iy)
_LITbyte:
        ld a,(bc)
        inc bc
        ld l,a
        ld h,$00
        push hl
        jp (iy)
; (index -- byte-address) Uses 16-bit inline base following the token.
_BARRAY:
        pop hl
ARRAY_INLINE_BASE_FETCH:
        ld a,(bc)
        inc bc
        ld e,a
        ld a,(bc)
        inc bc
        ld d,a
        add hl,de
        push hl
        jp (iy)
; (index -- word-address) Doubles index then uses BARRAY base fetch.
_ARRAY:
        pop hl
        add hl,hl
        jp ARRAY_INLINE_BASE_FETCH
_0:
        ld hl,$0000
        push hl
        jp (iy)
_1:
        ld hl,$0001
        push hl
        jp (iy)
_DUP:
        pop hl
        push hl
        push hl
        jp (iy)
_2DUP:
        pop hl
        pop de
        push de
        push hl
        push de
        push hl
        jp (iy)
_DROP:
        pop hl
        jp (iy)
_SWAP:
        pop hl
        pop de
        push hl
        push de
        jp (iy)
_at:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        jp (iy)
_Bat:
        pop hl
        ld e,(hl)
        ld d,$00
        push de
        jp (iy)
_plus:
        pop de
        pop hl
        add hl,de
        push hl
        jp (iy)
_minussign:
        pop de
        pop hl
L0162:
        xor a
        sbc hl,de
        push hl
        jp (iy)
_MINUS:
        pop de
L0169:
        ld hl,$0000
        jr L0162
_COM:
        pop de
        inc de
        jr L0169
and16:
        ld a,e
        and l
        ld e,a
        ld a,d
        and h
        ld d,a
        ret
_AND:
        pop de
        pop hl
        call and16
        push de
        jp (iy)
or16:
        ld a,e
        or l
        ld e,a
        ld a,d
        or h
        ld d,a
        ret
_OR:
        pop de
        pop hl
        call or16
        push de
        jp (iy)
_1minus:
        pop hl
        dec hl
        push hl
        jp (iy)
_1plus:
        pop hl
        inc hl
        push hl
        jp (iy)
_2plus:
        pop hl
        inc hl
        inc hl
        push hl
        jp (iy)
_2minus:
        pop hl
        dec hl
        dec hl
        push hl
        jp (iy)
_2splat:
        pop hl
        add hl,hl
        push hl
        jp (iy)
_2slash:
        pop hl
        sra h
        rr l
        push hl
        jp (iy)
_ABS:
        pop hl
        bit 7,h
        jp p,L01C0
        ex de,hl
        ld hl,$0000
        xor a
        sbc hl,de
L01C0:
        push hl
        jp (iy)
_Bat_inc7:
        pop hl
        ld a,(hl)
        inc hl
        push hl
        ld l,a
        res 7,l
        ld h,$00
        push hl
        jp (iy)
_equal:
        pop de
L01D0:
        pop hl
        xor a
        sbc hl,de
        ld hl,$0000
        jp nz,L01DB
        inc hl
L01DB:
        push hl
        jp (iy)
_zeroequal:
        ld de,$0000
        jr L01D0
_NOT:
        jr _zeroequal
_not_equal:
        pop de
L01E6:
        pop hl
        xor a
        sbc hl,de
        ld hl,$0000
        jp z,L01F1
        inc hl
L01F1:
        push hl
        jp (iy)
_0notequal:
        ld de,$0000
        jr L01E6
_Uless:
        pop de
        pop hl
        xor a
        sbc hl,de
        ld hl,$0000
        jp nc,L0205
        inc hl
L0205:
        push hl
        jp (iy)
_less:
        pop de
L0209:
        pop hl
L020A:
        xor a
        sbc hl,de
        ld de,$0000
        push af
        pop hl
        ld a,l
        and $84
        jp pe,L0219
        inc de
L0219:
        push de
        jp (iy)
_gt:
        pop hl
L021D:
        pop de
        jr L020A
_0less:
        ld de,$0000
        jr L0209
_0gt:
        ld hl,$0000
        jr L021D
_gt_equal:
        pop de
L022B:
        pop hl
L022C:
        xor a
        sbc hl,de
        ld de,$0000
        push af
        pop hl
        ld a,l
        and $84
        jp po,L023B
        inc de
L023B:
        push de
        jp (iy)
_0gtequal:
        ld de,$0000
        jr L022B
_less_equal:
        pop hl
L0244:
        pop de
        jr L022C
_0lessequal:
        ld hl,$0000
        jr L0244
_minusDUP:
        pop hl
        push hl
        ld a,h
        or l
        jp z,L0254
        push hl
L0254:
        jp (iy)
_XOR:
        pop de
        pop hl
        ld a,l
        xor e
        ld l,a
        ld a,h
        xor d
        ld h,a
        push hl
        jp (iy)
_BMOVE:
        exx
        pop bc
        pop de
        pop hl
        ld a,b
        or c
        jp z,L026C
        ldir
L026C:
        exx
        jp (iy)
_DO:
        ld de,$fffa
        add ix,de
        pop hl
        pop de
        ld (ix+0),l
        ld (ix+1),h
        ld (ix+2),e
        ld (ix+3),d
        ld (ix+4),c
        ld (ix+5),b
        jp (iy)
_LOOP:
        ld l,(ix+0)
        ld h,(ix+1)
        inc hl
        ld (ix+0),l
        ld (ix+1),h
        ld e,(ix+2)
        ld d,(ix+3)
        xor a
        sbc hl,de
        push af
        pop hl
        ld a,l
        and $84
        jp po,L02B0
        ld de,$0006
        add ix,de
        jp L02B6
L02B0:
        ld c,(ix+4)
        ld b,(ix+5)
L02B6:
        jp (iy)
_I:
        ld l,(ix+0)
        ld h,(ix+1)
        push hl
        jp (iy)
_J:
        ld l,(ix+6)
        ld h,(ix+7)
        push hl
        jp (iy)
_OVER:
        pop hl
        pop de
        push de
        push hl
        push de
        jp (iy)
_SWAB:
        pop hl
        ld e,l
        ld l,h
        ld h,e
        push hl
        jp (iy)
_OUTP:
        exx
        pop bc
        pop hl
        out (c),l
        exx
        jp (iy)
_INP:
        exx
        pop bc
        in l,(c)
        ld h,$00
        push hl
        exx
        jp (iy)
_ROT:
        pop de
        pop hl
        ex (sp),hl
        push de
        push hl
        jp (iy)
_PICK:
        pop hl
        dec hl
        add hl,hl
        add hl,sp
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        jp (iy)
_2DROP:
        pop hl
        pop hl
        jp (iy)
_star:
        exx
        pop de
        pop bc
        ld hl,$0000
L0305:
        srl b
        rr c
        jp nc,L030D
        add hl,de
L030D:
        ld a,b
        or c
        jp z,L0319
        sla e
        rl d
        jp L0305
L0319:
        push hl
        exx
        jp (iy)
divmod16:
        ld a,b
        xor h
        push af
        xor h
        bit 7,a
        jp z,L032D
        ld a,b
        cpl
        ld b,a
        ld a,c
        cpl
        ld c,a
        inc bc
L032D:
        bit 7,h
        jp z,L0339
        ld a,h
        cpl
        ld h,a
        ld a,l
        cpl
        ld l,a
        inc hl
L0339:
        ld a,$01
        ld de,$0000
L033E:
        bit 7,b
        jp nz,L034B
        sla c
        rl b
        inc a
        jp L033E
L034B:
        or a
        sbc hl,bc
        jp nc,L0353
        add hl,bc
        dec de
L0353:
        inc de
        dec a
        jp z,L0363
        sla e
        rl d
        srl b
        rr c
        jp L034B
L0363:
        pop af
        bit 7,a
        jp z,L0377
        ld a,h
        cpl
        ld h,a
        ld a,l
        cpl
        ld l,a
        inc hl
        ld a,d
        cpl
        ld d,a
        ld a,e
        cpl
        ld e,a
        inc de
L0377:
        ret
_slashMOD:
        exx
        pop bc
        pop hl
        call divmod16
        push hl
        push de
        exx
        jp (iy)
_MOD:
        exx
        pop bc
        pop hl
        call divmod16
        push hl
        exx
        jp (iy)
_slash:
        exx
        pop bc
        pop hl
        call divmod16
        push de
        exx
        jp (iy)
_plusLOOP:
        pop hl
        ld a,h
        ld e,(ix+0)
        ld d,(ix+1)
        add hl,de
        ld (ix+0),l
        ld (ix+1),h
        ld e,(ix+2)
        ld d,(ix+3)
        or a
        sbc hl,de
        push af
        pop hl
        bit 7,a
        ld a,l
        jp z,L03CD
        and $84
        jp pe,L03C4
        ld de,$0006
        add ix,de
        jp L03CA
L03C4:
        ld c,(ix+4)
        ld b,(ix+5)
L03CA:
        jp L03E0
L03CD:
        and $84
        jp po,L03DA
        ld de,$0006
        add ix,de
        jp L03E0
L03DA:
        ld c,(ix+4)
        ld b,(ix+5)
L03E0:
        jp (iy)
_BRANCH:
        ld a,(bc)
        ld e,a
        inc bc
        ld a,(bc)
        ld b,a
        ld c,e
        jp (iy)
_0BRANCH:
        pop hl
        ld a,h
        or l
        jp z,branch_true
        inc bc
        inc bc
        jp (iy)
branch_true:
        jp _BRANCH
_LEAVE:
        ld a,(ix+0)
        ld (ix+2),a
        ld a,(ix+1)
        ld (ix+3),a
        jp (iy)
_Aquote:
        push bc
        ld a,(bc)
        inc bc
        ld l,a
        ld h,$00
        add hl,bc
        ld b,h
        ld c,l
        jp (iy)
_OF:
        pop hl
        pop de
        or a
        sbc hl,de
        jp nz,of_false
        inc bc
        inc bc
        jp (iy)
of_false:
        ld a,(bc)
        ld l,a
        inc bc
        ld a,(bc)
        ld b,a
        ld c,l
        push de
        jp (iy)
_MAX:
        exx
        pop bc
        pop de
        ld l,c
        ld h,b
        or a
        sbc hl,de
        jp nc,L0432
        ld e,c
        ld d,b
L0432:
        push de
        exx
        jp (iy)
_CASES:
        ld a,(bc)
        ld e,a
        inc bc
        ld a,(bc)
        ld d,a
        inc bc
        pop hl
        sla l
        rl h
        add hl,bc
        ld b,d
        ld c,e
        ex de,hl
        or a
        sbc hl,de
        jp c,L0454
        jp z,L0454
        ld a,(de)
        ld l,a
        inc de
        ld a,(de)
        ld h,a
        jp (hl)
L0454:
        jp (iy)
frame_open:
        ld hl,(TERSE_FRAME_POINTER)
        push hl
        ld (TERSE_FRAME_POINTER),sp
        ld hl,(TERSE_FRAME_POINTER)
        add hl,de
        ld sp,hl
        jp (iy)
_0lessFRAME:
        ld hl,(TERSE_FRAME_POINTER)
        push hl
        ld (TERSE_FRAME_POINTER),sp
        jp (iy)
_1lessFRAME:
        ld de,$fffe
        jr frame_open
_2lessFRAME:
        ld de,$fffc
        jr frame_open
frame_close:
        ld sp,(TERSE_FRAME_POINTER)
        pop hl
        ld (TERSE_FRAME_POINTER),hl
        ex de,hl
        add hl,sp
        ld sp,hl
        jp (iy)
_0FRAMEgt:
        ld de,$0000
        jr frame_close
_1FRAMEgt:
        ld de,$0002
        jr frame_close
_2FRAMEgt:
        ld de,$0004
        jr frame_close
frame_addr:
        ld hl,(TERSE_FRAME_POINTER)
        add hl,de
        push hl
        jp (iy)
_1PARAM:
        ld de,$0002
        jp frame_addr
_2PARAM:
        ld de,$0004
        jp frame_addr
_3PARAM:
        ld de,$0006
        jr frame_addr
_1LOCAL:
        ld de,$fffe
        jr frame_addr
_2LOCAL:
        ld de,$fffc
        jr frame_addr
frame_fetch:
        ld hl,(TERSE_FRAME_POINTER)
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        jp (iy)
_1LOCALat:
        ld de,$fffe
        jr frame_fetch
_2LOCALat:
        ld de,$fffc
        jr frame_fetch
_3PARAMat:
        ld de,$0006
        jr frame_fetch
_1PARAMat:
        ld de,$0002
        jp frame_fetch
_2PARAMat:
        ld de,$0004
        jp frame_fetch
protected_addr:
        push de
        ex de,hl
        ld hl,$e200
        or a
        sbc hl,de
        ex de,hl
        pop de
        ret
protected_page:
        push de
        or a
        ld de,$00ff
        sbc hl,de
        pop de
        ret
protected_store:
        di
        ld a,$a5
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),e
        inc hl
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),d
        ret
protected_bstore:
        di
        ld a,$a5
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),e
        ret
store_word:
        call protected_addr
        jp c,L0517
        push hl
        call protected_store
        dec hl
        call protected_page
        call protected_store
        pop hl
        jp L051B
L0517:
        ld (hl),e
        inc hl
        ld (hl),d
        dec hl
L051B:
        ret
store_byte:
        call protected_addr
        jp c,L0530
        push hl
        call protected_bstore
        call protected_page
        call protected_bstore
        pop hl
        jp L0531
L0530:
        ld (hl),e
L0531:
        ret
_SBbang:
        pop hl
        pop de
L0534:
        call store_byte
        ei
        jp (iy)
_BONE:
        pop hl
        ld e,$01
        jr L0534
_BZERO:
        pop hl
        ld e,$00
        jr L0534
_1minusBbang:
        pop hl
        ld e,(hl)
        dec e
        jr L0534
_1plusBbang:
        pop hl
        ld e,(hl)
        inc e
        jr L0534
_plusBbang:
        pop hl
        ld a,(hl)
        pop de
        add a,e
        ld e,a
        jr L0534
_minusBbang:
        pop hl
        ld a,(hl)
        pop de
        sub e
        ld e,a
        jr L0534
_Bbang:
        pop de
        pop hl
        jp L0534
_bang:
        pop hl
        pop de
L0563:
        call store_word
        ei
        jp (iy)
_ZERO:
        pop hl
        ld de,$0000
        jr L0563
_ONE:
        pop hl
        ld de,$0001
        jr L0563
_1minusbang:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        dec hl
        dec de
        jr L0563
_plusbang:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        dec hl
        ex (sp),hl
        add hl,de
        ex de,hl
        pop hl
        jr L0563
_1plusbang:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        dec hl
        inc de
        jr L0563
_minusbang:
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        dec hl
        ex (sp),hl
        ex de,hl
        or a
        sbc hl,de
        ex de,hl
        pop hl
        jr L0563
_Sbang:
        pop de
        pop hl
        jp L0563
_MOVE:
        exx
        pop bc
        pop hl
        pop de
L05A7:
        ld a,(de)
        inc de
        push de
        ld e,a
        call store_byte
        pop de
        cpi
        jp pe,L05A7
        exx
        ei
        jp (iy)
        db      $10,$27,$E8,$03,$64,$00,$0A,$00,$01,$00
nvram_page:
        push de
        or a
        ld de,$00ff
        sbc hl,de
        pop de
        ret
nvram_store:
        di
        ld a,$a5
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),e
        inc hl
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),d
        ret
nvram_bstore:
        di
        ld a,$a5
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),e
        ret
nvram_store_word:
        push hl
        call nvram_store
        dec hl
        call nvram_page
        call nvram_store
        pop hl
        ret
nvram_store_byte:
        push hl
        call nvram_bstore
        call nvram_page
        call nvram_bstore
        pop hl
        ret
READ_DIP_CONFIGURATION:
        in a,(PORT_INPUT_DIP)
        ld e,a
        ld hl,$e1d4
        call nvram_store_byte
        ld hl,$e14e
        ld de,$f00f
        call nvram_store_word
        ld hl,$e14c
        ld de,$a55a
        call nvram_store_word
        ld hl,$e1f6
        ld de,$0100
        call nvram_store_word
        ld hl,$e1f4
        ld de,$0100
        call nvram_store_word
        ld hl,$e1fb
        ld e,$01
        call nvram_store_byte
        ld hl,$e1fa
        ld e,$01
        call nvram_store_byte
        ld hl,$e1f9
        ld e,$01
        call nvram_store_byte
        ld hl,$e1f8
        ld e,$01
        call nvram_store_byte
        ld hl,$e1f2
        ld e,$03
        call nvram_store_byte
        ld hl,$e1f1
        ld e,$03
        call nvram_store_byte
        ld hl,$e1f3
        ld e,$03
        call nvram_store_byte
        ld hl,$e1f0
        ld e,$00
        call nvram_store_byte
        ld hl,$e1ef
        ld e,$00
        call nvram_store_byte
        ld hl,$e1ee
        ld e,$03
        jp nvram_store_byte
; Battery-backed bookkeeping setup: protected writes E1FF=1, E1EB=0,
; E1FD=0. Caller: READ_AND_VALIDATE_CONFIGURATION ($068B).
RESET_BOOKKEEPING_CONTROL_BYTES:
        ld hl,$e1ff
        ld e,$01
        call nvram_store_byte
        ld hl,$e1eb
        ld e,$00
        call nvram_store_byte
        ld hl,$e1fd
        ld e,$00
        jp nvram_store_byte
READ_AND_VALIDATE_CONFIGURATION:
        call READ_DIP_CONFIGURATION
        call RESET_BOOKKEEPING_CONTROL_BYTES
        jp (iy)
VALIDATE_BATTERY_RAM:
        di
        push bc
        in a,(PORT_INPUT_DIP)
        bit 1,a
        jp z,L073B
L069C:
        in a,(PORT_INPUT_PRIMARY)
        ld hl,($e14e)
        ld de,$f00f
        or a
        sbc hl,de
        jp nz,L073B
        ld hl,($e14c)
        ld de,$a55a
        or a
        sbc hl,de
        jp nz,L073B
        ld a,(CREDIT_COUNT_ADDR)
        cp $0a
        jp nc,L073B
        ld hl,$0000
        ld de,$0000
        exx
        ld bc,$00ff
        ld hl,$e101
        ld de,$e002
L06CE:
        ld a,(de)
        cp (hl)
        jp z,L06E9
        exx
        cp $ff
        jp nz,L06DD
        inc de
        jp L06DE
L06DD:
        inc hl
L06DE:
        exx
        ld a,$a5
        push hl
        ld l,(hl)
        ex de,hl
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),e
        ex de,hl
        pop hl
L06E9:
        inc de
        cpi
        jp pe,L06CE
        exx
        in a,(PORT_INPUT_PRIMARY)
        push hl
        or a
        ex de,hl
        ld de,$0007
        sbc hl,de
        pop hl
        jp nc,L073B
        or a
        ld de,$0002
        sbc hl,de
        jp nc,L073B
        ld bc,$00fe
        ld de,$0000
        ld hl,$e001
        exx
        ld de,$e000
L0714:
        exx
        push hl
        exx
        pop hl
        push hl
        or a
        sbc hl,de
        ld c,l
        ld b,h
        pop hl
        ld a,(hl)
        dec hl
        cpdr
        jp z,L0729
        exx
        inc de
        exx
L0729:
        exx
        cpi
        exx
        jp pe,L0714
        exx
        ex de,hl
        ld de,$0004
        or a
        sbc hl,de
        jp nc,L075F
L073B:
        in a,(PORT_INPUT_PRIMARY)
        ld bc,$0200
        ld hl,$e000
        ld a,$a5
L0745:
        out (PORT_NVRAM_WRITE_CONTROL),a
        ld (hl),$00
        cpi
        jp pe,L0745
        ld hl,$e1fc
        ld e,$01
        call nvram_store_byte
        call RESET_BOOKKEEPING_CONTROL_BYTES
        call READ_DIP_CONFIGURATION
        jp L069C
L075F:
        in a,(PORT_INPUT_PRIMARY)
        ld a,($e1ff)
        or a
        jp nz,L077C
        ld hl,$e1fd
        ld a,(hl)
        inc a
        ld e,a
        cp $03
        jp nz,L0779
        call RESET_BOOKKEEPING_CONTROL_BYTES
        jp L077C
L0779:
        call nvram_store_byte
L077C:
        ld a,($e1fc)
        or a
        jp nz,L078E
        ld hl,$e1d5
        ld de,($e1d5)
        inc de
        call nvram_store_word
L078E:
        pop bc
        jp (iy)
; Bucket accumulation helper: classify HL against threshold DE using the
; stride at FEF6; locate the persistent 16-bit counter through FEF4 and
; increment it using the NVRAM word writer. Modifies A/B/C/HL/DE.
ACCUMULATE_NV_SCORE_BUCKET:
        ld b,$0a
        ld a,b
        ld de,($fef6)
SCORE_BUCKET_THRESHOLD_LOOP:
        or a
        sbc hl,de
        jr c,SCORE_BUCKET_UPDATE_ENTRY
        djnz SCORE_BUCKET_THRESHOLD_LOOP
        inc b
SCORE_BUCKET_UPDATE_ENTRY:
        sub b
        rlca
        ld c,a
        ld b,$00
        ld hl,($fef4)
        add hl,bc
        ld e,(hl)
        inc hl
        ld d,(hl)
        dec hl
        inc de
        jp nvram_store_word
        push bc
        exx
        pop de
        ld b,a
L07B5:
        add hl,de
        djnz L07B5
        exx
        ret
        ld c,(hl)
        inc hl
        ld b,(hl)
        inc hl
        ret
; DE holds candidate score; if greater than word at E196, store it
; using protected NVRAM word writer. Returns via RET.
UPDATE_PERSISTENT_MAX_SCORE:
        xor a
        ld hl,($e196)
        sbc hl,de
        jp nc,PERSISTENT_MAX_SCORE_DONE
        ld hl,$e196
        call nvram_store_word
PERSISTENT_MAX_SCORE_DONE:
        ret
; Process a score for persistent maximum and histogram E198 using
; 0x1388 (5000) as the bucket width. Calls common bucket accumulator.
ACCUMULATE_SCORE_IN_BUCKETS:
        push bc
        ex de,hl
        call UPDATE_PERSISTENT_MAX_SCORE
        ld hl,$1388
        ld ($fef6),hl
        ld hl,$e198
        ld ($fef4),hl
        ex de,hl
        call ACCUMULATE_NV_SCORE_BUCKET
        exx
        pop bc
        ret
; Process player-one score E1E2 and, in two-player mode, E1DE.
; Caller stores game statistics through protected NVRAM routines.
ACCOUNT_ONE_OR_TWO_PLAYER_SCORES:
        push bc
        ld hl,(PLAYER_ONE_SCORE_ADDR)
        call ACCUMULATE_SCORE_IN_BUCKETS
        ld a,($e1dd)
        cp $02
        jp nz,PLAYER_SCORE_ACCOUNTING_DONE
        ld hl,(PLAYER_TWO_SCORE_ADDR)
        call ACCUMULATE_SCORE_IN_BUCKETS
PLAYER_SCORE_ACCOUNTING_DONE:
        pop bc
        ret
; Select persistent histogram E1C0 with stride $005A (90),
; using current value in FEF9 and common bucket accumulator.
ACCOUNT_TIME_IN_90_UNIT_BUCKETS:
        exx
        ld hl,$005a
        ld ($fef6),hl
        ld hl,$e1c0
        ld ($fef4),hl
        ld hl,($fef9)
        call ACCUMULATE_NV_SCORE_BUCKET
        exx
        ret
; Select persistent histogram E1AC with stride $00B4 (180),
; using current value in FEF9 and common bucket accumulator.
ACCOUNT_TIME_IN_180_UNIT_BUCKETS:
        exx
        ld hl,$00b4
        ld ($fef6),hl
        ld hl,$e1ac
        ld ($fef4),hl
        ld hl,($fef9)
        call ACCUMULATE_NV_SCORE_BUCKET
        exx
        ret
; Expand two bitfields from incoming A into a 16-bit table offset in DE.
; Caller can use this for indexed lookup.
CONVERT_PACKED_INDEX_TO_OFFSET:
        ld e,a
        and $03
        ld l,a
        rla
        rla
        add a,l
        ld l,a
        rla
        rla
        rla
        rla
        add a,l
        ld l,a
        ld a,e
        and $0c
        ld h,a
        rra
        rra
        add a,h
        ld h,a
        rla
        rla
        rla
        rla
        add a,h
        ld h,a
        ex de,hl
        ret
FETCH_BANKED_WORD:
        pop hl
        pop de
        ld a,e
        out (PORT_BANK_SELECT),a
        ld e,(hl)
        inc hl
        ld d,(hl)
L084E:
        ld a,$20
        out (PORT_BANK_SELECT),a
        push de
        jp (iy)
FETCH_BANK_ZERO_BYTE:
        xor a
        out (PORT_BANK_SELECT),a
        pop hl
        ld e,(hl)
        ld d,$00
        jp L084E
COMPARE_SCREEN_AND_BANK:
        xor a
        out (PORT_BANK_SELECT),a
        ld hl,$fee3
        exx
        pop de
        ld a,e
        call CONVERT_PACKED_INDEX_TO_OFFSET
        ld hl,$4000
        ld bc,$4000
        ld a,$10
        out (PORT_SCREEN_WRITE_MODE),a
        in a,(PORT_INPUT_PRIMARY)
L0877:
        ld a,d
        xor (hl)
        jp z,L0880
        exx
        or (hl)
        ld (hl),a
        exx
L0880:
        cpi
        jp pe,L0877
        in a,(PORT_INPUT_PRIMARY)
        xor a
        out (PORT_SCREEN_WRITE_MODE),a
        dec hl
        ld bc,$4000
        exx
        ld hl,$fee2
        exx
L0893:
        ld a,e
        xor (hl)
        jp z,L089C
        exx
        or (hl)
        ld (hl),a
        exx
L089C:
        cpd
        jp pe,L0893
        exx
        ld a,$20
        out (PORT_BANK_SELECT),a
        jp (iy)
READ_SCREEN_WINDOW_BYTE:
        xor a
L08A9:
        out (PORT_SCREEN_WRITE_MODE),a
        xor a
        out (PORT_BANK_SELECT),a
        ld a,($5f68)
        ld l,a
        ld h,$00
        push hl
        ld a,$20
        out (PORT_BANK_SELECT),a
        jp (iy)
READ_SCREEN_WINDOW_MODE_10:
        ld a,$10
        jp L08A9
; 96 little-endian words indexed by character code minus $20; zero entries retained. Consumers $09A0/$09AE and $1FDD.
GLYPH_POINTER_TABLE:
        db      $BD,$0B,$45,$34,$66,$34,$07,$0C,$00,$00,$36,$34,$6E,$34,$7D,$34
        db      $00,$00,$00,$00,$00,$00,$DB,$0B,$5E,$34,$24,$0C,$CC,$0B,$EA,$0B
        db      $9F,$0B,$27,$0B,$36,$0B,$45,$0B,$54,$0B,$63,$0B,$72,$0B,$81,$0B
        db      $AE,$0B,$90,$0B,$54,$34,$94,$34,$00,$00,$85,$34,$F9,$0B,$27,$34
        db      $00,$00,$A4,$40,$B3,$40,$C2,$40,$D1,$40,$E0,$40,$EF,$40,$26,$33
        db      $30,$33,$3A,$33,$44,$33,$4E,$33,$58,$33,$62,$33,$6C,$33,$76,$33
        db      $80,$33,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$45,$34,$24,$0C,$CC,$0B
        db      $BD,$0B,$B7,$09,$C3,$09,$D2,$09,$DE,$09,$ED,$09,$F9,$09,$08,$0A
        db      $17,$0A,$26,$0A,$35,$0A,$47,$0A,$56,$0A,$65,$0A,$78,$0A,$84,$0A
        db      $90,$0A,$9F,$0A,$AE,$0A,$BA,$0A,$C6,$0A,$D5,$0A,$E1,$0A,$ED,$0A
        db      $00,$0B,$0C,$0B,$1B,$0B,$00,$00,$15,$0C,$00,$00,$D3,$0B,$00,$00
GLYPH_POINTER_TABLE_END:
TERSE_COLON_0980:
        rst     $08
        dw      _DUP
        dw      _LIT
        dw      $0080
        dw      _gt
        dw      _OVER
        dw      _LITbyte
        db      $20
        dw      _less
        dw      _OR
        dw      _0BRANCH
        dw      L099B
        dw      _DROP
        dw      _LITbyte
        db      $20
L099B:
        dw      _LITbyte
        db      $20
        dw      _minussign
        dw      _ARRAY
        dw      GLYPH_POINTER_TABLE
        dw      _at
        dw      _DUP
        dw      _NOT
        dw      _0BRANCH
        dw      L09B4
        dw      _ARRAY
        dw      GLYPH_POINTER_TABLE
        dw      _at
L09B4:
        dw      _RETURN
; Advance byte at pointer - 1; image geometry at pointer; character codes $61. Consumer $1FC4 and $2034.
GLYPH_RECORD_09B7:
        db      $06,$00,$00,$01,$07,$78,$CC,$0C,$FC,$CC,$CC,$7C
GLYPH_RECORD_09B7_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $62. Consumer $1FC4 and $2034.
GLYPH_RECORD_09C3:
        db      $06,$00,$00,$01
        db      $0A,$C0,$C0,$C0,$F8,$CC,$CC,$CC,$CC,$CC,$F8
GLYPH_RECORD_09C3_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $63. Consumer $1FC4 and $2034.
GLYPH_RECORD_09D2:
        db      $06,$00,$00,$01,$07
        db      $78,$CC,$C0,$C0,$C0,$CC,$78
GLYPH_RECORD_09D2_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $64. Consumer $1FC4 and $2034.
GLYPH_RECORD_09DE:
        db      $06,$00,$00,$01,$0A,$0C,$0C,$0C,$7C
        db      $CC,$CC,$CC,$CC,$CC,$7C
GLYPH_RECORD_09DE_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $65. Consumer $1FC4 and $2034.
GLYPH_RECORD_09ED:
        db      $06,$00,$00,$01,$07,$78,$CC,$CC,$F8,$C0
        db      $CC,$78
GLYPH_RECORD_09ED_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $66. Consumer $1FC4 and $2034.
GLYPH_RECORD_09F9:
        db      $05,$00,$00,$01,$0A,$38,$68,$60,$F8,$60,$60,$60,$60,$60
        db      $60
GLYPH_RECORD_09F9_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $67. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A08:
        db      $06,$00,$FD,$01,$0A,$78,$CC,$CC,$CC,$CC,$CC,$7C,$0C,$CC,$78
GLYPH_RECORD_0A08_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $68. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A17:
        db      $06,$00,$00,$01,$0A,$C0,$C0,$C0,$F8,$CC,$CC,$CC,$CC,$CC,$CC
GLYPH_RECORD_0A17_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $69. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A26:
        db      $02
        db      $00,$00,$01,$0A,$C0,$C0,$00,$C0,$C0,$C0,$C0,$C0,$C0,$C0
GLYPH_RECORD_0A26_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6A. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A35:
        db      $04,$00
        db      $FD,$01,$0D,$30,$30,$00,$30,$30,$30,$30,$30,$30,$30,$30,$30,$E0
GLYPH_RECORD_0A35_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6B. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A47:
        db      $06,$00,$00,$01,$0A,$C0,$C0,$C0,$CC,$CC,$D8,$F0,$D8,$CC,$CC
GLYPH_RECORD_0A47_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6C. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A56:
        db      $02
        db      $00,$00,$01,$0A,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0
GLYPH_RECORD_0A56_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6D. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A65:
        db      $0A,$00
        db      $00,$02,$07,$FB,$80,$CC,$C0,$CC,$C0,$CC,$C0,$CC,$C0,$CC,$C0,$CC
        db      $C0
GLYPH_RECORD_0A65_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6E. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A78:
        db      $06,$00,$00,$01,$07,$F8,$CC,$CC,$CC,$CC,$CC,$CC
GLYPH_RECORD_0A78_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $6F. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A84:
        db      $06,$00,$00
        db      $01,$07,$78,$CC,$CC,$CC,$CC,$CC,$78
GLYPH_RECORD_0A84_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $70. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A90:
        db      $06,$00,$FD,$01,$0A,$F8,$CC
        db      $CC,$CC,$CC,$CC,$F8,$C0,$C0,$C0
GLYPH_RECORD_0A90_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $71. Consumer $1FC4 and $2034.
GLYPH_RECORD_0A9F:
        db      $06,$00,$FD,$01,$0A,$7C,$CC,$CC
        db      $CC,$CC,$CC,$7C,$0C,$0C,$0C
GLYPH_RECORD_0A9F_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $72. Consumer $1FC4 and $2034.
GLYPH_RECORD_0AAE:
        db      $05,$00,$00,$01,$07,$D8,$F8,$C0,$C0
        db      $C0,$C0,$C0
GLYPH_RECORD_0AAE_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $73. Consumer $1FC4 and $2034.
GLYPH_RECORD_0ABA:
        db      $06,$00,$00,$01,$07,$78,$CC,$C0,$78,$0C,$CC,$F8
GLYPH_RECORD_0ABA_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $74. Consumer $1FC4 and $2034.
GLYPH_RECORD_0AC6:
        db      $06
        db      $00,$00,$01,$0A,$20,$60,$60,$FC,$60,$60,$60,$60,$64,$38
GLYPH_RECORD_0AC6_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $75. Consumer $1FC4 and $2034.
GLYPH_RECORD_0AD5:
        db      $06,$00
        db      $00,$01,$07,$CC,$CC,$CC,$CC,$CC,$CC,$7C
GLYPH_RECORD_0AD5_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $76. Consumer $1FC4 and $2034.
GLYPH_RECORD_0AE1:
        db      $06,$00,$00,$01,$07,$CC
        db      $CC,$CC,$CC,$CC,$78,$30
GLYPH_RECORD_0AE1_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $77. Consumer $1FC4 and $2034.
GLYPH_RECORD_0AED:
        db      $0A,$00,$00,$02,$07,$CC,$C0,$CC,$C0,$CC
        db      $C0,$CC,$C0,$CC,$C0,$CC,$C0,$73,$80
GLYPH_RECORD_0AED_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $78. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B00:
        db      $06,$00,$00,$01,$07,$CC,$CC
        db      $78,$30,$78,$CC,$CC
GLYPH_RECORD_0B00_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $79. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B0C:
        db      $06,$00,$FD,$01,$0A,$CC,$CC,$CC,$CC,$CC,$CC
        db      $7C,$0C,$CC,$78
GLYPH_RECORD_0B0C_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $7A. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B1B:
        db      $06,$00,$00,$01,$07,$FC,$0C,$18,$30,$60,$C0,$FC
GLYPH_RECORD_0B1B_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $31. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B27:
        db      $03,$00,$00,$01,$0A,$60,$E0,$60,$60,$60,$60,$60,$60,$60,$60
GLYPH_RECORD_0B27_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $32. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B36:
        db      $06
        db      $00,$00,$01,$0A,$78,$CC,$CC,$0C,$0C,$78,$C0,$C0,$C0,$FC
GLYPH_RECORD_0B36_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $33. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B45:
        db      $06,$00
        db      $00,$01,$0A,$78,$CC,$CC,$0C,$78,$0C,$0C,$CC,$CC,$78
GLYPH_RECORD_0B45_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $34. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B54:
        db      $06,$00,$00
        db      $01,$0A,$CC,$CC,$CC,$CC,$CC,$FC,$0C,$0C,$0C,$0C
GLYPH_RECORD_0B54_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $35. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B63:
        db      $06,$00,$00,$01
        db      $0A,$FC,$C0,$C0,$C0,$F8,$0C,$0C,$CC,$CC,$78
GLYPH_RECORD_0B63_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $36. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B72:
        db      $06,$00,$00,$01,$0A
        db      $78,$CC,$CC,$C0,$F8,$CC,$CC,$CC,$CC,$78
GLYPH_RECORD_0B72_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $37. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B81:
        db      $06,$00,$00,$01,$0A,$FC
        db      $0C,$0C,$0C,$18,$30,$60,$60,$60,$60
GLYPH_RECORD_0B81_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $39. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B90:
        db      $06,$00,$00,$01,$0A,$78,$CC
        db      $CC,$CC,$CC,$7C,$0C,$CC,$CC,$78
GLYPH_RECORD_0B90_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $30. Consumer $1FC4 and $2034.
GLYPH_RECORD_0B9F:
        db      $06,$00,$00,$01,$0A,$78,$CC,$CC
        db      $CC,$CC,$CC,$CC,$CC,$CC,$78
GLYPH_RECORD_0B9F_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $38. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BAE:
        db      $06,$00,$00,$01,$0A,$78,$CC,$CC,$CC
        db      $78,$CC,$CC,$CC,$CC,$78
GLYPH_RECORD_0BAE_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $20, $60. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BBD:
        db      $03,$00,$00,$01,$0A,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00
GLYPH_RECORD_0BBD_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $2E, $5F. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BCC:
        db      $02,$00,$02,$01,$02,$C0,$C0
GLYPH_RECORD_0BCC_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $7E. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BD3:
        db      $07,$00,$03,$01
        db      $03,$60,$92,$0C
GLYPH_RECORD_0BD3_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $2B. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BDB:
        db      $06,$00,$00,$01,$0A,$00,$00,$00,$00,$30,$30,$FC
        db      $FC,$30,$30
GLYPH_RECORD_0BDB_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $2F. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BEA:
        db      $06,$00,$00,$01,$0A,$0C,$0C,$18,$18,$30,$30,$60,$60
        db      $C0,$C0
GLYPH_RECORD_0BEA_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $3E. Consumer $1FC4 and $2034.
GLYPH_RECORD_0BF9:
        db      $06,$00,$00,$01,$09,$C0,$60,$30,$18,$0C,$18,$30,$60,$C0
GLYPH_RECORD_0BF9_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $23. Consumer $1FC4 and $2034.
GLYPH_RECORD_0C07:
        db      $08,$00,$00,$01,$09,$24,$24,$FF,$24,$24,$24,$FF,$24,$24
GLYPH_RECORD_0C07_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $7C. Consumer $1FC4 and $2034.
GLYPH_RECORD_0C15:
        db      $06,$00
        db      $00,$01,$0A,$00,$00,$20,$10,$08,$FC,$08,$10,$20,$00
GLYPH_RECORD_0C15_END:
; Advance byte at pointer - 1; image geometry at pointer; character codes $2D, $5E. Consumer $1FC4 and $2034.
GLYPH_RECORD_0C24:
        db      $06,$00,$04
        db      $01,$01,$FC
GLYPH_RECORD_0C24_END:
        db      $04,$00,$04,$01,$01,$FF
TERSE_DISABLE_INTERRUPTS:
        di
        jp (iy)
NATIVE_0C32:
        ei
        jp (iy)
NATIVE_0C35:
        push af
        ld a,h
        cpl
        ld h,a
        ld a,l
        cpl
        ld l,a
        inc hl
        pop af
        ret
TERSE_COLON_0C3F:
        rst     $08
        dw      _at
        dw      _DUP
        dw      _LITbyte
        db      $04
        dw      _plus
        dw      _SWAP
        dw      _2DUP
        dw      _bang
        dw      _LITbyte
        db      $02
        dw      _plus
        dw      _bang
        dw      _RETURN
INTERRUPT_DISABLE:
        di
        push hl
        push bc
        ld c,a
        xor a
        ld ($feac),a
        ld hl,$feab
        or (hl)
        ld a,c
        pop bc
        pop hl
        jp nz,L0C6C
        ei
        ret
L0C6C:
        push af
        push bc
        push de
        push hl
        exx
        ex af,af'
        push af
        push bc
        push de
        push hl
        push iy
        push ix
        exx
        ld hl,($feaa)
        xor a
        ld ($feab),a
        jp (hl)
INTERRUPT_ENABLE:
        di
        push af
        xor a
        ld ($feab),a
        inc a
        ld ($feac),a
        pop af
        ei
        ret
NATIVE_0C90:
        call INTERRUPT_DISABLE
        jp (iy)
NATIVE_0C95:
        call INTERRUPT_ENABLE
        jp (iy)
NATIVE_0C9A:
        call INTERRUPT_ENABLE
        push de
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        pop iy
        inc hl
        ld c,(iy+0)
        ld e,c
        ld b,(iy+1)
        ld d,b
        ld a,(hl)
        inc hl
        cp c
        jp nz,L0CB5
        ld a,(hl)
        cp b
L0CB5:
        jp nz,L0CBD
        push iy
        pop bc
        inc bc
        inc bc
L0CBD:
        inc bc
        inc bc
        ld a,(iy+2)
        cp c
        ld a,(iy+3)
        jp nz,L0CCA
        cp b
L0CCA:
        jp nz,L0CD5
        pop de
        ld hl,$0001
        call INTERRUPT_DISABLE
        ret
L0CD5:
        pop hl
        ld a,l
        ld (de),a
        inc de
        ld a,h
        ld (de),a
        ld (iy+0),c
        ld (iy+1),b
        ld hl,$0000
        call INTERRUPT_DISABLE
        ret
NATIVE_0CE8:
        call INTERRUPT_ENABLE
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        pop iy
        inc hl
        ld c,(iy+2)
        ld b,(iy+3)
        ld a,(iy+0)
        cp c
        jp nz,L0D03
        ld a,(iy+1)
        cp b
L0D03:
        jp nz,L0D0D
        ld hl,$0001
        call INTERRUPT_DISABLE
        ret
L0D0D:
        ld a,(bc)
        ld e,a
        inc bc
        ld a,(bc)
        ld d,a
        dec bc
        ld a,(hl)
        inc hl
        cp c
        jp nz,L0D1B
        ld a,(hl)
        cp b
L0D1B:
        jp nz,L0D23
        push iy
        pop bc
        inc bc
        inc bc
L0D23:
        inc bc
        inc bc
        ld (iy+2),c
        ld (iy+3),b
        ld hl,$0000
        call INTERRUPT_DISABLE
        ret
        db      $F3,$C6,$09,$D3,$00,$C3,$32,$0D,$4E,$FE,$7A,$FE,$20,$FE,$4C,$FE
        db      $00,$FE,$1E,$FE,$E0,$FD,$FE,$FD
NATIVE_0D4A:
        ld hl,$0d3a
        ld a,$01
L0D4F:
        push iy
        ld ($fe85),a
        push iy
        pop de
        call NATIVE_0C9A
        ld a,l
        or h
        jp z,L0D63
        ld hl,($fe83)
        jp (hl)
L0D63:
        pop iy
        ret
NATIVE_0D66:
        ld hl,$fe95
        inc (hl)
        ld hl,$0d3e
        ld a,$02
        jp L0D4F
        db      $21,$93,$FE,$34,$3A,$86,$FE,$B7,$C2,$86,$0D,$3A,$99,$FE,$FD,$BE
        db      $1C,$C3,$8E,$0D,$3A,$99,$FE,$47,$FD,$7E,$1C,$B8,$D2,$99,$0D,$3E
        db      $04,$21,$46,$0D,$C3,$9E,$0D,$3E,$03,$21,$42,$0D,$C3,$4F,$0D,$29
        db      $29
NATIVE_0DA3:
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
NATIVE_0DBC:
        ld b,(iy+30)
        ld c,(iy+29)
        push bc
        pop ix
        ld b,(iy+24)
        ld c,(iy+23)
        add hl,hl
        add hl,hl
        push hl
        ex de,hl
        ld d,(ix+0)
        ld e,$00
        bit 7,b
        jp nz,L0DE1
        sra d
        rr e
        sra d
        rr e
L0DE1:
        bit 6,b
        jp z,L0DEA
        sla d
        rr e
L0DEA:
        bit 6,c
        jp z,L0DF3
        add hl,de
        jp L0DF6
L0DF3:
        or a
        sbc hl,de
L0DF6:
        ex (sp),hl
        ld d,(ix+1)
        ld e,$00
        bit 6,b
        jp z,L0E05
        sla d
        rr e
L0E05:
        bit 7,b
        jp z,L0E12
        sla d
        rr e
        sla d
        rr e
L0E12:
        bit 7,c
        jp z,L0E1C
        add hl,de
        dec hl
        jp L0E1F
L0E1C:
        or a
        sbc hl,de
L0E1F:
        pop de
        ld (iy+51),h
        ld (iy+50),d
        ld (iy+49),e
        call NATIVE_0DA3
        bit 6,c
        jp z,L0E37
        neg
        jp nz,L0E37
        dec hl
L0E37:
        and $03
        ld e,a
        ld a,c
        and $fc
        or e
        ld (iy+23),a
        ld (iy+46),h
        ld (iy+45),l
        ret
; Select the first plane write mask and retain the second plane mask
; for the following pattern-transfer pass.
CONFIGURE_INTERCEPT_AND_EXPANSION:
        ld a,b
        and $0f
        jp z,L0E54
        add a,$10
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$04
L0E54:
        out (PORT_EXPAND_COLOR),a
        ld a,(DUAL_PLANE_PENDING_MASK_ADDR)
        bit 4,c
        jp z,L0E89
        bit 5,c
        jp z,L0E76
        or a
        jp z,L0E71
        ld a,$3c
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        ld a,$33
        jp L0E73
L0E71:
        ld a,$3f
L0E73:
        jp L0E86
L0E76:
        or a
        jp z,L0E84
        ld a,$2c
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        ld a,$23
        jp L0E86
L0E84:
        ld a,$2f
L0E86:
        jp L0EB1
L0E89:
        bit 5,c
        jp z,L0EA1
        or a
        jp z,L0E9C
        ld a,$1c
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        ld a,$13
        jp L0E9E
L0E9C:
        ld a,$1f
L0E9E:
        jp L0EB1
L0EA1:
        or a
        jp z,L0EAF
        ld a,$0c
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        ld a,$03
        jp L0EB1
L0EAF:
        ld a,$0f
L0EB1:
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,$cf
        and c
        ld c,a
        res 2,a
        out (PORT_VIDEO_CONFIG),a
        ld a,$24
        bit 7,c
        jp z,L0EC4
        set 4,a
L0EC4:
        bit 6,c
        jp z,L0ECB
        res 5,a
L0ECB:
        bit 3,c
        jp z,L0ED5
        set 1,a
        jp L0ED7
L0ED5:
        set 3,a
L0ED7:
        bit 2,c
        jp z,L0EE1
        inc e
        res 2,a
        set 3,a
L0EE1:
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
        ld ($fe80),a
        ld a,h
        out (PORT_PATTERN_DEST_LO),a
        ld ($fe7f),a
        ld h,e
        bit 3,c
        jp z,L0F03
        rlc h
L0F03:
        bit 3,b
        jp z,L0F09
        inc h
L0F09:
        dec h
        bit 7,c
        jp z,L0F20
        bit 6,c
        jp z,L0F1A
        ld a,$b0
        add a,h
        jp L0F1D
L0F1A:
        ld a,$b0
        sub h
L0F1D:
        jp L0F2E
L0F20:
        bit 6,c
        jp z,L0F2B
        ld a,$50
        add a,h
        jp L0F2E
L0F2B:
        ld a,$50
        sub h
L0F2E:
        out (PORT_PATTERN_SKIP),a
        ld ($fe81),a
        ld a,h
        out (PORT_PATTERN_DEST_HI),a
        ld a,d
        dec a
        out (PORT_PATTERN_LENGTH),a
        ld a,(DUAL_PLANE_PENDING_MASK_ADDR)
        or a
        jp z,L0F5D
        out (PORT_SCREEN_WRITE_MASK),a
        ld a,b
        out (PORT_PATTERN_MODE),a
        ld a,($fe80)
        out (PORT_PATTERN_SKIP),a
        ld a,($fe7f)
        out (PORT_PATTERN_DEST_LO),a
        ld a,($fe81)
        out (PORT_PATTERN_SKIP),a
        xor a
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        ld a,d
        dec a
        out (PORT_PATTERN_LENGTH),a
L0F5D:
        ret
; Expand four source bits into four two-bit pixels.
EXPAND_NIBBLE_TO_3:
        db      $00,$03,$0C,$0F,$30,$33,$3C,$3F,$C0,$C3,$CC,$CF,$F0,$F3,$FC,$FF
; Duplicate each two-bit source pixel into two adjacent pixels.
DOUBLE_NIBBLE_PIXELS:
        db      $00,$05,$0A,$0F,$50,$55,$5A,$5F,$A0,$A5,$AA,$AF,$F0,$F5,$FA,$FF
NATIVE_0F7E:
        push hl
        push iy
        pop hl
        push af
        rra
        rra
        rra
        rra
        and $0f
        ld d,$00
        ld e,a
        push hl
        add hl,de
        ld b,(hl)
        pop hl
        pop af
        and $0f
        ld e,a
        add hl,de
        ld c,(hl)
        pop hl
        ret
NATIVE_0F98:
        ld a,b
        call NATIVE_0F9D
        ld a,c
NATIVE_0F9D:
        bit 6,(ix+0)
        jp z,L0FB2
        ld (hl),a
        dec hl
        bit 3,(ix+0)
        jp z,L0FAF
        ld (hl),a
        dec hl
L0FAF:
        jp L0FBD
L0FB2:
        ld (hl),a
        inc hl
        bit 3,(ix+0)
        jp z,L0FBD
        ld (hl),a
        inc hl
L0FBD:
        ret
NATIVE_0FBE:
        call NATIVE_0F7E
        push bc
        ld a,b
        call NATIVE_0F7E
        call NATIVE_0F98
        pop bc
        ld a,c
        call NATIVE_0F7E
        call NATIVE_0F98
        ret
NATIVE_0FD2:
        bit 4,c
        jp z,L0FEA
        bit 5,c
        jp z,L0FE3
        ld a,$3f
        out (PORT_SCREEN_WRITE_MASK),a
        jp L0FE7
L0FE3:
        ld a,$2f
        out (PORT_SCREEN_WRITE_MASK),a
L0FE7:
        jp L0FFA
L0FEA:
        bit 5,c
        jp z,L0FF6
        ld a,$1f
        out (PORT_SCREEN_WRITE_MASK),a
        jp L0FFA
L0FF6:
        ld a,$0f
        out (PORT_SCREEN_WRITE_MASK),a
L0FFA:
        ld a,$cf
        and c
        out (PORT_VIDEO_CONFIG),a
        ld a,b
        and $0f
        jp z,L1011
        add a,$10
        out (PORT_SCREEN_INTERCEPT),a
        ld a,b
        and $f0
        add a,$04
        jp L1012
L1011:
        ld a,b
L1012:
        out (PORT_EXPAND_COLOR),a
        ld b,a
        push iy
        push bc
        ld a,b
        push ix
        pop bc
        ld ix,$0000
        add ix,sp
        dec sp
        dec sp
        dec sp
        dec sp
        bit 3,(ix+0)
        jp z,L1034
        ld iy,EXPAND_NIBBLE_TO_3
        jp L1038
L1034:
        ld iy,DOUBLE_NIBBLE_PIXELS
L1038:
        and $c0
        rlca
        rlca
        rlca
        cp $06
        jp nz,L1044
        add a,$02
L1044:
        ld (ix-4),a
L1047:
        ld (ix-2),c
        ld (ix-1),b
        ld a,(ix-4)
        ld (ix-3),a
L1053:
        ld c,(ix-2)
        ld b,(ix-1)
        push de
        push hl
L105B:
        push de
        ld a,(bc)
        inc bc
        push bc
        push af
        ld a,(ix-4)
        cp $02
        jp nz,L1072
        pop af
        call NATIVE_0F7E
        call NATIVE_0F98
        jp L108C
L1072:
        cp $04
        jp nz,L107E
        pop af
        call NATIVE_0FBE
        jp L108C
L107E:
        pop af
        call NATIVE_0F7E
        push bc
        ld a,b
        call NATIVE_0FBE
        pop bc
        ld a,c
        call NATIVE_0FBE
L108C:
        pop bc
        pop de
        dec e
        jp nz,L105B
        pop hl
        ld de,$0050
        bit 7,(ix+0)
        jp z,L10A3
        or a
        sbc hl,de
        jp L10A4
L10A3:
        add hl,de
L10A4:
        pop de
        dec (ix-3)
        jp nz,L1053
        dec d
        jp nz,L1047
        pop de
        pop hl
        pop bc
        pop iy
        ret
NATIVE_10B5:
        ld a,b
        and $0f
        add a,$10
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$04
        out (PORT_EXPAND_COLOR),a
        bit 4,c
        jp z,L10D8
        bit 5,c
        jp z,L10D1
        ld a,$3f
        out (PORT_SCREEN_WRITE_MASK),a
        jp L10D5
L10D1:
        ld a,$2f
        out (PORT_SCREEN_WRITE_MASK),a
L10D5:
        jp L10E8
L10D8:
        bit 5,c
        jp z,L10E4
        ld a,$1f
        out (PORT_SCREEN_WRITE_MASK),a
        jp L10E8
L10E4:
        ld a,$0f
        out (PORT_SCREEN_WRITE_MASK),a
L10E8:
        ld a,$cf
        and c
        out (PORT_VIDEO_CONFIG),a
        ld a,c
        push ix
        pop bc
        bit 7,a
        jp nz,L1133
        bit 6,a
        jp z,L1117
L10FB:
        push de
        push hl
L10FD:
        ld a,(bc)
        ld (hl),a
        dec hl
        ld (hl),a
        dec hl
        inc bc
        dec e
        jp nz,L10FD
        ld (hl),e
        dec hl
        ld (hl),e
        pop hl
        ld de,$0050
        add hl,de
        pop de
        dec d
        jp nz,L10FB
        jp L1130
L1117:
        push de
        push hl
L1119:
        ld a,(bc)
        ld (hl),a
        inc hl
        ld (hl),a
        inc hl
        inc bc
        dec e
        jp nz,L1119
        ld (hl),e
        inc hl
        ld (hl),e
        pop hl
        ld de,$0050
        add hl,de
        pop de
        dec d
        jp nz,L1117
L1130:
        jp L1173
L1133:
        bit 6,a
        jp z,L1157
L1138:
        push de
        push hl
L113A:
        ld a,(bc)
        ld (hl),a
        dec hl
        ld (hl),a
        dec hl
        inc bc
        dec e
        jp nz,L113A
        ld (hl),e
        dec hl
        ld (hl),e
        pop hl
        ld de,$0050
        scf
        ccf
        sbc hl,de
        pop de
        dec d
        jp nz,L1138
        jp L1173
L1157:
        push de
        push hl
L1159:
        ld a,(bc)
        ld (hl),a
        inc hl
        ld (hl),a
        inc hl
        inc bc
        dec e
        jp nz,L1159
        ld (hl),e
        inc hl
        ld (hl),e
        pop hl
        ld de,$0050
        scf
        ccf
        sbc hl,de
        pop de
        dec d
        jp nz,L1157
L1173:
        ret
; Select packed-pixel or dual-plane drawing. The $AF record has a
; two-byte plane length followed by consecutive packed 2-bpp planes.
READ_PATTERN_FORMAT_AND_DRAW:
        push hl
        xor a
        out (PORT_SCREEN_INTERCEPT),a
        push ix
        pop hl
        ld a,(hl)
        cp $af
        jp nz,L1198
        ld a,$15
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$2a
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$3f
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$01
        ld (DUAL_PLANE_PENDING_MASK_ADDR),a
        inc hl
        inc hl
        inc hl
        jp L11EB
L1198:
        and $f0
        cp $10
        jp nz,L11DF
        inc hl
        ld a,(hl)
        and $f0
        cp $20
        jp nz,L11D3
        inc hl
        ld a,(hl)
        and $f0
        cp $30
        jp nz,L11C2
        dec hl
        dec hl
        ld a,(hl)
        out (PORT_SCREEN_INTERCEPT),a
        inc hl
        ld a,(hl)
        out (PORT_SCREEN_INTERCEPT),a
        inc hl
        ld a,(hl)
        out (PORT_SCREEN_INTERCEPT),a
        inc hl
        jp L11D0
L11C2:
        ld a,$11
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$22
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$33
        out (PORT_SCREEN_INTERCEPT),a
        dec hl
        dec hl
L11D0:
        jp L11DC
L11D3:
        ld a,$11
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$22
        out (PORT_SCREEN_INTERCEPT),a
        dec hl
L11DC:
        jp L11EB
L11DF:
        ld a,$11
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$22
        out (PORT_SCREEN_INTERCEPT),a
        ld a,$33
        out (PORT_SCREEN_INTERCEPT),a
L11EB:
        push hl
        pop ix
        pop hl
        ld a,b
        and $c0
        jp nz,NATIVE_0FD2
        jp CONFIGURE_INTERCEPT_AND_EXPANSION
L11F8:
        ld e,(ix+0)
        inc ix
        ld d,(ix+0)
        inc ix
        jp READ_PATTERN_FORMAT_AND_DRAW
NATIVE_1205:
        ld b,(iy+24)
        ld (iy+32),b
        ld c,(iy+23)
        ld (iy+31),c
        ld h,(iy+30)
        ld l,(iy+29)
        ld (iy+44),h
        ld (iy+43),l
        inc hl
        inc hl
        push hl
        pop ix
        ld h,(iy+46)
        ld l,(iy+45)
        ld (iy+48),h
        ld (iy+47),l
        set 4,(iy+33)
        jp L11F8
NATIVE_1235:
        ld b,(iy+32)
        ld c,(iy+31)
        ld h,(iy+44)
        ld l,(iy+43)
        inc hl
        inc hl
        push hl
        pop ix
        ld h,(iy+48)
        ld l,(iy+47)
        res 4,(iy+33)
        jp L11F8
NATIVE_1253:
        bit 2,(iy+33)
        jp nz,L1269
        ld a,(iy+44)
        or (iy+43)
        jp z,L1266
        call NATIVE_1235
L1266:
        jp L126D
L1269:
        res 2,(iy+33)
L126D:
        bit 1,(iy+33)
        jp nz,L1290
        call NATIVE_1205
        bit 0,(iy+15)
        jp z,L128D
        in a,(PORT_SCREEN_INTERCEPT)
        and $07
        jp z,L128D
        set 1,(iy+17)
        set 5,(iy+15)
L128D:
        jp L1294
L1290:
        res 1,(iy+33)
L1294:
        ret
; Refresh an object, then dispatch its active-state or completion path.
REFRESH_OBJECT_AND_DISPATCH:
        call    NATIVE_1253
        ld      a,(iy+17)
        and     a
        jp      nz,OBJECT_REFRESH_COMPLETE
        bit     2,(iy+4)
        ret     nz
        jp      NATIVE_0D66
OBJECT_REFRESH_COMPLETE:
        ld      (iy+15),$00
        ld      (iy+16),$00
        res     2,(iy+4)
        jp      NATIVE_0D4A
NATIVE_12B6:
        ei
        push af
        push bc
        push de
        push hl
        exx
        ex af,af'
        push af
        push bc
        push de
        push hl
        push iy
        push ix
        di
        ld a,($fea3)
        out (PORT_INTERRUPT_ENABLE),a
        ld a,$fe
        ld i,a
        ld a,$a8
        out (PORT_VIDEO_HORIZON),a
        ei
        ld a,($feac)
        or a
        jp z,L12E7
        ld de,$12e7
        ld hl,$feaa
        ld (hl),e
        inc hl
        ld (hl),d
        jp L13CA
L12E7:
        di
        ld hl,$fea0
        inc (hl)
        ld a,($fe97)
        cp $00
        jp nz,L13CA
        ld a,$01
        ld ($fe97),a
        ei
        xor a
        ld ($fe92),a
        ld a,($fe97)
        cp $01
        jp nz,L1315
        ld a,($fe92)
        or a
        jp nz,L1315
        ld hl,$0d42
        call NATIVE_0CE8
        ld a,l
        or h
L1315:
        jp nz,L133D
        ld hl,$fe93
        dec (hl)
        push de
        pop iy
        ld hl,$1332
        push hl
        ld h,(iy+9)
        ld l,(iy+8)
        ld a,($fe9f)
        out (PORT_COLOR_REGISTER_0),a
        call INTERRUPT_ENABLE
        jp (hl)
        db      $CD,$58,$0C,$3A,$9B,$FE,$D3,$00,$C3,$FE,$12
L133D:
        di
        ld a,($fe98)
        cp $00
        jp nz,L13C5
        ld a,$01
        ld ($fe98),a
        ei
        ld a,($fe95)
        ld ($fe94),a
L1352:
        ld a,($fe98)
        cp $01
        jp nz,L136F
        ld a,($fe94)
        or a
        jp z,L136C
        ld hl,$0d3e
        call NATIVE_0CE8
        ld a,l
        or h
        jp L136F
L136C:
        ld a,$01
        or a
L136F:
        jp nz,L13C0
        push de
        pop iy
        ld hl,$fe95
        dec (hl)
        ld hl,$fe94
        dec (hl)
        bit 0,(iy+4)
        jp z,L138A
        call NATIVE_0D4A
        jp L13BD
L138A:
        ld a,($fe9d)
        out (PORT_COLOR_REGISTER_0),a
        ld a,($fea0)
        sub (iy+10)
        ld b,(iy+12)
        cp b
        jp c,L139D
        ld a,b
L139D:
        or a
        jp z,L13B2
        ld hl,$13b5
        push hl
        ld h,(iy+7)
        ld l,(iy+6)
        call INTERRUPT_ENABLE
        jp (hl)
        db      $C3,$B5,$13
L13B2:
        call NATIVE_0D66
        call INTERRUPT_DISABLE
        ld a,($fe9b)
        out (PORT_COLOR_REGISTER_0),a
L13BD:
        jp L1352
L13C0:
        ld a,$00
        ld ($fe98),a
L13C5:
        ld a,$00
        ld ($fe97),a
L13CA:
        pop ix
        pop iy
        pop hl
        pop de
        pop bc
        pop af
        ex af,af'
        exx
        pop hl
        pop de
        pop bc
        pop af
        ei
        ret
INSTALL_INTERRUPT_HANDLER:
        call INTERRUPT_ENABLE
        ld a,$08
        out (PORT_INTERRUPT_VECTOR),a
        im 2
        call NATIVE_12B6
        jp (iy)
; Transfer the sixteen screen-control triples to the indexed hardware ports.
UPDATE_SCREEN_CONTROL_TABLE:
        ld      hl,$FDB0
        xor     a
        ld      c,a
        ld      b,$10
UPDATE_SCREEN_CONTROL_ENTRY:
        ld      a,(hl)
        or      c
        out     (PORT_SCREEN_CONTROL_0),a
        inc     hl
        ld      a,(hl)
        or      c
        out     (PORT_SCREEN_CONTROL_1),a
        inc     hl
        ld      a,(hl)
        or      c
        out     (PORT_SCREEN_CONTROL_2),a
        inc     hl
        ld      a,$10
        add     a,c
        ld      c,a
        djnz    UPDATE_SCREEN_CONTROL_ENTRY
        ret

; Alternate video interrupt entry. Preserve both register sets, refresh
; pending screen controls, and coordinate the interrupt phases.
ALTERNATE_VIDEO_INTERRUPT:
        ei
        push    af
        push    bc
        push    de
        push    hl
        exx
        ex      af,af'
        push    af
        push    bc
        push    de
        push    hl
        push    iy
        push    ix
        ld      a,($FDAF)
        or      a
        jp      z,ALT_IRQ_CONFIGURE
        call    UPDATE_SCREEN_CONTROL_TABLE
        xor     a
        ld      ($FDAF),a
ALT_IRQ_CONFIGURE:
        di
        ld      a,($FEA2)
        out     (PORT_INTERRUPT_ENABLE),a
        ld      a,$FE
        ld      i,a
        ld      a,$A6
        out     (PORT_VIDEO_HORIZON),a
        ei
        ld      a,($FE97)
        cp      $01
        jp      nz,ALT_IRQ_CHECK_DEFERRED
        ld      a,$02
        ld      ($FE97),a
ALT_IRQ_CHECK_DEFERRED:
        ld      a,($FEAC)
        or      a
        jp      z,ALT_IRQ_ENTER_PHASE
        ld      de,ALT_IRQ_ENTER_PHASE
        ld      hl,$FEAA
        ld      (hl),e
        inc     hl
        ld      (hl),d
        jp      L13CA
ALT_IRQ_ENTER_PHASE:
        di
        ld      a,($FE96)
        cp      $00
        jp      nz,ALT_IRQ_EXIT
        ld      a,$01
        ld      ($FE96),a
        ei
        xor     a
        ld      ($FE92),a
ALT_IRQ_WAIT_PHASE:
        ld      a,($FE96)
        cp      $01
        jp      nz,ALT_IRQ_BRANCH_ON_STATUS
        ld      a,($FE92)
        or      a
        jp      nz,ALT_IRQ_BRANCH_ON_STATUS
        ld      hl,$0D46
        call    NATIVE_0CE8
        ld      a,l
        or      h
ALT_IRQ_BRANCH_ON_STATUS:
        jp      nz,ALT_IRQ_RESET_PHASE
ALT_IRQ_CHECK_TASK:
        ld      hl,$FE93
        dec     (hl)
        push    de
        pop     iy
        ld      hl,ALT_IRQ_RESUME
        push    hl
        ld      h,(iy+9)
        ld      l,(iy+8)
        ld      a,($FE9E)
        out     (PORT_COLOR_REGISTER_0),a
        call    INTERRUPT_ENABLE
        jp      (hl)
ALT_IRQ_RESUME:
        call    INTERRUPT_DISABLE
        ld      a,($FE9B)
        out     (PORT_COLOR_REGISTER_0),a
        jp      ALT_IRQ_WAIT_PHASE
ALT_IRQ_RESET_PHASE:
        ld      a,$00
        ld      ($FE96),a
ALT_IRQ_EXIT:
        jp      L13CA

; Follow-up interrupt changes the horizon and advances the pending phases.
ALT_IRQ_SECOND_PHASE:
        push    af
        ld      a,($FEA1)
        out     (PORT_INTERRUPT_ENABLE),a
        ld      a,$FE
        ld      i,a
        ld      a,$A4
        out     (PORT_VIDEO_HORIZON),a
        ei
        ld      a,($FE96)
        cp      $01
        jp      nz,ALT_IRQ_CHECK_NEXT_PHASE
        ld      a,$02
        ld      ($FE96),a
ALT_IRQ_CHECK_NEXT_PHASE:
        ld      a,($FE98)
        cp      $01
        jp      nz,ALT_IRQ_RETURN
        ld      a,$02
        ld      ($FE98),a
ALT_IRQ_RETURN:
        pop     af
        ret

; Save the current threaded instruction pointer before scheduler dispatch.
SAVE_TERSE_THREAD_AND_DISPATCH:
        ld      ($FE8B),bc
L14DA:
        ld a,($fe9b)
        out (PORT_COLOR_REGISTER_0),a
        ei
        call INTERRUPT_DISABLE
        ld a,($fe91)
        or a
        jp z,NATIVE_1501
        call INTERRUPT_ENABLE
        xor a
        ld ($fe91),a
        ld bc,($fe8b)
        ld iy,($fe8d)
        ld hl,$0000
        ld (CURRENT_OBJECT_PTR_ADDR),hl
        jp (iy)
NATIVE_1501:
        ld (SCHEDULER_SAVED_SP_ADDR),sp
        ld (SCHEDULER_SAVED_IX_ADDR),ix
        ld hl,$0d3a
        call NATIVE_0CE8
        ld a,l
        or h
        jp nz,L156C
        ld (CURRENT_OBJECT_PTR_ADDR),de
        push de
        pop iy
        bit 4,(iy+4)
        jp z,L1532
        ld l,(iy+21)
        ld h,(iy+22)
        push hl
        pop ix
        bit 0,(iy+4)
        jp L1534
L1532:
        xor a
        inc a
L1534:
        jp z,L1544
        ld bc,$1574
        dec ix
        ld (ix+0),b
        dec ix
        ld (ix+0),c
L1544:
        ld a,($fe9c)
        out (PORT_COLOR_REGISTER_0),a
        bit 0,(iy+4)
        jp z,L155D
        ld c,(iy+0)
        ld b,(iy+1)
        res 0,(iy+4)
        jp L1563
L155D:
        ld c,(iy+2)
        ld b,(iy+3)
L1563:
        ld iy,($fe8d)
        jp (iy)
NATIVE_1569:
        jp L1571
L156C:
        ld a,($fe9a)
        out (PORT_COLOR_REGISTER_0),a
L1571:
        jp L158E
        db      $76,$15,$FD,$2A,$8F,$FE,$FD,$CB,$04,$8E
L157E:
        bit 4,(iy+4)
        jp z,L158E
        push ix
        pop hl
        ld (iy+21),l
        ld (iy+22),h
L158E:
        ld sp,(SCHEDULER_SAVED_SP_ADDR)
        ld ix,(SCHEDULER_SAVED_IX_ADDR)
        jp L14DA
; Task continuation dispatcher: NOT a conventional stack-balanced TERSE primitive.
; Entry $1599 exchanges IY with the top-of-data-stack task context,
; stores BC threaded IP to task +0/+1 and may switch scheduler context.
; Return either resumes IX threaded control stack or jumps to $157E.
ACTION_TASK_SCHEDULER_ENTRY:
        ex (sp),iy
        ld (iy+1),b
        ld (iy+0),c
        ld a,(iy+4)
        bit 1,a
        jp z,L15AC
        cpl
        bit 3,a
L15AC:
        jp nz,L15B9
        call NATIVE_0D4A
        ld a,($fea0)
        dec a
        ld (iy+10),a
L15B9:
        res 3,(iy+4)
        set 1,(iy+4)
        set 0,(iy+4)
        push iy
        pop hl
        ld de,(CURRENT_OBJECT_PTR_ADDR)
        or a
        sbc hl,de
        jp nz,L15D9
        call NATIVE_0D4A
        pop hl
        jp L157E
L15D9:
        pop iy
        ld c,(ix+0)
        inc ix
        ld b,(ix+0)
        inc ix
        jp (iy)
RESCHEDULE_CURRENT_OBJECT:
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld (iy+2),c
        ld (iy+3),b
        call NATIVE_0D4A
        jp L157E
; Yield saves the current threaded continuation, marks object flag bit 3
; and rejoins the scheduler. BC is the threaded IP; IY becomes the object.
YIELD_ACTION_TASK:
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld (iy+2),c
        ld (iy+3),b
        set 3,(iy+4)
        jp L157E
; ( task -- ) Exchange task pointer for dispatcher IY; preserve BC.
; If flag bit 3 is set, refresh the delay at +$0A from $FEA0 minus one,
; clear the flag, restore the dispatcher, and resume the caller's thread.
REFRESH_TASK_DELAY:
        ex (sp),iy
        push bc
        bit 3,(iy+4)
        jp z,REFRESH_TASK_DELAY_DONE
        call NATIVE_0D4A
        ld a,($fea0)
        dec a
        ld (iy+10),a
        res 3,(iy+4)
REFRESH_TASK_DELAY_DONE:
        pop bc
        pop iy
        jp (iy)
        db      $08,$C5
        db      $78,$FD,$66,$1A,$FD,$6E,$19,$FD,$56,$24,$FD,$5E,$23,$FD,$46,$26
        db      $FD,$4E,$25,$D9,$FD,$66,$1C,$FD,$6E,$1B,$FD,$56,$28,$FD,$5E,$27
        db      $FD,$46,$2A,$FD,$4E,$29,$EB,$09,$EB,$19,$D9,$EB,$09,$EB,$19,$D9
        db      $3D,$C2,$4D,$16,$FD,$72,$28,$FD,$73,$27,$E5,$D9,$FD,$72,$24,$FD
        db      $73,$23,$D1,$EB,$C1,$08,$C9,$AF,$E5,$ED,$52,$08,$E1,$ED,$42,$D2
        db      $7F,$16,$08,$30,$09,$C3,$84,$16,$08,$38,$03,$28,$01,$C9,$3C,$FD
        db      $CB,$11,$D6,$C9,$08,$E5,$D5,$D9,$D1,$FD,$CB,$10,$5E,$CA,$AE,$16
        db      $FD,$66,$35,$FD,$6E,$34,$FD,$46,$1A,$FD,$4E,$19,$CD,$6E,$16,$A7
        db      $CA,$AE,$16,$FD,$CB,$12,$E6,$D1,$FD,$CB,$10,$66,$CA,$CD,$16,$FD
        db      $66,$37,$FD,$6E,$36,$FD,$46,$1C,$FD,$4E,$1B,$CD,$6E,$16,$A7,$CA
        db      $CD,$16,$FD,$CB,$12,$EE,$08,$D9,$C9,$08,$0E,$00,$51,$FD,$66,$0E
        db      $FD,$6E,$0D,$7D,$58,$B7,$ED,$52,$D2,$EB,$16,$4D,$47,$FD,$CB,$11
        db      $DE,$C3,$F2,$16,$C2,$F2,$16,$FD,$CB,$11,$DE,$08,$C9,$08,$FD,$6E
        db      $13,$FD,$66,$14,$7E,$B7,$CA,$06,$17,$36,$00,$FD,$CB,$11,$E6,$08
        db      $C9
; Native object animation selector. IY addresses the active object.
; Descriptor payload pointer +$38/+39; frame remainder +$3A, index +$3B.
; Bit 2 selects an indirect list; bit 1 selects the angle/mode table;
; bit 0 selects timed animation, bit 3 adds per-frame control bytes.
ANIMATION_SELECT_FRAME:
        ex af,af'
        exx
        ld l,(iy+56)
        ld h,(iy+57)
        bit 2,(iy+34)
        jp z,ANIMATION_CHECK_ANGLE
        ld e,(iy+61)
        ld d,$00
        sla e
        rl d
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
ANIMATION_CHECK_ANGLE:
        bit 1,(iy+34)
        jp z,ANIMATION_CHECK_TIMED
        ld a,(iy+66)
        ld b,(iy+60)
        ld d,$ff
ANIMATION_ANGLE_SHIFT:
        srl d
        rra
        djnz ANIMATION_ANGLE_SHIFT
        adc a,$00
        and d
        ld e,a
        ld d,$00
        add hl,de
        add hl,de
        add hl,de
        ld a,(iy+23)
        and $3f
        or (hl)
        ld (iy+23),a
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
ANIMATION_CHECK_TIMED:
        bit 0,(iy+34)
        jp z,ANIMATION_PUBLISH_FRAME
        exx
        ld a,b
        exx
        ld b,a
        ld a,(iy+58)
        ld e,(iy+59)
        ld c,e
        ld d,$00
        add hl,de
        add hl,de
        add hl,de
        bit 3,(iy+34)
        jp z,ANIMATION_SUB_DURATION
        add hl,de
        inc hl
ANIMATION_SUB_CONTROL_DURATION:
        sub b
        jp nc,ANIMATION_CONTROL_REMAINDER
        cp a
ANIMATION_CONTROL_REMAINDER:
        jp nz,ANIMATION_CONTROL_POINTER
        neg
        ld b,a
        inc hl
        inc hl
        inc hl
        inc c
ANIMATION_CONTROL_NEXT:
        ld a,(iy+23)
        and $3f
        or (hl)
        ld (iy+23),a
        inc hl
        ld a,(hl)
        or a
        jp nz,ANIMATION_CONTROL_REPEAT
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        ld c,$00
        jr ANIMATION_CONTROL_NEXT
ANIMATION_CONTROL_REPEAT:
        jp ANIMATION_SUB_CONTROL_DURATION
ANIMATION_CONTROL_POINTER:
        jp ANIMATION_READ_FRAME
; $179D path: three-byte duration / frame-pointer records.
ANIMATION_SUB_DURATION:
        sub b
        jp nc,ANIMATION_DURATION_REMAINDER
        cp a
ANIMATION_DURATION_REMAINDER:
        jp nz,ANIMATION_READ_FRAME
        neg
        ld b,a
        inc hl
        inc hl
        inc hl
        inc c
        ld a,(hl)
        or a
        jp nz,ANIMATION_LIST_CONTINUE
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        ld a,(hl)
        ld c,$00
ANIMATION_LIST_CONTINUE:
        jp ANIMATION_SUB_DURATION
ANIMATION_READ_FRAME:
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        ld (iy+58),a
        ld (iy+59),c
ANIMATION_PUBLISH_FRAME:
        ld (iy+30),h
        ld (iy+29),l
        exx
        ex af,af'
        ret
; Quarter-wave magnitude table, indexed by the reflected 8-bit phase.
; $01 selects the original full-magnitude path; $00 represents zero.
MOTION_QUARTER_WAVE_TABLE:
        db      $01,$01,$01,$FF,$FF,$FE,$FD
        db      $FC,$FB,$FA,$F8,$F7,$F5,$F3,$F1,$EF,$ED,$EA,$E7,$E5,$E2,$DF,$DC
        db      $D8,$D5,$D1,$CE,$CA,$C6,$C2,$BE,$B9,$B5,$B1,$AC,$A7,$A2,$9D,$98
        db      $93,$8E,$89,$84,$7E,$79,$73,$6D,$68,$62,$5C,$56,$50,$4A,$44,$3E
        db      $38,$32,$2C,$26,$1F,$19,$13,$0D,$06,$00
; Project unsigned magnitude BC onto phase A (256 phase units per turn).
; Return signed component in HL. DE serves as coefficient/sign and scratch.
MOTION_PROJECT_COMPONENT:
        ld hl,MOTION_QUARTER_WAVE_TABLE
        ld d,$00
        cp $40
        jp nc,MOTION_QUADRANT_2
        ld e,a
        add hl,de
        ld e,(hl)
        ld d,$00
        jp MOTION_SCALE_COMPONENT
MOTION_QUADRANT_2:
        sub $40
        cp $40
        jp nc,MOTION_QUADRANT_3
        xor $3F
        ld e,a
        add hl,de
        inc hl
        ld e,(hl)
        ld d,$FF
        jp MOTION_SCALE_COMPONENT
MOTION_QUADRANT_3:
        sub $40
        cp $40
        jp nc,MOTION_QUADRANT_4
        ld e,a
        add hl,de
        ld e,(hl)
        ld d,$FF
        jp MOTION_SCALE_COMPONENT
MOTION_QUADRANT_4:
        sub $40
        xor $3F
        ld e,a
        add hl,de
        inc hl
        ld e,(hl)
        ld d,$00
; Scale magnitude by the table coefficient; retain the full magnitude for $01.
; Apply the quadrant sign after the shift/add multiply.
MOTION_SCALE_COMPONENT:
        ld l,c
        ld h,b
        ld a,d
        or a
        push af
        ld a,e
        cp $01
        jp z,MOTION_APPLY_SIGN
        ld c,e
        ld e,$00
        xor a
        ld b,$10
MOTION_SCALE_BIT:
        srl h
        rr l
        jp nc,MOTION_SCALE_SHIFT
        add a,c
MOTION_SCALE_SHIFT:
        rra
        rr e
        djnz MOTION_SCALE_BIT
        ld h,a
        ld l,e
MOTION_APPLY_SIGN:
        pop af
        jp z,MOTION_COMPONENT_RETURN
        ld a,l
        cpl
        ld l,a
        ld a,h
        cpl
        ld h,a
        inc hl
MOTION_COMPONENT_RETURN:
        ret
; Recalculate two pairs of signed projections from object direction +$42.
; Magnitudes +$3E and +$40; components at +$23/+25/+27/+29.
; Set bit 4 in object byte +$0F once the component fields are populated.
MOTION_REFRESH_COMPONENTS:
        ld a,(iy+66)
        ld c,(iy+62)
        ld b,(iy+63)
        push af
        push bc
        call MOTION_PROJECT_COMPONENT
        ld (iy+35),l
        ld (iy+36),h
        pop bc
        pop af
        push af
        sub $40
        call MOTION_PROJECT_COMPONENT
        ld (iy+39),l
        ld (iy+40),h
        ld c,(iy+64)
        ld b,(iy+65)
        ld a,b
        or c
        jp z,MOTION_CLEAR_SECOND_COMPONENTS
        pop af
        push af
        push bc
        call MOTION_PROJECT_COMPONENT
        ld (iy+37),l
        ld (iy+38),h
        pop bc
        pop af
        sub $40
        call MOTION_PROJECT_COMPONENT
        ld (iy+41),l
        ld (iy+42),h
        jp MOTION_MARK_COMPONENTS
MOTION_CLEAR_SECOND_COMPONENTS:
        pop af
        xor a
        ld (iy+37),a
        ld (iy+38),a
        ld (iy+41),a
        ld (iy+42),a
MOTION_MARK_COMPONENTS:
        set 4,(iy+15)
        ret
; Advance the first magnitude by its 16-bit increment and update the
; component-refresh countdown. Entry B is the elapsed count; alternate register
; exchanges preserve the caller's live registers across component refresh.
MOTION_ADVANCE_MAGNITUDE:
        ex af,af'
        ld a,b
        exx
        ld b,a
        ld e,(iy+64)
        ld d,(iy+65)
        ld a,e
        or d
        jp z,MOTION_COUNTDOWN
        ld l,(iy+62)
        ld h,(iy+63)
MOTION_MAGNITUDE_STEP:
        add hl,de
        djnz MOTION_MAGNITUDE_STEP
        ld (iy+62),l
        ld (iy+63),h
MOTION_COUNTDOWN:
        ld a,(iy+67)
        or a
        jp z,MOTION_ADVANCE_RETURN
        sub b
        jp nc,MOTION_STORE_COUNTDOWN
        xor a
MOTION_STORE_COUNTDOWN:
        ld (iy+67),a
        jp nz,MOTION_ADVANCE_RETURN
        call MOTION_REFRESH_COMPONENTS
MOTION_ADVANCE_RETURN:
        exx
        ex af,af'
        ret
        db      $FD,$7E,$0D,$90,$FD,$77,$0D,$FD,$7E,$0E,$DE
        db      $00,$FD,$77,$0E,$FD,$46,$0B,$AF,$91,$10,$FD,$FD,$86,$0A,$FD,$77
        db      $0A,$FD,$CB,$21,$5E,$C2,$98,$12,$FD,$CB,$0F,$6E,$C2,$98,$12,$FD
        db      $CB,$21,$46,$C2,$82,$19,$FD,$7E,$1F,$FD,$AE,$17,$C2,$82,$19,$FD
        db      $7E,$2B,$FD,$AE,$1D,$C2,$82,$19,$FD,$7E,$2C,$FD,$AE,$1E,$C2,$82
        db      $19,$E5,$FD,$66,$1A,$FD,$6E,$19,$3E,$C0,$A5,$6F,$3E,$C0,$A3,$4F
        db      $42,$AF,$ED,$42,$E1,$C2,$82,$19,$E5,$FD,$46,$1C,$FD,$4E,$1B,$3E
        db      $C0,$A5,$6F,$3E,$C0,$A1,$4F,$AF,$ED,$42,$E1,$FD,$74,$1C,$FD,$75
        db      $1B,$FD,$72,$1A,$FD,$73,$19,$CA,$98,$12,$FD,$CB,$21,$86,$CD,$BC
        db      $0D,$FD,$CB,$04,$56,$CA,$72,$0D,$FD,$CB,$21,$EE,$C9,$06,$00,$FD
        db      $4E,$0B,$B9,$DA,$66,$0D,$91,$04,$B9,$D2,$AD,$19,$4F,$3A,$A0,$FE
        db      $91,$FD,$77,$0A,$0E,$00,$FD,$7E,$0F,$CB,$4F,$C4,$F4,$16,$CB,$7F
        db      $C4,$D0,$16,$CB,$6F,$C2,$E6,$19,$CD,$25,$16,$CB,$67,$CA,$DA,$19
        db      $CD,$D6,$18,$CB,$5F,$C4,$8B,$16,$FD,$CB,$22,$66,$C4,$08,$17,$C3
        db      $0C,$19    ; tail of preceding JP
; Current-object update setup: clear flag bit 5 in object byte +$0F.
INSTALL_OBJECT_UPDATE_CLEAR_FLAG5:
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        res 5,(iy+15)
; Install update and continuation pointers, initialize object fields,
; save threaded BC and enter the scheduler continuation.
INSTALL_OBJECT_UPDATE_CALLBACKS:
        ld hl,$19a4
        ld (iy+7),h
        ld (iy+6),l
        ld hl,REFRESH_OBJECT_AND_DISPATCH
        ld (iy+9),h
        ld (iy+8),l
        ld (iy+17),$00
        ld (iy+18),$00
        xor a
        cp (iy+11)
        jp nz,OBJECT_UPDATE_CHECK_LIMIT
        ld (iy+11),$01
OBJECT_UPDATE_CHECK_LIMIT:
        cp (iy+12)
        jp nz,OBJECT_UPDATE_SAVE_CONTEXT
        ld (iy+12),$ff
OBJECT_UPDATE_SAVE_CONTEXT:
        ld (iy+2),c
        ld (iy+3),b
        call NATIVE_0D66
        jp L157E
; Alternate update entry: set flag bit 5 and share callback setup.
INSTALL_OBJECT_UPDATE_SET_FLAG5:
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        set 5,(iy+15)
        jp INSTALL_OBJECT_UPDATE_CALLBACKS
L1A37:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1A41:
        pop hl
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        jp (iy)
NATIVE_1A49:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        add hl,de
        pop de
        ld (hl),e
        jp (iy)
NATIVE_1A51:
        pop hl
        add hl,de
        ld e,(hl)
        ld d,$00
        push de
        jp (iy)
NATIVE_1A59:
        ld de,$0048
        jp L1A37
        db      $11,$4A,$00,$C3,$37,$1A,$11,$4A,$00,$C3,$41,$1A,$11,$4F,$00,$C3
        db      $49,$1A,$11,$4F,$00,$C3,$51,$1A
MAKE_BIT_MASK_FROM_INDEX:
        inc e
        xor a
        scf
L1A7A:
        rla
        dec e
        jp nz,L1A7A
        ret
; ( bit-index address -- flag ) Test the indexed bit and push 0 or 1.
TEST_INDEXED_BIT:
        pop hl
        pop de
        call MAKE_BIT_MASK_FROM_INDEX
        ld de,$0000
        and (hl)
        jp z,TEST_INDEXED_BIT_RESULT
        inc e
TEST_INDEXED_BIT_RESULT:
        push de
        jp (iy)
NATIVE_1A90:
        pop hl
        pop de
        call MAKE_BIT_MASK_FROM_INDEX
        or (hl)
        ld (hl),a
        jp (iy)
NATIVE_1A99:
        pop hl
        pop de
        call MAKE_BIT_MASK_FROM_INDEX
        xor $ff
        and (hl)
        ld (hl),a
        jp (iy)
TERSE_COLON_1AA4:
        rst     $08
        dw      _0
        dw      _LITbyte
        db      $15
        dw      _OUTP
        dw      _0
        dw      _LITbyte
        db      $16
        dw      _OUTP
        dw      _0
        dw      _LITbyte
        db      $55
        dw      _OUTP
        dw      _0
        dw      _LITbyte
        db      $56
        dw      _OUTP
        dw      _RETURN
NATIVE_1AC3:
        push bc
        ld bc,($fdab)
        ld hl,$1321
        add hl,bc
        push hl
        ld hl,$2776
        adc hl,bc
        ld de,($fdad)
        add hl,de
        ex (sp),hl
        add hl,bc
        ex (sp),hl
        adc hl,de
        ex (sp),hl
        add hl,bc
        ex (sp),hl
        adc hl,de
        ex (sp),hl
        ld d,e
        ld e,b
        ld b,c
        ld c,$00
        add hl,bc
        ld ($fdab),hl
        ex (sp),hl
        adc hl,de
        ld ($fdad),hl
        pop de
        pop bc
        ret
NATIVE_1AF4:
        push bc
        exx
        ld hl,$0000
        ld d,h
        ld e,l
        exx
        push de
        pop bc
        ex de,hl
        ld hl,$0000
L1B02:
        srl b
        rr c
        jp nc,L1B0E
        add hl,de
        exx
        adc hl,de
        exx
L1B0E:
        ld a,b
        or c
        jp z,L1B20
        sla e
        rl d
        exx
        rl e
        rl d
        exx
        jp L1B02
L1B20:
        exx
        pop bc
        ret
; Native calculation helper at $1B23 (register-only subroutine).
        push de
        call NATIVE_1AC3
        pop de
        call NATIVE_1AF4
        ret
; TERSE native drawing source producer. $1AC3 works on register state,
; then PUSH HL places its result on the TERSE parameter stack.
; ( -- computed-object-value ), before subsequent DROP/drawing operations.
NATIVE_OBJECT_DRAW_SOURCE_1B2C:
        call NATIVE_1AC3
        push hl
        jp (iy)
NATIVE_1B32:
        call NATIVE_1AC3
        pop de
        call NATIVE_1AF4
        push hl
        jp (iy)
NATIVE_1B3C:
        ld de,$00a0
        add hl,de
        xor a
        sra h
        rr l
        rra
        sra h
        rr l
        rra
        ld h,l
        ld l,a
        ret
NATIVE_1B4E:
        sra d
        rr e
        sra d
        rr e
        ret
NATIVE_1B57:
        sla e
        rl d
        sla e
        rl d
        ret
NATIVE_1B60:
        bit 7,h
        jp z,L1B6A
        ld a,$ff
        jp L1B6B
L1B6A:
        xor a
L1B6B:
        sla l
        rl h
        rla
        sla l
        rl h
        rla
        ld l,h
        ld h,a
        or a
        ld de,$00a0
        sbc hl,de
        ret
NATIVE_1B7E:
        sra d
        rr e
        sra d
        rr e
        ld a,d
        cpl
        ld d,a
        ld a,e
        cpl
        ld e,a
        inc de
        ret
NATIVE_1B8E:
        ld a,d
        cpl
        ld d,a
        ld a,e
        cpl
        ld e,a
        inc de
        sla e
        rl d
        sla e
        rl d
        ret
NATIVE_1B9E:
        call NATIVE_0C35
        ld de,$0063
        add hl,de
        xor a
        sra h
        rr l
        rra
        sra h
        rr l
        rra
        ld h,l
        ld l,a
        ret
NATIVE_1BB3:
        bit 7,h
        jp z,L1BBD
        ld a,$ff
        jp L1BBE
L1BBD:
        xor a
L1BBE:
        sla l
        rl h
        rla
        sla l
        rl h
        rla
        ld l,h
        ld h,a
        or a
        ld de,$0063
        sbc hl,de
        call NATIVE_0C35
        ret
        db      $2A,$8F,$FE,$11,$42,$00,$19,$D1,$73,$FD,$E9
NATIVE_1BDF:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000f
        add hl,de
        set 7,(hl)
        ld de,$fffe
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1BF2:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000f
        add hl,de
        set 7,(hl)
        jp (iy)
NATIVE_1BFD:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000d
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1C0A:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0011
        add hl,de
        ld de,$0000
        bit 3,(hl)
        jp z,L1C1A
        inc e
L1C1A:
        push de
        jp (iy)
SET_OBJ_WORD_13_AND_FLAG1:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000f
        add hl,de
        set 1,(hl)
        ld de,$0004
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
TEST_CURRENT_OBJ_FLAG11_BIT4:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0011
        add hl,de
        ld de,$0000
        bit 4,(hl)
        jp z,L1C40
        inc e
L1C40:
        push de
        jp (iy)
SET_OBJECT_FLAGS_0F_10_BIT3:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000f
        add hl,de
        set 3,(hl)
        inc hl
        set 3,(hl)
        jp (iy)
NATIVE_1C51:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000f
        add hl,de
        set 3,(hl)
        inc hl
        set 4,(hl)
        jp (iy)
; Object axis A setter ( value -- ): normalize by $1B3C; write current-object record +$34/+$35.
SET_CURRENT_OBJECT_AXIS_A:
        pop hl
        call NATIVE_1B3C
        push hl
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0034
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
; Object axis B setter ( value -- ): normalize by $1B9E; write current-object record +$36/+$37.
SET_CURRENT_OBJECT_AXIS_B:
        pop hl
        call NATIVE_1B9E
        push hl
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0036
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
TEST_CURRENT_OBJ_FLAG11_BIT2:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0011
        add hl,de
        ld de,$0000
        bit 2,(hl)
        jp z,L1C93
        inc e
L1C93:
        push de
        jp (iy)
; Object axis A getter ( object-record -- value ): read +$34/+$35, transform by $1B60.
GET_OBJECT_AXIS_A:
        pop hl
        ld de,$0034
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        call NATIVE_1B60
        push hl
        jp (iy)
; Object axis B getter ( object-record -- value ): read +$36/+$37, transform by $1BB3.
GET_OBJECT_AXIS_B:
        pop hl
        ld de,$0036
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        call NATIVE_1BB3
        push hl
        jp (iy)
NATIVE_1CB4:
        pop hl
        push iy
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld e,(hl)
        inc hl
        inc hl
        ld a,(hl)
        and $0f
        ld d,a
        ld a,(iy+34)
        and $e0
        bit 7,(hl)
        jp z,L1D0A
        set 4,a
        or d
        ld (iy+34),a
        ld d,(hl)
        inc hl
        bit 0,d
        jp z,L1CF5
        ld (iy+59),$00
        bit 3,d
        jp z,L1CF1
        ld a,(iy+23)
        and $3f
        or (hl)
        ld (iy+23),a
        inc hl
        ld a,(hl)
        dec hl
        jp L1CF2
L1CF1:
        ld a,(hl)
L1CF2:
        ld (iy+58),a
L1CF5:
        bit 1,d
        jp z,L1D01
        ld (iy+60),e
        ld (iy+58),$01
L1D01:
        ld (iy+57),h
        ld (iy+56),l
        jp L1D15
L1D0A:
        dec hl
        dec hl
        ld (iy+30),h
        ld (iy+29),l
        ld (iy+34),a
L1D15:
        pop iy
        jp (iy)
NATIVE_1D19:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0022
        add hl,de
        res 4,(hl)
        jp (iy)
; Native object value-1 setter ( value1 -- ). Convert by $1B3C; store current-object offsets +25/+26; mark update.
SET_OBJECT_VALUE1_NATIVE:
        pop hl
        call NATIVE_1B3C
        push iy
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld (iy+25),l
        ld (iy+26),h
        set 0,(iy+33)
        pop iy
        jp (iy)
; Native object value-2 setter ( value2 -- ). Convert by $1B9E; store current-object offsets +27/+28; mark update.
SET_OBJECT_VALUE2_NATIVE:
        pop hl
        call NATIVE_1B9E
        push iy
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld (iy+27),l
        ld (iy+28),h
        set 0,(iy+33)
        pop iy
        jp (iy)
; Pair object value setter ( value1 value2 -- ); invokes SET_OBJECT_VALUE2_NATIVE then SET_OBJECT_VALUE1_NATIVE.
TERSE_COLON_1D54:
        rst     $08
        dw      SET_OBJECT_VALUE2_NATIVE
        dw      SET_OBJECT_VALUE1_NATIVE
        dw      _RETURN
STORE_CONVERTED_OBJ_WORD_23:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0023
        add hl,de
        pop de
        call NATIVE_1B4E
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1D6B:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0027
        add hl,de
        pop de
        call NATIVE_1B7E
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1D7B:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0025
        add hl,de
        pop de
        call NATIVE_1B4E
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
NATIVE_1D8B:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0029
        add hl,de
        pop de
        call NATIVE_1B7E
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
; Native object value-1 fetch ( object-record -- value1 ). Read +25/+26 and inverse-convert.
FETCH_OBJECT_VALUE1_NATIVE:
        pop hl
        ld de,$0019
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        call NATIVE_1B60
        push hl
        jp (iy)
; Native object value-2 fetch ( object-record -- value2 ). Read +27/+28 and inverse-convert.
FETCH_OBJECT_VALUE2_NATIVE:
        pop hl
        ld de,$001b
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        call NATIVE_1BB3
        push hl
        jp (iy)
NATIVE_1DB9:
        pop hl
        ld de,$0023
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        call NATIVE_1B57
        push de
        jp (iy)
NATIVE_1DC7:
        pop hl
        ld de,$0027
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        call NATIVE_1B8E
        push de
        jp (iy)
TERSE_COLON_1DD5:
        rst     $08
        dw      _0
        dw      SET_OBJECT_VALUE1_NATIVE
        dw      _0
        dw      SET_OBJECT_VALUE2_NATIVE
        dw      _RETURN
CLEAR_OBJ_WORDS_23_25_27_29:
        rst     $08
        dw      _0
        dw      _DUP
        dw      _DUP
        dw      _DUP
        dw      NATIVE_1D8B
        dw      NATIVE_1D7B
        dw      NATIVE_1D6B
        dw      STORE_CONVERTED_OBJ_WORD_23
        dw      _RETURN
NATIVE_1DF3:
        push iy
        push bc
        push ix
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        call INTERRUPT_ENABLE
        call NATIVE_1235
        call INTERRUPT_DISABLE
        pop ix
        pop bc
        pop iy
        jp (iy)
NATIVE_1E0C:
        push iy
        push bc
        push ix
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld d,(iy+26)
        ld e,(iy+25)
        ld h,(iy+28)
        ld l,(iy+27)
        call NATIVE_0DBC
        call INTERRUPT_ENABLE
        call NATIVE_1205
        call INTERRUPT_DISABLE
        pop ix
        pop bc
        pop iy
        jp (iy)
UPDATE_OBJECT_POSITION_DRAW:
        push iy
        push bc
        push ix
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld d,(iy+26)
        ld e,(iy+25)
        ld h,(iy+28)
        ld l,(iy+27)
        call NATIVE_0DBC
        call INTERRUPT_ENABLE
        call NATIVE_1253
        call INTERRUPT_DISABLE
        pop ix
        pop bc
        pop iy
        jp (iy)
STORE_CURRENT_OBJECT_BYTE_18:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0018
        add hl,de
        pop de
        ld (hl),e
        jp (iy)
NATIVE_1E67:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        set 3,(hl)
        jp (iy)
NATIVE_1E72:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 3,(hl)
        jp (iy)
; Native object metadata setter ( byte -- ). Write low byte to current-object +24.
SET_OBJECT_BYTE18_NATIVE:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0018
        add hl,de
        pop de
        ld (hl),e
        ld de,$ffff
        add hl,de
        set 3,(hl)
        jp (iy)
; Native object metadata setter ( word -- ). Write to current-object +29/+30.
SET_OBJECT_WORD1D_NATIVE:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$001d
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        jp (iy)
SET_CURRENT_OBJECT_MODE_1:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        set 4,(hl)
        res 5,(hl)
        jp (iy)
NATIVE_1EA8:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 4,(hl)
        set 5,(hl)
        jp (iy)
NATIVE_1EB5:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        set 4,(hl)
        set 5,(hl)
        jp (iy)
SET_OBJ_FLAG7_CLEAR_FLAG6:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 6,(hl)
        set 7,(hl)
        jp (iy)
NATIVE_1ECF:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 7,(hl)
        set 6,(hl)
        jp (iy)
CLEAR_CURRENT_OBJECT_MODE_BITS:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 4,(hl)
        res 5,(hl)
        jp (iy)
SET_CURRENT_OBJECT_FLAGS_6_7:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        set 6,(hl)
        set 7,(hl)
        jp (iy)
CLEAR_CURRENT_OBJECT_FLAGS_6_7:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        res 7,(hl)
        res 6,(hl)
        jp (iy)
STORE_CURRENT_OBJECT_FLAGS_17:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0017
        add hl,de
        pop de
        ld (hl),e
        jp (iy)
NATIVE_1F0E:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        push hl
        jp (iy)
NATIVE_1F14:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$0021
        add hl,de
        set 0,(hl)
        set 2,(hl)
        jp (iy)
SET_OBJ_DELAY_FROM_FEA0:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000a
        add hl,de
        ld a,($fea0)
        dec a
        ld (hl),a
        jp (iy)
STORE_CURRENT_OBJECT_BYTE_0B:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000b
        add hl,de
        pop de
        ld (hl),e
        jp (iy)
NATIVE_1F3A:
        pop hl
        ld (CURRENT_OBJECT_PTR_ADDR),hl
        jp (iy)
NATIVE_1F40:
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$000c
        add hl,de
        pop de
        ld (hl),e
        jp (iy)
READ_PORT_AND_DISCARD:
        exx
        pop bc
        in a,(c)
        exx
        jp (iy)
TERSE_COLON_1F52:
        rst     $08
        dw      _LIT
        dw      $0D15
        dw      _LIT
        dw      $0515
        dw      _DO
        dw      _I
        dw      READ_PORT_AND_DISCARD
        dw      _LIT
        dw      $0200
        dw      _plusLOOP
        dw      _RETURN
CLEAR_RENDER_CONTROL_FDAA:
        rst     $08
        dw      _LIT
        dw      $FDAA
        dw      _BZERO
        dw      _RETURN
TERSE_COLON_1F72:
        rst     $08
        dw      _LITbyte
        db      $06
        dw      _LIT
        dw      $FDAA
        dw      _SBbang
        dw      _RETURN
TERSE_COLON_1F7E:
        rst     $08
        dw      _LITbyte
        db      $10
        dw      _LIT
        dw      $FDAA
        dw      _SBbang
        dw      _RETURN
DRAW_POSITIONED_GLYPH_ROW:
        ld d,(iy+26)
        ld e,(iy+25)
        call NATIVE_0DBC
        ld b,(iy+24)
        ld c,(iy+23)
        ld h,(iy+30)
        ld l,(iy+29)
        inc hl
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        push hl
        pop ix
        ld h,(iy+46)
        ld l,(iy+45)
        call INTERRUPT_ENABLE
        ld a,b
        and $c0
        jp z,L1FBD
        call NATIVE_0FD2
        jp L1FC3
L1FBD:
        call NATIVE_10B5
        call INTERRUPT_DISABLE
L1FC3:
        ret
RENDER_CURRENT_GLYPH_STRING:
        push iy
        push bc
        push ix
        ld iy,(CURRENT_OBJECT_PTR_ADDR)
        ld h,(iy+30)
        ld l,(iy+29)
        push hl
        ld a,(hl)
GLYPH_NEXT_CHARACTER:
        ex af,af'
        inc hl
        ld a,(hl)
        push hl
        sub $20
        sla a
        ld hl,GLYPH_POINTER_TABLE
        ld e,a
        ld d,$00
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        push de
        ld hl,(CURRENT_OBJECT_PTR_ADDR)
        ld de,$001d
        add hl,de
        pop de
        ld (hl),e
        inc hl
        ld (hl),d
        inc de
        inc de
        inc de
        ld a,(de)
        bit 7,(iy+24)
        jp z,FIXED_GLYPH_HORIZONTAL_SCALE
        db      $CB
