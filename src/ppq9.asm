; Professor Pac-Man question ROM PPQ9
; CPU address $4000-$7FFF when selected through port $F3
; Five complete-figure families.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ9_COMPLETE_FIGURE_A_ACTIONS               equ     $7307
PPQ9_COMPLETE_FIGURE_B_ACTIONS               equ     $7544
PPQ9_COMPLETE_FIGURE_C_ACTIONS               equ     $77BB
PPQ9_COMPLETE_FIGURE_D_ACTIONS               equ     $7A38
PPQ9_COMPLETE_FIGURE_E_ACTIONS               equ     $7DB1


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
PPQ9_SHARED_SETUP_STATE_1:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_2:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F9
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_3:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_4:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_5:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_6:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_SETUP_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      PPQ9_SHARED_SETUP_STATE_2
PPQ9_SHARED_SETUP_LOOP_1_R_1:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_3
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_1
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_4
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_1
        dw      $85C0
PPQ9_SHARED_SETUP_LOOP_1_R_2:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_5
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_2
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_6
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_2
        dw      PPQ9_SHARED_SETUP_STATE_2
PPQ9_SHARED_SETUP_LOOP_1_R_3:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_3
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_3
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_4
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_1_R_3
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PPQ9_SHARED_SETUP_STATE_7:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_RETURN

PPQ9_SHARED_PRESENT_STATE_1:
        rst     $08
        dw      XT_LIT
        dw      $F5F8
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_PRESENT_STATE_2:
        rst     $08
        dw      XT_LIT
        dw      $F5F8
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F6
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

PPQ9_SHARED_SETUP_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_SETUP_STATE_7
PPQ9_SHARED_SETUP_LOOP_2_R_1:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_1
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_1
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_2
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_1
        dw      PPQ9_SHARED_SETUP_STATE_1
PPQ9_SHARED_SETUP_LOOP_2_R_2:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_ADVANCE_F5F8_F5F7
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_2
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_RETREAT_F5F8_ADVANCE_F5F6
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_2
        dw      PPQ9_SHARED_SETUP_STATE_7
PPQ9_SHARED_SETUP_LOOP_2_R_3:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_1
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_3
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_2
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PPQ9_SHARED_SETUP_LOOP_2_R_3
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
PPQ9_SHARED_SETUP_THREAD:
        rst     $08
        dw      PPQ9_SHARED_SETUP_LOOP_1
        dw      PPQ9_SHARED_SETUP_LOOP_2
        dw      XT_RETURN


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

COMPLETE_FIGURE_C_CORRECT_STATE_1:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_STATE_2:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_STATE_3:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F9
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      XT_LIT
        dw      $0068
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      COMPLETE_FIGURE_C_CORRECT_STATE_3
COMPLETE_FIGURE_C_CORRECT_LOOP_1_R:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_C_CORRECT_STATE_1
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_C_CORRECT_STATE_2
        dw      XT_LITbyte
        db      $05
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_STATE_4:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $50
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_C_CORRECT_STATE_4
COMPLETE_FIGURE_C_CORRECT_LOOP_2_R:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_1
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ9_SHARED_PRESENT_STATE_2
        dw      XT_LITbyte
        db      $05
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_THREAD:
        rst     $08
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_1
        dw      COMPLETE_FIGURE_C_CORRECT_LOOP_2
        dw      XT_RETURN

COMPLETE_FIGURE_C_DIST_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      $85C0
COMPLETE_FIGURE_C_DIST_LOOP_1_R:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_ADVANCE_F5FB_F5FA
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_DIST_LOOP_1_R
        dw      XT_LIT
        dw      $F5FA
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_RETREAT_F5FB_ADVANCE_F5F9
        dw      XT_LITbyte
        db      $0B
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_DIST_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_C_DIST_STATE:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F5F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_RETURN
COMPLETE_FIGURE_C_DIST_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $13
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_C_DIST_STATE
COMPLETE_FIGURE_C_DIST_LOOP_2_R:
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_ADVANCE_F5F8_F5F7
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_DIST_LOOP_2_R
        dw      XT_LIT
        dw      $F5F7
        dw      XT_BZERO
        dw      CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      CFG0_XT_SOUND_RETREAT_F5F8_ADVANCE_F5F6
        dw      XT_LITbyte
        db      $0B
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_C_DIST_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
COMPLETE_FIGURE_C_DIST_THREAD:
        rst     $08
        dw      COMPLETE_FIGURE_C_DIST_LOOP_1
        dw      COMPLETE_FIGURE_C_DIST_LOOP_2
        dw      XT_RETURN

COMPLETE_FIGURE_D_DIST_THREAD_1:
        rst     $08
        dw      XT_LITbyte
        db      $1F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

COMPLETE_FIGURE_D_DIST_THREAD_2:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $15
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      COMPLETE_FIGURE_D_DIST_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_D_DIST_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_D_DIST_THREAD_3:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $15
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      COMPLETE_FIGURE_D_DIST_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_D_DIST_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_D_DIST_THREAD_4:
        rst     $08
        dw      COMPLETE_FIGURE_D_DIST_THREAD_2
        dw      COMPLETE_FIGURE_D_DIST_THREAD_3
        dw      XT_RETURN

        db      $CF,$12,$01
        db      $1F,$09,$01,$FF,$00,$2E,$2B,$FD,$00,$CF,$12,$01,$05,$09,$01,$6D
        db      $FD,$EF,$2B,$8B,$3E,$7F,$4B,$12,$01,$10,$A8,$2B,$EA,$3F,$12,$01
        db      $03,$A8,$2B,$7F,$4B,$12,$01,$10,$A8,$2B,$8C,$2B,$FD,$00,$CF,$12
        db      $01,$05,$09,$01,$3D,$FD,$EF,$2B,$8B,$3E,$7F,$4B,$12,$01,$10,$A8
        db      $2B,$EA,$3F,$12,$01,$03,$A8,$2B,$7F,$4B,$12,$01,$10,$A8,$2B,$8C
        db      $2B,$FD,$00,$CF,$8B,$4B,$B0,$4B,$FD,$00

COMPLETE_FIGURE_B_ANSWER_THREAD_1:
        rst     $08
        dw      XT_LIT
        dw      $F5FE
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8427
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_07
        dw      XT_LIT
        dw      $F5FE
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8430
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_06
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_ANSWER_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F5FE
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F5FE
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FF
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2FF
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_ANSWER_THREAD_2:
        rst     $08
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8427
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_07
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8430
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_06
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_ANSWER_THREAD_2
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FE
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2FE
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_THREAD:
        rst     $08
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $05
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_DIST_LOOP_1_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_ANSWER_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F5FE
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_DIST_LOOP_1_R
        dw      XT_LIT
        dw      $F5FE
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FF
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_DIST_LOOP_1_R
        dw      XT_LIT
        dw      $F2FF
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $05
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_DIST_LOOP_2_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_ANSWER_THREAD_2
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_DIST_LOOP_2_R
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FE
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_DIST_LOOP_2_R
        dw      XT_LIT
        dw      $F2FE
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_THREAD:
        rst     $08
        dw      COMPLETE_FIGURE_B_DIST_LOOP_1
        dw      COMPLETE_FIGURE_B_DIST_LOOP_2
        dw      XT_RETURN

; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00
        db      $00,$01,$55,$54,$50,$00,$00
        db      $00,$05,$FF,$D4,$54,$00,$00
        db      $00,$17,$AA,$D4,$55,$00,$00
        db      $00,$5E,$AA,$D4,$5D,$40,$00
        db      $01,$7A,$AA,$D4,$5F,$50,$00
        db      $05,$EA,$AA,$D4,$5E,$D4,$00
        db      $17,$AA,$AA,$D4,$5E,$B5,$00
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$50,$00,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$7F,$FE,$AD,$40
        db      $5E,$AB,$51,$7A,$AA,$AD,$40
        db      $5E,$AB,$51,$7A,$AA,$AD,$40
        db      $17,$AB,$51,$7A,$AA,$B5,$00
        db      $05,$EB,$51,$7A,$AA,$D4,$00
        db      $01,$7B,$51,$7A,$AB,$50,$00
        db      $00,$5F,$51,$7A,$AD,$40,$00
        db      $00,$17,$51,$7A,$B5,$00,$00
        db      $00,$05,$51,$7F,$D4,$00,$00
        db      $00,$01,$51,$55,$50,$00,$00
        db      $00,$00,$51,$55,$40,$00,$00
        db      $0E,$0C,$08,$19,$00,$00,$55,$54,$00,$10
        db      $00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4,$00,$15
        db      $00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4,$00,$17
        db      $50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4,$00,$17
        db      $B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AB,$FF,$D4,$00,$17
        db      $AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$55,$54,$00,$17
        db      $AB,$50,$5E,$AB,$50,$00,$00,$17,$AB,$50,$5E,$AB,$50,$00,$55,$57
        db      $AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00,$5F,$FF
        db      $AB,$50,$5E,$AB,$50,$00,$5E,$AA,$AB,$50,$5E,$AB,$50,$00,$5E,$AA
        db      $AB,$50,$17,$AB,$50,$00,$5E,$AA,$AD,$40,$05,$EB,$50,$00,$5E,$AA
        db      $B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00,$5E,$AB
        db      $50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00,$5F,$F5
        db      $00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00,$55,$50
        db      $00,$00
; Complete byte-identical image record: PPQ6:$69C3 (HAND_MEMORY_IMG_10).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4F64:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$40,$00,$00,$00,$01,$55,$55,$50,$00,$00,$00,$05
        db      $FF,$FF,$D4,$00,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$5E,$AA,$AA
        db      $AD,$40,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$05,$EA,$AA,$AA,$AA,$D4
        db      $00,$17,$FF,$FF,$FF,$EA,$B5,$00,$55,$55,$55,$55,$EA,$AD,$40,$55
        db      $55,$55,$55,$EA,$AD,$40,$00,$00,$00,$05,$EA,$AD,$40,$55,$55,$55
        db      $45,$EA,$AD,$40,$55,$55,$55,$45,$FF,$FD,$40,$5F,$FF,$FD,$45,$55
        db      $55,$40,$5E,$AA,$AD,$45,$55,$55,$40,$5E,$AA,$AD,$40,$00,$00,$00
        db      $5E,$AA,$AD,$55,$55,$55,$40,$17,$AA,$AD,$55,$55,$55,$00,$05,$EA
        db      $AF,$FF,$FF,$D4,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$00,$5E,$AA,$AA
        db      $AD,$40,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$05,$FF,$FF,$D4,$00
        db      $00,$00,$01,$55,$55,$50,$00,$00,$00,$00,$55,$55,$40,$00,$00
