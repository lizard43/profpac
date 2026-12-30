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
        dw      QUESTION_ROOT_DIRECTORY                                         ; $4000 root-directory pointer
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

        db      $CF,$12,$01                                                     ; $4B7F preserved bytes
        db      $1F,$09,$01,$FF,$00,$2E,$2B,$FD,$00,$CF,$12,$01,$05,$09,$01,$6D ; $4B82
        db      $FD,$EF,$2B,$8B,$3E,$7F,$4B,$12,$01,$10,$A8,$2B,$EA,$3F,$12,$01 ; $4B92
        db      $03,$A8,$2B,$7F,$4B,$12,$01,$10,$A8,$2B,$8C,$2B,$FD,$00,$CF,$12 ; $4BA2
        db      $01,$05,$09,$01,$3D,$FD,$EF,$2B,$8B,$3E,$7F,$4B,$12,$01,$10,$A8 ; $4BB2
        db      $2B,$EA,$3F,$12,$01,$03,$A8,$2B,$7F,$4B,$12,$01,$10,$A8,$2B,$8C ; $4BC2
        db      $2B,$FD,$00,$CF,$8B,$4B,$B0,$4B,$FD,$00                         ; $4BD2 preserved bytes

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_01:
        db      $0C,$0C,$07,$19                                                 ; $4DE5 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00                                     ; $4DE9 row 00: ........1111111.1...........
        db      $00,$01,$55,$54,$50,$00,$00                                     ; $4DF0 row 01: .......11111111.11..........
        db      $00,$05,$FF,$D4,$54,$00,$00                                     ; $4DF7 row 02: ......113333311.111.........
        db      $00,$17,$AA,$D4,$55,$00,$00                                     ; $4DFE row 03: .....1132222311.1111........
        db      $00,$5E,$AA,$D4,$5D,$40,$00                                     ; $4E05 row 04: ....11322222311.11311.......
        db      $01,$7A,$AA,$D4,$5F,$50,$00                                     ; $4E0C row 05: ...113222222311.113311......
        db      $05,$EA,$AA,$D4,$5E,$D4,$00                                     ; $4E13 row 06: ..1132222222311.1132311.....
        db      $17,$AA,$AA,$D4,$5E,$B5,$00                                     ; $4E1A row 07: .11322222222311.11322311....
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40                                     ; $4E21 row 08: 113222233333311.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $4E28 row 09: 113222231111111.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $4E2F row 10: 113222231111111.113222311...
        db      $5E,$AB,$50,$00,$5E,$AD,$40                                     ; $4E36 row 11: 1132222311......113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $4E3D row 12: 1132222311.11111113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $4E44 row 13: 1132222311.11111113222311...
        db      $5E,$AB,$51,$7F,$FE,$AD,$40                                     ; $4E4B row 14: 1132222311.11333333222311...
        db      $5E,$AB,$51,$7A,$AA,$AD,$40                                     ; $4E52 row 15: 1132222311.11322222222311...
        db      $5E,$AB,$51,$7A,$AA,$AD,$40                                     ; $4E59 row 16: 1132222311.11322222222311...
        db      $17,$AB,$51,$7A,$AA,$B5,$00                                     ; $4E60 row 17: .113222311.1132222222311....
        db      $05,$EB,$51,$7A,$AA,$D4,$00                                     ; $4E67 row 18: ..11322311.113222222311.....
        db      $01,$7B,$51,$7A,$AB,$50,$00                                     ; $4E6E row 19: ...1132311.11322222311......
        db      $00,$5F,$51,$7A,$AD,$40,$00                                     ; $4E75 row 20: ....113311.1132222311.......
        db      $00,$17,$51,$7A,$B5,$00,$00                                     ; $4E7C row 21: .....11311.113222311........
        db      $00,$05,$51,$7F,$D4,$00,$00                                     ; $4E83 row 22: ......1111.11333311.........
        db      $00,$01,$51,$55,$50,$00,$00                                     ; $4E8A row 23: .......111.1111111..........
        db      $00,$00,$51,$55,$40,$00,$00                                     ; $4E91 row 24: ........11.111111...........
        db      $0E,$0C,$08,$19,$00,$00,$55,$54,$00,$10                         ; $4E98 preserved bytes
        db      $00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4,$00,$15 ; $4EA2
        db      $00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4,$00,$17 ; $4EB2
        db      $50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4,$00,$17 ; $4EC2
        db      $B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AB,$FF,$D4,$00,$17 ; $4ED2
        db      $AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$55,$54,$00,$17 ; $4EE2
        db      $AB,$50,$5E,$AB,$50,$00,$00,$17,$AB,$50,$5E,$AB,$50,$00,$55,$57 ; $4EF2
        db      $AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00,$5F,$FF ; $4F02
        db      $AB,$50,$5E,$AB,$50,$00,$5E,$AA,$AB,$50,$5E,$AB,$50,$00,$5E,$AA ; $4F12
        db      $AB,$50,$17,$AB,$50,$00,$5E,$AA,$AD,$40,$05,$EB,$50,$00,$5E,$AA ; $4F22
        db      $B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00,$5E,$AB ; $4F32
        db      $50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00,$5F,$F5 ; $4F42
        db      $00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00,$55,$50 ; $4F52
        db      $00,$00                                                         ; $4F62
; Complete byte-identical image record: PPQ6:$69C3 (HAND_MEMORY_IMG_10).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4F64:
        db      $0C,$0C,$07,$19                                                 ; $4F64 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$40,$00,$00,$00,$01,$55,$55,$50,$00,$00,$00,$05 ; $4F68
        db      $FF,$FF,$D4,$00,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$5E,$AA,$AA ; $4F78
        db      $AD,$40,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$05,$EA,$AA,$AA,$AA,$D4 ; $4F88
        db      $00,$17,$FF,$FF,$FF,$EA,$B5,$00,$55,$55,$55,$55,$EA,$AD,$40,$55 ; $4F98
        db      $55,$55,$55,$EA,$AD,$40,$00,$00,$00,$05,$EA,$AD,$40,$55,$55,$55 ; $4FA8
        db      $45,$EA,$AD,$40,$55,$55,$55,$45,$FF,$FD,$40,$5F,$FF,$FD,$45,$55 ; $4FB8
        db      $55,$40,$5E,$AA,$AD,$45,$55,$55,$40,$5E,$AA,$AD,$40,$00,$00,$00 ; $4FC8
        db      $5E,$AA,$AD,$55,$55,$55,$40,$17,$AA,$AD,$55,$55,$55,$00,$05,$EA ; $4FD8
        db      $AF,$FF,$FF,$D4,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$00,$5E,$AA,$AA ; $4FE8
        db      $AD,$40,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$05,$FF,$FF,$D4,$00 ; $4FF8
        db      $00,$00,$01,$55,$55,$50,$00,$00,$00,$00,$55,$55,$40,$00,$00     ; $5008