REPLICATED_IMAGE_4F64_END:
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00
        db      $00,$01,$55,$54,$50,$00,$00
        db      $00,$05,$FF,$D4,$54,$00,$00
        db      $00,$17,$AA,$D4,$55,$00,$00
        db      $00,$5E,$AA,$D4,$5D,$40,$00
        db      $01,$7A,$AA,$D4,$5F,$50,$00
        db      $05,$EA,$AA,$D4,$5E,$D4,$00
        db      $17,$AA,$AA,$D4,$5E,$B5,$00
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$50,$00,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$7F,$FE,$AD,$40
        db      $5E,$AB,$51,$7A,$AA,$AD,$40
        db      $17,$AB,$51,$7A,$AA,$B5,$00
        db      $05,$EB,$51,$7A,$AA,$D4,$00
        db      $01,$7B,$51,$7A,$AB,$50,$00
        db      $00,$5F,$51,$7A,$AD,$40,$00
        db      $00,$17,$51,$7A,$B5,$00,$00
        db      $00,$05,$51,$7F,$D4,$00,$00
        db      $00,$01,$51,$55,$50,$00,$00
        db      $00,$00,$51,$55,$40,$00,$00
        db      $0E,$0C,$08,$19,$00,$00,$55,$54
        db      $00,$10,$00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4
        db      $00,$15,$00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4
        db      $00,$17,$50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4
        db      $00,$17,$B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AA,$AA,$D4
        db      $00,$17,$AB,$50,$5E,$AB,$FF,$D4,$00,$17,$AB,$50,$5E,$AB,$55,$54
        db      $00,$17,$AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$50,$00
        db      $00,$17,$AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00
        db      $55,$57,$AB,$50,$5E,$AB,$50,$00,$5F,$FF,$AB,$50,$5E,$AB,$50,$00
        db      $5E,$AA,$AB,$50,$17,$AB,$50,$00,$5E,$AA,$AD,$40,$05,$EB,$50,$00
        db      $5E,$AA,$B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00
        db      $5E,$AB,$50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00
        db      $5F,$F5,$00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00
        db      $55,$50,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00
        db      $00,$01,$55,$54,$50,$00,$00
        db      $00,$05,$FF,$D4,$54,$00,$00
        db      $00,$17,$AA,$D4,$55,$00,$00
        db      $00,$5E,$AA,$D4,$5D,$40,$00
        db      $01,$7A,$AA,$D4,$5F,$50,$00
        db      $05,$EA,$AA,$D4,$5E,$D4,$00
        db      $17,$AA,$AA,$D4,$5E,$B5,$00
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$50,$00,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $17,$AB,$51,$7F,$FE,$B5,$00
        db      $05,$EB,$51,$7A,$AA,$D4,$00
        db      $01,$7B,$51,$7A,$AB,$50,$00
        db      $00,$5F,$51,$7A,$AD,$40,$00
        db      $00,$17,$51,$7A,$B5,$00,$00
        db      $00,$05,$51,$7F,$D4,$00,$00
        db      $00,$01,$51,$55,$50,$00,$00
        db      $00,$00,$51,$55,$40,$00,$00
        db      $0E,$0C,$08,$19,$00,$00,$55,$54,$00
        db      $10,$00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4,$00
        db      $15,$00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4,$00
        db      $17,$50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4,$00
        db      $17,$B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AA,$AA,$D4,$00
        db      $17,$AB,$50,$5E,$AA,$AA,$D4,$00,$17,$AB,$50,$5E,$AA,$AA,$D4,$00
        db      $17,$AB,$50,$5E,$AB,$FF,$D4,$00,$17,$AB,$50,$5E,$AB,$55,$54,$00
        db      $17,$AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$50,$00,$00
        db      $17,$AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00,$55
        db      $57,$AB,$50,$17,$AB,$50,$00,$5F,$FF,$AD,$40,$05,$EB,$50,$00,$5E
        db      $AA,$B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00,$5E
        db      $AB,$50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00,$5F
        db      $F5,$00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00,$55
        db      $50,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 4 bytes/row = 16 pixels, 25 rows; 100 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_04:
        db      $09,$0A,$04,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54
        db      $00,$01,$55,$54
        db      $00,$05,$FF,$D4
        db      $00,$17,$AA,$D4
        db      $00,$5E,$AA,$D4
        db      $01,$7A,$AA,$D4
        db      $05,$EA,$AA,$D4
        db      $17,$AA,$AA,$D4
        db      $5E,$AB,$FF,$D4
        db      $5E,$AB,$55,$54
        db      $5E,$AB,$55,$54
        db      $5E,$AB,$50,$00
        db      $5E,$AB,$50,$00
        db      $5E,$AB,$50,$00
        db      $5E,$AB,$50,$00
        db      $5E,$AB,$50,$00
        db      $5E,$AB,$50,$00
        db      $17,$AB,$50,$00
        db      $05,$EB,$50,$00
        db      $01,$7B,$50,$00
        db      $00,$5F,$50,$00
        db      $00,$17,$50,$00
        db      $00,$05,$50,$00
        db      $00,$01,$50,$00
        db      $00,$00,$50,$00
        db      $0A,$05,$07,$0F,$55
        db      $55,$54,$00,$00,$00,$00,$55,$55,$54,$00,$00,$00,$00,$5F,$FF,$D4
        db      $00,$00,$00,$00,$5E,$AA,$D4,$00,$00,$00,$00,$5E,$AA,$D4,$00,$00
        db      $00,$00,$5E,$AA,$D5,$55,$55,$55,$40,$5E,$AA,$D5,$55,$55,$55,$40
        db      $17,$AA,$FF,$FF,$FF,$F5,$00,$05,$EA,$AA,$AA,$AA,$D4,$00,$01,$7A
        db      $AA,$AA,$AB,$50,$00,$00,$5E,$AA,$AA,$AD,$40,$00,$00,$17,$AA,$AA
        db      $B5,$00,$00,$00,$05,$FF,$FF,$D4,$00,$00,$00,$01,$55,$55,$50,$00
        db      $00,$00,$00,$55,$55,$40,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 4 bytes/row = 16 pixels, 25 rows; 100 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_05:
        db      $05,$0C,$04,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$10,$00,$00
        db      $00,$14,$00,$00
        db      $00,$15,$00,$00
        db      $00,$15,$40,$00
        db      $00,$17,$50,$00
        db      $00,$17,$D4,$00
        db      $00,$17,$B5,$00
        db      $00,$17,$AD,$40
        db      $00,$17,$AB,$50
        db      $00,$17,$AB,$50
        db      $00,$17,$AB,$50
        db      $00,$17,$AB,$50
        db      $55,$57,$AB,$50
        db      $55,$57,$AB,$50
        db      $5F,$FF,$AB,$50
        db      $5E,$AA,$AB,$50
        db      $5E,$AA,$AB,$50
        db      $5E,$AA,$AD,$40
        db      $5E,$AA,$B5,$00
        db      $5E,$AA,$D4,$00
        db      $5E,$AB,$50,$00
        db      $5E,$AD,$40,$00
        db      $5F,$F5,$00,$00
        db      $55,$54,$00,$00
        db      $55,$50,$00,$00
        db      $0B,$05,$07,$0E,$01,$55,$55,$55,$00,$00,$00,$01,$55,$55,$55,$00
        db      $00,$00,$01,$7F,$FF,$F5,$00,$00,$00,$01,$7A,$AA,$B5,$00,$00,$00
        db      $01,$7A,$AA,$B5,$00,$00,$00,$01,$7A,$AA,$B5,$55,$55,$55,$00,$5E
        db      $AA,$B5,$55,$55,$54,$00,$17,$AA,$BF,$FF,$FF,$50,$00,$05,$EA,$AA
        db      $AA,$AD,$40,$00,$01,$7A,$AA,$AA,$B5,$00,$00,$00,$5E,$AA,$AA,$D4
        db      $00,$00,$00,$17,$FF,$FF,$50,$00,$00,$00,$05,$55,$55,$40,$00,$00
        db      $00,$01,$55,$55,$00,$00,$08,$0B,$04,$19,$00,$00,$55,$50,$00,$01
        db      $55,$50,$00,$05,$FF,$50,$00,$17,$AB,$50,$00,$5E,$AB,$50,$01,$7A
        db      $AB,$50,$05,$EA,$AB,$50,$17,$AA,$AB,$50,$5E,$AA,$AB,$50,$5E,$AA
        db      $AB,$50,$5E,$AF,$FF,$50,$5E,$AD,$55,$50,$5E,$AD,$55,$50,$5E,$AD
        db      $40,$00,$5E,$AD,$40,$00,$5E,$AD,$40,$00,$5E,$AD,$40,$00,$17,$AD
        db      $40,$00,$05,$ED,$40,$00,$01,$7D,$40,$00,$00,$5D,$40,$00,$00,$15
        db      $40,$00,$00,$05,$40,$00,$00,$01,$40,$00,$00,$00,$40,$00,$0C,$08
        db      $07,$0E,$00,$00,$55,$55,$40,$00,$00,$00,$01,$55,$55,$50,$00,$00
        db      $00,$05,$FF,$FF,$D4,$00,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$5E
        db      $AA,$AA,$AD,$40,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$05,$FF,$FF,$FE
        db      $AA,$D4,$00,$15,$55,$55,$5E,$AA,$B5,$00,$55,$55,$55,$5E,$AA,$AD
        db      $40,$00,$00,$00,$5E,$AA,$AD,$40,$00,$00,$00,$5E,$AA,$AD,$40,$00
        db      $00,$00,$5F,$FF,$FD,$40,$00,$00,$00,$55,$55,$55,$40,$00,$00,$00
        db      $55,$55,$55,$40,$04,$00,$89,$00,$03,$EA,$53,$00,$03,$52,$54,$C0
        db      $03,$EA,$53,$C0,$03,$52,$54,$00,$00,$89,$55,$02,$00,$81,$03,$E5
        db      $4D,$05,$98,$4E,$00,$A0,$55,$02,$00,$81,$03,$17,$50,$05,$CA,$50
        db      $00,$AC,$55,$02,$00,$81,$03,$96,$51,$05,$49,$52,$00,$B8,$55
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FC,$F0,$00,$00
        db      $00,$0E,$AA,$B3,$AC,$00,$00
        db      $00,$3A,$AA,$CE,$AB,$00,$00
        db      $00,$EA,$AB,$3A,$AA,$C0,$00
        db      $03,$AA,$AC,$EA,$AA,$B0,$00
        db      $0E,$AA,$B3,$AA,$55,$AC,$00
        db      $3A,$AA,$CE,$A9,$7D,$6B,$00
        db      $EA,$AB,$3A,$A9,$FF,$6A,$C0
        db      $EA,$AC,$EA,$A9,$FF,$6A,$C0
        db      $EA,$B3,$AA,$A9,$7D,$6A,$C0
        db      $EA,$B3,$AA,$AA,$55,$AA,$C0
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0
        db      $EA,$B0,$00,$00,$00,$00,$00
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0
        db      $EA,$B3,$A9,$56,$AA,$AA,$C0
        db      $EA,$B3,$A5,$F5,$AA,$AA,$C0
        db      $3A,$B3,$A7,$FD,$AA,$AB,$00
        db      $0E,$B3,$A7,$FD,$AA,$AC,$00
        db      $03,$B3,$A5,$F5,$AA,$B0,$00
        db      $00,$F3,$A9,$56,$AA,$C0,$00
        db      $00,$33,$AA,$AA,$AB,$00,$00
        db      $00,$03,$AA,$AA,$AC,$00,$00
        db      $00,$03,$FF,$FF,$F0,$00,$00
; Complete byte-identical image record: PPQ6:$6591 (HAND_MEMORY_IMG_04).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_5674:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$3A
        db      $AA,$AA,$AB,$00,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03,$AA,$AA,$AA
        db      $AA,$B0,$00,$0F,$FF,$FF,$FF,$AA,$AC,$00,$00,$00,$00,$00,$EA,$AB
        db      $00,$FF,$FF,$FC,$FF,$3A,$AA,$C0,$EA,$AA,$AC,$EA,$CE,$AA,$C0,$EA
        db      $AA,$AC,$EA,$B3,$AA,$C0,$EA,$55,$AC,$EA,$AC,$EA,$C0,$E9,$7D,$6C
        db      $EA,$AB,$3A,$C0,$E9,$FF,$6C,$EA,$AA,$CE,$C0,$E9,$FF,$6C,$EA,$AA
        db      $B3,$C0,$E9,$7D,$6C,$EA,$AA,$AC,$C0,$EA,$55,$AC,$E9,$56,$AB,$00
        db      $EA,$AA,$AC,$E5,$F5,$AA,$C0,$EA,$AA,$AC,$E7,$FD,$AA,$C0,$3A,$AA
        db      $AC,$E7,$FD,$AB,$00,$0E,$AA,$AC,$E5,$F5,$AC,$00,$03,$AA,$AC,$E9
        db      $56,$B0,$00,$00,$EA,$AC,$EA,$AA,$C0,$00,$00,$3A,$AC,$EA,$AB,$00
        db      $00,$00,$0E,$AC,$EA,$AC,$00,$00,$00,$03,$FC,$FF,$F0,$00,$00
REPLICATED_IMAGE_5674_END:
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$3A,$AA,$95,$6B,$00,$00
        db      $00,$3A,$AA,$5F,$5A,$C0,$00
        db      $03,$CE,$AA,$7F,$DA,$B0,$00
        db      $0E,$B3,$AA,$7F,$DA,$AC,$00
        db      $3A,$AC,$EA,$5F,$5A,$AB,$00
        db      $EA,$AB,$3A,$95,$6A,$AA,$C0
        db      $EA,$AA,$CE,$AA,$AA,$AA,$C0
        db      $EA,$AA,$B3,$AA,$AA,$AA,$C0
        db      $EA,$AA,$AC,$EA,$AA,$AA,$C0
        db      $EA,$AA,$AB,$3A,$AA,$AA,$C0
        db      $EA,$BF,$FF,$CF,$FF,$FF,$C0
        db      $EA,$B0,$00,$00,$00,$00,$00
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0
        db      $EA,$B3,$A9,$56,$AA,$AA,$C0
        db      $EA,$B3,$A5,$F5,$AA,$AA,$C0
        db      $3A,$B3,$A7,$FD,$AA,$AB,$00
        db      $0E,$B3,$A7,$FD,$AA,$AC,$00
        db      $03,$B3,$A5,$F5,$AA,$B0,$00
        db      $00,$F3,$A9,$56,$AA,$C0,$00
        db      $00,$33,$AA,$AA,$AB,$00,$00
        db      $00,$03,$AA,$AA,$AC,$00,$00
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $0C,$0C,$07,$19,$00,$03,$FF,$FF
        db      $F0,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$3A,$AA,$AA,$AB,$00
        db      $00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03,$AA,$AA,$AA,$AA,$C0,$00,$0F
        db      $FF,$FF,$EA,$AB,$3C,$00,$00,$00,$00,$EA,$AC,$EB,$00,$FF,$FF,$FC
        db      $EA,$B3,$AA,$C0,$EA,$AA,$AC,$EA,$CE,$AA,$C0,$EA,$AA,$AC,$EB,$3A
        db      $AA,$C0,$EA,$55,$AC,$EC,$EA,$AA,$C0,$E9,$7D,$6C,$F3,$AA,$AA,$C0
        db      $E9,$FF,$6C,$CE,$A5,$5A,$C0,$E9,$FF,$6C,$3A,$97,$D6,$C0,$E9,$7D
        db      $6C,$EA,$9F,$F6,$C0,$EA,$55,$AC,$EA,$9F,$F6,$C0,$EA,$AA,$AC,$EA
        db      $97,$D6,$C0,$EA,$AA,$AC,$EA,$A5,$5A,$C0,$3A,$AA,$AC,$EA,$AA,$AB
        db      $00,$0E,$AA,$AC,$EA,$AA,$AC,$00,$03,$AA,$AC,$EA,$AA,$B0,$00,$00
        db      $EA,$AC,$EA,$AA,$C0,$00,$00,$3A,$AC,$EA,$AB,$00,$00,$00,$0E,$AC
        db      $EA,$AC,$00,$00,$00,$03,$FC,$FF,$F0,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $00,$0E,$AA,$AA,$B0,$00,$00
        db      $00,$3A,$55,$AA,$B3,$00,$00
        db      $00,$E9,$7D,$6A,$B3,$C0,$00
        db      $03,$A9,$FF,$6A,$B3,$B0,$00
        db      $0E,$A9,$FF,$6A,$B3,$AC,$00
        db      $3A,$A9,$7D,$6A,$B3,$AB,$00
        db      $EA,$AA,$55,$AA,$B3,$AA,$C0
        db      $EA,$AA,$AA,$AA,$B3,$AA,$C0
        db      $FF,$FF,$FF,$FF,$F3,$AA,$C0
        db      $00,$00,$00,$00,$03,$AA,$C0
        db      $FF,$FF,$FF,$FF,$F3,$AA,$C0
        db      $EA,$AA,$AA,$AA,$B3,$AA,$C0
        db      $EA,$A9,$56,$AA,$B3,$AA,$C0
        db      $EA,$A5,$F5,$AA,$B3,$AA,$C0
        db      $EA,$A7,$FD,$AA,$CE,$AA,$C0
        db      $EA,$A7,$FD,$AB,$3A,$AA,$C0
        db      $EA,$A5,$F5,$AC,$EA,$AA,$C0
        db      $3A,$A9,$56,$B3,$AA,$AB,$00
        db      $0E,$AA,$AA,$CE,$AA,$AC,$00
        db      $03,$AA,$AB,$3A,$AA,$B0,$00
        db      $00,$EA,$AC,$EA,$AA,$C0,$00
        db      $00,$3A,$B3,$AA,$AB,$00,$00
        db      $00,$0E,$CE,$AA,$AC,$00,$00
        db      $00,$03,$3F,$FF,$F0,$00,$00
        db      $0C,$0C
        db      $07,$19,$00,$03,$FF,$F3,$F0,$00,$00,$00,$0E,$AA,$B3,$AC,$00,$00
        db      $00,$3A,$AA,$B3,$AB,$00,$00,$00,$EA,$AA,$B3,$AA,$C0,$00,$03,$AA
        db      $AA,$B3,$AA,$B0,$00,$0E,$AA,$AA,$B3,$AA,$AC,$00,$3A,$A9,$56,$B3
        db      $AA,$AB,$00,$EA,$A5,$F5,$B3,$A5,$5A,$C0,$3A,$A7,$FD,$B3,$97,$D6
        db      $C0,$CE,$A7,$FD,$B3,$9F,$F6,$C0,$F3,$A5,$F5,$B3,$9F,$F6,$C0,$EC
        db      $E9,$56,$B3,$97,$D6,$C0,$EB,$3A,$AA,$B3,$A5,$5A,$C0,$EA,$CE,$AA
        db      $B3,$AA,$AA,$C0,$EA,$B3,$AA,$B3,$AA,$AA,$C0,$EA,$AC,$EA,$B3,$AA
        db      $AA,$C0,$EA,$AB,$3A,$B3,$AA,$AA,$C0,$EA,$AA,$CF,$F3,$FF,$FF,$C0
        db      $3A,$AA,$B0,$00,$00,$00,$00,$0E,$AA,$AF,$FF,$FF,$FC,$00,$03,$AA
        db      $AA,$AA,$AA,$B0,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$00,$3A,$AA,$AA
        db      $AB,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$03,$FF,$FF,$F0,$00
        db      $00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 4 bytes/row = 16 pixels, 23 rows; 92 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_04:
        db      $05,$09,$04,$17    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FC
        db      $00,$0E,$AA,$B0
        db      $00,$3A,$AA,$C0
        db      $00,$EA,$AB,$00
        db      $03,$AA,$AC,$00
        db      $0E,$AA,$B0,$00
        db      $3A,$AA,$C0,$00
        db      $EA,$AB,$00,$00
        db      $EA,$AC,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $EA,$B0,$00,$00
        db      $3A,$B0,$00,$00
        db      $0E,$B0,$00,$00
        db      $03,$B0,$00,$00
        db      $00,$F0,$00,$00
        db      $00,$30,$00,$00
        db      $09,$09,$06,$0F,$C0,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00
        db      $00,$EC,$00,$00,$00,$00,$00,$EB,$00,$00,$00,$00,$00,$EA,$C0,$00
        db      $00,$00,$00,$EA,$B0,$00,$00,$00,$00,$EA,$AC,$00,$00,$00,$00,$EA
        db      $AB,$00,$00,$00,$00,$3A,$AA,$C0,$00,$00,$00,$0E,$AA,$BF,$FF,$FF
        db      $FC,$03,$AA,$AA,$AA,$AA,$B0,$00,$EA,$AA,$AA,$AA,$C0,$00,$3A,$AA
        db      $AA,$AB,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$03,$FF,$FF,$F0,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 5 bytes/row = 20 pixels, 13 rows; 65 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_05:
        db      $00,$0C,$05,$0D    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$3C,$00,$00
        db      $00,$00,$EB,$00,$00
        db      $00,$03,$AA,$C0,$00
        db      $00,$0E,$AA,$B0,$00
        db      $00,$3A,$AA,$AC,$00
        db      $00,$EA,$95,$6B,$00
        db      $03,$AA,$5F,$5A,$C0
        db      $0E,$AA,$7F,$DA,$B0
        db      $3A,$AA,$7F,$DA,$B0
        db      $EA,$AA,$5F,$5A,$B0
        db      $EA,$AA,$95,$6A,$B0
        db      $EA,$AA,$AA,$AA,$B0
        db      $FF,$FF,$FF,$FF,$F0
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 5 bytes/row = 20 pixels, 11 rows; 55 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_06:
        db      $00,$00,$05,$0B    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$F0
        db      $EA,$AA,$AA,$AA,$B0
        db      $EA,$55,$AA,$AA,$B0
        db      $E9,$7D,$6A,$AA,$B0
        db      $E9,$FF,$6A,$AA,$C0
        db      $E9,$FF,$6A,$AB,$00
        db      $E9,$7D,$6A,$AC,$00
        db      $EA,$55,$AA,$B0,$00
        db      $EA,$AA,$AA,$C0,$00
        db      $EA,$AA,$AB,$00,$00
        db      $FF,$FF,$FC,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_01:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FF,$FA,$AA,$AA,$AA,$B8
        db      $AA,$AA,$AA,$AA,$BA,$55,$AA,$AA,$B8
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8
        db      $AA,$AA,$AA,$A8,$B9,$FF,$6A,$AA,$B8
        db      $BF,$FF,$FF,$F8,$B9,$FF,$6A,$AA,$B8
        db      $BA,$AA,$AA,$B8,$B9,$7D,$6A,$AA,$B8
        db      $BA,$A9,$56,$B8,$BA,$55,$AA,$AA,$B8
        db      $BA,$A5,$F5,$B8,$BA,$AA,$AA,$AA,$B8
        db      $BA,$A7,$FD,$B8,$BF,$FF,$FF,$FF,$F8
        db      $BA,$A7,$FD,$B8,$AA,$AA,$AA,$AA,$A8
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00
        db      $BA,$A9,$56,$BA,$AA,$AA,$AA,$AA,$A8
        db      $BA,$AA,$AA,$BF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $0C,$11,$07,$23,$AA,$AA,$AA,$AA,$2A,$AA,$80,$BF
        db      $FF,$FF,$FE,$2F,$FF,$80,$BA,$AA,$AA,$AE,$2E,$AB,$80,$BA,$AA,$AA
        db      $AE,$2E,$AB,$80,$BA,$AA,$AA,$AE,$2E,$AB,$80,$BA,$AA,$AA,$AE,$2E
        db      $AB,$80,$BA,$AA,$55,$AE,$2E,$AB,$80,$BA,$A9,$7D,$6E,$2E,$AB,$80
        db      $BA,$A9,$FF,$6E,$2E,$AB,$80,$BA,$A9,$FF,$6E,$2E,$AB,$80,$BA,$A9
        db      $7D,$6E,$2E,$AB,$80,$BA,$AA,$55,$AE,$2E,$AB,$80,$BA,$AA,$AA,$AE
        db      $2E,$AB,$80,$BA,$AF,$FF,$FE,$2E,$AB,$80,$BA,$AE,$AA,$AA,$2E,$AB
        db      $80,$BA,$AE,$00,$00,$2E,$AB,$80,$BA,$AE,$2A,$AA,$AE,$AB,$80,$BA
        db      $AE,$2F,$FF,$FE,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE,$2E
        db      $95,$6A,$AB,$80,$BA,$AE,$2E,$5F,$5A,$AB,$80,$BA,$AE,$2E,$7F,$DA
        db      $AB,$80,$BA,$AE,$2E,$7F,$DA,$AB,$80,$BA,$AE,$2E,$5F,$5A,$AB,$80
        db      $BA,$AE,$2E,$95,$6A,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE
        db      $2E,$AA,$AA,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE,$2E,$AA
        db      $AA,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_02:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FE,$AA,$AA,$AA,$AA,$B8
        db      $AA,$AA,$AA,$AE,$AA,$AA,$AA,$AA,$B8
        db      $00,$00,$00,$2E,$AA,$AA,$AA,$AA,$B8
        db      $AA,$AA,$AA,$2E,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FE,$2E,$95,$6A,$AA,$AA,$B8
        db      $BA,$AA,$AE,$2E,$5F,$5A,$AA,$AA,$B8
        db      $BA,$55,$AE,$2E,$7F,$DA,$AA,$AA,$B8
        db      $B9,$7D,$6E,$2E,$7F,$DA,$AA,$AA,$B8
        db      $B9,$FF,$6E,$2E,$5F,$5A,$AA,$AA,$B8
        db      $B9,$FF,$6E,$2E,$95,$6A,$AA,$AA,$B8
        db      $B9,$7D,$6E,$2E,$AA,$AA,$AA,$AA,$B8
        db      $BA,$55,$AE,$2F,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AE,$2A,$AA,$AA,$AA,$AA,$A8
        db      $BA,$AA,$AE,$00,$00,$00,$00,$00,$00
        db      $BA,$AA,$AE,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BA,$AA,$AF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $0C
        db      $11,$07,$23,$AA,$AA,$AA,$AA,$A2,$AA,$80,$BF,$FF,$FF,$FF,$E2,$FF
        db      $80,$BA,$AA,$AA,$AA,$E2,$EB,$80,$BA,$AA,$A5,$5A,$E2,$EB,$80,$BA
        db      $AA,$97,$D6,$E2,$EB,$80,$BA,$AA,$9F,$F6,$E2,$EB,$80,$BA,$AA,$9F
        db      $F6,$E2,$EB,$80,$BA,$AA,$97,$D6,$E2,$EB,$80,$BA,$AA,$A5,$5A,$E2
        db      $EB,$80,$BA,$AA,$AA,$AA,$E2,$EB,$80,$BA,$BF,$FF,$FF,$E2,$EB,$80
        db      $BA,$BA,$AA,$AA,$A2,$EB,$80,$BA,$B8,$00,$00,$02,$EB,$80,$BA,$B8
        db      $AA,$AA,$AA,$EB,$80,$BA,$B8,$BF,$FF,$FF,$EB,$80,$BA,$B8,$BA,$AA
        db      $AA,$AB,$80,$BA,$B8,$BA,$55,$AA,$AB,$80,$BA,$B8,$B9,$7D,$6A,$AB
        db      $80,$BA,$B8,$B9,$FF,$6A,$AB,$80,$BA,$B8,$B9,$FF,$6A,$AB,$80,$BA
        db      $B8,$B9,$7D,$6A,$AB,$80,$BA,$B8,$BA,$55,$AA,$AB,$80,$BA,$B8,$BA
        db      $AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA
        db      $AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80
        db      $BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8
        db      $BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA
        db      $AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BF,$F8,$BF,$FF,$FF,$FF
        db      $80,$AA,$A8,$AA,$AA,$AA,$AA,$80
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 16 rows; 144 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_03:
        db      $10,$07,$09,$10    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FF,$FA,$AA,$AA,$AA,$B8
        db      $AA,$AA,$AA,$AA,$BA,$55,$AA,$AA,$B8
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8
        db      $00,$00,$00,$00,$B9,$FF,$6A,$AA,$B8
        db      $00,$00,$00,$00,$B9,$FF,$6A,$AA,$B8
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8
        db      $00,$00,$00,$00,$BA,$55,$AA,$AA,$B8
        db      $00,$00,$00,$00,$BA,$AA,$AA,$AA,$B8
        db      $00,$00,$00,$00,$BF,$FF,$FF,$FF,$F8
        db      $00,$00,$00,$00,$AA,$AA,$AA,$AA,$A8
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 16 rows; 144 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_04:
        db      $0E,$08,$09,$10    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$A8,$00,$00,$00,$00,$00
        db      $BF,$FF,$FF,$F8,$00,$00,$00,$00,$00
        db      $BA,$AA,$AA,$B8,$00,$00,$00,$00,$00
        db      $BA,$A9,$56,$B8,$00,$00,$00,$00,$00
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00
        db      $BA,$A7,$FD,$B8,$00,$00,$00,$00,$00
        db      $BA,$A7,$FD,$B8,$00,$00,$00,$00,$00
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00
        db      $BA,$A9,$56,$BA,$AA,$AA,$AA,$AA,$A8
        db      $BA,$AA,$AA,$BF,$FF,$FF,$FF,$FF,$F8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $07,$0E,$04,$23,$AA,$AA,$AA,$AA,$BF,$FF,$FF,$FE,$BA,$AA,$AA,$AE
        db      $BA,$AA,$AA,$AE,$BA,$AA,$AA,$AE,$BA,$AA,$AA,$AE,$BA,$AA,$55,$AE
        db      $BA,$A9,$7D,$6E,$BA,$A9,$FF,$6E,$BA,$A9,$FF,$6E,$BA,$A9,$7D,$6E
        db      $BA,$AA,$55,$AE,$BA,$AA,$AA,$AE,$BA,$AF,$FF,$FE,$BA,$AE,$AA,$AA
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BF,$FE,$00,$00,$AA,$AA,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$0F,$FF,$AF,$FC,$00,$00
        db      $00,$00,$03,$AC,$00,$00,$00
        db      $00,$FF,$F3,$AC,$FF,$C0,$00
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $FF,$EA,$B3,$FC,$EA,$FF,$C0
        db      $00,$EA,$B0,$00,$EA,$C0,$00
        db      $00,$3A,$BF,$FF,$EB,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