REPLICATED_IMAGE_4F64_END:
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_02:
        db      $0C,$0C,$07,$19                                                 ; $5017 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00                                     ; $501B row 00: ........1111111.1...........
        db      $00,$01,$55,$54,$50,$00,$00                                     ; $5022 row 01: .......11111111.11..........
        db      $00,$05,$FF,$D4,$54,$00,$00                                     ; $5029 row 02: ......113333311.111.........
        db      $00,$17,$AA,$D4,$55,$00,$00                                     ; $5030 row 03: .....1132222311.1111........
        db      $00,$5E,$AA,$D4,$5D,$40,$00                                     ; $5037 row 04: ....11322222311.11311.......
        db      $01,$7A,$AA,$D4,$5F,$50,$00                                     ; $503E row 05: ...113222222311.113311......
        db      $05,$EA,$AA,$D4,$5E,$D4,$00                                     ; $5045 row 06: ..1132222222311.1132311.....
        db      $17,$AA,$AA,$D4,$5E,$B5,$00                                     ; $504C row 07: .11322222222311.11322311....
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40                                     ; $5053 row 08: 113222222222311.113222311...
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40                                     ; $505A row 09: 113222233333311.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $5061 row 10: 113222231111111.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $5068 row 11: 113222231111111.113222311...
        db      $5E,$AB,$50,$00,$5E,$AD,$40                                     ; $506F row 12: 1132222311......113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $5076 row 13: 1132222311.11111113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $507D row 14: 1132222311.11111113222311...
        db      $5E,$AB,$51,$7F,$FE,$AD,$40                                     ; $5084 row 15: 1132222311.11333333222311...
        db      $5E,$AB,$51,$7A,$AA,$AD,$40                                     ; $508B row 16: 1132222311.11322222222311...
        db      $17,$AB,$51,$7A,$AA,$B5,$00                                     ; $5092 row 17: .113222311.1132222222311....
        db      $05,$EB,$51,$7A,$AA,$D4,$00                                     ; $5099 row 18: ..11322311.113222222311.....
        db      $01,$7B,$51,$7A,$AB,$50,$00                                     ; $50A0 row 19: ...1132311.11322222311......
        db      $00,$5F,$51,$7A,$AD,$40,$00                                     ; $50A7 row 20: ....113311.1132222311.......
        db      $00,$17,$51,$7A,$B5,$00,$00                                     ; $50AE row 21: .....11311.113222311........
        db      $00,$05,$51,$7F,$D4,$00,$00                                     ; $50B5 row 22: ......1111.11333311.........
        db      $00,$01,$51,$55,$50,$00,$00                                     ; $50BC row 23: .......111.1111111..........
        db      $00,$00,$51,$55,$40,$00,$00                                     ; $50C3 row 24: ........11.111111...........
        db      $0E,$0C,$08,$19,$00,$00,$55,$54                                 ; $50CA preserved bytes
        db      $00,$10,$00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4 ; $50D2
        db      $00,$15,$00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4 ; $50E2
        db      $00,$17,$50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4 ; $50F2
        db      $00,$17,$B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AA,$AA,$D4 ; $5102
        db      $00,$17,$AB,$50,$5E,$AB,$FF,$D4,$00,$17,$AB,$50,$5E,$AB,$55,$54 ; $5112
        db      $00,$17,$AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$50,$00 ; $5122
        db      $00,$17,$AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00 ; $5132
        db      $55,$57,$AB,$50,$5E,$AB,$50,$00,$5F,$FF,$AB,$50,$5E,$AB,$50,$00 ; $5142
        db      $5E,$AA,$AB,$50,$17,$AB,$50,$00,$5E,$AA,$AD,$40,$05,$EB,$50,$00 ; $5152
        db      $5E,$AA,$B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00 ; $5162
        db      $5E,$AB,$50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00 ; $5172
        db      $5F,$F5,$00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00 ; $5182
        db      $55,$50,$00,$00                                                 ; $5192 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_03:
        db      $0C,$0C,$07,$19                                                 ; $5196 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00                                     ; $519A row 00: ........1111111.1...........
        db      $00,$01,$55,$54,$50,$00,$00                                     ; $51A1 row 01: .......11111111.11..........
        db      $00,$05,$FF,$D4,$54,$00,$00                                     ; $51A8 row 02: ......113333311.111.........
        db      $00,$17,$AA,$D4,$55,$00,$00                                     ; $51AF row 03: .....1132222311.1111........
        db      $00,$5E,$AA,$D4,$5D,$40,$00                                     ; $51B6 row 04: ....11322222311.11311.......
        db      $01,$7A,$AA,$D4,$5F,$50,$00                                     ; $51BD row 05: ...113222222311.113311......
        db      $05,$EA,$AA,$D4,$5E,$D4,$00                                     ; $51C4 row 06: ..1132222222311.1132311.....
        db      $17,$AA,$AA,$D4,$5E,$B5,$00                                     ; $51CB row 07: .11322222222311.11322311....
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40                                     ; $51D2 row 08: 113222222222311.113222311...
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40                                     ; $51D9 row 09: 113222222222311.113222311...
        db      $5E,$AA,$AA,$D4,$5E,$AD,$40                                     ; $51E0 row 10: 113222222222311.113222311...
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40                                     ; $51E7 row 11: 113222233333311.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $51EE row 12: 113222231111111.113222311...
        db      $5E,$AB,$55,$54,$5E,$AD,$40                                     ; $51F5 row 13: 113222231111111.113222311...
        db      $5E,$AB,$50,$00,$5E,$AD,$40                                     ; $51FC row 14: 1132222311......113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $5203 row 15: 1132222311.11111113222311...
        db      $5E,$AB,$51,$55,$5E,$AD,$40                                     ; $520A row 16: 1132222311.11111113222311...
        db      $17,$AB,$51,$7F,$FE,$B5,$00                                     ; $5211 row 17: .113222311.1133333322311....
        db      $05,$EB,$51,$7A,$AA,$D4,$00                                     ; $5218 row 18: ..11322311.113222222311.....
        db      $01,$7B,$51,$7A,$AB,$50,$00                                     ; $521F row 19: ...1132311.11322222311......
        db      $00,$5F,$51,$7A,$AD,$40,$00                                     ; $5226 row 20: ....113311.1132222311.......
        db      $00,$17,$51,$7A,$B5,$00,$00                                     ; $522D row 21: .....11311.113222311........
        db      $00,$05,$51,$7F,$D4,$00,$00                                     ; $5234 row 22: ......1111.11333311.........
        db      $00,$01,$51,$55,$50,$00,$00                                     ; $523B row 23: .......111.1111111..........
        db      $00,$00,$51,$55,$40,$00,$00                                     ; $5242 row 24: ........11.111111...........
        db      $0E,$0C,$08,$19,$00,$00,$55,$54,$00                             ; $5249 preserved bytes
        db      $10,$00,$00,$00,$01,$55,$54,$00,$14,$00,$00,$00,$05,$FF,$D4,$00 ; $5252
        db      $15,$00,$00,$00,$17,$AA,$D4,$00,$15,$40,$00,$00,$5E,$AA,$D4,$00 ; $5262
        db      $17,$50,$00,$01,$7A,$AA,$D4,$00,$17,$D4,$00,$05,$EA,$AA,$D4,$00 ; $5272
        db      $17,$B5,$00,$17,$AA,$AA,$D4,$00,$17,$AD,$40,$5E,$AA,$AA,$D4,$00 ; $5282
        db      $17,$AB,$50,$5E,$AA,$AA,$D4,$00,$17,$AB,$50,$5E,$AA,$AA,$D4,$00 ; $5292
        db      $17,$AB,$50,$5E,$AB,$FF,$D4,$00,$17,$AB,$50,$5E,$AB,$55,$54,$00 ; $52A2
        db      $17,$AB,$50,$5E,$AB,$55,$54,$00,$17,$AB,$50,$5E,$AB,$50,$00,$00 ; $52B2
        db      $17,$AB,$50,$5E,$AB,$50,$00,$55,$57,$AB,$50,$5E,$AB,$50,$00,$55 ; $52C2
        db      $57,$AB,$50,$17,$AB,$50,$00,$5F,$FF,$AD,$40,$05,$EB,$50,$00,$5E ; $52D2
        db      $AA,$B5,$00,$01,$7B,$50,$00,$5E,$AA,$D4,$00,$00,$5F,$50,$00,$5E ; $52E2
        db      $AB,$50,$00,$00,$17,$50,$00,$5E,$AD,$40,$00,$00,$05,$50,$00,$5F ; $52F2
        db      $F5,$00,$00,$00,$01,$50,$00,$55,$54,$00,$00,$00,$00,$50,$00,$55 ; $5302
        db      $50,$00,$00                                                     ; $5312 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 4 bytes/row = 16 pixels, 25 rows; 100 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_04:
        db      $09,$0A,$04,$19                                                 ; $5315 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54                                                 ; $5319 row 00: ........1111111.
        db      $00,$01,$55,$54                                                 ; $531D row 01: .......11111111.
        db      $00,$05,$FF,$D4                                                 ; $5321 row 02: ......113333311.
        db      $00,$17,$AA,$D4                                                 ; $5325 row 03: .....1132222311.
        db      $00,$5E,$AA,$D4                                                 ; $5329 row 04: ....11322222311.
        db      $01,$7A,$AA,$D4                                                 ; $532D row 05: ...113222222311.
        db      $05,$EA,$AA,$D4                                                 ; $5331 row 06: ..1132222222311.
        db      $17,$AA,$AA,$D4                                                 ; $5335 row 07: .11322222222311.
        db      $5E,$AB,$FF,$D4                                                 ; $5339 row 08: 113222233333311.
        db      $5E,$AB,$55,$54                                                 ; $533D row 09: 113222231111111.
        db      $5E,$AB,$55,$54                                                 ; $5341 row 10: 113222231111111.
        db      $5E,$AB,$50,$00                                                 ; $5345 row 11: 1132222311......
        db      $5E,$AB,$50,$00                                                 ; $5349 row 12: 1132222311......
        db      $5E,$AB,$50,$00                                                 ; $534D row 13: 1132222311......
        db      $5E,$AB,$50,$00                                                 ; $5351 row 14: 1132222311......
        db      $5E,$AB,$50,$00                                                 ; $5355 row 15: 1132222311......
        db      $5E,$AB,$50,$00                                                 ; $5359 row 16: 1132222311......
        db      $17,$AB,$50,$00                                                 ; $535D row 17: .113222311......
        db      $05,$EB,$50,$00                                                 ; $5361 row 18: ..11322311......
        db      $01,$7B,$50,$00                                                 ; $5365 row 19: ...1132311......
        db      $00,$5F,$50,$00                                                 ; $5369 row 20: ....113311......
        db      $00,$17,$50,$00                                                 ; $536D row 21: .....11311......
        db      $00,$05,$50,$00                                                 ; $5371 row 22: ......1111......
        db      $00,$01,$50,$00                                                 ; $5375 row 23: .......111......
        db      $00,$00,$50,$00                                                 ; $5379 row 24: ........11......
        db      $0A,$05,$07,$0F,$55                                             ; $537D preserved bytes
        db      $55,$54,$00,$00,$00,$00,$55,$55,$54,$00,$00,$00,$00,$5F,$FF,$D4 ; $5382
        db      $00,$00,$00,$00,$5E,$AA,$D4,$00,$00,$00,$00,$5E,$AA,$D4,$00,$00 ; $5392
        db      $00,$00,$5E,$AA,$D5,$55,$55,$55,$40,$5E,$AA,$D5,$55,$55,$55,$40 ; $53A2
        db      $17,$AA,$FF,$FF,$FF,$F5,$00,$05,$EA,$AA,$AA,$AA,$D4,$00,$01,$7A ; $53B2
        db      $AA,$AA,$AB,$50,$00,$00,$5E,$AA,$AA,$AD,$40,$00,$00,$17,$AA,$AA ; $53C2
        db      $B5,$00,$00,$00,$05,$FF,$FF,$D4,$00,$00,$00,$01,$55,$55,$50,$00 ; $53D2
        db      $00,$00,$00,$55,$55,$40,$00,$00                                 ; $53E2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 4 bytes/row = 16 pixels, 25 rows; 100 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_05:
        db      $05,$0C,$04,$19                                                 ; $53EA X reference, Y reference, source-byte width, height
        db      $00,$10,$00,$00                                                 ; $53EE row 00: .....1..........
        db      $00,$14,$00,$00                                                 ; $53F2 row 01: .....11.........
        db      $00,$15,$00,$00                                                 ; $53F6 row 02: .....111........
        db      $00,$15,$40,$00                                                 ; $53FA row 03: .....1111.......
        db      $00,$17,$50,$00                                                 ; $53FE row 04: .....11311......
        db      $00,$17,$D4,$00                                                 ; $5402 row 05: .....113311.....
        db      $00,$17,$B5,$00                                                 ; $5406 row 06: .....1132311....
        db      $00,$17,$AD,$40                                                 ; $540A row 07: .....11322311...
        db      $00,$17,$AB,$50                                                 ; $540E row 08: .....113222311..
        db      $00,$17,$AB,$50                                                 ; $5412 row 09: .....113222311..
        db      $00,$17,$AB,$50                                                 ; $5416 row 10: .....113222311..
        db      $00,$17,$AB,$50                                                 ; $541A row 11: .....113222311..
        db      $55,$57,$AB,$50                                                 ; $541E row 12: 11111113222311..
        db      $55,$57,$AB,$50                                                 ; $5422 row 13: 11111113222311..
        db      $5F,$FF,$AB,$50                                                 ; $5426 row 14: 11333333222311..
        db      $5E,$AA,$AB,$50                                                 ; $542A row 15: 11322222222311..
        db      $5E,$AA,$AB,$50                                                 ; $542E row 16: 11322222222311..
        db      $5E,$AA,$AD,$40                                                 ; $5432 row 17: 1132222222311...
        db      $5E,$AA,$B5,$00                                                 ; $5436 row 18: 113222222311....
        db      $5E,$AA,$D4,$00                                                 ; $543A row 19: 11322222311.....
        db      $5E,$AB,$50,$00                                                 ; $543E row 20: 1132222311......
        db      $5E,$AD,$40,$00                                                 ; $5442 row 21: 113222311.......
        db      $5F,$F5,$00,$00                                                 ; $5446 row 22: 11333311........
        db      $55,$54,$00,$00                                                 ; $544A row 23: 1111111.........
        db      $55,$50,$00,$00                                                 ; $544E row 24: 111111..........
        db      $0B,$05,$07,$0E,$01,$55,$55,$55,$00,$00,$00,$01,$55,$55,$55,$00 ; $5452
        db      $00,$00,$01,$7F,$FF,$F5,$00,$00,$00,$01,$7A,$AA,$B5,$00,$00,$00 ; $5462
        db      $01,$7A,$AA,$B5,$00,$00,$00,$01,$7A,$AA,$B5,$55,$55,$55,$00,$5E ; $5472
        db      $AA,$B5,$55,$55,$54,$00,$17,$AA,$BF,$FF,$FF,$50,$00,$05,$EA,$AA ; $5482
        db      $AA,$AD,$40,$00,$01,$7A,$AA,$AA,$B5,$00,$00,$00,$5E,$AA,$AA,$D4 ; $5492
        db      $00,$00,$00,$17,$FF,$FF,$50,$00,$00,$00,$05,$55,$55,$40,$00,$00 ; $54A2
        db      $00,$01,$55,$55,$00,$00,$08,$0B,$04,$19,$00,$00,$55,$50,$00,$01 ; $54B2
        db      $55,$50,$00,$05,$FF,$50,$00,$17,$AB,$50,$00,$5E,$AB,$50,$01,$7A ; $54C2
        db      $AB,$50,$05,$EA,$AB,$50,$17,$AA,$AB,$50,$5E,$AA,$AB,$50,$5E,$AA ; $54D2
        db      $AB,$50,$5E,$AF,$FF,$50,$5E,$AD,$55,$50,$5E,$AD,$55,$50,$5E,$AD ; $54E2
        db      $40,$00,$5E,$AD,$40,$00,$5E,$AD,$40,$00,$5E,$AD,$40,$00,$17,$AD ; $54F2
        db      $40,$00,$05,$ED,$40,$00,$01,$7D,$40,$00,$00,$5D,$40,$00,$00,$15 ; $5502
        db      $40,$00,$00,$05,$40,$00,$00,$01,$40,$00,$00,$00,$40,$00,$0C,$08 ; $5512
        db      $07,$0E,$00,$00,$55,$55,$40,$00,$00,$00,$01,$55,$55,$50,$00,$00 ; $5522
        db      $00,$05,$FF,$FF,$D4,$00,$00,$00,$17,$AA,$AA,$B5,$00,$00,$00,$5E ; $5532
        db      $AA,$AA,$AD,$40,$00,$01,$7A,$AA,$AA,$AB,$50,$00,$05,$FF,$FF,$FE ; $5542
        db      $AA,$D4,$00,$15,$55,$55,$5E,$AA,$B5,$00,$55,$55,$55,$5E,$AA,$AD ; $5552
        db      $40,$00,$00,$00,$5E,$AA,$AD,$40,$00,$00,$00,$5E,$AA,$AD,$40,$00 ; $5562
        db      $00,$00,$5F,$FF,$FD,$40,$00,$00,$00,$55,$55,$55,$40,$00,$00,$00 ; $5572
        db      $55,$55,$55,$40,$04,$00,$89,$00,$03,$EA,$53,$00,$03,$52,$54,$C0 ; $5582
        db      $03,$EA,$53,$C0,$03,$52,$54,$00,$00,$89,$55,$02,$00,$81,$03,$E5 ; $5592
        db      $4D,$05,$98,$4E,$00,$A0,$55,$02,$00,$81,$03,$17,$50,$05,$CA,$50 ; $55A2
        db      $00,$AC,$55,$02,$00,$81,$03,$96,$51,$05,$49,$52,$00,$B8,$55     ; $55B2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_01:
        db      $0C,$0C,$07,$19                                                 ; $55C1 X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FC,$F0,$00,$00                                     ; $55C5 row 00: .......33333333.33..........
        db      $00,$0E,$AA,$B3,$AC,$00,$00                                     ; $55CC row 01: ......32222223.3223.........
        db      $00,$3A,$AA,$CE,$AB,$00,$00                                     ; $55D3 row 02: .....32222223.322223........
        db      $00,$EA,$AB,$3A,$AA,$C0,$00                                     ; $55DA row 03: ....32222223.32222223.......
        db      $03,$AA,$AC,$EA,$AA,$B0,$00                                     ; $55E1 row 04: ...32222223.3222222223......
        db      $0E,$AA,$B3,$AA,$55,$AC,$00                                     ; $55E8 row 05: ..32222223.322221111223.....
        db      $3A,$AA,$CE,$A9,$7D,$6B,$00                                     ; $55EF row 06: .32222223.32222113311223....
        db      $EA,$AB,$3A,$A9,$FF,$6A,$C0                                     ; $55F6 row 07: 32222223.3222221333312223...
        db      $EA,$AC,$EA,$A9,$FF,$6A,$C0                                     ; $55FD row 08: 3222223.32222221333312223...
        db      $EA,$B3,$AA,$A9,$7D,$6A,$C0                                     ; $5604 row 09: 322223.322222221133112223...
        db      $EA,$B3,$AA,$AA,$55,$AA,$C0                                     ; $560B row 10: 322223.322222222111122223...
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0                                     ; $5612 row 11: 322223.322222222222222223...
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0                                     ; $5619 row 12: 322223.333333333333333333...
        db      $EA,$B0,$00,$00,$00,$00,$00                                     ; $5620 row 13: 322223......................
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0                                     ; $5627 row 14: 322223.333333333333333333...
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0                                     ; $562E row 15: 322223.322222222222222223...
        db      $EA,$B3,$A9,$56,$AA,$AA,$C0                                     ; $5635 row 16: 322223.322211112222222223...
        db      $EA,$B3,$A5,$F5,$AA,$AA,$C0                                     ; $563C row 17: 322223.322113311222222223...
        db      $3A,$B3,$A7,$FD,$AA,$AB,$00                                     ; $5643 row 18: .32223.32213333122222223....
        db      $0E,$B3,$A7,$FD,$AA,$AC,$00                                     ; $564A row 19: ..3223.3221333312222223.....
        db      $03,$B3,$A5,$F5,$AA,$B0,$00                                     ; $5651 row 20: ...323.322113311222223......
        db      $00,$F3,$A9,$56,$AA,$C0,$00                                     ; $5658 row 21: ....33.32221111222223.......
        db      $00,$33,$AA,$AA,$AB,$00,$00                                     ; $565F row 22: .....3.3222222222223........
        db      $00,$03,$AA,$AA,$AC,$00,$00                                     ; $5666 row 23: .......322222222223.........
        db      $00,$03,$FF,$FF,$F0,$00,$00                                     ; $566D row 24: .......33333333333..........
; Complete byte-identical image record: PPQ6:$6591 (HAND_MEMORY_IMG_04).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_5674:
        db      $0C,$0C,$07,$19                                                 ; $5674 X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$3A ; $5678
        db      $AA,$AA,$AB,$00,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03,$AA,$AA,$AA ; $5688
        db      $AA,$B0,$00,$0F,$FF,$FF,$FF,$AA,$AC,$00,$00,$00,$00,$00,$EA,$AB ; $5698
        db      $00,$FF,$FF,$FC,$FF,$3A,$AA,$C0,$EA,$AA,$AC,$EA,$CE,$AA,$C0,$EA ; $56A8
        db      $AA,$AC,$EA,$B3,$AA,$C0,$EA,$55,$AC,$EA,$AC,$EA,$C0,$E9,$7D,$6C ; $56B8
        db      $EA,$AB,$3A,$C0,$E9,$FF,$6C,$EA,$AA,$CE,$C0,$E9,$FF,$6C,$EA,$AA ; $56C8
        db      $B3,$C0,$E9,$7D,$6C,$EA,$AA,$AC,$C0,$EA,$55,$AC,$E9,$56,$AB,$00 ; $56D8
        db      $EA,$AA,$AC,$E5,$F5,$AA,$C0,$EA,$AA,$AC,$E7,$FD,$AA,$C0,$3A,$AA ; $56E8
        db      $AC,$E7,$FD,$AB,$00,$0E,$AA,$AC,$E5,$F5,$AC,$00,$03,$AA,$AC,$E9 ; $56F8
        db      $56,$B0,$00,$00,$EA,$AC,$EA,$AA,$C0,$00,$00,$3A,$AC,$EA,$AB,$00 ; $5708
        db      $00,$00,$0E,$AC,$EA,$AC,$00,$00,$00,$03,$FC,$FF,$F0,$00,$00     ; $5718