; Complete byte-identical image record: PPQ6:$685D (HAND_MEMORY_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6135:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00
        db      $0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$3F,$FF
        db      $00,$00,$00,$00,$00,$EA,$AB,$00,$00,$00,$00,$03,$AA,$AB,$30,$00
        db      $00,$00,$0E,$AA,$AB,$3C,$00,$00,$00,$3A,$AA,$AB,$3B,$00,$00,$00
        db      $EA,$FF,$FF,$3A,$C0,$00,$FF,$EA,$C0,$00,$3A,$FF,$C0,$D5,$EA,$CF
        db      $FF,$FA,$D5,$C0,$D5,$EA,$CE,$AA,$AA,$D5,$C0,$D5,$EA,$CE,$AA,$AA
        db      $D5,$C0,$FF,$EA,$CF,$FF,$FA,$FF,$C0,$00,$EA,$C0,$00,$3A,$C0,$00
        db      $00,$3A,$FF,$FF,$3B,$00,$00,$00,$0E,$AA,$AB,$3C,$00,$00,$00,$03
        db      $AA,$AB,$30,$00,$00,$00,$00,$EA,$AB,$00,$00,$00,$00,$00,$3F,$FF
        db      $00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00
        db      $00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00
REPLICATED_IMAGE_6135_END:
        db      $0E,$0F,$08,$1C,$00,$00,$00,$FF,$C0,$00
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$30,$00,$00,$D5,$C0,$00
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$03,$00,$03,$FF,$F0,$00
        db      $03,$00,$00,$00,$0E,$AA,$AC,$00,$30,$00,$C0,$C0,$3A,$AA,$AB,$00
        db      $00,$00,$0C,$00,$FF,$FA,$FF,$C3,$00,$FC,$00,$0C,$00,$3A,$C0,$00
        db      $0C,$00,$00,$33,$00,$3A,$C0,$30,$C0,$00,$00,$03,$00,$3A,$C0,$00
        db      $00,$00,$00,$00,$00,$3A,$C0,$00,$00,$00,$00,$0F,$FF,$3A,$CF,$FC
        db      $00,$00,$0F,$FE,$AB,$3A,$CE,$AF,$FC,$00,$0D,$5E,$AB,$3F,$CE,$AD
        db      $5C,$00,$0D,$5E,$AB,$00,$0E,$AD,$5C,$00,$0D,$5E,$AB,$00,$0E,$AD
        db      $5C,$00,$0F,$FE,$AB,$00,$0E,$AF,$FC,$00,$00,$0E,$AB,$00,$0E,$AC
        db      $00,$00,$00,$03,$AB,$FF,$FE,$B0,$00,$00,$00,$00,$EA,$AA,$AA,$C0
        db      $00,$00,$00,$00,$3A,$AA,$AB,$00,$00,$00,$00,$00,$0E,$AA,$AC,$00
        db      $00,$00,$00,$00,$03,$FF,$F0,$00,$00,$00,$00,$00,$00,$D5,$C0,$00
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$00,$00,$00,$D5,$C0,$00
        db      $00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$03,$FF,$AF,$F0,$00,$00
        db      $00,$00,$03,$AC,$00,$00,$00
        db      $00,$3F,$F3,$AC,$FF,$00,$00
        db      $00,$EA,$B3,$AC,$EA,$C0,$00
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $00,$EA,$B3,$FC,$EA,$C0,$00
        db      $00,$3A,$B0,$00,$EB,$00,$00
        db      $00,$0E,$BF,$FF,$EC,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $0D,$0F,$08
        db      $1C,$00,$00,$03,$FF,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00
        db      $00,$00,$00,$0F,$FF,$C0,$00,$00,$00,$00,$00,$3A,$AA,$B0,$00,$00
        db      $00,$C3,$00,$FF,$EB,$FC,$0C,$CC,$C0,$00,$30,$00,$EB,$00,$C0,$00
        db      $00,$03,$03,$00,$EB,$00,$03,$00,$00,$30,$30,$30,$EB,$0C,$30,$30
        db      $00,$00,$00,$00,$EB,$00,$00,$00,$00,$00,$0F,$FC,$EB,$3F,$C0,$00
        db      $00,$00,$3A,$AC,$EB,$3A,$B0,$00,$00,$3F,$FA,$AC,$EB,$3A,$BF,$F0
        db      $00,$35,$7A,$AC,$EB,$3A,$B5,$70,$00,$35,$7A,$AC,$FF,$3A,$B5,$70
        db      $00,$35,$7A,$AC,$00,$3A,$B5,$70,$00,$3F,$FA,$AC,$00,$3A,$BF,$F0
        db      $00,$00,$3A,$AC,$00,$3A,$B0,$00,$00,$00,$0E,$AC,$00,$3A,$C0,$00
        db      $00,$00,$03,$AF,$FF,$FB,$00,$00,$00,$00,$00,$EA,$AA,$AC,$00,$00
        db      $00,$00,$00,$3A,$AA,$B0,$00,$00,$00,$00,$00,$0F,$FF,$C0,$00,$00
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$FF,$00,$00,$00
        db      $00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$03,$FF,$AF,$F0,$00,$00
        db      $00,$00,$03,$AC,$00,$00,$00
        db      $00,$3F,$F3,$AC,$FF,$00,$00
        db      $00,$EA,$B3,$AC,$EA,$C0,$00
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $00,$EA,$B3,$FC,$EA,$C0,$00
        db      $00,$3A,$B0,$00,$EB,$00,$00
        db      $00,$0E,$BF,$FF,$EC,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0E,$AC,$00,$00,$00
        db      $00,$00,$0E,$AC,$00,$00,$00
        db      $00,$00,$0E,$AC,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00
        db      $00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D
        db      $5C,$00,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00,$EA,$AA,$C0
        db      $00,$00,$00,$03,$AA,$AA,$C0,$00,$00,$00,$0E,$AA,$AA,$CC,$00,$00
        db      $00,$3A,$AA,$AA,$CF,$00,$00,$00,$EB,$FF,$FF,$CE,$C0,$00,$FF,$EB
        db      $00,$00,$0E,$FF,$C0,$EA,$EB,$3F,$FF,$FE,$D5,$C0,$EA,$EB,$3A,$AA
        db      $AA,$D5,$C0,$EA,$EB,$3A,$AA,$AA,$D5,$C0,$FF,$EB,$3F,$FF,$FE,$FF
        db      $C0,$00,$EB,$00,$00,$0E,$C0,$00,$00,$3B,$FF,$FF,$CF,$00,$00,$00
        db      $0E,$AA,$AA,$CC,$00,$00,$00,$03,$AA,$AA,$C0,$00,$00,$00,$00,$EA
        db      $AA,$C0,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00,$0D,$5C,$00
        db      $00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00,$0C,$0F,$07,$1C,$00,$00,$0F,$FC,$00
        db      $00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00
        db      $EA,$AA,$C0,$0C,$00,$03,$03,$FF,$AF,$F0,$C0,$00,$00,$30,$03,$AC
        db      $0C,$3C,$00,$03,$C3,$03,$AC,$33,$00,$00,$00,$0C,$C3,$AC,$30,$00
        db      $00,$00,$00,$C3,$AC,$C0,$00,$00,$00,$3F,$F3,$AC,$FF,$00,$00,$00
        db      $EA,$B3,$AC,$EA,$C0,$00,$FF,$EA,$B3,$AC,$EA,$FF,$C0,$D5,$EA,$B3
        db      $AC,$EA,$D5,$C0,$D5,$EA,$B3,$FC,$EA,$D5,$C0,$D5,$EA,$B0,$00,$EA
        db      $D5,$C0,$FF,$EA,$B0,$00,$EA,$FF,$C0,$00,$EA,$B0,$00,$EA,$C0,$00
        db      $00,$3A,$B0,$00,$EB,$00,$00,$00,$0E,$BF,$FF,$EC,$00,$00,$00,$03
        db      $AA,$AA,$B0,$00,$00,$00,$00,$EA,$AA,$C0,$00,$00,$00,$00,$3F,$FF
        db      $00,$00,$00,$00,$00,$0E,$AC,$00,$00,$00,$00,$00,$0E,$AC,$00,$00
        db      $00,$00,$00,$0E,$AC,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 4 bytes/row = 16 pixels, 15 rows; 60 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_04:
        db      $05,$0E,$04,$0F    ; X reference, Y reference, source-byte width, height
        db      $00,$FF,$C0,$00
        db      $00,$D5,$C0,$00
        db      $00,$D5,$C0,$00
        db      $00,$D5,$C0,$00
        db      $03,$FF,$F0,$00
        db      $0E,$AA,$AC,$00
        db      $3A,$AA,$AB,$00
        db      $FF,$FA,$FF,$C0
        db      $00,$3A,$C0,$00
        db      $00,$3A,$C0,$00
        db      $00,$3A,$C0,$00
        db      $00,$3A,$C0,$00
        db      $00,$3A,$C0,$00
        db      $00,$3A,$C0,$00
        db      $00,$3F,$C0,$00
        db      $00
        db      $05,$04,$0D,$00,$03,$00,$00,$00,$03,$C0,$00,$00,$03,$B0,$00,$00
        db      $03,$AC,$00,$00,$03,$AF,$FC,$FF,$FF,$AD,$5C,$EA,$AA,$AD,$5C,$EA
        db      $AA,$AD,$5C,$FF,$FF,$AF,$FC,$00,$03,$AC,$00,$00,$03,$B0,$00,$00
        db      $03,$C0,$00,$00,$03,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 16 rows; 112 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_05:
        db      $09,$07,$07,$10    ; X reference, Y reference, source-byte width, height
        db      $00,$FF,$F0,$00,$FF,$C0,$00
        db      $FF,$EA,$B0,$00,$EA,$FF,$C0
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0
        db      $FF,$EA,$B0,$00,$EA,$FF,$C0
        db      $00,$EA,$B0,$00,$EA,$C0,$00
        db      $00,$3A,$BF,$FF,$EB,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $08,$09,$04,$19,$00
        db      $00,$0F,$FC,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00
        db      $00,$3F,$FF,$00,$00,$EA,$AB,$00,$03,$AA,$AB,$00,$0E,$AA,$AB,$00
        db      $3A,$AA,$AB,$00,$EA,$FF,$FF,$FF,$EA,$C0,$00,$D5,$EA,$C0,$00,$D5
        db      $EA,$C0,$00,$D5,$EA,$C0,$00,$FF,$EA,$C0,$00,$00,$EA,$C0,$00,$00
        db      $3A,$FF,$FF,$00,$0E,$AA,$AB,$00,$03,$AA,$AB,$00,$00,$EA,$AB,$00
        db      $00,$3F,$FF,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00
        db      $00,$0F,$FC,$04,$00,$89,$00,$03,$91,$66,$00,$03,$D1,$66,$C0,$03
        db      $91,$66,$C0,$03,$D1,$66,$00,$00,$E8,$67,$02,$00,$81,$04,$82,$60
        db      $04,$E8,$61,$00,$FF,$67,$02,$00,$81,$04,$CC,$62,$04,$7F,$63,$00
        db      $0B,$68,$02,$00,$81,$04,$63,$64,$04,$C9,$65,$00,$17,$68
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$FF,$F0,$F0,$00,$00
        db      $00,$0F,$FF,$C3,$FC,$00,$00
        db      $00,$3F,$FF,$0F,$FF,$00,$00
        db      $00,$FF,$FC,$3F,$7F,$C0,$00
        db      $03,$FF,$F0,$FD,$5F,$F0,$00
        db      $0F,$FF,$C3,$F5,$57,$FC,$00
        db      $0F,$FF,$0F,$D5,$55,$FC,$00
        db      $3F,$FC,$3F,$FF,$FF,$FF,$00
        db      $3F,$F0,$FF,$FF,$FF,$FF,$00
        db      $FF,$C0,$00,$00,$00,$FF,$C0
        db      $FF,$FF,$FF,$FF,$C3,$FF,$C0
        db      $FF,$FF,$FF,$FF,$0F,$FF,$C0
        db      $FF,$55,$57,$FC,$3F,$FF,$C0
        db      $FF,$D5,$5F,$F0,$FD,$FF,$C0
        db      $3F,$F5,$7F,$C3,$F5,$FF,$00
        db      $3F,$FD,$FF,$0F,$D5,$FF,$00
        db      $0F,$FF,$FC,$3F,$55,$FC,$00
        db      $0F,$FF,$F0,$FD,$55,$FC,$00
        db      $03,$FF,$C3,$F5,$55,$F0,$00
        db      $00,$FF,$0F,$FF,$FF,$C0,$00
        db      $00,$3C,$3F,$FF,$FF,$00,$00
        db      $00,$00,$FF,$FF,$FC,$00,$00
        db      $00,$03,$FF,$FF,$C0,$00,$00
        db      $00,$00,$3F,$FC,$00,$00,$00
        db      $0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FF,$FF
        db      $C0,$00,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$3F,$FF,$FF,$FF,$00
        db      $00,$00,$FF,$FD,$FF,$FF,$C0,$00,$03,$FF,$F5,$F3,$FF,$F0,$00,$03
        db      $FF,$D5,$F0,$FF,$FC,$00,$30,$FF,$55,$F0,$3F,$FC,$00,$3C,$3F,$D5
        db      $F3,$0F,$FF,$00,$FF,$0F,$F5,$F3,$C3,$FF,$00,$FF,$C3,$FD,$F3,$F0
        db      $FF,$C0,$FF,$F0,$FF,$F3,$FC,$3F,$C0,$FF,$FC,$3F,$F3,$FF,$0F,$C0
        db      $FF,$FF,$0F,$F3,$DF,$C3,$C0,$FF,$DF,$C3,$F3,$D7,$F0,$C0,$3F,$D7
        db      $F0,$F3,$D5,$FC,$00,$3F,$D5,$FC,$33,$D5,$7F,$00,$0F,$D5,$7F,$03
        db      $D5,$FF,$00,$0F,$D5,$5F,$C3,$D7,$FC,$00,$03,$D5,$57,$F3,$DF,$F0
        db      $00,$00,$FF,$FF,$FF,$FF,$C0,$00,$00,$3F,$FF,$FF,$FF,$00,$00,$00
        db      $0F,$FF,$FF,$FC,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$0F
        db      $FC,$00,$00,$00,$10,$0B,$08,$18,$00,$00,$0F,$FC,$00,$03,$C0,$00
        db      $00,$00,$FF,$F0,$00,$0F,$F0,$00,$00,$0F,$FF,$C0,$00,$3F,$FC,$00
        db      $00,$3F,$FF,$00,$00,$FD,$FF,$00,$00,$FF,$FC,$00,$03,$F5,$7F,$C0
        db      $03,$FF,$F0,$00,$0F,$D5,$5F,$F0,$0F,$FF,$C0,$00,$3F,$55,$57,$F0
        db      $0F,$FF,$00,$00,$FF,$FF,$FF,$FC,$3F,$FC,$00,$03,$FF,$FF,$FF,$FC
        db      $3F,$F0,$00,$00,$00,$00,$03,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FF
        db      $FF,$FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$FF,$FF,$00,$00,$FF,$FF
        db      $FF,$55,$57,$FC,$00,$03,$F7,$FF,$FF,$D5,$5F,$F0,$00,$0F,$D7,$FC
        db      $3F,$F5,$7F,$C0,$00,$3F,$57,$FC,$3F,$FD,$FF,$00,$00,$FD,$57,$F0
        db      $0F,$FF,$FC,$00,$03,$F5,$57,$F0,$0F,$FF,$F0,$00,$0F,$D5,$57,$C0
        db      $03,$FF,$C0,$00,$3F,$FF,$FF,$00,$00,$FF,$00,$00,$FF,$FF,$FC,$00
        db      $00,$3C,$00,$03,$FF,$FF,$F0,$00,$00,$00,$00,$0F,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$FF,$F0,$00,$00,$0C,$10,$06,$20,$00,$00,$3F,$F0
        db      $00,$00,$00,$03,$FF,$FF,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$FF
        db      $FF,$FF,$FC,$00,$03,$FF,$F7,$FF,$FF,$00,$0F,$FF,$D7,$CF,$FF,$C0
        db      $0F,$FF,$57,$C3,$FF,$F0,$03,$FD,$57,$C0,$FF,$F0,$00,$FF,$57,$C0
        db      $3F,$FC,$00,$3F,$D7,$C0,$0F,$FC,$00,$0F,$F7,$C0,$03,$FF,$00,$03
        db      $FF,$C0,$00,$FF,$00,$00,$FF,$C0,$00,$3F,$00,$00,$3F,$C0,$00,$0F
        db      $30,$00,$0F,$C0,$00,$03,$3C,$00,$03,$C3,$00,$00,$FF,$00,$00,$C3
        db      $C0,$00,$FF,$C0,$00,$03,$F0,$00,$FF,$F0,$00,$03,$FC,$00,$FF,$FC
        db      $00,$03,$FF,$00,$FF,$FF,$00,$03,$DF,$C0,$FF,$DF,$C0,$03,$D7,$F0
        db      $3F,$D7,$F0,$03,$D5,$FC,$3F,$D5,$FC,$03,$D5,$7F,$0F,$D5,$7F,$03
        db      $D5,$FF,$0F,$D5,$5F,$C3,$D7,$FC,$03,$D5,$57,$F3,$DF,$F0,$00,$FF
        db      $FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00
        db      $00,$00,$FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$FF,$F0,$F0,$00,$00
        db      $00,$0F,$FF,$C3,$FC,$00,$00
        db      $00,$3F,$FF,$0F,$FF,$00,$00
        db      $00,$FF,$FC,$3F,$7F,$C0,$00
        db      $03,$FF,$F0,$FD,$5F,$F0,$00
        db      $0F,$FF,$C3,$F5,$57,$FC,$00
        db      $0F,$FF,$0F,$D5,$55,$FC,$00
        db      $3F,$FC,$3F,$FF,$FF,$FF,$00
        db      $3F,$F0,$FF,$FF,$FF,$FF,$00
        db      $FF,$C0,$00,$00,$00,$FF,$C0
        db      $FF,$FF,$FF,$FF,$C3,$FF,$C0
        db      $FF,$FF,$FF,$FF,$0F,$DF,$C0
        db      $FF,$55,$57,$FC,$3F,$5F,$C0
        db      $FF,$D5,$5F,$F0,$FD,$5F,$C0
        db      $3F,$F5,$7F,$C3,$F5,$5F,$00
        db      $3F,$FD,$FF,$0F,$D5,$5F,$00
        db      $0F,$FF,$FC,$3F,$FF,$FC,$00
        db      $0F,$FF,$F0,$FD,$FF,$FC,$00
        db      $03,$FF,$C3,$F5,$FF,$F0,$00
        db      $00,$FF,$0F,$D5,$FF,$C0,$00
        db      $00,$3C,$3F,$55,$FF,$00,$00
        db      $00,$00,$FD,$55,$FC,$00,$00
        db      $00,$03,$FF,$FF,$C0,$00,$00
        db      $00,$00,$3F,$FC,$00,$00,$00
        db      $0C
        db      $0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FF,$FF,$C0,$00
        db      $00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$3F,$FF,$FF,$FF,$00,$00,$00
        db      $FF,$FD,$FF,$FF,$C0,$00,$03,$FF,$F5,$F3,$FF,$F0,$00,$03,$FF,$D5
        db      $F0,$FF,$FC,$00,$30,$FF,$55,$F0,$3F,$FC,$00,$3C,$3F,$D5,$F3,$0F
        db      $FF,$00,$FF,$0F,$F5,$F3,$C3,$FF,$00,$FF,$C3,$FD,$F3,$F0,$FF,$C0
        db      $F7,$F0,$FF,$F3,$FC,$3F,$C0,$F5,$FC,$3F,$F3,$FF,$0F,$C0,$F5,$7F
        db      $0F,$F3,$DF,$C3,$C0,$F5,$5F,$C3,$F3,$D7,$F0,$C0,$35,$57,$F0,$F3
        db      $D5,$FC,$00,$3F,$FF,$FC,$33,$D5,$7F,$00,$0F,$FF,$7F,$03,$D5,$FF
        db      $00,$0F,$FF,$5F,$C3,$D7,$FC,$00,$03,$FF,$57,$F3,$DF,$F0,$00,$00
        db      $FF,$55,$FF,$FF,$C0,$00,$00,$3F,$55,$7F,$FF,$00,$00,$00,$0F,$FF
        db      $FF,$FC,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FC,$00
        db      $00,$00,$10,$0B,$08,$18,$00,$00,$0F,$FC,$00,$03,$C0,$00,$00,$00
        db      $FF,$F0,$00,$0F,$F0,$00,$00,$0F,$FF,$C0,$00,$3F,$FC,$00,$00,$3F
        db      $FF,$00,$00,$FD,$FF,$00,$00,$FF,$FC,$00,$03,$F5,$7F,$C0,$03,$FF
        db      $F0,$00,$0F,$D5,$5F,$F0,$0F,$FF,$C0,$00,$3F,$55,$57,$F0,$0F,$FF
        db      $00,$00,$FF,$FF,$FF,$FC,$3F,$FC,$00,$03,$FF,$FF,$FF,$FC,$3F,$F0
        db      $00,$00,$00,$00,$03,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FF,$FF,$FF
        db      $FF,$FF,$C0,$00,$3F,$7F,$FF,$FF,$FF,$FF,$00,$00,$FD,$7F,$FF,$55
        db      $57,$FC,$00,$03,$F5,$7F,$FF,$D5,$5F,$F0,$00,$0F,$D5,$7C,$3F,$F5
        db      $7F,$C0,$00,$3F,$55,$7C,$3F,$FD,$FF,$00,$00,$FF,$FF,$F0,$0F,$FF
        db      $FC,$00,$03,$F7,$FF,$F0,$0F,$FF,$F0,$00,$0F,$D7,$FF,$C0,$03,$FF
        db      $C0,$00,$3F,$57,$FF,$00,$00,$FF,$00,$00,$FD,$57,$FC,$00,$00,$3C
        db      $00,$03,$F5,$57,$F0,$00,$00,$00,$00,$0F,$FF,$FF,$00,$00,$00,$00
        db      $00,$00,$FF,$F0,$00,$00,$0C,$10,$06,$20,$00,$00,$3F,$F0,$00,$00
        db      $00,$03,$FF,$FF,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$FF,$FF,$FF
        db      $FC,$00,$03,$FF,$F7,$FF,$FF,$00,$0F,$FF,$D7,$CF,$FF,$C0,$0F,$FF
        db      $57,$C3,$FF,$F0,$03,$FD,$57,$C0,$FF,$F0,$00,$FF,$57,$C0,$3F,$FC
        db      $00,$3F,$D7,$C0,$0F,$FC,$00,$0F,$F7,$C0,$03,$FF,$00,$03,$FF,$C0
        db      $00,$FF,$00,$00,$FF,$C0,$00,$3F,$00,$00,$3F,$C0,$00,$0F,$30,$00
        db      $0F,$C0,$00,$03,$3C,$00,$03,$C3,$00,$00,$FF,$00,$00,$C3,$C0,$00
        db      $FF,$C0,$00,$03,$F0,$00,$F7,$F0,$00,$03,$FC,$00,$F5,$FC,$00,$03
        db      $FF,$00,$F5,$7F,$00,$03,$DF,$C0,$F5,$5F,$C0,$03,$D7,$F0,$35,$57
        db      $F0,$03,$D5,$FC,$3F,$FF,$FC,$03,$D5,$7F,$0F,$FF,$7F,$03,$D5,$FF
        db      $0F,$FF,$5F,$C3,$D7,$FC,$03,$FF,$57,$F3,$DF,$F0,$00,$FF,$55,$FF
        db      $FF,$C0,$00,$3F,$55,$7F,$FF,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00
        db      $FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 5 bytes/row = 20 pixels, 22 rows; 110 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_03:
        db      $09,$02,$05,$16    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00
        db      $00,$00,$FF,$F0,$00
        db      $00,$0F,$FF,$C0,$00
        db      $00,$3F,$FF,$00,$00
        db      $00,$FF,$FC,$00,$00
        db      $03,$FF,$F0,$00,$00
        db      $0F,$FF,$C0,$00,$00
        db      $0F,$FF,$00,$00,$00
        db      $3F,$FC,$00,$00,$00
        db      $3F,$F0,$00,$00,$00
        db      $FF,$C0,$00,$00,$00
        db      $FF,$FF,$FF,$FF,$C0
        db      $FF,$FF,$FF,$FF,$00
        db      $FF,$55,$57,$FC,$00
        db      $FF,$D5,$5F,$F0,$00
        db      $3F,$F5,$7F,$C0,$00
        db      $3F,$FD,$FF,$00,$00
        db      $0F,$FF,$FC,$00,$00
        db      $0F,$FF,$F0,$00,$00
        db      $03,$FF,$C0,$00,$00
        db      $00,$FF,$00,$00,$00
        db      $00,$3C,$00,$00,$00
        db      $02,$06,$06,$11
        db      $00,$00,$03,$00,$00,$00,$00,$00,$03,$C0,$00,$00,$C0,$00,$03,$F0
        db      $00,$00,$F0,$00,$03,$FC,$00,$00,$FC,$00,$03,$FF,$00,$00,$FF,$00
        db      $03,$FF,$C0,$00,$FF,$C0,$03,$DF,$F0,$00,$3F,$F0,$03,$D7,$FC,$00
        db      $3F,$FC,$03,$D5,$FF,$00,$0F,$FF,$03,$D5,$7F,$C0,$0F,$FF,$C3,$D5
        db      $FF,$F0,$03,$FF,$F3,$D7,$FF,$F0,$00,$FF,$FF,$DF,$FF,$C0,$00,$3F
        db      $FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$FF,$FF,$C0,$00
        db      $00,$00,$0F,$FC,$00,$00,$13,$09,$06,$11,$00,$03,$FF,$00,$00,$00
        db      $00,$3F,$FF,$F0,$00,$00,$03,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FF
        db      $C0,$00,$3F,$FF,$7F,$FF,$F0,$00,$FF,$FD,$7C,$FF,$FC,$00,$FF,$F5
        db      $7C,$3F,$FF,$00,$3F,$D5,$7C,$0F,$FF,$00,$0F,$F5,$7C,$03,$FF,$C0
        db      $03,$FD,$7C,$00,$FF,$C0,$00,$FF,$7C,$00,$3F,$F0,$00,$3F,$FC,$00
        db      $0F,$F0,$00,$0F,$FC,$00,$03,$F0,$00,$03,$FC,$00,$00,$F0,$00,$00
        db      $FC,$00,$00,$30,$00,$00,$3C,$00,$00,$00,$00,$00,$0C,$00,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 5 bytes/row = 20 pixels, 24 rows; 120 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_04:
        db      $0C,$0D,$05,$18    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$3C,$00,$00
        db      $00,$00,$FF,$00,$00
        db      $00,$03,$FF,$C0,$00
        db      $00,$0F,$DF,$F0,$00
        db      $00,$3F,$57,$FC,$00
        db      $00,$FD,$55,$FF,$00
        db      $03,$F5,$55,$7F,$00
        db      $0F,$FF,$FF,$FF,$C0
        db      $3F,$FF,$FF,$FF,$C0
        db      $00,$00,$00,$3F,$F0
        db      $00,$00,$00,$FF,$F0
        db      $00,$00,$03,$FF,$F0
        db      $00,$00,$0F,$FF,$F0
        db      $00,$00,$3F,$7F,$F0
        db      $00,$00,$FD,$7F,$C0
        db      $00,$03,$F5,$7F,$C0
        db      $00,$0F,$D5,$7F,$00
        db      $00,$3F,$55,$7F,$00
        db      $00,$FD,$55,$7C,$00
        db      $03,$FF,$FF,$F0,$00
        db      $0F,$FF,$FF,$C0,$00
        db      $3F,$FF,$FF,$00,$00
        db      $FF,$FF,$F0,$00,$00
        db      $0F,$FF,$00,$00,$00
        db      $0A,$0C,$06,$12
        db      $30,$00,$00,$00,$00,$00,$3C,$00,$00,$03,$00,$00,$FF,$00,$00,$03
        db      $C0,$00,$FF,$C0,$00,$03,$F0,$00,$FF,$F0,$00,$03,$FC,$00,$FF,$FC
        db      $00,$03,$FF,$00,$FF,$FF,$00,$03,$DF,$C0,$FF,$DF,$C0,$03,$D7,$F0
        db      $3F,$D7,$F0,$03,$D5,$FC,$3F,$D5,$FC,$03,$D5,$7F,$0F,$D5,$7F,$03
        db      $D5,$FF,$0F,$D5,$5F,$C3,$D7,$FC,$03,$D5,$57,$F3,$DF,$F0,$00,$FF
        db      $FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00
        db      $00,$00,$FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00,$04,$00,$89,$00
        db      $04,$FC,$6D,$00,$04,$D8,$6E,$C0,$04,$FC,$6D,$C0,$04,$D8,$6E,$00
        db      $00,$31,$70,$02,$00,$81,$03,$20,$68,$04,$86,$69,$00,$48,$70,$02
        db      $00,$81,$04,$0E,$6B,$05,$74,$6C,$00,$54,$70,$00,$00,$90,$0A,$00
        db      $FD,$FF,$40,$06,$00,$00,$24,$15,$00,$E6,$FF,$70,$02,$08,$FD,$00
        db      $00,$F0,$1A,$00,$0B,$00,$80,$03,$70,$01,$00,$00,$C0,$00,$00,$1D
        db      $00,$00,$00,$C0,$03,$00,$00,$94,$E7,$FF,$0D,$00,$B8,$FC,$C0,$01
        db      $00,$00,$88,$DA,$FF,$08,$00,$40,$FC,$C0,$00,$00,$00,$42,$FD,$FF
        db      $BF,$FF,$D0,$FF,$18,$FC,$00,$00,$00,$90,$AA,$FF,$BA,$FF,$80,$02
        db      $00,$00,$FA,$9F,$00,$16,$00,$A0,$04,$B0,$00,$00,$00,$87,$AE,$FF
        db      $0F,$00,$68,$FB,$C8,$00,$00,$00,$00,$90,$AA,$FF,$0A,$00,$80,$03
        db      $00,$00,$FC,$A6,$00,$0E,$00,$A8,$04,$70,$00,$00,$00,$74,$7B,$FF
        db      $D9,$FF,$88,$FB,$A8,$FE,$00,$00,$10,$2C,$00,$EE,$FF,$50,$04,$38
        db      $FE,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$C0,$03,$00,$00,$E2,$2C,$00
        db      $27,$00,$74,$03,$20,$03,$00,$00,$42,$FC,$FF,$B0,$FF,$C4,$FF,$54
        db      $FB,$00,$00,$E0,$26,$00,$26,$00,$4C,$03,$4C,$03,$00,$C9,$70,$F4
        db      $70,$A9,$70,$1E,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65
        db      $20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72
        db      $65,$3F,$00,$00,$90,$1B,$00,$E1,$FF,$40,$02,$00,$00,$40,$00,$00
        db      $CC,$FF,$00,$00,$18,$FC,$00,$00,$9F,$F0,$FF,$0F,$00,$30,$FD,$B0
        db      $02,$01,$00,$00,$51,$F7,$FF,$EB,$FF,$70,$FE,$70,$FC,$00,$00,$00
        db      $90,$22,$00,$DF,$FF,$40,$02,$00,$00,$40,$00,$00,$CC,$FF,$00,$00
        db      $B8,$FB,$00,$00,$D8,$0E,$00,$15,$00,$58,$02,$88,$03,$01,$00,$00
        db      $31,$09,$00,$E6,$FF,$88,$01,$08,$FC,$00

COMPLETE_FIGURE_A_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $7125
        dw      XT_LIT
        dw      $711F
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $FFF4
        dw      XT_LIT
        dw      $FFE1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5315
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $705D
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $53EA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      PPQ9_SHARED_SETUP_THREAD
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $5586
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $53EA
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $FFFB
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4DE5
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $559D
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $4DE5
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $FFF7
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $CF,$99,$15,$09,$01,$E7,$F6,$3A,$05,$14,$1F,$A8,$1E,$09
        db      $01,$15,$53,$B4,$1C,$09,$01,$44,$71,$D4,$24,$37,$23,$09,$01,$7D
        db      $53,$B4,$1C,$37,$23,$02,$23,$FD,$00,$CF,$99,$15,$D5,$4B,$14,$1F
        db      $A8,$1E,$09,$01,$EA,$53,$B4,$1C,$09,$01,$70,$71,$D4,$24,$37,$23
        db      $09,$01,$52,$54,$B4,$1C,$37,$23,$02,$23,$FD,$00,$02,$44,$72,$6B
        db      $72

COMPLETE_FIGURE_A_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5017
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $728E
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5196
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $728E
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_A_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_A_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_A_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_A_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 3, 4, 7.
COMPLETE_FIGURE_A_T0_3_4_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_A_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$50,$00,$F6,$FF,$40,$05
        db      $00,$00,$8A,$CB,$FF,$0D,$00,$40,$FC,$F0,$00,$00,$00,$A0,$F5,$FF
        db      $0B,$00,$50,$FD,$B0,$02,$00,$00,$CA,$04,$00,$10,$00,$E8,$00,$A8
        db      $03,$00,$00,$FD,$10,$00,$01,$00,$C0,$03,$40,$00,$00,$00,$3E,$03
        db      $00,$C5,$FF,$30,$00,$18,$FC,$00,$00,$00,$90,$AA,$FF,$0A,$00,$C0
        db      $03,$00,$00,$0C,$58,$00,$E6,$FF,$B0,$03,$E8,$FE,$00,$00,$70,$CA
        db      $FF,$E9,$FF,$78,$FC,$88,$FE,$00,$00,$00,$5F,$00,$00,$00,$E8,$03
        db      $00,$00,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$C0,$03,$00,$00,$EE,$4F
        db      $00,$25,$00,$80,$03,$A8,$01,$00,$00,$59,$E5,$FF,$D9,$FF,$C8,$FD
        db      $D0,$FC,$00,$00,$03,$4D,$00,$FA,$FF,$E0,$03,$B8,$FF,$00,$00,$00
        db      $90,$AA,$FF,$BA,$FF,$C0,$03,$00,$00,$E4,$53,$00,$44,$00,$00,$03
        db      $78,$02,$00,$00,$55,$DF,$FF,$C5,$FF,$18,$FE,$A0,$FC,$00,$00,$F5
        db      $4E,$00,$16,$00,$C0,$03,$08,$01,$00,$58,$73,$83,$73,$AE,$73,$1F
        db      $77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D
        db      $70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$20

COMPLETE_FIGURE_B_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $73DF
        dw      XT_LIT
        dw      $73D9
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $32
        dw      XT_LIT
        dw      $FFD8
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6F42
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $7317
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $6DFC
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $702E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFE4
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6DFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6820
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      COMPLETE_FIGURE_B_CORRECT_THREAD
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $7045
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $2B
        dw      XT_LIT
        dw      $FFDA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6820
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6B0E
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_B_DIST_THREAD
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFDA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7051
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $6820
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_B_DIST_THREAD
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFDA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7045
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_B_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_B_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_B_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_B_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 1, 2, 5, 6.
COMPLETE_FIGURE_B_T0_1_2_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_B_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$3C,$00,$EE,$FF,$80,$08
        db      $00,$00,$00,$0A,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$E4,$0A,$00
        db      $08,$00,$00,$03,$78,$02,$00,$00,$C2,$01,$00,$10,$00,$30,$00,$E8
        db      $03,$00,$00,$92,$F1,$FF,$07,$00,$80,$FC,$A8,$01,$00,$00,$7E,$E9
        db      $FF,$FF,$FF,$18,$FC,$D0,$FF,$00,$00,$5E,$F8,$FF,$F7,$FF,$68,$FD
        db      $20,$FD,$00,$00,$55,$FC,$FF,$F9,$FF,$18,$FE,$A0,$FC,$00,$00,$4A
        db      $F9,$FF,$E4,$FF,$10,$FF,$38,$FC,$00,$00,$00,$90,$B0,$FF,$0A,$00
        db      $40,$01,$00,$00,$0E,$6A,$00,$D9,$FF,$90,$02,$18,$FF,$00,$00,$00
        db      $90,$B0,$FF,$E2,$FF,$80,$01,$00,$00,$FF,$70,$00,$01,$00,$BC,$02
        db      $10,$00,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$40,$01,$00,$00,$F1,$6A
        db      $00,$29,$00,$8C,$02,$F8,$00,$00,$00,$00,$90,$F7,$FF,$E3,$FF,$00
        db      $09,$32,$00,$D1,$0E,$00,$1F,$00,$C0,$04,$B4,$0A,$00,$00,$F0,$1F
        db      $00,$0D,$00,$D4,$0A,$78,$04,$00,$00,$10,$23,$00,$F2,$FF,$D0,$0A
        db      $88,$FB,$00,$00,$31,$0B,$00,$E4,$FF,$30,$04,$18,$F5,$00,$00,$4F
        db      $F4,$FF,$E1,$FF,$D0,$FB,$18,$F5,$00,$00,$71,$DE,$FF,$F3,$FF,$18
        db      $F5,$D0,$FB,$00,$00,$8E,$DA,$FF,$0E,$00,$FC,$F4,$EC,$03,$00,$00
        db      $AF,$EC,$FF,$2D,$00,$40,$FB,$B0,$0A,$00,$00,$C9,$09,$00,$28,$00
        db      $8C,$02,$68,$0B,$00,$B6,$75,$CB,$75,$E0,$75,$1F,$77,$68,$69,$63
        db      $68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74
        db      $65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$20

COMPLETE_FIGURE_C_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $7668
        dw      XT_LIT
        dw      $7662
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $17
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6709
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $7554
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $6691
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $67E5
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $6691
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $19
        dw      XT_LIT
        dw      $FFE1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_C_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6082
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_C_CORRECT_THREAD
        dw      XT_LITbyte
        db      $04
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_LIT
        dw      $67FC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $6082
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $1A
        dw      XT_LIT
        dw      $FFE3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_C_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $62CC
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6808
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $75F5
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      COMPLETE_FIGURE_C_DIST_THREAD
        dw      XT_LIT
        dw      $62CC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_C_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6463
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6814
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $75F5
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      COMPLETE_FIGURE_C_DIST_THREAD
        dw      XT_LIT
        dw      $6463
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_C_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_C_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_C_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_C_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_C_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 1, 5, 6.
COMPLETE_FIGURE_C_T0_1_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_C_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$57,$00,$ED,$FF,$40,$05
        db      $00,$00,$8B,$C1,$FF,$11,$00,$80,$F8,$10,$02,$00,$00,$7E,$ED,$FF
        db      $FF,$FF,$30,$F8,$A0,$FF,$00,$00,$6A,$EC,$FF,$F4,$FF,$70,$F9,$10
        db      $FC,$00,$00,$4E,$F6,$FF,$E4,$FF,$70,$FD,$D0,$F8,$00,$00,$29,$09
        db      $00,$F2,$FF,$20,$04,$80,$F9,$01,$00,$00,$00,$52,$00,$00,$00,$E0
        db      $03,$00,$00,$00,$00,$00,$90,$1D,$00,$CC,$FF,$00,$03,$1E,$00,$3C
        db      $03,$00,$E0,$FF,$C0,$00,$40,$F8,$00,$00,$E2,$14,$00,$12,$00,$C0
        db      $05,$30,$05,$00,$00,$23,$0D,$00,$EC,$FF,$10,$05,$20,$FA,$00,$00
        db      $00,$90,$AA,$FF,$0A,$00,$80,$03,$00,$00,$00,$8E,$00,$00,$00,$D0
        db      $07,$00,$00,$00,$00,$62,$BB,$FF,$C0,$FF,$40,$FA,$D0,$FA,$00,$00
        db      $FF,$50,$00,$01,$00,$D0,$07,$20,$00,$00,$00,$00,$90,$B4,$FF,$E2
        db      $FF,$C0,$03,$00,$00,$F0,$56,$00,$24,$00,$30,$07,$F0,$02,$00,$00
        db      $4E,$EA,$FF,$C5,$FF,$70,$FD,$B0,$F8,$00,$00,$FF,$51,$00,$01,$00
        db      $D0,$07,$20,$00,$00,$00,$00,$90,$AA,$FF,$BA,$FF,$00,$03,$00,$00
        db      $EE,$61,$00,$2F,$00,$58,$06,$FC,$02,$00,$00,$58,$E5,$FF,$D7,$FF
        db      $1C,$FC,$28,$FA,$00,$00,$FA,$55,$00,$0D,$00,$F0,$06,$08,$01,$00
        db      $43,$78,$6E,$78,$99,$78,$1F,$77,$68,$69,$63,$68,$20,$69,$73,$20
        db      $74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69
        db      $67,$75,$72,$65,$3F,$20,$04,$00,$89,$00,$03,$5E,$5F,$00,$03,$F2
        db      $5F,$C0,$03,$5E,$5F,$C0,$03,$F2,$5F,$00,$00,$ED,$78

COMPLETE_FIGURE_D_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $78CA
        dw      XT_LIT
        dw      $78C4
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $44
        dw      XT_LIT
        dw      $FFD1
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5ECA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $77CB
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $5F5E
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      PPQ9_SHARED_SETUP_THREAD
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $78EA
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $5F5E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $42
        dw      XT_LIT
        dw      $FFC7
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $02,$00,$81,$04,$31,$5B,$04,$16,$5C,$00
        db      $6D,$79

COMPLETE_FIGURE_D_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5B31
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $796A
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $45
        dw      XT_LIT
        dw      $FFCC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5B31
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
        db      $02,$00,$81,$04,$EC,$5C,$04,$D1,$5D,$00,$B7,$79

COMPLETE_FIGURE_D_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5CEC
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_D_DIST_THREAD_4
        dw      XT_LIT
        dw      $79B4
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $7818
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LIT
        dw      $5B31
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_D_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_LIT
        dw      $5B31
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_D_DIST_THREAD_4
        dw      XT_LIT
        dw      $796A
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $7818
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LIT
        dw      $5B31
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_D_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_D_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_D_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_D_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_D_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 1, 2, 5, 6.
COMPLETE_FIGURE_D_T0_1_2_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_D_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$3C,$00,$F1,$FF,$C0,$01
        db      $00,$00,$48,$F7,$FF,$D0,$FF,$40,$FF,$30,$FC,$00,$00,$00,$90,$4F
        db      $00,$E9,$FF,$00,$01,$00,$00,$56,$E6,$FF,$D5,$FF,$00,$FE,$A8,$FC
        db      $00,$00,$00,$90,$14,$00,$F2,$FF,$C0,$01,$00,$00,$2A,$21,$00,$CA
        db      $FF,$00,$02,$A8,$FC,$00,$00,$00,$90,$0B,$00,$C1,$FF,$40,$03,$00
        db      $00,$50,$F9,$FF,$EF,$FF,$88,$FE,$78,$FC,$00,$00,$9C,$F6,$FF,$08
        db      $00,$10,$FD,$68,$02,$00,$00,$59,$F4,$FF,$EB,$FF,$D0,$FD,$E0,$FC
        db      $00,$00,$00,$90,$0D,$00,$BE,$FF,$00,$03,$00,$00,$33,$09,$00,$E5
        db      $FF,$38,$01,$50,$FC,$00,$00,$E5,$0E,$00,$0B,$00,$10,$03,$60,$02
        db      $00,$00,$1E,$0D,$00,$F0,$FF,$E0,$02,$68,$FD,$00,$00,$00,$90,$0D
        db      $00,$BC,$FF,$00,$01,$00,$00,$3B,$02,$00,$EC,$FF,$78,$00,$20,$FC
        db      $00,$00,$00,$90,$AA,$FF,$0A,$00,$40,$03,$00,$00,$06,$34,$00,$F8
        db      $FF,$DC,$03,$6C,$FF,$00,$00,$13,$36,$00,$E5,$FF,$7C,$03,$40,$FE
        db      $00,$00,$22,$25,$00,$D7,$FF,$9C,$02,$1C,$FD,$00,$00,$00,$90,$AA
        db      $FF,$E2,$FF,$C0,$02,$00,$00,$02,$3C,$00,$FE,$FF,$E8,$03,$D0,$FF
        db      $00,$00,$10,$54,$00,$DE,$FF,$9C,$03,$84,$FE,$00,$00,$00,$90,$AA
        db      $FF,$BA,$FF,$80,$02,$00,$00,$FA,$60,$00,$0E,$00,$DC,$03,$94,$00
        db      $00,$00,$08,$30,$00,$F6,$FF,$D4,$03,$40,$FF,$00,$F2,$7A,$1D,$7B
        db      $3D,$7B,$1E,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20
        db      $63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65
        db      $20

COMPLETE_FIGURE_E_SETUP_RENDER:
        rst     $08
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_RETURN

COMPLETE_FIGURE_E_SETUP_THREAD:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_RETURN

        db      $72
        db      $7A,$48,$7A,$5D,$7A,$F6,$5A,$F3,$59,$B1,$5A

COMPLETE_FIGURE_E_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $7B63
        dw      XT_LIT
        dw      $7B5D
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $7B90
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_I
        dw      XT_ARRAY
        dw      $7B96
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      PPQ9_SHARED_SETUP_THREAD
        dw      XT_0
        dw      XT_ARRAY
        dw      $7B90
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_0
        dw      XT_ARRAY
        dw      $7B96
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_E_SETUP_RENDER
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $35
        dw      XT_LIT
        dw      $FFBC
        dw      COMPLETE_FIGURE_E_SETUP_THREAD
        dw      XT_1
        dw      XT_ARRAY
        dw      $7B90
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_1
        dw      XT_ARRAY
        dw      $7B96
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_E_SETUP_RENDER
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $33
        dw      XT_LIT
        dw      $FFC1
        dw      COMPLETE_FIGURE_E_SETUP_THREAD
        dw      XT_LITbyte
        db      $02
        dw      XT_ARRAY
        dw      $7B90
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LITbyte
        db      $02
        dw      XT_ARRAY
        dw      $7B96
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_E_SETUP_RENDER
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $35
        dw      XT_LIT
        dw      $FFBE
        dw      COMPLETE_FIGURE_E_SETUP_THREAD
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $04,$00,$89,$00,$01
        db      $C1,$55,$00,$01,$74,$56,$C0,$01,$C1,$55,$C0,$01,$74,$56,$00,$00
        db      $4F,$7C

COMPLETE_FIGURE_E_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $55C1
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7C4C
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $3A
        dw      XT_LIT
        dw      $FFBE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $55C1
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $CF,$99,$15,$09,$01,$F3,$59,$B4,$1C,$09,$01,$87,$7A,$D4
        db      $24,$A8,$1E,$D5,$4B,$37,$23,$09,$01,$53,$5A,$B4,$1C,$34,$1E,$02
        db      $23,$FD,$00,$CF,$99,$15,$09,$01,$B1,$5A,$B4,$1C,$09,$01,$B2,$7A
        db      $D4,$24,$A8,$1E,$37,$23,$02,$23,$FD,$00,$CF,$99,$15,$09,$01,$F6
        db      $5A,$B4,$1C,$09,$01,$DD,$7A,$D4,$24,$A8,$1E,$37,$23,$02,$23,$FD
        db      $00,$03,$A3,$7C,$C4,$7C,$DB,$7C,$04,$00,$89,$00,$05,$27,$57,$00
        db      $05,$DA,$57,$C0,$05,$27,$57,$C0,$05,$DA,$57,$00,$00,$FC,$7C

COMPLETE_FIGURE_E_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5727
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7CF9
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $12
        dw      XT_LIT
        dw      $FFBE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $29
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7CF2
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $04,$00,$89,$00,$05,$8D,$58,$00,$05,$40,$59,$C0
        db      $05,$8D,$58,$C0,$05,$40,$59,$00,$00,$58,$7D

COMPLETE_FIGURE_E_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $588D
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7D55
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $12
        dw      XT_LIT
        dw      $FFBE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $29
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7CF2
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
COMPLETE_FIGURE_E_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_E_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_E_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_E_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_E_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 1, 5, 6.
COMPLETE_FIGURE_E_T0_1_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_E_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $05    ; initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT    ; entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT    ; entry 1
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT    ; entry 2
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT    ; entry 3
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT    ; entry 4

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $04    ; initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT    ; entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT    ; entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT    ; entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT    ; entry 3

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT    ; entry 0
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01    ; initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT    ; entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $04    ; initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT    ; entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT    ; entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT    ; entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT    ; entry 3

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $04    ; initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT    ; entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT    ; entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT    ; entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT    ; entry 3

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT    ; entry 0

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
        db      $E2,$03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15
        db      $F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$30,$8C,$FD
        db      $00,$CF,$99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7
        db      $2C,$12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E
        db      $C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01
        db      $3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A
        db      $30,$8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01
        db      $04,$32,$1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E
        db      $02,$B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C
        db      $54,$29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02
        db      $4D,$6F,$29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