REPLICATED_IMAGE_5674_END:
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_02:
        db      $0C,$0C,$07,$19                                                 ; $5727 X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00                                     ; $572B row 00: .......33333333333..........
        db      $00,$0E,$AA,$AA,$AC,$00,$00                                     ; $5732 row 01: ......3222222222223.........
        db      $00,$3A,$AA,$95,$6B,$00,$00                                     ; $5739 row 02: .....322222221111223........
        db      $00,$3A,$AA,$5F,$5A,$C0,$00                                     ; $5740 row 03: .....3222222113311223.......
        db      $03,$CE,$AA,$7F,$DA,$B0,$00                                     ; $5747 row 04: ...33.3222221333312223......
        db      $0E,$B3,$AA,$7F,$DA,$AC,$00                                     ; $574E row 05: ..3223.3222213333122223.....
        db      $3A,$AC,$EA,$5F,$5A,$AB,$00                                     ; $5755 row 06: .322223.3222113311222223....
        db      $EA,$AB,$3A,$95,$6A,$AA,$C0                                     ; $575C row 07: 32222223.3222111122222223...
        db      $EA,$AA,$CE,$AA,$AA,$AA,$C0                                     ; $5763 row 08: 322222223.322222222222223...
        db      $EA,$AA,$B3,$AA,$AA,$AA,$C0                                     ; $576A row 09: 3222222223.32222222222223...
        db      $EA,$AA,$AC,$EA,$AA,$AA,$C0                                     ; $5771 row 10: 32222222223.3222222222223...
        db      $EA,$AA,$AB,$3A,$AA,$AA,$C0                                     ; $5778 row 11: 322222222223.322222222223...
        db      $EA,$BF,$FF,$CF,$FF,$FF,$C0                                     ; $577F row 12: 3222233333333.33333333333...
        db      $EA,$B0,$00,$00,$00,$00,$00                                     ; $5786 row 13: 322223......................
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0                                     ; $578D row 14: 322223.333333333333333333...
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0                                     ; $5794 row 15: 322223.322222222222222223...
        db      $EA,$B3,$A9,$56,$AA,$AA,$C0                                     ; $579B row 16: 322223.322211112222222223...
        db      $EA,$B3,$A5,$F5,$AA,$AA,$C0                                     ; $57A2 row 17: 322223.322113311222222223...
        db      $3A,$B3,$A7,$FD,$AA,$AB,$00                                     ; $57A9 row 18: .32223.32213333122222223....
        db      $0E,$B3,$A7,$FD,$AA,$AC,$00                                     ; $57B0 row 19: ..3223.3221333312222223.....
        db      $03,$B3,$A5,$F5,$AA,$B0,$00                                     ; $57B7 row 20: ...323.322113311222223......
        db      $00,$F3,$A9,$56,$AA,$C0,$00                                     ; $57BE row 21: ....33.32221111222223.......
        db      $00,$33,$AA,$AA,$AB,$00,$00                                     ; $57C5 row 22: .....3.3222222222223........
        db      $00,$03,$AA,$AA,$AC,$00,$00                                     ; $57CC row 23: .......322222222223.........
        db      $00,$03,$FF,$FF,$F0,$00,$00                                     ; $57D3 row 24: .......33333333333..........
        db      $0C,$0C,$07,$19,$00,$03,$FF,$FF                                 ; $57DA preserved bytes
        db      $F0,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$3A,$AA,$AA,$AB,$00 ; $57E2
        db      $00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03,$AA,$AA,$AA,$AA,$C0,$00,$0F ; $57F2
        db      $FF,$FF,$EA,$AB,$3C,$00,$00,$00,$00,$EA,$AC,$EB,$00,$FF,$FF,$FC ; $5802
        db      $EA,$B3,$AA,$C0,$EA,$AA,$AC,$EA,$CE,$AA,$C0,$EA,$AA,$AC,$EB,$3A ; $5812
        db      $AA,$C0,$EA,$55,$AC,$EC,$EA,$AA,$C0,$E9,$7D,$6C,$F3,$AA,$AA,$C0 ; $5822
        db      $E9,$FF,$6C,$CE,$A5,$5A,$C0,$E9,$FF,$6C,$3A,$97,$D6,$C0,$E9,$7D ; $5832
        db      $6C,$EA,$9F,$F6,$C0,$EA,$55,$AC,$EA,$9F,$F6,$C0,$EA,$AA,$AC,$EA ; $5842
        db      $97,$D6,$C0,$EA,$AA,$AC,$EA,$A5,$5A,$C0,$3A,$AA,$AC,$EA,$AA,$AB ; $5852
        db      $00,$0E,$AA,$AC,$EA,$AA,$AC,$00,$03,$AA,$AC,$EA,$AA,$B0,$00,$00 ; $5862
        db      $EA,$AC,$EA,$AA,$C0,$00,$00,$3A,$AC,$EA,$AB,$00,$00,$00,$0E,$AC ; $5872
        db      $EA,$AC,$00,$00,$00,$03,$FC,$FF,$F0,$00,$00                     ; $5882 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_03:
        db      $0C,$0C,$07,$19                                                 ; $588D X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00                                     ; $5891 row 00: .......33333333333..........
        db      $00,$0E,$AA,$AA,$B0,$00,$00                                     ; $5898 row 01: ......322222222223..........
        db      $00,$3A,$55,$AA,$B3,$00,$00                                     ; $589F row 02: .....3221111222223.3........
        db      $00,$E9,$7D,$6A,$B3,$C0,$00                                     ; $58A6 row 03: ....32211331122223.33.......
        db      $03,$A9,$FF,$6A,$B3,$B0,$00                                     ; $58AD row 04: ...322213333122223.323......
        db      $0E,$A9,$FF,$6A,$B3,$AC,$00                                     ; $58B4 row 05: ..3222213333122223.3223.....
        db      $3A,$A9,$7D,$6A,$B3,$AB,$00                                     ; $58BB row 06: .32222211331122223.32223....
        db      $EA,$AA,$55,$AA,$B3,$AA,$C0                                     ; $58C2 row 07: 322222221111222223.322223...
        db      $EA,$AA,$AA,$AA,$B3,$AA,$C0                                     ; $58C9 row 08: 322222222222222223.322223...
        db      $FF,$FF,$FF,$FF,$F3,$AA,$C0                                     ; $58D0 row 09: 333333333333333333.322223...
        db      $00,$00,$00,$00,$03,$AA,$C0                                     ; $58D7 row 10: ...................322223...
        db      $FF,$FF,$FF,$FF,$F3,$AA,$C0                                     ; $58DE row 11: 333333333333333333.322223...
        db      $EA,$AA,$AA,$AA,$B3,$AA,$C0                                     ; $58E5 row 12: 322222222222222223.322223...
        db      $EA,$A9,$56,$AA,$B3,$AA,$C0                                     ; $58EC row 13: 322222211112222223.322223...
        db      $EA,$A5,$F5,$AA,$B3,$AA,$C0                                     ; $58F3 row 14: 322222113311222223.322223...
        db      $EA,$A7,$FD,$AA,$CE,$AA,$C0                                     ; $58FA row 15: 32222213333122223.3222223...
        db      $EA,$A7,$FD,$AB,$3A,$AA,$C0                                     ; $5901 row 16: 3222221333312223.32222223...
        db      $EA,$A5,$F5,$AC,$EA,$AA,$C0                                     ; $5908 row 17: 322222113311223.322222223...
        db      $3A,$A9,$56,$B3,$AA,$AB,$00                                     ; $590F row 18: .3222221111223.322222223....
        db      $0E,$AA,$AA,$CE,$AA,$AC,$00                                     ; $5916 row 19: ..32222222223.322222223.....
        db      $03,$AA,$AB,$3A,$AA,$B0,$00                                     ; $591D row 20: ...322222223.322222223......
        db      $00,$EA,$AC,$EA,$AA,$C0,$00                                     ; $5924 row 21: ....3222223.322222223.......
        db      $00,$3A,$B3,$AA,$AB,$00,$00                                     ; $592B row 22: .....32223.322222223........
        db      $00,$0E,$CE,$AA,$AC,$00,$00                                     ; $5932 row 23: ......323.322222223.........
        db      $00,$03,$3F,$FF,$F0,$00,$00                                     ; $5939 row 24: .......3.333333333..........
        db      $0C,$0C                                                         ; $5940 preserved bytes
        db      $07,$19,$00,$03,$FF,$F3,$F0,$00,$00,$00,$0E,$AA,$B3,$AC,$00,$00 ; $5942
        db      $00,$3A,$AA,$B3,$AB,$00,$00,$00,$EA,$AA,$B3,$AA,$C0,$00,$03,$AA ; $5952
        db      $AA,$B3,$AA,$B0,$00,$0E,$AA,$AA,$B3,$AA,$AC,$00,$3A,$A9,$56,$B3 ; $5962
        db      $AA,$AB,$00,$EA,$A5,$F5,$B3,$A5,$5A,$C0,$3A,$A7,$FD,$B3,$97,$D6 ; $5972
        db      $C0,$CE,$A7,$FD,$B3,$9F,$F6,$C0,$F3,$A5,$F5,$B3,$9F,$F6,$C0,$EC ; $5982
        db      $E9,$56,$B3,$97,$D6,$C0,$EB,$3A,$AA,$B3,$A5,$5A,$C0,$EA,$CE,$AA ; $5992
        db      $B3,$AA,$AA,$C0,$EA,$B3,$AA,$B3,$AA,$AA,$C0,$EA,$AC,$EA,$B3,$AA ; $59A2
        db      $AA,$C0,$EA,$AB,$3A,$B3,$AA,$AA,$C0,$EA,$AA,$CF,$F3,$FF,$FF,$C0 ; $59B2
        db      $3A,$AA,$B0,$00,$00,$00,$00,$0E,$AA,$AF,$FF,$FF,$FC,$00,$03,$AA ; $59C2
        db      $AA,$AA,$AA,$B0,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$00,$3A,$AA,$AA ; $59D2
        db      $AB,$00,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$00,$03,$FF,$FF,$F0,$00 ; $59E2
        db      $00                                                             ; $59F2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 4 bytes/row = 16 pixels, 23 rows; 92 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_04:
        db      $05,$09,$04,$17                                                 ; $59F3 X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FC                                                 ; $59F7 row 00: .......33333333.
        db      $00,$0E,$AA,$B0                                                 ; $59FB row 01: ......32222223..
        db      $00,$3A,$AA,$C0                                                 ; $59FF row 02: .....32222223...
        db      $00,$EA,$AB,$00                                                 ; $5A03 row 03: ....32222223....
        db      $03,$AA,$AC,$00                                                 ; $5A07 row 04: ...32222223.....
        db      $0E,$AA,$B0,$00                                                 ; $5A0B row 05: ..32222223......
        db      $3A,$AA,$C0,$00                                                 ; $5A0F row 06: .32222223.......
        db      $EA,$AB,$00,$00                                                 ; $5A13 row 07: 32222223........
        db      $EA,$AC,$00,$00                                                 ; $5A17 row 08: 3222223.........
        db      $EA,$B0,$00,$00                                                 ; $5A1B row 09: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A1F row 10: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A23 row 11: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A27 row 12: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A2B row 13: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A2F row 14: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A33 row 15: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A37 row 16: 322223..........
        db      $EA,$B0,$00,$00                                                 ; $5A3B row 17: 322223..........
        db      $3A,$B0,$00,$00                                                 ; $5A3F row 18: .32223..........
        db      $0E,$B0,$00,$00                                                 ; $5A43 row 19: ..3223..........
        db      $03,$B0,$00,$00                                                 ; $5A47 row 20: ...323..........
        db      $00,$F0,$00,$00                                                 ; $5A4B row 21: ....33..........
        db      $00,$30,$00,$00                                                 ; $5A4F row 22: .....3..........
        db      $09,$09,$06,$0F,$C0,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00     ; $5A53 preserved bytes
        db      $00,$EC,$00,$00,$00,$00,$00,$EB,$00,$00,$00,$00,$00,$EA,$C0,$00 ; $5A62
        db      $00,$00,$00,$EA,$B0,$00,$00,$00,$00,$EA,$AC,$00,$00,$00,$00,$EA ; $5A72
        db      $AB,$00,$00,$00,$00,$3A,$AA,$C0,$00,$00,$00,$0E,$AA,$BF,$FF,$FF ; $5A82
        db      $FC,$03,$AA,$AA,$AA,$AA,$B0,$00,$EA,$AA,$AA,$AA,$C0,$00,$3A,$AA ; $5A92
        db      $AA,$AB,$00,$00,$0E,$AA,$AA,$AC,$00,$00,$03,$FF,$FF,$F0,$00     ; $5AA2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 5 bytes/row = 20 pixels, 13 rows; 65 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_05:
        db      $00,$0C,$05,$0D                                                 ; $5AB1 X reference, Y reference, source-byte width, height
        db      $00,$00,$3C,$00,$00                                             ; $5AB5 row 00: .........33.........
        db      $00,$00,$EB,$00,$00                                             ; $5ABA row 01: ........3223........
        db      $00,$03,$AA,$C0,$00                                             ; $5ABF row 02: .......322223.......
        db      $00,$0E,$AA,$B0,$00                                             ; $5AC4 row 03: ......32222223......
        db      $00,$3A,$AA,$AC,$00                                             ; $5AC9 row 04: .....3222222223.....
        db      $00,$EA,$95,$6B,$00                                             ; $5ACE row 05: ....322221111223....
        db      $03,$AA,$5F,$5A,$C0                                             ; $5AD3 row 06: ...32222113311223...
        db      $0E,$AA,$7F,$DA,$B0                                             ; $5AD8 row 07: ..3222221333312223..
        db      $3A,$AA,$7F,$DA,$B0                                             ; $5ADD row 08: .32222221333312223..
        db      $EA,$AA,$5F,$5A,$B0                                             ; $5AE2 row 09: 322222221133112223..
        db      $EA,$AA,$95,$6A,$B0                                             ; $5AE7 row 10: 322222222111122223..
        db      $EA,$AA,$AA,$AA,$B0                                             ; $5AEC row 11: 322222222222222223..
        db      $FF,$FF,$FF,$FF,$F0                                             ; $5AF1 row 12: 333333333333333333..
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_E native 2-bpp image
; 5 bytes/row = 20 pixels, 11 rows; 55 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_E_IMG_06:
        db      $00,$00,$05,$0B                                                 ; $5AF6 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$F0                                             ; $5AFA row 00: 333333333333333333..
        db      $EA,$AA,$AA,$AA,$B0                                             ; $5AFF row 01: 322222222222222223..
        db      $EA,$55,$AA,$AA,$B0                                             ; $5B04 row 02: 322211112222222223..
        db      $E9,$7D,$6A,$AA,$B0                                             ; $5B09 row 03: 322113311222222223..
        db      $E9,$FF,$6A,$AA,$C0                                             ; $5B0E row 04: 32213333122222223...
        db      $E9,$FF,$6A,$AB,$00                                             ; $5B13 row 05: 3221333312222223....
        db      $E9,$7D,$6A,$AC,$00                                             ; $5B18 row 06: 322113311222223.....
        db      $EA,$55,$AA,$B0,$00                                             ; $5B1D row 07: 32221111222223......
        db      $EA,$AA,$AA,$C0,$00                                             ; $5B22 row 08: 3222222222223.......
        db      $EA,$AA,$AB,$00,$00                                             ; $5B27 row 09: 322222222223........
        db      $FF,$FF,$FC,$00,$00                                             ; $5B2C row 10: 33333333333.........
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_01:
        db      $11,$0C,$09,$19                                                 ; $5B31 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5B35 row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5B3E row 01: 23333333333333333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5B47 row 02: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5B50 row 03: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5B59 row 04: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5B62 row 05: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FF,$FA,$AA,$AA,$AA,$B8                             ; $5B6B row 06: 23333333333333333322222222222222232.
        db      $AA,$AA,$AA,$AA,$BA,$55,$AA,$AA,$B8                             ; $5B74 row 07: 22222222222222222322111122222222232.
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8                             ; $5B7D row 08: ................2321133112222222232.
        db      $AA,$AA,$AA,$A8,$B9,$FF,$6A,$AA,$B8                             ; $5B86 row 09: 222222222222222.2321333312222222232.
        db      $BF,$FF,$FF,$F8,$B9,$FF,$6A,$AA,$B8                             ; $5B8F row 10: 233333333333332.2321333312222222232.
        db      $BA,$AA,$AA,$B8,$B9,$7D,$6A,$AA,$B8                             ; $5B98 row 11: 232222222222232.2321133112222222232.
        db      $BA,$A9,$56,$B8,$BA,$55,$AA,$AA,$B8                             ; $5BA1 row 12: 232222211112232.2322111122222222232.
        db      $BA,$A5,$F5,$B8,$BA,$AA,$AA,$AA,$B8                             ; $5BAA row 13: 232222113311232.2322222222222222232.
        db      $BA,$A7,$FD,$B8,$BF,$FF,$FF,$FF,$F8                             ; $5BB3 row 14: 232222133331232.2333333333333333332.
        db      $BA,$A7,$FD,$B8,$AA,$AA,$AA,$AA,$A8                             ; $5BBC row 15: 232222133331232.2222222222222222222.
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00                             ; $5BC5 row 16: 232222113311232.....................
        db      $BA,$A9,$56,$BA,$AA,$AA,$AA,$AA,$A8                             ; $5BCE row 17: 23222221111223222222222222222222222.
        db      $BA,$AA,$AA,$BF,$FF,$FF,$FF,$FF,$F8                             ; $5BD7 row 18: 23222222222223333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5BE0 row 19: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5BE9 row 20: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5BF2 row 21: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5BFB row 22: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5C04 row 23: 23333333333333333333333333333333332.
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5C0D row 24: 22222222222222222222222222222222222.
        db      $0C,$11,$07,$23,$AA,$AA,$AA,$AA,$2A,$AA,$80,$BF                 ; $5C16 preserved bytes
        db      $FF,$FF,$FE,$2F,$FF,$80,$BA,$AA,$AA,$AE,$2E,$AB,$80,$BA,$AA,$AA ; $5C22
        db      $AE,$2E,$AB,$80,$BA,$AA,$AA,$AE,$2E,$AB,$80,$BA,$AA,$AA,$AE,$2E ; $5C32
        db      $AB,$80,$BA,$AA,$55,$AE,$2E,$AB,$80,$BA,$A9,$7D,$6E,$2E,$AB,$80 ; $5C42
        db      $BA,$A9,$FF,$6E,$2E,$AB,$80,$BA,$A9,$FF,$6E,$2E,$AB,$80,$BA,$A9 ; $5C52
        db      $7D,$6E,$2E,$AB,$80,$BA,$AA,$55,$AE,$2E,$AB,$80,$BA,$AA,$AA,$AE ; $5C62
        db      $2E,$AB,$80,$BA,$AF,$FF,$FE,$2E,$AB,$80,$BA,$AE,$AA,$AA,$2E,$AB ; $5C72
        db      $80,$BA,$AE,$00,$00,$2E,$AB,$80,$BA,$AE,$2A,$AA,$AE,$AB,$80,$BA ; $5C82
        db      $AE,$2F,$FF,$FE,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE,$2E ; $5C92
        db      $95,$6A,$AB,$80,$BA,$AE,$2E,$5F,$5A,$AB,$80,$BA,$AE,$2E,$7F,$DA ; $5CA2
        db      $AB,$80,$BA,$AE,$2E,$7F,$DA,$AB,$80,$BA,$AE,$2E,$5F,$5A,$AB,$80 ; $5CB2
        db      $BA,$AE,$2E,$95,$6A,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE ; $5CC2
        db      $2E,$AA,$AA,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80,$BA,$AE,$2E,$AA ; $5CD2
        db      $AA,$AB,$80,$BA,$AE,$2E,$AA,$AA,$AB,$80                         ; $5CE2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_02:
        db      $11,$0C,$09,$19                                                 ; $5CEC X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5CF0 row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5CF9 row 01: 23333333333333333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5D02 row 02: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5D0B row 03: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FE,$AA,$AA,$AA,$AA,$B8                             ; $5D14 row 04: 23333333333333322222222222222222232.
        db      $AA,$AA,$AA,$AE,$AA,$AA,$AA,$AA,$B8                             ; $5D1D row 05: 22222222222222322222222222222222232.
        db      $00,$00,$00,$2E,$AA,$AA,$AA,$AA,$B8                             ; $5D26 row 06: .............2322222222222222222232.
        db      $AA,$AA,$AA,$2E,$AA,$AA,$AA,$AA,$B8                             ; $5D2F row 07: 222222222222.2322222222222222222232.
        db      $BF,$FF,$FE,$2E,$95,$6A,$AA,$AA,$B8                             ; $5D38 row 08: 233333333332.2322111122222222222232.
        db      $BA,$AA,$AE,$2E,$5F,$5A,$AA,$AA,$B8                             ; $5D41 row 09: 232222222232.2321133112222222222232.
        db      $BA,$55,$AE,$2E,$7F,$DA,$AA,$AA,$B8                             ; $5D4A row 10: 232211112232.2321333312222222222232.
        db      $B9,$7D,$6E,$2E,$7F,$DA,$AA,$AA,$B8                             ; $5D53 row 11: 232113311232.2321333312222222222232.
        db      $B9,$FF,$6E,$2E,$5F,$5A,$AA,$AA,$B8                             ; $5D5C row 12: 232133331232.2321133112222222222232.
        db      $B9,$FF,$6E,$2E,$95,$6A,$AA,$AA,$B8                             ; $5D65 row 13: 232133331232.2322111122222222222232.
        db      $B9,$7D,$6E,$2E,$AA,$AA,$AA,$AA,$B8                             ; $5D6E row 14: 232113311232.2322222222222222222232.
        db      $BA,$55,$AE,$2F,$FF,$FF,$FF,$FF,$F8                             ; $5D77 row 15: 232211112232.2333333333333333333332.
        db      $BA,$AA,$AE,$2A,$AA,$AA,$AA,$AA,$A8                             ; $5D80 row 16: 232222222232.2222222222222222222222.
        db      $BA,$AA,$AE,$00,$00,$00,$00,$00,$00                             ; $5D89 row 17: 232222222232........................
        db      $BA,$AA,$AE,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5D92 row 18: 23222222223222222222222222222222222.
        db      $BA,$AA,$AF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5D9B row 19: 23222222223333333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5DA4 row 20: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5DAD row 21: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5DB6 row 22: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5DBF row 23: 23333333333333333333333333333333332.
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5DC8 row 24: 22222222222222222222222222222222222.
        db      $0C                                                             ; $5DD1 preserved bytes
        db      $11,$07,$23,$AA,$AA,$AA,$AA,$A2,$AA,$80,$BF,$FF,$FF,$FF,$E2,$FF ; $5DD2
        db      $80,$BA,$AA,$AA,$AA,$E2,$EB,$80,$BA,$AA,$A5,$5A,$E2,$EB,$80,$BA ; $5DE2
        db      $AA,$97,$D6,$E2,$EB,$80,$BA,$AA,$9F,$F6,$E2,$EB,$80,$BA,$AA,$9F ; $5DF2
        db      $F6,$E2,$EB,$80,$BA,$AA,$97,$D6,$E2,$EB,$80,$BA,$AA,$A5,$5A,$E2 ; $5E02
        db      $EB,$80,$BA,$AA,$AA,$AA,$E2,$EB,$80,$BA,$BF,$FF,$FF,$E2,$EB,$80 ; $5E12
        db      $BA,$BA,$AA,$AA,$A2,$EB,$80,$BA,$B8,$00,$00,$02,$EB,$80,$BA,$B8 ; $5E22
        db      $AA,$AA,$AA,$EB,$80,$BA,$B8,$BF,$FF,$FF,$EB,$80,$BA,$B8,$BA,$AA ; $5E32
        db      $AA,$AB,$80,$BA,$B8,$BA,$55,$AA,$AB,$80,$BA,$B8,$B9,$7D,$6A,$AB ; $5E42
        db      $80,$BA,$B8,$B9,$FF,$6A,$AB,$80,$BA,$B8,$B9,$FF,$6A,$AB,$80,$BA ; $5E52
        db      $B8,$B9,$7D,$6A,$AB,$80,$BA,$B8,$BA,$55,$AA,$AB,$80,$BA,$B8,$BA ; $5E62
        db      $AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA ; $5E72
        db      $AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80 ; $5E82
        db      $BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8 ; $5E92
        db      $BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BA,$B8,$BA,$AA ; $5EA2
        db      $AA,$AB,$80,$BA,$B8,$BA,$AA,$AA,$AB,$80,$BF,$F8,$BF,$FF,$FF,$FF ; $5EB2
        db      $80,$AA,$A8,$AA,$AA,$AA,$AA,$80                                 ; $5EC2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 16 rows; 144 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_03:
        db      $10,$07,$09,$10                                                 ; $5ECA X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5ECE row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5ED7 row 01: 23333333333333333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5EE0 row 02: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5EE9 row 03: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5EF2 row 04: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5EFB row 05: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FF,$FA,$AA,$AA,$AA,$B8                             ; $5F04 row 06: 23333333333333333322222222222222232.
        db      $AA,$AA,$AA,$AA,$BA,$55,$AA,$AA,$B8                             ; $5F0D row 07: 22222222222222222322111122222222232.
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8                             ; $5F16 row 08: ................2321133112222222232.
        db      $00,$00,$00,$00,$B9,$FF,$6A,$AA,$B8                             ; $5F1F row 09: ................2321333312222222232.
        db      $00,$00,$00,$00,$B9,$FF,$6A,$AA,$B8                             ; $5F28 row 10: ................2321333312222222232.
        db      $00,$00,$00,$00,$B9,$7D,$6A,$AA,$B8                             ; $5F31 row 11: ................2321133112222222232.
        db      $00,$00,$00,$00,$BA,$55,$AA,$AA,$B8                             ; $5F3A row 12: ................2322111122222222232.
        db      $00,$00,$00,$00,$BA,$AA,$AA,$AA,$B8                             ; $5F43 row 13: ................2322222222222222232.
        db      $00,$00,$00,$00,$BF,$FF,$FF,$FF,$F8                             ; $5F4C row 14: ................2333333333333333332.
        db      $00,$00,$00,$00,$AA,$AA,$AA,$AA,$A8                             ; $5F55 row 15: ................2222222222222222222.
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_D native 2-bpp image
; 9 bytes/row = 36 pixels, 16 rows; 144 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_D_IMG_04:
        db      $0E,$08,$09,$10                                                 ; $5F5E X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$A8,$00,$00,$00,$00,$00                             ; $5F62 row 00: 222222222222222.....................
        db      $BF,$FF,$FF,$F8,$00,$00,$00,$00,$00                             ; $5F6B row 01: 233333333333332.....................
        db      $BA,$AA,$AA,$B8,$00,$00,$00,$00,$00                             ; $5F74 row 02: 232222222222232.....................
        db      $BA,$A9,$56,$B8,$00,$00,$00,$00,$00                             ; $5F7D row 03: 232222211112232.....................
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00                             ; $5F86 row 04: 232222113311232.....................
        db      $BA,$A7,$FD,$B8,$00,$00,$00,$00,$00                             ; $5F8F row 05: 232222133331232.....................
        db      $BA,$A7,$FD,$B8,$00,$00,$00,$00,$00                             ; $5F98 row 06: 232222133331232.....................
        db      $BA,$A5,$F5,$B8,$00,$00,$00,$00,$00                             ; $5FA1 row 07: 232222113311232.....................
        db      $BA,$A9,$56,$BA,$AA,$AA,$AA,$AA,$A8                             ; $5FAA row 08: 23222221111223222222222222222222222.
        db      $BA,$AA,$AA,$BF,$FF,$FF,$FF,$FF,$F8                             ; $5FB3 row 09: 23222222222223333333333333333333332.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5FBC row 10: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5FC5 row 11: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5FCE row 12: 23222222222222222222222222222222232.
        db      $BA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$B8                             ; $5FD7 row 13: 23222222222222222222222222222222232.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $5FE0 row 14: 23333333333333333333333333333333332.
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $5FE9 row 15: 22222222222222222222222222222222222.
        db      $07,$0E,$04,$23,$AA,$AA,$AA,$AA,$BF,$FF,$FF,$FE,$BA,$AA,$AA,$AE ; $5FF2
        db      $BA,$AA,$AA,$AE,$BA,$AA,$AA,$AE,$BA,$AA,$AA,$AE,$BA,$AA,$55,$AE ; $6002
        db      $BA,$A9,$7D,$6E,$BA,$A9,$FF,$6E,$BA,$A9,$FF,$6E,$BA,$A9,$7D,$6E ; $6012
        db      $BA,$AA,$55,$AE,$BA,$AA,$AA,$AE,$BA,$AF,$FF,$FE,$BA,$AE,$AA,$AA ; $6022
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00 ; $6032
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00 ; $6042
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00 ; $6052
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00,$BA,$AE,$00,$00 ; $6062
        db      $BA,$AE,$00,$00,$BA,$AE,$00,$00,$BF,$FE,$00,$00,$AA,$AA,$00,$00 ; $6072
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_01:
        db      $0C,$0C,$07,$19                                                 ; $6082 X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6086 row 00: ..........33333.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $608D row 01: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6094 row 02: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $609B row 03: ..........31113.............
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $60A2 row 04: .........3333333............
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $60A9 row 05: ........322222223...........
        db      $00,$03,$AA,$AA,$B0,$00,$00                                     ; $60B0 row 06: .......32222222223..........
        db      $00,$0F,$FF,$AF,$FC,$00,$00                                     ; $60B7 row 07: ......3333332233333.........
        db      $00,$00,$03,$AC,$00,$00,$00                                     ; $60BE row 08: ...........3223.............
        db      $00,$FF,$F3,$AC,$FF,$C0,$00                                     ; $60C5 row 09: ....333333.3223.33333.......
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0                                     ; $60CC row 10: 3333322223.3223.322233333...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $60D3 row 11: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $60DA row 12: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $60E1 row 13: 3111322223.3223.322231113...
        db      $FF,$EA,$B3,$FC,$EA,$FF,$C0                                     ; $60E8 row 14: 3333322223.3333.322233333...
        db      $00,$EA,$B0,$00,$EA,$C0,$00                                     ; $60EF row 15: ....322223......32223.......
        db      $00,$3A,$BF,$FF,$EB,$00,$00                                     ; $60F6 row 16: .....322233333333223........
        db      $00,$0E,$AA,$AA,$AC,$00,$00                                     ; $60FD row 17: ......3222222222223.........
        db      $00,$03,$AA,$AA,$B0,$00,$00                                     ; $6104 row 18: .......32222222223..........
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $610B row 19: ........322222223...........
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $6112 row 20: .........3333333............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6119 row 21: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6120 row 22: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6127 row 23: ..........31113.............
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $612E row 24: ..........33333.............
; Complete byte-identical image record: PPQ6:$685D (HAND_MEMORY_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6135:
        db      $0C,$0C,$07,$19                                                 ; $6135 X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00 ; $6139
        db      $0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$3F,$FF ; $6149
        db      $00,$00,$00,$00,$00,$EA,$AB,$00,$00,$00,$00,$03,$AA,$AB,$30,$00 ; $6159
        db      $00,$00,$0E,$AA,$AB,$3C,$00,$00,$00,$3A,$AA,$AB,$3B,$00,$00,$00 ; $6169
        db      $EA,$FF,$FF,$3A,$C0,$00,$FF,$EA,$C0,$00,$3A,$FF,$C0,$D5,$EA,$CF ; $6179
        db      $FF,$FA,$D5,$C0,$D5,$EA,$CE,$AA,$AA,$D5,$C0,$D5,$EA,$CE,$AA,$AA ; $6189
        db      $D5,$C0,$FF,$EA,$CF,$FF,$FA,$FF,$C0,$00,$EA,$C0,$00,$3A,$C0,$00 ; $6199
        db      $00,$3A,$FF,$FF,$3B,$00,$00,$00,$0E,$AA,$AB,$3C,$00,$00,$00,$03 ; $61A9
        db      $AA,$AB,$30,$00,$00,$00,$00,$EA,$AB,$00,$00,$00,$00,$00,$3F,$FF ; $61B9
        db      $00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00 ; $61C9
        db      $00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00     ; $61D9
REPLICATED_IMAGE_6135_END:
        db      $0E,$0F,$08,$1C,$00,$00,$00,$FF,$C0,$00                         ; $61E8
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$30,$00,$00,$D5,$C0,$00 ; $61F2
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$03,$00,$03,$FF,$F0,$00 ; $6202
        db      $03,$00,$00,$00,$0E,$AA,$AC,$00,$30,$00,$C0,$C0,$3A,$AA,$AB,$00 ; $6212
        db      $00,$00,$0C,$00,$FF,$FA,$FF,$C3,$00,$FC,$00,$0C,$00,$3A,$C0,$00 ; $6222
        db      $0C,$00,$00,$33,$00,$3A,$C0,$30,$C0,$00,$00,$03,$00,$3A,$C0,$00 ; $6232
        db      $00,$00,$00,$00,$00,$3A,$C0,$00,$00,$00,$00,$0F,$FF,$3A,$CF,$FC ; $6242
        db      $00,$00,$0F,$FE,$AB,$3A,$CE,$AF,$FC,$00,$0D,$5E,$AB,$3F,$CE,$AD ; $6252
        db      $5C,$00,$0D,$5E,$AB,$00,$0E,$AD,$5C,$00,$0D,$5E,$AB,$00,$0E,$AD ; $6262
        db      $5C,$00,$0F,$FE,$AB,$00,$0E,$AF,$FC,$00,$00,$0E,$AB,$00,$0E,$AC ; $6272
        db      $00,$00,$00,$03,$AB,$FF,$FE,$B0,$00,$00,$00,$00,$EA,$AA,$AA,$C0 ; $6282
        db      $00,$00,$00,$00,$3A,$AA,$AB,$00,$00,$00,$00,$00,$0E,$AA,$AC,$00 ; $6292
        db      $00,$00,$00,$00,$03,$FF,$F0,$00,$00,$00,$00,$00,$00,$D5,$C0,$00 ; $62A2
        db      $00,$00,$00,$00,$00,$D5,$C0,$00,$00,$00,$00,$00,$00,$D5,$C0,$00 ; $62B2
        db      $00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00                         ; $62C2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_02:
        db      $0C,$0C,$07,$19                                                 ; $62CC X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $62D0 row 00: ..........33333.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $62D7 row 01: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $62DE row 02: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $62E5 row 03: ..........31113.............
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $62EC row 04: .........3333333............
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $62F3 row 05: ........322222223...........
        db      $00,$03,$FF,$AF,$F0,$00,$00                                     ; $62FA row 06: .......33333223333..........
        db      $00,$00,$03,$AC,$00,$00,$00                                     ; $6301 row 07: ...........3223.............
        db      $00,$3F,$F3,$AC,$FF,$00,$00                                     ; $6308 row 08: .....33333.3223.3333........
        db      $00,$EA,$B3,$AC,$EA,$C0,$00                                     ; $630F row 09: ....322223.3223.32223.......
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0                                     ; $6316 row 10: 3333322223.3223.322233333...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $631D row 11: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $6324 row 12: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $632B row 13: 3111322223.3223.322231113...
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0                                     ; $6332 row 14: 3333322223.3223.322233333...
        db      $00,$EA,$B3,$FC,$EA,$C0,$00                                     ; $6339 row 15: ....322223.3333.32223.......
        db      $00,$3A,$B0,$00,$EB,$00,$00                                     ; $6340 row 16: .....32223......3223........
        db      $00,$0E,$BF,$FF,$EC,$00,$00                                     ; $6347 row 17: ......3223333333323.........
        db      $00,$03,$AA,$AA,$B0,$00,$00                                     ; $634E row 18: .......32222222223..........
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $6355 row 19: ........322222223...........
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $635C row 20: .........3333333............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6363 row 21: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $636A row 22: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6371 row 23: ..........31113.............
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6378 row 24: ..........33333.............
        db      $0D,$0F,$08                                                     ; $637F preserved bytes
        db      $1C,$00,$00,$03,$FF,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00 ; $6382
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00 ; $6392
        db      $00,$00,$00,$0F,$FF,$C0,$00,$00,$00,$00,$00,$3A,$AA,$B0,$00,$00 ; $63A2
        db      $00,$C3,$00,$FF,$EB,$FC,$0C,$CC,$C0,$00,$30,$00,$EB,$00,$C0,$00 ; $63B2
        db      $00,$03,$03,$00,$EB,$00,$03,$00,$00,$30,$30,$30,$EB,$0C,$30,$30 ; $63C2
        db      $00,$00,$00,$00,$EB,$00,$00,$00,$00,$00,$0F,$FC,$EB,$3F,$C0,$00 ; $63D2
        db      $00,$00,$3A,$AC,$EB,$3A,$B0,$00,$00,$3F,$FA,$AC,$EB,$3A,$BF,$F0 ; $63E2
        db      $00,$35,$7A,$AC,$EB,$3A,$B5,$70,$00,$35,$7A,$AC,$FF,$3A,$B5,$70 ; $63F2
        db      $00,$35,$7A,$AC,$00,$3A,$B5,$70,$00,$3F,$FA,$AC,$00,$3A,$BF,$F0 ; $6402
        db      $00,$00,$3A,$AC,$00,$3A,$B0,$00,$00,$00,$0E,$AC,$00,$3A,$C0,$00 ; $6412
        db      $00,$00,$03,$AF,$FF,$FB,$00,$00,$00,$00,$00,$EA,$AA,$AC,$00,$00 ; $6422
        db      $00,$00,$00,$3A,$AA,$B0,$00,$00,$00,$00,$00,$0F,$FF,$C0,$00,$00 ; $6432
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$57,$00,$00,$00 ; $6442
        db      $00,$00,$00,$03,$57,$00,$00,$00,$00,$00,$00,$03,$FF,$00,$00,$00 ; $6452
        db      $00                                                             ; $6462 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_03:
        db      $0C,$0C,$07,$19                                                 ; $6463 X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6467 row 00: ..........33333.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $646E row 01: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6475 row 02: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $647C row 03: ..........31113.............
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $6483 row 04: .........3333333............
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $648A row 05: ........322222223...........
        db      $00,$03,$FF,$AF,$F0,$00,$00                                     ; $6491 row 06: .......33333223333..........
        db      $00,$00,$03,$AC,$00,$00,$00                                     ; $6498 row 07: ...........3223.............
        db      $00,$3F,$F3,$AC,$FF,$00,$00                                     ; $649F row 08: .....33333.3223.3333........
        db      $00,$EA,$B3,$AC,$EA,$C0,$00                                     ; $64A6 row 09: ....322223.3223.32223.......
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0                                     ; $64AD row 10: 3333322223.3223.322233333...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $64B4 row 11: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $64BB row 12: 3111322223.3223.322231113...
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0                                     ; $64C2 row 13: 3111322223.3223.322231113...
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0                                     ; $64C9 row 14: 3333322223.3223.322233333...
        db      $00,$EA,$B3,$FC,$EA,$C0,$00                                     ; $64D0 row 15: ....322223.3333.32223.......
        db      $00,$3A,$B0,$00,$EB,$00,$00                                     ; $64D7 row 16: .....32223......3223........
        db      $00,$0E,$BF,$FF,$EC,$00,$00                                     ; $64DE row 17: ......3223333333323.........
        db      $00,$03,$AA,$AA,$B0,$00,$00                                     ; $64E5 row 18: .......32222222223..........
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $64EC row 19: ........322222223...........
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $64F3 row 20: .........3333333............
        db      $00,$00,$0E,$AC,$00,$00,$00                                     ; $64FA row 21: ..........32223.............
        db      $00,$00,$0E,$AC,$00,$00,$00                                     ; $6501 row 22: ..........32223.............
        db      $00,$00,$0E,$AC,$00,$00,$00                                     ; $6508 row 23: ..........32223.............
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $650F row 24: ..........33333.............
        db      $0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00                 ; $6516 preserved bytes
        db      $00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D ; $6522
        db      $5C,$00,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00,$EA,$AA,$C0 ; $6532
        db      $00,$00,$00,$03,$AA,$AA,$C0,$00,$00,$00,$0E,$AA,$AA,$CC,$00,$00 ; $6542
        db      $00,$3A,$AA,$AA,$CF,$00,$00,$00,$EB,$FF,$FF,$CE,$C0,$00,$FF,$EB ; $6552
        db      $00,$00,$0E,$FF,$C0,$EA,$EB,$3F,$FF,$FE,$D5,$C0,$EA,$EB,$3A,$AA ; $6562
        db      $AA,$D5,$C0,$EA,$EB,$3A,$AA,$AA,$D5,$C0,$FF,$EB,$3F,$FF,$FE,$FF ; $6572
        db      $C0,$00,$EB,$00,$00,$0E,$C0,$00,$00,$3B,$FF,$FF,$CF,$00,$00,$00 ; $6582
        db      $0E,$AA,$AA,$CC,$00,$00,$00,$03,$AA,$AA,$C0,$00,$00,$00,$00,$EA ; $6592
        db      $AA,$C0,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00,$0D,$5C,$00 ; $65A2
        db      $00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00 ; $65B2
        db      $00,$00,$0F,$FC,$00,$00,$00,$0C,$0F,$07,$1C,$00,$00,$0F,$FC,$00 ; $65C2
        db      $00,$00,$00,$00,$0D,$5C,$00,$00,$00,$00,$00,$0D,$5C,$00,$00,$00 ; $65D2
        db      $00,$00,$0D,$5C,$00,$00,$00,$00,$00,$3F,$FF,$00,$00,$00,$00,$00 ; $65E2
        db      $EA,$AA,$C0,$0C,$00,$03,$03,$FF,$AF,$F0,$C0,$00,$00,$30,$03,$AC ; $65F2
        db      $0C,$3C,$00,$03,$C3,$03,$AC,$33,$00,$00,$00,$0C,$C3,$AC,$30,$00 ; $6602
        db      $00,$00,$00,$C3,$AC,$C0,$00,$00,$00,$3F,$F3,$AC,$FF,$00,$00,$00 ; $6612
        db      $EA,$B3,$AC,$EA,$C0,$00,$FF,$EA,$B3,$AC,$EA,$FF,$C0,$D5,$EA,$B3 ; $6622
        db      $AC,$EA,$D5,$C0,$D5,$EA,$B3,$FC,$EA,$D5,$C0,$D5,$EA,$B0,$00,$EA ; $6632
        db      $D5,$C0,$FF,$EA,$B0,$00,$EA,$FF,$C0,$00,$EA,$B0,$00,$EA,$C0,$00 ; $6642
        db      $00,$3A,$B0,$00,$EB,$00,$00,$00,$0E,$BF,$FF,$EC,$00,$00,$00,$03 ; $6652
        db      $AA,$AA,$B0,$00,$00,$00,$00,$EA,$AA,$C0,$00,$00,$00,$00,$3F,$FF ; $6662
        db      $00,$00,$00,$00,$00,$0E,$AC,$00,$00,$00,$00,$00,$0E,$AC,$00,$00 ; $6672
        db      $00,$00,$00,$0E,$AC,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00     ; $6682 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 4 bytes/row = 16 pixels, 15 rows; 60 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_04:
        db      $05,$0E,$04,$0F                                                 ; $6691 X reference, Y reference, source-byte width, height
        db      $00,$FF,$C0,$00                                                 ; $6695 row 00: ....33333.......
        db      $00,$D5,$C0,$00                                                 ; $6699 row 01: ....31113.......
        db      $00,$D5,$C0,$00                                                 ; $669D row 02: ....31113.......
        db      $00,$D5,$C0,$00                                                 ; $66A1 row 03: ....31113.......
        db      $03,$FF,$F0,$00                                                 ; $66A5 row 04: ...3333333......
        db      $0E,$AA,$AC,$00                                                 ; $66A9 row 05: ..322222223.....
        db      $3A,$AA,$AB,$00                                                 ; $66AD row 06: .32222222223....
        db      $FF,$FA,$FF,$C0                                                 ; $66B1 row 07: 3333332233333...
        db      $00,$3A,$C0,$00                                                 ; $66B5 row 08: .....3223.......
        db      $00,$3A,$C0,$00                                                 ; $66B9 row 09: .....3223.......
        db      $00,$3A,$C0,$00                                                 ; $66BD row 10: .....3223.......
        db      $00,$3A,$C0,$00                                                 ; $66C1 row 11: .....3223.......
        db      $00,$3A,$C0,$00                                                 ; $66C5 row 12: .....3223.......
        db      $00,$3A,$C0,$00                                                 ; $66C9 row 13: .....3223.......
        db      $00,$3F,$C0,$00                                                 ; $66CD row 14: .....3333.......
        db      $00                                                             ; $66D1 preserved bytes
        db      $05,$04,$0D,$00,$03,$00,$00,$00,$03,$C0,$00,$00,$03,$B0,$00,$00 ; $66D2
        db      $03,$AC,$00,$00,$03,$AF,$FC,$FF,$FF,$AD,$5C,$EA,$AA,$AD,$5C,$EA ; $66E2
        db      $AA,$AD,$5C,$FF,$FF,$AF,$FC,$00,$03,$AC,$00,$00,$03,$B0,$00,$00 ; $66F2
        db      $03,$C0,$00,$00,$03,$00,$00                                     ; $6702 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_C native 2-bpp image
; 7 bytes/row = 28 pixels, 16 rows; 112 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_C_IMG_05:
        db      $09,$07,$07,$10                                                 ; $6709 X reference, Y reference, source-byte width, height
        db      $00,$FF,$F0,$00,$FF,$C0,$00                                     ; $670D row 00: ....333333......33333.......
        db      $FF,$EA,$B0,$00,$EA,$FF,$C0                                     ; $6714 row 01: 3333322223......322233333...
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0                                     ; $671B row 02: 3111322223......322231113...
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0                                     ; $6722 row 03: 3111322223......322231113...
        db      $D5,$EA,$B0,$00,$EA,$D5,$C0                                     ; $6729 row 04: 3111322223......322231113...
        db      $FF,$EA,$B0,$00,$EA,$FF,$C0                                     ; $6730 row 05: 3333322223......322233333...
        db      $00,$EA,$B0,$00,$EA,$C0,$00                                     ; $6737 row 06: ....322223......32223.......
        db      $00,$3A,$BF,$FF,$EB,$00,$00                                     ; $673E row 07: .....322233333333223........
        db      $00,$0E,$AA,$AA,$AC,$00,$00                                     ; $6745 row 08: ......3222222222223.........
        db      $00,$03,$AA,$AA,$B0,$00,$00                                     ; $674C row 09: .......32222222223..........
        db      $00,$00,$EA,$AA,$C0,$00,$00                                     ; $6753 row 10: ........322222223...........
        db      $00,$00,$3F,$FF,$00,$00,$00                                     ; $675A row 11: .........3333333............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6761 row 12: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $6768 row 13: ..........31113.............
        db      $00,$00,$0D,$5C,$00,$00,$00                                     ; $676F row 14: ..........31113.............
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6776 row 15: ..........33333.............
        db      $08,$09,$04,$19,$00                                             ; $677D preserved bytes
        db      $00,$0F,$FC,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00 ; $6782
        db      $00,$3F,$FF,$00,$00,$EA,$AB,$00,$03,$AA,$AB,$00,$0E,$AA,$AB,$00 ; $6792
        db      $3A,$AA,$AB,$00,$EA,$FF,$FF,$FF,$EA,$C0,$00,$D5,$EA,$C0,$00,$D5 ; $67A2
        db      $EA,$C0,$00,$D5,$EA,$C0,$00,$FF,$EA,$C0,$00,$00,$EA,$C0,$00,$00 ; $67B2
        db      $3A,$FF,$FF,$00,$0E,$AA,$AB,$00,$03,$AA,$AB,$00,$00,$EA,$AB,$00 ; $67C2
        db      $00,$3F,$FF,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00,$00,$0D,$5C,$00 ; $67D2
        db      $00,$0F,$FC,$04,$00,$89,$00,$03,$91,$66,$00,$03,$D1,$66,$C0,$03 ; $67E2
        db      $91,$66,$C0,$03,$D1,$66,$00,$00,$E8,$67,$02,$00,$81,$04,$82,$60 ; $67F2
        db      $04,$E8,$61,$00,$FF,$67,$02,$00,$81,$04,$CC,$62,$04,$7F,$63,$00 ; $6802
        db      $0B,$68,$02,$00,$81,$04,$63,$64,$04,$C9,$65,$00,$17,$68         ; $6812 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_01:
        db      $0C,$0C,$07,$19                                                 ; $6820 X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6824 row 00: ..........33333.............
        db      $00,$00,$FF,$F0,$F0,$00,$00                                     ; $682B row 01: ........333333..33..........
        db      $00,$0F,$FF,$C3,$FC,$00,$00                                     ; $6832 row 02: ......3333333..3333.........
        db      $00,$3F,$FF,$0F,$FF,$00,$00                                     ; $6839 row 03: .....3333333..333333........
        db      $00,$FF,$FC,$3F,$7F,$C0,$00                                     ; $6840 row 04: ....3333333..33313333.......
        db      $03,$FF,$F0,$FD,$5F,$F0,$00                                     ; $6847 row 05: ...3333333..3331113333......
        db      $0F,$FF,$C3,$F5,$57,$FC,$00                                     ; $684E row 06: ..3333333..333111113333.....
        db      $0F,$FF,$0F,$D5,$55,$FC,$00                                     ; $6855 row 07: ..333333..3331111111333.....
        db      $3F,$FC,$3F,$FF,$FF,$FF,$00                                     ; $685C row 08: .333333..333333333333333....
        db      $3F,$F0,$FF,$FF,$FF,$FF,$00                                     ; $6863 row 09: .33333..3333333333333333....
        db      $FF,$C0,$00,$00,$00,$FF,$C0                                     ; $686A row 10: 33333...............33333...
        db      $FF,$FF,$FF,$FF,$C3,$FF,$C0                                     ; $6871 row 11: 33333333333333333..333333...
        db      $FF,$FF,$FF,$FF,$0F,$FF,$C0                                     ; $6878 row 12: 3333333333333333..3333333...
        db      $FF,$55,$57,$FC,$3F,$FF,$C0                                     ; $687F row 13: 333311111113333..33333333...
        db      $FF,$D5,$5F,$F0,$FD,$FF,$C0                                     ; $6886 row 14: 33333111113333..333133333...
        db      $3F,$F5,$7F,$C3,$F5,$FF,$00                                     ; $688D row 15: .333331113333..333113333....
        db      $3F,$FD,$FF,$0F,$D5,$FF,$00                                     ; $6894 row 16: .33333313333..3331113333....
        db      $0F,$FF,$FC,$3F,$55,$FC,$00                                     ; $689B row 17: ..333333333..3331111333.....
        db      $0F,$FF,$F0,$FD,$55,$FC,$00                                     ; $68A2 row 18: ..33333333..33311111333.....
        db      $03,$FF,$C3,$F5,$55,$F0,$00                                     ; $68A9 row 19: ...333333..33311111133......
        db      $00,$FF,$0F,$FF,$FF,$C0,$00                                     ; $68B0 row 20: ....3333..33333333333.......
        db      $00,$3C,$3F,$FF,$FF,$00,$00                                     ; $68B7 row 21: .....33..33333333333........
        db      $00,$00,$FF,$FF,$FC,$00,$00                                     ; $68BE row 22: ........33333333333.........
        db      $00,$03,$FF,$FF,$C0,$00,$00                                     ; $68C5 row 23: .......3333333333...........
        db      $00,$00,$3F,$FC,$00,$00,$00                                     ; $68CC row 24: .........333333.............
        db      $0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FF,$FF     ; $68D3 preserved bytes
        db      $C0,$00,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$3F,$FF,$FF,$FF,$00 ; $68E2
        db      $00,$00,$FF,$FD,$FF,$FF,$C0,$00,$03,$FF,$F5,$F3,$FF,$F0,$00,$03 ; $68F2
        db      $FF,$D5,$F0,$FF,$FC,$00,$30,$FF,$55,$F0,$3F,$FC,$00,$3C,$3F,$D5 ; $6902
        db      $F3,$0F,$FF,$00,$FF,$0F,$F5,$F3,$C3,$FF,$00,$FF,$C3,$FD,$F3,$F0 ; $6912
        db      $FF,$C0,$FF,$F0,$FF,$F3,$FC,$3F,$C0,$FF,$FC,$3F,$F3,$FF,$0F,$C0 ; $6922
        db      $FF,$FF,$0F,$F3,$DF,$C3,$C0,$FF,$DF,$C3,$F3,$D7,$F0,$C0,$3F,$D7 ; $6932
        db      $F0,$F3,$D5,$FC,$00,$3F,$D5,$FC,$33,$D5,$7F,$00,$0F,$D5,$7F,$03 ; $6942
        db      $D5,$FF,$00,$0F,$D5,$5F,$C3,$D7,$FC,$00,$03,$D5,$57,$F3,$DF,$F0 ; $6952
        db      $00,$00,$FF,$FF,$FF,$FF,$C0,$00,$00,$3F,$FF,$FF,$FF,$00,$00,$00 ; $6962
        db      $0F,$FF,$FF,$FC,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$0F ; $6972
        db      $FC,$00,$00,$00,$10,$0B,$08,$18,$00,$00,$0F,$FC,$00,$03,$C0,$00 ; $6982
        db      $00,$00,$FF,$F0,$00,$0F,$F0,$00,$00,$0F,$FF,$C0,$00,$3F,$FC,$00 ; $6992
        db      $00,$3F,$FF,$00,$00,$FD,$FF,$00,$00,$FF,$FC,$00,$03,$F5,$7F,$C0 ; $69A2
        db      $03,$FF,$F0,$00,$0F,$D5,$5F,$F0,$0F,$FF,$C0,$00,$3F,$55,$57,$F0 ; $69B2
        db      $0F,$FF,$00,$00,$FF,$FF,$FF,$FC,$3F,$FC,$00,$03,$FF,$FF,$FF,$FC ; $69C2
        db      $3F,$F0,$00,$00,$00,$00,$03,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FF ; $69D2
        db      $FF,$FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$FF,$FF,$00,$00,$FF,$FF ; $69E2
        db      $FF,$55,$57,$FC,$00,$03,$F7,$FF,$FF,$D5,$5F,$F0,$00,$0F,$D7,$FC ; $69F2
        db      $3F,$F5,$7F,$C0,$00,$3F,$57,$FC,$3F,$FD,$FF,$00,$00,$FD,$57,$F0 ; $6A02
        db      $0F,$FF,$FC,$00,$03,$F5,$57,$F0,$0F,$FF,$F0,$00,$0F,$D5,$57,$C0 ; $6A12
        db      $03,$FF,$C0,$00,$3F,$FF,$FF,$00,$00,$FF,$00,$00,$FF,$FF,$FC,$00 ; $6A22
        db      $00,$3C,$00,$03,$FF,$FF,$F0,$00,$00,$00,$00,$0F,$FF,$FF,$00,$00 ; $6A32
        db      $00,$00,$00,$00,$FF,$F0,$00,$00,$0C,$10,$06,$20,$00,$00,$3F,$F0 ; $6A42
        db      $00,$00,$00,$03,$FF,$FF,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$FF ; $6A52
        db      $FF,$FF,$FC,$00,$03,$FF,$F7,$FF,$FF,$00,$0F,$FF,$D7,$CF,$FF,$C0 ; $6A62
        db      $0F,$FF,$57,$C3,$FF,$F0,$03,$FD,$57,$C0,$FF,$F0,$00,$FF,$57,$C0 ; $6A72
        db      $3F,$FC,$00,$3F,$D7,$C0,$0F,$FC,$00,$0F,$F7,$C0,$03,$FF,$00,$03 ; $6A82
        db      $FF,$C0,$00,$FF,$00,$00,$FF,$C0,$00,$3F,$00,$00,$3F,$C0,$00,$0F ; $6A92
        db      $30,$00,$0F,$C0,$00,$03,$3C,$00,$03,$C3,$00,$00,$FF,$00,$00,$C3 ; $6AA2
        db      $C0,$00,$FF,$C0,$00,$03,$F0,$00,$FF,$F0,$00,$03,$FC,$00,$FF,$FC ; $6AB2
        db      $00,$03,$FF,$00,$FF,$FF,$00,$03,$DF,$C0,$FF,$DF,$C0,$03,$D7,$F0 ; $6AC2
        db      $3F,$D7,$F0,$03,$D5,$FC,$3F,$D5,$FC,$03,$D5,$7F,$0F,$D5,$7F,$03 ; $6AD2
        db      $D5,$FF,$0F,$D5,$5F,$C3,$D7,$FC,$03,$D5,$57,$F3,$DF,$F0,$00,$FF ; $6AE2
        db      $FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00 ; $6AF2
        db      $00,$00,$FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00                 ; $6B02 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_02:
        db      $0C,$0C,$07,$19                                                 ; $6B0E X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00                                     ; $6B12 row 00: ..........33333.............
        db      $00,$00,$FF,$F0,$F0,$00,$00                                     ; $6B19 row 01: ........333333..33..........
        db      $00,$0F,$FF,$C3,$FC,$00,$00                                     ; $6B20 row 02: ......3333333..3333.........
        db      $00,$3F,$FF,$0F,$FF,$00,$00                                     ; $6B27 row 03: .....3333333..333333........
        db      $00,$FF,$FC,$3F,$7F,$C0,$00                                     ; $6B2E row 04: ....3333333..33313333.......
        db      $03,$FF,$F0,$FD,$5F,$F0,$00                                     ; $6B35 row 05: ...3333333..3331113333......
        db      $0F,$FF,$C3,$F5,$57,$FC,$00                                     ; $6B3C row 06: ..3333333..333111113333.....
        db      $0F,$FF,$0F,$D5,$55,$FC,$00                                     ; $6B43 row 07: ..333333..3331111111333.....
        db      $3F,$FC,$3F,$FF,$FF,$FF,$00                                     ; $6B4A row 08: .333333..333333333333333....
        db      $3F,$F0,$FF,$FF,$FF,$FF,$00                                     ; $6B51 row 09: .33333..3333333333333333....
        db      $FF,$C0,$00,$00,$00,$FF,$C0                                     ; $6B58 row 10: 33333...............33333...
        db      $FF,$FF,$FF,$FF,$C3,$FF,$C0                                     ; $6B5F row 11: 33333333333333333..333333...
        db      $FF,$FF,$FF,$FF,$0F,$DF,$C0                                     ; $6B66 row 12: 3333333333333333..3331333...
        db      $FF,$55,$57,$FC,$3F,$5F,$C0                                     ; $6B6D row 13: 333311111113333..33311333...
        db      $FF,$D5,$5F,$F0,$FD,$5F,$C0                                     ; $6B74 row 14: 33333111113333..333111333...
        db      $3F,$F5,$7F,$C3,$F5,$5F,$00                                     ; $6B7B row 15: .333331113333..333111133....
        db      $3F,$FD,$FF,$0F,$D5,$5F,$00                                     ; $6B82 row 16: .33333313333..3331111133....
        db      $0F,$FF,$FC,$3F,$FF,$FC,$00                                     ; $6B89 row 17: ..333333333..3333333333.....
        db      $0F,$FF,$F0,$FD,$FF,$FC,$00                                     ; $6B90 row 18: ..33333333..33313333333.....
        db      $03,$FF,$C3,$F5,$FF,$F0,$00                                     ; $6B97 row 19: ...333333..33311333333......
        db      $00,$FF,$0F,$D5,$FF,$C0,$00                                     ; $6B9E row 20: ....3333..33311133333.......
        db      $00,$3C,$3F,$55,$FF,$00,$00                                     ; $6BA5 row 21: .....33..33311113333........
        db      $00,$00,$FD,$55,$FC,$00,$00                                     ; $6BAC row 22: ........33311111333.........
        db      $00,$03,$FF,$FF,$C0,$00,$00                                     ; $6BB3 row 23: .......3333333333...........
        db      $00,$00,$3F,$FC,$00,$00,$00                                     ; $6BBA row 24: .........333333.............
        db      $0C                                                             ; $6BC1 preserved bytes
        db      $0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FF,$FF,$C0,$00 ; $6BC2
        db      $00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$3F,$FF,$FF,$FF,$00,$00,$00 ; $6BD2
        db      $FF,$FD,$FF,$FF,$C0,$00,$03,$FF,$F5,$F3,$FF,$F0,$00,$03,$FF,$D5 ; $6BE2
        db      $F0,$FF,$FC,$00,$30,$FF,$55,$F0,$3F,$FC,$00,$3C,$3F,$D5,$F3,$0F ; $6BF2
        db      $FF,$00,$FF,$0F,$F5,$F3,$C3,$FF,$00,$FF,$C3,$FD,$F3,$F0,$FF,$C0 ; $6C02
        db      $F7,$F0,$FF,$F3,$FC,$3F,$C0,$F5,$FC,$3F,$F3,$FF,$0F,$C0,$F5,$7F ; $6C12
        db      $0F,$F3,$DF,$C3,$C0,$F5,$5F,$C3,$F3,$D7,$F0,$C0,$35,$57,$F0,$F3 ; $6C22
        db      $D5,$FC,$00,$3F,$FF,$FC,$33,$D5,$7F,$00,$0F,$FF,$7F,$03,$D5,$FF ; $6C32
        db      $00,$0F,$FF,$5F,$C3,$D7,$FC,$00,$03,$FF,$57,$F3,$DF,$F0,$00,$00 ; $6C42
        db      $FF,$55,$FF,$FF,$C0,$00,$00,$3F,$55,$7F,$FF,$00,$00,$00,$0F,$FF ; $6C52
        db      $FF,$FC,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FC,$00 ; $6C62
        db      $00,$00,$10,$0B,$08,$18,$00,$00,$0F,$FC,$00,$03,$C0,$00,$00,$00 ; $6C72
        db      $FF,$F0,$00,$0F,$F0,$00,$00,$0F,$FF,$C0,$00,$3F,$FC,$00,$00,$3F ; $6C82
        db      $FF,$00,$00,$FD,$FF,$00,$00,$FF,$FC,$00,$03,$F5,$7F,$C0,$03,$FF ; $6C92
        db      $F0,$00,$0F,$D5,$5F,$F0,$0F,$FF,$C0,$00,$3F,$55,$57,$F0,$0F,$FF ; $6CA2
        db      $00,$00,$FF,$FF,$FF,$FC,$3F,$FC,$00,$03,$FF,$FF,$FF,$FC,$3F,$F0 ; $6CB2
        db      $00,$00,$00,$00,$03,$FF,$FF,$C0,$00,$00,$00,$00,$0F,$FF,$FF,$FF ; $6CC2
        db      $FF,$FF,$C0,$00,$3F,$7F,$FF,$FF,$FF,$FF,$00,$00,$FD,$7F,$FF,$55 ; $6CD2
        db      $57,$FC,$00,$03,$F5,$7F,$FF,$D5,$5F,$F0,$00,$0F,$D5,$7C,$3F,$F5 ; $6CE2
        db      $7F,$C0,$00,$3F,$55,$7C,$3F,$FD,$FF,$00,$00,$FF,$FF,$F0,$0F,$FF ; $6CF2
        db      $FC,$00,$03,$F7,$FF,$F0,$0F,$FF,$F0,$00,$0F,$D7,$FF,$C0,$03,$FF ; $6D02
        db      $C0,$00,$3F,$57,$FF,$00,$00,$FF,$00,$00,$FD,$57,$FC,$00,$00,$3C ; $6D12
        db      $00,$03,$F5,$57,$F0,$00,$00,$00,$00,$0F,$FF,$FF,$00,$00,$00,$00 ; $6D22
        db      $00,$00,$FF,$F0,$00,$00,$0C,$10,$06,$20,$00,$00,$3F,$F0,$00,$00 ; $6D32
        db      $00,$03,$FF,$FF,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$FF,$FF,$FF ; $6D42
        db      $FC,$00,$03,$FF,$F7,$FF,$FF,$00,$0F,$FF,$D7,$CF,$FF,$C0,$0F,$FF ; $6D52
        db      $57,$C3,$FF,$F0,$03,$FD,$57,$C0,$FF,$F0,$00,$FF,$57,$C0,$3F,$FC ; $6D62
        db      $00,$3F,$D7,$C0,$0F,$FC,$00,$0F,$F7,$C0,$03,$FF,$00,$03,$FF,$C0 ; $6D72
        db      $00,$FF,$00,$00,$FF,$C0,$00,$3F,$00,$00,$3F,$C0,$00,$0F,$30,$00 ; $6D82
        db      $0F,$C0,$00,$03,$3C,$00,$03,$C3,$00,$00,$FF,$00,$00,$C3,$C0,$00 ; $6D92
        db      $FF,$C0,$00,$03,$F0,$00,$F7,$F0,$00,$03,$FC,$00,$F5,$FC,$00,$03 ; $6DA2
        db      $FF,$00,$F5,$7F,$00,$03,$DF,$C0,$F5,$5F,$C0,$03,$D7,$F0,$35,$57 ; $6DB2
        db      $F0,$03,$D5,$FC,$3F,$FF,$FC,$03,$D5,$7F,$0F,$FF,$7F,$03,$D5,$FF ; $6DC2
        db      $0F,$FF,$5F,$C3,$D7,$FC,$03,$FF,$57,$F3,$DF,$F0,$00,$FF,$55,$FF ; $6DD2
        db      $FF,$C0,$00,$3F,$55,$7F,$FF,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00 ; $6DE2
        db      $FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00                         ; $6DF2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 5 bytes/row = 20 pixels, 22 rows; 110 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_03:
        db      $09,$02,$05,$16                                                 ; $6DFC X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00                                             ; $6E00 row 00: ..........33333.....
        db      $00,$00,$FF,$F0,$00                                             ; $6E05 row 01: ........333333......
        db      $00,$0F,$FF,$C0,$00                                             ; $6E0A row 02: ......3333333.......
        db      $00,$3F,$FF,$00,$00                                             ; $6E0F row 03: .....3333333........
        db      $00,$FF,$FC,$00,$00                                             ; $6E14 row 04: ....3333333.........
        db      $03,$FF,$F0,$00,$00                                             ; $6E19 row 05: ...3333333..........
        db      $0F,$FF,$C0,$00,$00                                             ; $6E1E row 06: ..3333333...........
        db      $0F,$FF,$00,$00,$00                                             ; $6E23 row 07: ..333333............
        db      $3F,$FC,$00,$00,$00                                             ; $6E28 row 08: .333333.............
        db      $3F,$F0,$00,$00,$00                                             ; $6E2D row 09: .33333..............
        db      $FF,$C0,$00,$00,$00                                             ; $6E32 row 10: 33333...............
        db      $FF,$FF,$FF,$FF,$C0                                             ; $6E37 row 11: 33333333333333333...
        db      $FF,$FF,$FF,$FF,$00                                             ; $6E3C row 12: 3333333333333333....
        db      $FF,$55,$57,$FC,$00                                             ; $6E41 row 13: 333311111113333.....
        db      $FF,$D5,$5F,$F0,$00                                             ; $6E46 row 14: 33333111113333......
        db      $3F,$F5,$7F,$C0,$00                                             ; $6E4B row 15: .333331113333.......
        db      $3F,$FD,$FF,$00,$00                                             ; $6E50 row 16: .33333313333........
        db      $0F,$FF,$FC,$00,$00                                             ; $6E55 row 17: ..333333333.........
        db      $0F,$FF,$F0,$00,$00                                             ; $6E5A row 18: ..33333333..........
        db      $03,$FF,$C0,$00,$00                                             ; $6E5F row 19: ...333333...........
        db      $00,$FF,$00,$00,$00                                             ; $6E64 row 20: ....3333............
        db      $00,$3C,$00,$00,$00                                             ; $6E69 row 21: .....33.............
        db      $02,$06,$06,$11                                                 ; $6E6E preserved bytes
        db      $00,$00,$03,$00,$00,$00,$00,$00,$03,$C0,$00,$00,$C0,$00,$03,$F0 ; $6E72
        db      $00,$00,$F0,$00,$03,$FC,$00,$00,$FC,$00,$03,$FF,$00,$00,$FF,$00 ; $6E82
        db      $03,$FF,$C0,$00,$FF,$C0,$03,$DF,$F0,$00,$3F,$F0,$03,$D7,$FC,$00 ; $6E92
        db      $3F,$FC,$03,$D5,$FF,$00,$0F,$FF,$03,$D5,$7F,$C0,$0F,$FF,$C3,$D5 ; $6EA2
        db      $FF,$F0,$03,$FF,$F3,$D7,$FF,$F0,$00,$FF,$FF,$DF,$FF,$C0,$00,$3F ; $6EB2
        db      $FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00,$00,$00,$FF,$FF,$C0,$00 ; $6EC2
        db      $00,$00,$0F,$FC,$00,$00,$13,$09,$06,$11,$00,$03,$FF,$00,$00,$00 ; $6ED2
        db      $00,$3F,$FF,$F0,$00,$00,$03,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FF ; $6EE2
        db      $C0,$00,$3F,$FF,$7F,$FF,$F0,$00,$FF,$FD,$7C,$FF,$FC,$00,$FF,$F5 ; $6EF2
        db      $7C,$3F,$FF,$00,$3F,$D5,$7C,$0F,$FF,$00,$0F,$F5,$7C,$03,$FF,$C0 ; $6F02
        db      $03,$FD,$7C,$00,$FF,$C0,$00,$FF,$7C,$00,$3F,$F0,$00,$3F,$FC,$00 ; $6F12
        db      $0F,$F0,$00,$0F,$FC,$00,$03,$F0,$00,$03,$FC,$00,$00,$F0,$00,$00 ; $6F22
        db      $FC,$00,$00,$30,$00,$00,$3C,$00,$00,$00,$00,$00,$0C,$00,$00,$00 ; $6F32
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 5 bytes/row = 20 pixels, 24 rows; 120 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_04:
        db      $0C,$0D,$05,$18                                                 ; $6F42 X reference, Y reference, source-byte width, height
        db      $00,$00,$3C,$00,$00                                             ; $6F46 row 00: .........33.........
        db      $00,$00,$FF,$00,$00                                             ; $6F4B row 01: ........3333........
        db      $00,$03,$FF,$C0,$00                                             ; $6F50 row 02: .......333333.......
        db      $00,$0F,$DF,$F0,$00                                             ; $6F55 row 03: ......33313333......
        db      $00,$3F,$57,$FC,$00                                             ; $6F5A row 04: .....3331113333.....
        db      $00,$FD,$55,$FF,$00                                             ; $6F5F row 05: ....333111113333....
        db      $03,$F5,$55,$7F,$00                                             ; $6F64 row 06: ...3331111111333....
        db      $0F,$FF,$FF,$FF,$C0                                             ; $6F69 row 07: ..333333333333333...
        db      $3F,$FF,$FF,$FF,$C0                                             ; $6F6E row 08: .3333333333333333...
        db      $00,$00,$00,$3F,$F0                                             ; $6F73 row 09: .............33333..
        db      $00,$00,$00,$FF,$F0                                             ; $6F78 row 10: ............333333..
        db      $00,$00,$03,$FF,$F0                                             ; $6F7D row 11: ...........3333333..
        db      $00,$00,$0F,$FF,$F0                                             ; $6F82 row 12: ..........33333333..
        db      $00,$00,$3F,$7F,$F0                                             ; $6F87 row 13: .........333133333..
        db      $00,$00,$FD,$7F,$C0                                             ; $6F8C row 14: ........333113333...
        db      $00,$03,$F5,$7F,$C0                                             ; $6F91 row 15: .......3331113333...
        db      $00,$0F,$D5,$7F,$00                                             ; $6F96 row 16: ......3331111333....
        db      $00,$3F,$55,$7F,$00                                             ; $6F9B row 17: .....33311111333....
        db      $00,$FD,$55,$7C,$00                                             ; $6FA0 row 18: ....33311111133.....
        db      $03,$FF,$FF,$F0,$00                                             ; $6FA5 row 19: ...33333333333......
        db      $0F,$FF,$FF,$C0,$00                                             ; $6FAA row 20: ..33333333333.......
        db      $3F,$FF,$FF,$00,$00                                             ; $6FAF row 21: .33333333333........
        db      $FF,$FF,$F0,$00,$00                                             ; $6FB4 row 22: 3333333333..........
        db      $0F,$FF,$00,$00,$00                                             ; $6FB9 row 23: ..333333............
        db      $0A,$0C,$06,$12                                                 ; $6FBE preserved bytes
        db      $30,$00,$00,$00,$00,$00,$3C,$00,$00,$03,$00,$00,$FF,$00,$00,$03 ; $6FC2
        db      $C0,$00,$FF,$C0,$00,$03,$F0,$00,$FF,$F0,$00,$03,$FC,$00,$FF,$FC ; $6FD2
        db      $00,$03,$FF,$00,$FF,$FF,$00,$03,$DF,$C0,$FF,$DF,$C0,$03,$D7,$F0 ; $6FE2
        db      $3F,$D7,$F0,$03,$D5,$FC,$3F,$D5,$FC,$03,$D5,$7F,$0F,$D5,$7F,$03 ; $6FF2
        db      $D5,$FF,$0F,$D5,$5F,$C3,$D7,$FC,$03,$D5,$57,$F3,$DF,$F0,$00,$FF ; $7002
        db      $FF,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FF,$00,$00,$0F,$FF,$FF,$FC,$00 ; $7012
        db      $00,$00,$FF,$FF,$C0,$00,$00,$00,$0F,$FC,$00,$00,$04,$00,$89,$00 ; $7022
        db      $04,$FC,$6D,$00,$04,$D8,$6E,$C0,$04,$FC,$6D,$C0,$04,$D8,$6E,$00 ; $7032
        db      $00,$31,$70,$02,$00,$81,$03,$20,$68,$04,$86,$69,$00,$48,$70,$02 ; $7042
        db      $00,$81,$04,$0E,$6B,$05,$74,$6C,$00,$54,$70,$00,$00,$90,$0A,$00 ; $7052
        db      $FD,$FF,$40,$06,$00,$00,$24,$15,$00,$E6,$FF,$70,$02,$08,$FD,$00 ; $7062
        db      $00,$F0,$1A,$00,$0B,$00,$80,$03,$70,$01,$00,$00,$C0,$00,$00,$1D ; $7072
        db      $00,$00,$00,$C0,$03,$00,$00,$94,$E7,$FF,$0D,$00,$B8,$FC,$C0,$01 ; $7082
        db      $00,$00,$88,$DA,$FF,$08,$00,$40,$FC,$C0,$00,$00,$00,$42,$FD,$FF ; $7092
        db      $BF,$FF,$D0,$FF,$18,$FC,$00,$00,$00,$90,$AA,$FF,$BA,$FF,$80,$02 ; $70A2
        db      $00,$00,$FA,$9F,$00,$16,$00,$A0,$04,$B0,$00,$00,$00,$87,$AE,$FF ; $70B2
        db      $0F,$00,$68,$FB,$C8,$00,$00,$00,$00,$90,$AA,$FF,$0A,$00,$80,$03 ; $70C2
        db      $00,$00,$FC,$A6,$00,$0E,$00,$A8,$04,$70,$00,$00,$00,$74,$7B,$FF ; $70D2
        db      $D9,$FF,$88,$FB,$A8,$FE,$00,$00,$10,$2C,$00,$EE,$FF,$50,$04,$38 ; $70E2
        db      $FE,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$C0,$03,$00,$00,$E2,$2C,$00 ; $70F2
        db      $27,$00,$74,$03,$20,$03,$00,$00,$42,$FC,$FF,$B0,$FF,$C4,$FF,$54 ; $7102
        db      $FB,$00,$00,$E0,$26,$00,$26,$00,$4C,$03,$4C,$03,$00,$C9,$70,$F4 ; $7112
        db      $70,$A9,$70,$1E,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65 ; $7122
        db      $20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72 ; $7132
        db      $65,$3F,$00,$00,$90,$1B,$00,$E1,$FF,$40,$02,$00,$00,$40,$00,$00 ; $7142
        db      $CC,$FF,$00,$00,$18,$FC,$00,$00,$9F,$F0,$FF,$0F,$00,$30,$FD,$B0 ; $7152
        db      $02,$01,$00,$00,$51,$F7,$FF,$EB,$FF,$70,$FE,$70,$FC,$00,$00,$00 ; $7162
        db      $90,$22,$00,$DF,$FF,$40,$02,$00,$00,$40,$00,$00,$CC,$FF,$00,$00 ; $7172
        db      $B8,$FB,$00,$00,$D8,$0E,$00,$15,$00,$58,$02,$88,$03,$01,$00,$00 ; $7182
        db      $31,$09,$00,$E6,$FF,$88,$01,$08,$FC,$00                         ; $7192 preserved bytes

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

        db      $CF,$99,$15,$09,$01,$E7,$F6,$3A,$05,$14,$1F,$A8,$1E,$09         ; $7244 preserved bytes
        db      $01,$15,$53,$B4,$1C,$09,$01,$44,$71,$D4,$24,$37,$23,$09,$01,$7D ; $7252
        db      $53,$B4,$1C,$37,$23,$02,$23,$FD,$00,$CF,$99,$15,$D5,$4B,$14,$1F ; $7262
        db      $A8,$1E,$09,$01,$EA,$53,$B4,$1C,$09,$01,$70,$71,$D4,$24,$37,$23 ; $7272
        db      $09,$01,$52,$54,$B4,$1C,$37,$23,$02,$23,$FD,$00,$02,$44,$72,$6B ; $7282
        db      $72                                                             ; $7292 preserved bytes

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
        db      $04                                                             ; $7307 action count
        dw      COMPLETE_FIGURE_A_SETUP_ACTION                                  ; $7308 setup action
        dw      COMPLETE_FIGURE_A_CORRECT_ACTION                                ; $730A correct answer
        dw      COMPLETE_FIGURE_A_SECOND_ACTION                                 ; $730C second answer
        dw      COMPLETE_FIGURE_A_REMAINING_ACTION                              ; $730E remaining answer

; Rooted by tier slots 0, 3, 4, 7.
COMPLETE_FIGURE_A_T0_3_4_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_A_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$50,$00,$F6,$FF,$40,$05                             ; $7317
        db      $00,$00,$8A,$CB,$FF,$0D,$00,$40,$FC,$F0,$00,$00,$00,$A0,$F5,$FF ; $7320
        db      $0B,$00,$50,$FD,$B0,$02,$00,$00,$CA,$04,$00,$10,$00,$E8,$00,$A8 ; $7330
        db      $03,$00,$00,$FD,$10,$00,$01,$00,$C0,$03,$40,$00,$00,$00,$3E,$03 ; $7340
        db      $00,$C5,$FF,$30,$00,$18,$FC,$00,$00,$00,$90,$AA,$FF,$0A,$00,$C0 ; $7350
        db      $03,$00,$00,$0C,$58,$00,$E6,$FF,$B0,$03,$E8,$FE,$00,$00,$70,$CA ; $7360
        db      $FF,$E9,$FF,$78,$FC,$88,$FE,$00,$00,$00,$5F,$00,$00,$00,$E8,$03 ; $7370
        db      $00,$00,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$C0,$03,$00,$00,$EE,$4F ; $7380
        db      $00,$25,$00,$80,$03,$A8,$01,$00,$00,$59,$E5,$FF,$D9,$FF,$C8,$FD ; $7390
        db      $D0,$FC,$00,$00,$03,$4D,$00,$FA,$FF,$E0,$03,$B8,$FF,$00,$00,$00 ; $73A0
        db      $90,$AA,$FF,$BA,$FF,$C0,$03,$00,$00,$E4,$53,$00,$44,$00,$00,$03 ; $73B0
        db      $78,$02,$00,$00,$55,$DF,$FF,$C5,$FF,$18,$FE,$A0,$FC,$00,$00,$F5 ; $73C0
        db      $4E,$00,$16,$00,$C0,$03,$08,$01,$00,$58,$73,$83,$73,$AE,$73,$1F ; $73D0
        db      $77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D ; $73E0
        db      $70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$20     ; $73F0 preserved bytes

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
        db      $04                                                             ; $7544 action count
        dw      COMPLETE_FIGURE_B_SETUP_ACTION                                  ; $7545 setup action
        dw      COMPLETE_FIGURE_B_CORRECT_ACTION                                ; $7547 correct answer
        dw      COMPLETE_FIGURE_B_SECOND_ACTION                                 ; $7549 second answer
        dw      COMPLETE_FIGURE_B_REMAINING_ACTION                              ; $754B remaining answer

; Rooted by tier slots 0, 1, 2, 5, 6.
COMPLETE_FIGURE_B_T0_1_2_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_B_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$3C,$00,$EE,$FF,$80,$08                             ; $7554
        db      $00,$00,$00,$0A,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$E4,$0A,$00 ; $755D
        db      $08,$00,$00,$03,$78,$02,$00,$00,$C2,$01,$00,$10,$00,$30,$00,$E8 ; $756D
        db      $03,$00,$00,$92,$F1,$FF,$07,$00,$80,$FC,$A8,$01,$00,$00,$7E,$E9 ; $757D
        db      $FF,$FF,$FF,$18,$FC,$D0,$FF,$00,$00,$5E,$F8,$FF,$F7,$FF,$68,$FD ; $758D
        db      $20,$FD,$00,$00,$55,$FC,$FF,$F9,$FF,$18,$FE,$A0,$FC,$00,$00,$4A ; $759D
        db      $F9,$FF,$E4,$FF,$10,$FF,$38,$FC,$00,$00,$00,$90,$B0,$FF,$0A,$00 ; $75AD
        db      $40,$01,$00,$00,$0E,$6A,$00,$D9,$FF,$90,$02,$18,$FF,$00,$00,$00 ; $75BD
        db      $90,$B0,$FF,$E2,$FF,$80,$01,$00,$00,$FF,$70,$00,$01,$00,$BC,$02 ; $75CD
        db      $10,$00,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$40,$01,$00,$00,$F1,$6A ; $75DD
        db      $00,$29,$00,$8C,$02,$F8,$00,$00,$00,$00,$90,$F7,$FF,$E3,$FF,$00 ; $75ED
        db      $09,$32,$00,$D1,$0E,$00,$1F,$00,$C0,$04,$B4,$0A,$00,$00,$F0,$1F ; $75FD
        db      $00,$0D,$00,$D4,$0A,$78,$04,$00,$00,$10,$23,$00,$F2,$FF,$D0,$0A ; $760D
        db      $88,$FB,$00,$00,$31,$0B,$00,$E4,$FF,$30,$04,$18,$F5,$00,$00,$4F ; $761D
        db      $F4,$FF,$E1,$FF,$D0,$FB,$18,$F5,$00,$00,$71,$DE,$FF,$F3,$FF,$18 ; $762D
        db      $F5,$D0,$FB,$00,$00,$8E,$DA,$FF,$0E,$00,$FC,$F4,$EC,$03,$00,$00 ; $763D
        db      $AF,$EC,$FF,$2D,$00,$40,$FB,$B0,$0A,$00,$00,$C9,$09,$00,$28,$00 ; $764D
        db      $8C,$02,$68,$0B,$00,$B6,$75,$CB,$75,$E0,$75,$1F,$77,$68,$69,$63 ; $765D
        db      $68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74 ; $766D
        db      $65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$20                     ; $767D preserved bytes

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
        db      $04                                                             ; $77BB action count
        dw      COMPLETE_FIGURE_C_SETUP_ACTION                                  ; $77BC setup action
        dw      COMPLETE_FIGURE_C_CORRECT_ACTION                                ; $77BE correct answer
        dw      COMPLETE_FIGURE_C_SECOND_ACTION                                 ; $77C0 second answer
        dw      COMPLETE_FIGURE_C_REMAINING_ACTION                              ; $77C2 remaining answer

; Rooted by tier slots 0, 1, 5, 6.
COMPLETE_FIGURE_C_T0_1_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_C_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$57,$00,$ED,$FF,$40,$05                             ; $77CB
        db      $00,$00,$8B,$C1,$FF,$11,$00,$80,$F8,$10,$02,$00,$00,$7E,$ED,$FF ; $77D4
        db      $FF,$FF,$30,$F8,$A0,$FF,$00,$00,$6A,$EC,$FF,$F4,$FF,$70,$F9,$10 ; $77E4
        db      $FC,$00,$00,$4E,$F6,$FF,$E4,$FF,$70,$FD,$D0,$F8,$00,$00,$29,$09 ; $77F4
        db      $00,$F2,$FF,$20,$04,$80,$F9,$01,$00,$00,$00,$52,$00,$00,$00,$E0 ; $7804
        db      $03,$00,$00,$00,$00,$00,$90,$1D,$00,$CC,$FF,$00,$03,$1E,$00,$3C ; $7814
        db      $03,$00,$E0,$FF,$C0,$00,$40,$F8,$00,$00,$E2,$14,$00,$12,$00,$C0 ; $7824
        db      $05,$30,$05,$00,$00,$23,$0D,$00,$EC,$FF,$10,$05,$20,$FA,$00,$00 ; $7834
        db      $00,$90,$AA,$FF,$0A,$00,$80,$03,$00,$00,$00,$8E,$00,$00,$00,$D0 ; $7844
        db      $07,$00,$00,$00,$00,$62,$BB,$FF,$C0,$FF,$40,$FA,$D0,$FA,$00,$00 ; $7854
        db      $FF,$50,$00,$01,$00,$D0,$07,$20,$00,$00,$00,$00,$90,$B4,$FF,$E2 ; $7864
        db      $FF,$C0,$03,$00,$00,$F0,$56,$00,$24,$00,$30,$07,$F0,$02,$00,$00 ; $7874
        db      $4E,$EA,$FF,$C5,$FF,$70,$FD,$B0,$F8,$00,$00,$FF,$51,$00,$01,$00 ; $7884
        db      $D0,$07,$20,$00,$00,$00,$00,$90,$AA,$FF,$BA,$FF,$00,$03,$00,$00 ; $7894
        db      $EE,$61,$00,$2F,$00,$58,$06,$FC,$02,$00,$00,$58,$E5,$FF,$D7,$FF ; $78A4
        db      $1C,$FC,$28,$FA,$00,$00,$FA,$55,$00,$0D,$00,$F0,$06,$08,$01,$00 ; $78B4
        db      $43,$78,$6E,$78,$99,$78,$1F,$77,$68,$69,$63,$68,$20,$69,$73,$20 ; $78C4
        db      $74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69 ; $78D4
        db      $67,$75,$72,$65,$3F,$20,$04,$00,$89,$00,$03,$5E,$5F,$00,$03,$F2 ; $78E4
        db      $5F,$C0,$03,$5E,$5F,$C0,$03,$F2,$5F,$00,$00,$ED,$78             ; $78F4 preserved bytes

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

        db      $02,$00,$81,$04,$31,$5B,$04,$16,$5C,$00                         ; $796A preserved bytes
        db      $6D,$79                                                         ; $7974 preserved bytes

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
        db      $02,$00,$81,$04,$EC,$5C,$04,$D1,$5D,$00,$B7,$79                 ; $79B4 preserved bytes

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
        db      $04                                                             ; $7A38 action count
        dw      COMPLETE_FIGURE_D_SETUP_ACTION                                  ; $7A39 setup action
        dw      COMPLETE_FIGURE_D_CORRECT_ACTION                                ; $7A3B correct answer
        dw      COMPLETE_FIGURE_D_SECOND_ACTION                                 ; $7A3D second answer
        dw      COMPLETE_FIGURE_D_REMAINING_ACTION                              ; $7A3F remaining answer

; Rooted by tier slots 0, 1, 2, 5, 6.
COMPLETE_FIGURE_D_T0_1_2_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_D_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$3C,$00,$F1,$FF,$C0,$01                             ; $7A48
        db      $00,$00,$48,$F7,$FF,$D0,$FF,$40,$FF,$30,$FC,$00,$00,$00,$90,$4F ; $7A51
        db      $00,$E9,$FF,$00,$01,$00,$00,$56,$E6,$FF,$D5,$FF,$00,$FE,$A8,$FC ; $7A61
        db      $00,$00,$00,$90,$14,$00,$F2,$FF,$C0,$01,$00,$00,$2A,$21,$00,$CA ; $7A71
        db      $FF,$00,$02,$A8,$FC,$00,$00,$00,$90,$0B,$00,$C1,$FF,$40,$03,$00 ; $7A81
        db      $00,$50,$F9,$FF,$EF,$FF,$88,$FE,$78,$FC,$00,$00,$9C,$F6,$FF,$08 ; $7A91
        db      $00,$10,$FD,$68,$02,$00,$00,$59,$F4,$FF,$EB,$FF,$D0,$FD,$E0,$FC ; $7AA1
        db      $00,$00,$00,$90,$0D,$00,$BE,$FF,$00,$03,$00,$00,$33,$09,$00,$E5 ; $7AB1
        db      $FF,$38,$01,$50,$FC,$00,$00,$E5,$0E,$00,$0B,$00,$10,$03,$60,$02 ; $7AC1
        db      $00,$00,$1E,$0D,$00,$F0,$FF,$E0,$02,$68,$FD,$00,$00,$00,$90,$0D ; $7AD1
        db      $00,$BC,$FF,$00,$01,$00,$00,$3B,$02,$00,$EC,$FF,$78,$00,$20,$FC ; $7AE1
        db      $00,$00,$00,$90,$AA,$FF,$0A,$00,$40,$03,$00,$00,$06,$34,$00,$F8 ; $7AF1
        db      $FF,$DC,$03,$6C,$FF,$00,$00,$13,$36,$00,$E5,$FF,$7C,$03,$40,$FE ; $7B01
        db      $00,$00,$22,$25,$00,$D7,$FF,$9C,$02,$1C,$FD,$00,$00,$00,$90,$AA ; $7B11
        db      $FF,$E2,$FF,$C0,$02,$00,$00,$02,$3C,$00,$FE,$FF,$E8,$03,$D0,$FF ; $7B21
        db      $00,$00,$10,$54,$00,$DE,$FF,$9C,$03,$84,$FE,$00,$00,$00,$90,$AA ; $7B31
        db      $FF,$BA,$FF,$80,$02,$00,$00,$FA,$60,$00,$0E,$00,$DC,$03,$94,$00 ; $7B41
        db      $00,$00,$08,$30,$00,$F6,$FF,$D4,$03,$40,$FF,$00,$F2,$7A,$1D,$7B ; $7B51
        db      $3D,$7B,$1E,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20 ; $7B61
        db      $63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65 ; $7B71
        db      $20                                                             ; $7B81 preserved bytes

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

        db      $72                                                             ; $7B90 preserved bytes
        db      $7A,$48,$7A,$5D,$7A,$F6,$5A,$F3,$59,$B1,$5A                     ; $7B91 preserved bytes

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

        db      $04,$00,$89,$00,$01                                             ; $7C4C preserved bytes
        db      $C1,$55,$00,$01,$74,$56,$C0,$01,$C1,$55,$C0,$01,$74,$56,$00,$00 ; $7C51
        db      $4F,$7C                                                         ; $7C61 preserved bytes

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

        db      $CF,$99,$15,$09,$01,$F3,$59,$B4,$1C,$09,$01,$87,$7A,$D4         ; $7CA3 preserved bytes
        db      $24,$A8,$1E,$D5,$4B,$37,$23,$09,$01,$53,$5A,$B4,$1C,$34,$1E,$02 ; $7CB1
        db      $23,$FD,$00,$CF,$99,$15,$09,$01,$B1,$5A,$B4,$1C,$09,$01,$B2,$7A ; $7CC1
        db      $D4,$24,$A8,$1E,$37,$23,$02,$23,$FD,$00,$CF,$99,$15,$09,$01,$F6 ; $7CD1
        db      $5A,$B4,$1C,$09,$01,$DD,$7A,$D4,$24,$A8,$1E,$37,$23,$02,$23,$FD ; $7CE1
        db      $00,$03,$A3,$7C,$C4,$7C,$DB,$7C,$04,$00,$89,$00,$05,$27,$57,$00 ; $7CF1
        db      $05,$DA,$57,$C0,$05,$27,$57,$C0,$05,$DA,$57,$00,$00,$FC,$7C     ; $7D01 preserved bytes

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

        db      $04,$00,$89,$00,$05,$8D,$58,$00,$05,$40,$59,$C0                 ; $7D55 preserved bytes
        db      $05,$8D,$58,$C0,$05,$40,$59,$00,$00,$58,$7D                     ; $7D61 preserved bytes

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
        db      $04                                                             ; $7DB1 action count
        dw      COMPLETE_FIGURE_E_SETUP_ACTION                                  ; $7DB2 setup action
        dw      COMPLETE_FIGURE_E_CORRECT_ACTION                                ; $7DB4 correct answer
        dw      COMPLETE_FIGURE_E_SECOND_ACTION                                 ; $7DB6 second answer
        dw      COMPLETE_FIGURE_E_REMAINING_ACTION                              ; $7DB8 remaining answer

; Rooted by tier slots 0, 1, 5, 6.
COMPLETE_FIGURE_E_T0_1_5_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ9_COMPLETE_FIGURE_E_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $05                                                             ; $7DC1 initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT                               ; $7DC2 entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT                                 ; $7DC4 entry 1
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT                                 ; $7DC6 entry 2
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT                                 ; $7DC8 entry 3
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT                               ; $7DCA entry 4

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $04                                                             ; $7DCC initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT                               ; $7DCD entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT                                 ; $7DCF entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT                                 ; $7DD1 entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT                               ; $7DD3 entry 3

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02                                                             ; $7DD5 initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT                               ; $7DD6 entry 0
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT                               ; $7DD8 entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01                                                             ; $7DDA initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT                                 ; $7DDB entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01                                                             ; $7DDD initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT                                 ; $7DDE entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $04                                                             ; $7DE0 initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT                               ; $7DE1 entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT                                 ; $7DE3 entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT                                 ; $7DE5 entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT                               ; $7DE7 entry 3

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $04                                                             ; $7DE9 initializer count
        dw      COMPLETE_FIGURE_D_T0_1_2_5_6_INIT                               ; $7DEA entry 0
        dw      COMPLETE_FIGURE_E_T0_1_5_6_INIT                                 ; $7DEC entry 1
        dw      COMPLETE_FIGURE_C_T0_1_5_6_INIT                                 ; $7DEE entry 2
        dw      COMPLETE_FIGURE_B_T0_1_2_5_6_INIT                               ; $7DF0 entry 3

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01                                                             ; $7DF2 initializer count
        dw      COMPLETE_FIGURE_A_T0_3_4_7_INIT                                 ; $7DF3 entry 0

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7DF5 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7DF7 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7DF9 tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7DFB tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7DFD tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $7DFF tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $7E01 tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $7E03 tier 7
        db      $E2,$03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15 ; $7E05
        db      $F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$30,$8C,$FD ; $7E15
        db      $00,$CF,$99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7 ; $7E25
        db      $2C,$12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E ; $7E35
        db      $C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01 ; $7E45
        db      $3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A ; $7E55
        db      $30,$8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01 ; $7E65
        db      $04,$32,$1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E ; $7E75
        db      $02,$B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C ; $7E85
        db      $54,$29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02 ; $7E95
        db      $4D,$6F,$29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EA5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EB5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F05
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F15
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F25
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F35
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F45
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F55
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F65
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F75
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F85
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F95
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE5
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF                     ; $7FF5
