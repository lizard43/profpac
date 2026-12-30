; Professor Pac-Man question ROM PPQ1
; CPU address $4000-$7FFF when selected through port $F3
; Mirror flock, fill-in-the-blank, dialed-number memory.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ1_MIRROR_FLOCK_ACTIONS                    equ     $5395
PPQ1_FILL_BLANK_ACTIONS                      equ     $59B5
PPQ1_DIALED_NUMBER_ACTIONS                   equ     $7AF1


PPQ1_DRAW_ANSWER_FRAMES         equ     $4F5C
PPQ1_CONFIGURE_ANSWER_OBJECT    equ     $5007

QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY                                         ; $4000 root-directory pointer

;*****************************************************************************
; SHARED PRESENTATION PATTERNS
;
; Each record supplies nine bytes to the presentation-state table at $FDB3.
; The pointer order below controls the sequence used by the shared task.
;*****************************************************************************
PRESENTATION_PATTERN_00:
        db      $0F,$00,$09,$00,$04,$0E,$0F,$0A,$00
PRESENTATION_PATTERN_01:
        db      $03,$0E,$00,$00,$00,$0A,$0E,$05,$06
PRESENTATION_PATTERN_02:
        db      $0F,$0B,$00,$0F,$00,$00,$0C,$00,$08
PRESENTATION_PATTERN_03:
        db      $0E,$05,$06,$00,$00,$0A,$0F,$04,$00
PRESENTATION_PATTERN_04:
        db      $07,$00,$07,$0E,$05,$06,$0F,$0B,$00
PRESENTATION_PATTERN_05:
        db      $0E,$05,$06,$0F,$0A,$00,$00,$00,$0E
PRESENTATION_PATTERN_06:
        db      $00,$01,$0F,$0F,$00,$00,$07,$07,$07
PRESENTATION_PATTERN_07:
        db      $0F,$0B,$00,$0F,$00,$00,$0C,$00,$08
PRESENTATION_PATTERN_08:
        db      $0F,$0B,$00,$0E,$05,$06,$07,$00,$07
PRESENTATION_PATTERN_09:
        db      $05,$05,$05,$03,$03,$03,$07,$07,$07
PRESENTATION_PATTERN_10:
        db      $00,$00,$09,$00,$04,$0E,$0F,$0A,$00
PRESENTATION_PATTERN_11:
        db      $00,$0A,$00,$00,$04,$0E,$0F,$0A,$00
PRESENTATION_PATTERN_12:
        db      $09,$00,$07,$00,$04,$0E,$0F,$0A,$00
PRESENTATION_PATTERN_13:
        db      $0C,$00,$00,$00,$09,$00,$0F,$0D,$00

PRESENTATION_PATTERN_SEQUENCE:
        dw      PRESENTATION_PATTERN_08,PRESENTATION_PATTERN_13
        dw      PRESENTATION_PATTERN_06,PRESENTATION_PATTERN_05
        dw      PRESENTATION_PATTERN_10,PRESENTATION_PATTERN_04
        dw      PRESENTATION_PATTERN_07,PRESENTATION_PATTERN_02
        dw      FIXED_PRESENTATION_PATTERN

;*****************************************************************************
; SHARED PRESENTATION SOUND
;
; Set up both sound state blocks with the common register profile and
; channel-specific control words, then refresh the hardware state.
;*****************************************************************************
PRESENTATION_SOUND_FIRST_CHANNEL:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $1D
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PRESENTATION_SOUND_SECOND_CHANNEL:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $1B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PRESENTATION_SOUND_BOTH_CHANNELS:
        rst     $08
        dw      PRESENTATION_SOUND_FIRST_CHANNEL
        dw      PRESENTATION_SOUND_SECOND_CHANNEL
        dw      XT_RETURN

;*****************************************************************************
; SHARED PRESENTATION TASK
;
; Four passes through the pattern sequence. Restart the two-channel sound
; at the start of each pass and install the object-update task between
; patterns. Finish after the final delay and child-action synchronization.
;*****************************************************************************
PRESENTATION_PATTERN_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      PRESENTATION_REPEAT_COUNT_ADDR
        dw      XT_SBbang
PRESENTATION_PATTERN_RESTART:
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_INDEX_ADDR
        dw      XT_BZERO
        dw      PRESENTATION_SOUND_BOTH_CHANNELS
PRESENTATION_PATTERN_NEXT:
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_INDEX_ADDR
        dw      XT_Bat
        dw      XT_ARRAY
        dw      PRESENTATION_PATTERN_SEQUENCE
        dw      XT_at
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      XT_LITbyte
        db      $03
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_INDEX_ADDR
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PRESENTATION_PATTERN_NEXT
        dw      XT_LIT
        dw      PRESENTATION_REPEAT_COUNT_ADDR
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      PRESENTATION_PATTERN_RESTART
        dw      XT_LITbyte
        db      $20
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_CLEAR_TASK_ACTIVE_BIT
        dw      XT_RETURN

; Counted child-action list used by question-family presentation code.
PRESENTATION_PATTERN_ACTIONS:
        db      $01
        dw      PRESENTATION_PATTERN_TASK

; Remaining bank-local graphic data begins at $4138.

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

        db      $0F ; $4831
        db      $07,$08,$14,$00,$05,$55,$40,$00,$00,$00,$00,$00,$15,$55,$54,$00 ; $4832
        db      $00,$00,$00,$3F,$D5,$05,$55,$00,$00,$00,$00,$FF,$F5,$05,$55,$40 ; $4842
        db      $00,$00,$00,$00,$35,$55,$55,$50,$00,$00,$00,$00,$FD,$55,$55,$54 ; $4852
        db      $00,$00,$00,$03,$FD,$55,$55,$55,$00,$00,$00,$00,$00,$01,$56,$AA ; $4862
        db      $A8,$00,$00,$00,$00,$00,$56,$AA,$AA,$80,$00,$00,$00,$00,$56,$AA ; $4872
        db      $AA,$A0,$00,$00,$00,$00,$15,$AA,$AA,$AA,$00,$00,$00,$00,$15,$6A ; $4882
        db      $AA,$AA,$80,$00,$00,$00,$05,$56,$AA,$AA,$A0,$00,$00,$00,$01,$55 ; $4892
        db      $5A,$AA,$AA,$00,$00,$00,$00,$55,$55,$C0,$00,$00,$00,$00,$00,$05 ; $48A2
        db      $55,$C0,$00,$00,$00,$00,$00,$00,$55,$C0,$00,$00,$00,$00,$00,$00 ; $48B2
        db      $03,$C0,$00,$00,$00,$00,$00,$03,$FF,$00,$00,$00,$00,$00,$00,$03 ; $48C2
        db      $00,$00,$00,$0E,$07,$09,$15,$00,$15,$55,$00,$00,$00,$00,$00,$00 ; $48D2
        db      $00,$55,$55,$50,$00,$00,$00,$00,$00,$03,$54,$15,$54,$00,$00,$00 ; $48E2
        db      $00,$00,$0F,$D4,$15,$55,$00,$00,$AA,$A0,$00,$3C,$D5,$55,$55,$40 ; $48F2
        db      $0A,$AA,$AA,$80,$F3,$F5,$55,$55,$50,$AA,$AA,$AA,$80,$0F,$F5,$55 ; $4902
        db      $55,$5A,$AA,$AA,$00,$00,$3C,$00,$05,$55,$AA,$AA,$00,$00,$00,$00 ; $4912
        db      $00,$01,$56,$A9,$54,$00,$00,$00,$00,$00,$01,$5A,$AA,$AA,$AA,$AA ; $4922
        db      $A0,$00,$00,$00,$56,$AA,$AA,$AA,$AA,$80,$00,$00,$00,$55,$6A,$AA ; $4932
        db      $AA,$AA,$00,$00,$00,$00,$15,$55,$5A,$AA,$A0,$00,$00,$00,$00,$05 ; $4942
        db      $55,$55,$55,$00,$00,$00,$00,$00,$01,$55,$57,$55,$40,$00,$00,$00 ; $4952
        db      $00,$00,$15,$57,$55,$00,$00,$00,$00,$00,$00,$01,$57,$00,$00,$00 ; $4962
        db      $00,$00,$00,$00,$00,$0F,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$00 ; $4972
        db      $00,$00,$00,$00,$00,$00,$00,$0C,$00,$00,$00,$00,$00,$00,$00,$00 ; $4982
        db      $0F,$F0,$00,$00,$0E,$0C,$09,$18,$00,$00,$00,$00,$00,$28,$00,$00 ; $4992
        db      $00,$00,$00,$00,$00,$00,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$A8 ; $49A2
        db      $80,$00,$00,$00,$00,$00,$00,$02,$AA,$A0,$00,$00,$00,$00,$00,$00 ; $49B2
        db      $02,$AA,$A0,$00,$00,$00,$15,$55,$00,$0A,$AA,$80,$00,$00,$00,$55 ; $49C2
        db      $55,$50,$0A,$AA,$20,$08,$00,$03,$54,$15,$54,$2A,$AA,$A0,$28,$80 ; $49D2
        db      $0F,$D4,$15,$55,$2A,$AA,$80,$AA,$80,$3C,$15,$55,$55,$6A,$AA,$80 ; $49E2
        db      $AA,$80,$FF,$F5,$55,$55,$6A,$AA,$02,$AA,$00,$FF,$F5,$55,$55,$AA ; $49F2
        db      $A8,$2A,$A8,$A0,$00,$00,$05,$55,$AA,$82,$AA,$AA,$A0,$00,$00,$01 ; $4A02
        db      $5A,$AA,$AA,$AA,$AA,$80,$00,$00,$01,$5A,$AA,$AA,$AA,$AA,$00,$00 ; $4A12
        db      $00,$00,$56,$AA,$AA,$AA,$80,$00,$00,$00,$00,$55,$6A,$AA,$40,$00 ; $4A22
        db      $00,$00,$00,$00,$15,$55,$55,$50,$00,$00,$00,$00,$00,$05,$55,$55 ; $4A32
        db      $54,$00,$00,$00,$00,$00,$01,$55,$57,$54,$00,$00,$00,$00,$00,$00 ; $4A42
        db      $15,$57,$54,$00,$00,$00,$00,$00,$00,$01,$57,$C0,$00,$00,$00,$00 ; $4A52
        db      $00,$00,$00,$0F,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$03,$F0,$00 ; $4A62
PPQ1_PRIMARY_FLOCK_BITMAP:
; -----------------------------------------------------------------------------
; MIRROR_FLOCK native 2-bpp image
; 13 bytes/row = 52 pixels, 42 rows; 546 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
        db      $19,$12,$0D,$2A                                                 ; $4A72 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00             ; $4A76 row 00: .......................22...........................
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$00             ; $4A83 row 01: ......................22............................
        db      $00,$00,$00,$00,$00,$22,$A0,$00,$00,$00,$00,$00,$00             ; $4A90 row 02: .....................2.222..........................
        db      $00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00             ; $4A9D row 03: ....................22222...........................
        db      $00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00             ; $4AAA row 04: ...................2222.............................
        db      $00,$00,$00,$00,$0A,$A8,$20,$00,$00,$A0,$00,$00,$00             ; $4AB7 row 05: ..................22222..2..........22..............
        db      $00,$00,$00,$00,$0A,$A2,$A8,$22,$02,$A0,$00,$00,$00             ; $4AC4 row 06: ..................2222.2222..2.2...222..............
        db      $00,$01,$54,$00,$0A,$AA,$AA,$A2,$02,$A2,$00,$00,$00             ; $4AD1 row 07: .......1111.......222222222222.2...222.2............
        db      $00,$55,$55,$40,$0A,$2A,$A2,$88,$0A,$AA,$80,$00,$00             ; $4ADE row 08: ....111111111.....22.22222.22.2...2222222...........
        db      $0F,$F5,$55,$54,$0A,$00,$0A,$A0,$0A,$AA,$80,$00,$00             ; $4AEB row 09: ..3333111111111...22......2222....2222222...........
        db      $FF,$F5,$05,$55,$28,$55,$50,$A2,$2A,$AA,$00,$00,$00             ; $4AF8 row 10: 33333311..111111.22.111111..22.2.2222222............
        db      $00,$05,$05,$55,$01,$55,$55,$4A,$2A,$A8,$80,$20,$00             ; $4B05 row 11: ......11..111111...1111111111.22.222222.2....2......
        db      $00,$05,$55,$40,$FF,$50,$55,$42,$2A,$AA,$80,$A2,$00             ; $4B12 row 12: ......1111111...333311..11111..2.22222222...22.2....
        db      $03,$FD,$55,$4F,$FF,$D0,$55,$54,$2A,$AA,$02,$AA,$00             ; $4B1F row 13: ...3333111111.33333331..1111111..2222222...22222....
        db      $3F,$FD,$55,$40,$00,$D5,$55,$54,$AA,$AA,$02,$AA,$00             ; $4B2C row 14: .333333111111.......31111111111.22222222...22222....
        db      $00,$00,$01,$54,$0F,$55,$55,$55,$AA,$A8,$0A,$A8,$00             ; $4B39 row 15: ...........1111...331111111111112222222...22222.....
        db      $00,$00,$00,$53,$FF,$D5,$55,$55,$6A,$A0,$AA,$A2,$80             ; $4B46 row 16: ............11.33333311111111111122222..222222.22...
        db      $00,$00,$00,$50,$00,$00,$05,$55,$6A,$0A,$AA,$AA,$80             ; $4B53 row 17: ............11............1111111222..22222222222...
        db      $00,$00,$00,$15,$AA,$A5,$41,$5A,$AA,$AA,$AA,$AA,$00             ; $4B60 row 18: .............111222222111..111222222222222222222....
        db      $00,$00,$00,$05,$6A,$95,$50,$6A,$AA,$AA,$AA,$A8,$00             ; $4B6D row 19: ..............111222211111..1222222222222222222.....
        db      $00,$00,$00,$01,$55,$55,$54,$1A,$AA,$AA,$AA,$00,$00             ; $4B7A row 20: ...............111111111111..122222222222222........
        db      $00,$01,$55,$50,$55,$55,$D5,$45,$AA,$A9,$00,$00,$00             ; $4B87 row 21: .......1111111..1111111131111.1122222221............
        db      $00,$05,$55,$54,$15,$55,$D5,$51,$55,$55,$40,$00,$00             ; $4B94 row 22: ......111111111..1111111311111.1111111111...........
        db      $0F,$F5,$41,$55,$05,$55,$00,$00,$55,$55,$50,$00,$00             ; $4BA1 row 23: ..3333111..11111..111111........1111111111..........
        db      $3F,$FD,$41,$55,$51,$54,$AA,$AA,$00,$5D,$50,$00,$00             ; $4BAE row 24: .33333311..1111111.1111.22222222....113111..........
        db      $00,$0D,$55,$55,$54,$02,$AA,$AA,$A8,$5D,$50,$00,$00             ; $4BBB row 25: ......3111111111111....222222222222.113111..........
        db      $00,$3F,$55,$55,$55,$2A,$AA,$AA,$A8,$5F,$00,$00,$00             ; $4BC8 row 26: .....333111111111111.22222222222222.1133............
        db      $00,$FF,$55,$55,$55,$AA,$AA,$A8,$00,$3F,$FF,$C0,$00             ; $4BD5 row 27: ....333311111111111122222222222......33333333.......
        db      $03,$C0,$00,$55,$5A,$AA,$A0,$00,$00,$00,$0F,$C0,$00             ; $4BE2 row 28: ...33.......11111122222222................333.......
        db      $00,$00,$00,$15,$6A,$95,$40,$00,$00,$00,$00,$00,$00             ; $4BEF row 29: .............111122221111...........................
        db      $00,$00,$00,$15,$AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00             ; $4BFC row 30: .............11122222222222222222222................
        db      $00,$00,$00,$05,$6A,$AA,$AA,$AA,$A8,$00,$00,$00,$00             ; $4C09 row 31: ..............111222222222222222222.................
        db      $00,$00,$00,$05,$56,$AA,$AA,$AA,$A0,$00,$00,$00,$00             ; $4C16 row 32: ..............11111222222222222222..................
        db      $00,$00,$00,$01,$55,$55,$AA,$AA,$00,$00,$00,$00,$00             ; $4C23 row 33: ...............11111111122222222....................
        db      $00,$00,$00,$00,$55,$55,$55,$50,$00,$00,$00,$00,$00             ; $4C30 row 34: ................11111111111111......................
        db      $00,$00,$00,$00,$15,$55,$75,$54,$00,$00,$00,$00,$00             ; $4C3D row 35: .................11111111311111.....................
        db      $00,$00,$00,$00,$01,$55,$75,$50,$00,$00,$00,$00,$00             ; $4C4A row 36: ...................11111131111......................
        db      $00,$00,$00,$00,$00,$15,$70,$00,$00,$00,$00,$00,$00             ; $4C57 row 37: .....................11113..........................
        db      $00,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00,$00             ; $4C64 row 38: ........................33..........................
        db      $00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00,$00             ; $4C71 row 39: ........................3...........................
        db      $00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00,$00             ; $4C7E row 40: ........................3...........................
        db      $00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00             ; $4C8B row 41: ........................3333........................
PPQ1_MIRRORED_FLOCK_BITMAP:
; -----------------------------------------------------------------------------
; MIRROR_FLOCK native 2-bpp image
; 13 bytes/row = 52 pixels, 42 rows; 546 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
        db      $19,$12,$0D,$2A                                                 ; $4C98 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00             ; $4C9C row 00: .......................22...........................
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$00             ; $4CA9 row 01: ......................22............................
        db      $00,$00,$00,$00,$00,$22,$A0,$00,$00,$00,$00,$00,$00             ; $4CB6 row 02: .....................2.222..........................
        db      $00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00             ; $4CC3 row 03: ....................22222...........................
        db      $00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00             ; $4CD0 row 04: ...................2222.............................
        db      $00,$00,$00,$00,$0A,$A8,$20,$00,$00,$A0,$00,$00,$00             ; $4CDD row 05: ..................22222..2..........22..............
        db      $00,$00,$00,$00,$0A,$A2,$A8,$22,$02,$A0,$00,$00,$00             ; $4CEA row 06: ..................2222.2222..2.2...222..............
        db      $00,$01,$54,$00,$0A,$AA,$AA,$A2,$02,$A2,$00,$00,$00             ; $4CF7 row 07: .......1111.......222222222222.2...222.2............
        db      $00,$55,$55,$40,$0A,$2A,$A2,$88,$0A,$AA,$80,$00,$00             ; $4D04 row 08: ....111111111.....22.22222.22.2...2222222...........
        db      $0F,$F5,$55,$54,$0A,$00,$0A,$A0,$0A,$AA,$80,$00,$00             ; $4D11 row 09: ..3333111111111...22......2222....2222222...........
        db      $FF,$F5,$05,$55,$28,$55,$50,$A2,$2A,$AA,$00,$00,$00             ; $4D1E row 10: 33333311..111111.22.111111..22.2.2222222............
        db      $00,$05,$05,$55,$01,$55,$55,$4A,$2A,$A8,$80,$20,$00             ; $4D2B row 11: ......11..111111...1111111111.22.222222.2....2......
        db      $00,$05,$55,$40,$FF,$50,$55,$42,$2A,$AA,$80,$A2,$00             ; $4D38 row 12: ......1111111...333311..11111..2.22222222...22.2....
        db      $03,$FD,$55,$4F,$FF,$D0,$55,$54,$2A,$AA,$02,$AA,$00             ; $4D45 row 13: ...3333111111.33333331..1111111..2222222...22222....
        db      $3F,$FD,$55,$40,$00,$D5,$55,$54,$AA,$AA,$02,$AA,$00             ; $4D52 row 14: .333333111111.......31111111111.22222222...22222....
        db      $00,$00,$01,$54,$0F,$55,$55,$55,$AA,$A8,$0A,$A8,$00             ; $4D5F row 15: ...........1111...331111111111112222222...22222.....
        db      $00,$00,$00,$53,$FF,$D5,$55,$55,$6A,$A0,$AA,$A2,$80             ; $4D6C row 16: ............11.33333311111111111122222..222222.22...
        db      $00,$00,$00,$50,$00,$00,$05,$55,$6A,$0A,$AA,$AA,$80             ; $4D79 row 17: ............11............1111111222..22222222222...
        db      $00,$00,$00,$15,$55,$55,$41,$5A,$AA,$AA,$AA,$AA,$00             ; $4D86 row 18: .............111111111111..111222222222222222222....
        db      $00,$00,$00,$05,$55,$55,$50,$6A,$AA,$AA,$AA,$A8,$00             ; $4D93 row 19: ..............111111111111..1222222222222222222.....
        db      $00,$00,$00,$01,$55,$55,$54,$1A,$AA,$AA,$AA,$00,$00             ; $4DA0 row 20: ...............111111111111..122222222222222........
        db      $00,$01,$55,$50,$55,$55,$55,$45,$AA,$A9,$00,$00,$00             ; $4DAD row 21: .......1111111..1111111111111.1122222221............
        db      $00,$05,$55,$54,$15,$55,$55,$51,$55,$55,$40,$00,$00             ; $4DBA row 22: ......111111111..1111111111111.1111111111...........
        db      $0F,$F5,$41,$55,$05,$55,$00,$00,$55,$55,$50,$00,$00             ; $4DC7 row 23: ..3333111..11111..111111........1111111111..........
        db      $3F,$FD,$41,$55,$51,$50,$AA,$AA,$00,$5D,$50,$00,$00             ; $4DD4 row 24: .33333311..1111111.111..22222222....113111..........
        db      $00,$0D,$55,$55,$54,$02,$AA,$AA,$A8,$5D,$50,$00,$00             ; $4DE1 row 25: ......3111111111111....222222222222.113111..........
        db      $00,$3F,$55,$55,$55,$0A,$AA,$AA,$A8,$5F,$00,$00,$00             ; $4DEE row 26: .....333111111111111..2222222222222.1133............
        db      $00,$FF,$55,$55,$55,$AA,$AA,$A8,$00,$3F,$FF,$C0,$00             ; $4DFB row 27: ....333311111111111122222222222......33333333.......
        db      $03,$C0,$00,$55,$5A,$AA,$A0,$00,$00,$00,$0F,$C0,$00             ; $4E08 row 28: ...33.......11111122222222................333.......
        db      $00,$00,$00,$15,$6A,$95,$40,$00,$00,$00,$00,$00,$00             ; $4E15 row 29: .............111122221111...........................
        db      $00,$00,$00,$15,$AA,$AA,$AA,$AA,$AA,$00,$00,$00,$00             ; $4E22 row 30: .............11122222222222222222222................
        db      $00,$00,$00,$05,$6A,$AA,$AA,$AA,$A8,$00,$00,$00,$00             ; $4E2F row 31: ..............111222222222222222222.................
        db      $00,$00,$00,$05,$56,$AA,$AA,$AA,$A0,$00,$00,$00,$00             ; $4E3C row 32: ..............11111222222222222222..................
        db      $00,$00,$00,$01,$55,$55,$AA,$AA,$00,$00,$00,$00,$00             ; $4E49 row 33: ...............11111111122222222....................
        db      $00,$00,$00,$00,$55,$55,$55,$50,$00,$00,$00,$00,$00             ; $4E56 row 34: ................11111111111111......................
        db      $00,$00,$00,$00,$15,$55,$75,$54,$00,$00,$00,$00,$00             ; $4E63 row 35: .................11111111311111.....................
        db      $00,$00,$00,$00,$01,$55,$75,$50,$00,$00,$00,$00,$00             ; $4E70 row 36: ...................11111131111......................
        db      $00,$00,$00,$00,$00,$15,$70,$00,$00,$00,$00,$00,$00             ; $4E7D row 37: .....................11113..........................
        db      $00,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00,$00             ; $4E8A row 38: ........................33..........................
        db      $00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00,$00             ; $4E97 row 39: ........................3...........................
        db      $00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$00,$00             ; $4EA4 row 40: ........................3...........................
        db      $00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00             ; $4EB1 row 41: ........................3333........................

;*****************************************************************************
; MIRROR FLOCK CORRECT ANSWER SOUND
;
; Initialize the first channel and repeat the register profile before
; refreshing the channel state. The paired word below uses the other channel.
;*****************************************************************************
MIRROR_FLOCK_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
MIRROR_FLOCK_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      XT_LITbyte
        db      $09
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $0C
        dw      XT_0
        dw      XT_LIT
        dw      $00A0
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $59
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_CORRECT_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

; Repeat the tone on the second channel with its own counter and profile.
MIRROR_FLOCK_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
MIRROR_FLOCK_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $0F
        dw      XT_0
        dw      XT_LIT
        dw      $00A0
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $59
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FC
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_CORRECT_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

MIRROR_FLOCK_CORRECT_THREAD:
        rst     $08
        dw      MIRROR_FLOCK_CORRECT_LOOP_1
        dw      MIRROR_FLOCK_CORRECT_LOOP_2
        dw      XT_RETURN

MIRROR_FLOCK_DIST_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
MIRROR_FLOCK_DIST_LOOP_1_R:
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      XT_LITbyte
        db      $0A
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $12
        dw      XT_0
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $50
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_0
        dw      XT_gt
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_DIST_LOOP_1_R
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

MIRROR_FLOCK_DIST_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
MIRROR_FLOCK_DIST_LOOP_2_R:
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_1
        dw      XT_LITbyte
        db      $0B
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $12
        dw      XT_0
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $50
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FC
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_0
        dw      XT_gt
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_DIST_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

MIRROR_FLOCK_DIST_THREAD:
        rst     $08
        dw      MIRROR_FLOCK_DIST_LOOP_1
        dw      MIRROR_FLOCK_DIST_LOOP_2
        dw      XT_RETURN

        db      $CF,$2A,$01,$09                                                 ; $500E preserved bytes
        db      $01,$3D,$FD,$EF,$2B,$12,$01,$30,$F2,$2A,$12,$01,$0F,$09,$01,$FF ; $5012
        db      $00,$2E,$2B,$12,$01,$20,$12,$01,$40,$09,$01,$80,$00,$71,$2B,$12 ; $5022
        db      $01,$05,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8 ; $5032
        db      $2B,$12,$01,$0F,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$12 ; $5042
        db      $01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$05,$A8 ; $5052
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01 ; $5062
        db      $0F,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$12,$01,$00,$12 ; $5072
        db      $01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$05,$A8,$2B,$12,$01 ; $5082
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$0F,$09,$01 ; $5092
        db      $FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$8C,$2B,$FD,$00,$00,$00,$90 ; $50A2
        db      $93,$FF,$1B,$00,$40,$04,$00,$00,$15,$3E,$00,$DC,$FF,$20,$03,$0C ; $50B2
        db      $FE,$00,$00,$01,$84,$00,$FC,$FF,$52,$03,$B5,$FF,$00,$00,$E6,$24 ; $50C2
        db      $00,$1B,$00,$20,$03,$26,$02,$00,$00,$2C,$11,$00,$E0,$FF,$F4,$01 ; $50D2
        db      $E0,$FC,$00,$00,$00,$90,$92,$FF,$0E,$00,$40,$06,$00,$00,$62,$EC ; $50E2
        db      $FF,$F1,$FF,$12,$FD,$44,$FD,$00,$00,$09,$4C,$00,$F6,$FF,$52,$03 ; $50F2
        db      $D4,$FE,$00,$00,$FC,$2B,$00,$04,$00,$52,$03,$C8,$00,$00,$00,$87 ; $5102
        db      $CE,$FF,$0A,$00,$76,$FD,$2C,$01,$00,$00,$72,$CA,$FF,$F1,$FF,$76 ; $5112
        db      $FD,$38,$FF,$00,$00,$DC,$13,$00,$1B,$00,$F4,$01,$F4,$01,$00,$00 ; $5122
        db      $00,$90,$84,$FF,$19,$00,$80,$06,$00,$00,$F4,$23,$00,$05,$00,$52 ; $5132
        db      $03,$C8,$00,$00,$00,$26,$0C,$00,$F0,$FF,$58,$02,$E0,$FC,$00,$00 ; $5142
        db      $8B,$C4,$FF,$0D,$00,$AE,$FC,$5E,$01,$00,$00,$3A,$07,$00,$E2,$FF ; $5152
        db      $2C,$01,$AE,$FC,$00,$00,$08,$62,$00,$F1,$FF,$52,$03,$D4,$FE,$00 ; $5162
        db      $00,$EB,$30,$00,$1B,$00,$20,$03,$F4,$01,$00,$00,$00,$90,$B5,$FF ; $5172
        db      $C8,$FF,$60,$03,$00,$00,$93,$C5,$FF,$1E,$00,$38,$FD,$64,$01,$00 ; $5182
        db      $00,$F9,$4A,$00,$0D,$00,$10,$03,$88,$00,$00,$00,$5B,$D2,$FF,$C4 ; $5192
        db      $FF,$18,$FE,$8C,$FD,$00,$00,$00,$90,$13,$00,$C6,$FF,$00,$03,$00 ; $51A2
        db      $00,$E3,$2E,$00,$27,$00,$5C,$02,$08,$02,$00,$00,$84,$A9,$FF,$08 ; $51B2
        db      $00,$E4,$FC,$4C,$00,$00,$00,$21,$3C,$00,$C2,$FF,$28,$02,$C0,$FD ; $51C2
        db      $00,$00,$00,$90,$78,$00,$C4,$FF,$40,$03,$00,$00,$99,$CB,$FF,$26 ; $51D2
        db      $00,$74,$FD,$C8,$01,$00,$00,$FD,$3C,$00,$05,$00,$1C,$03,$38,$00 ; $51E2
        db      $00,$00,$56,$DB,$FF,$C3,$FF,$64,$FE,$54,$FD,$00                 ; $51F2

MIRROR_FLOCK_IMAGE_TABLE:
        dw      $517D,$51A8,$51D3

MIRROR_IMAGE_PROMPT:
        db      $1B,"which is the mirror image ?"                               ; $5204
SAME_FLOCK_PROMPT:
        db      $22,"which is the same flock of birds ?"                        ; $5220

MIRROR_FLOCK_PROMPT_TABLE:
        dw      MIRROR_IMAGE_PROMPT,SAME_FLOCK_PROMPT

MIRROR_FLOCK_SCENE_PARAMETERS:
        db      $03,$00,$81,$04,$31,$48,$04,$D5,$48,$04,$96,$49,$00,$4A,$52     ; $5247
MIRROR_FLOCK_ANSWER_DESCRIPTOR:
        db      $07,$00,$83,$40,$4A,$52,$00,$4A,$52                             ; $5256

; Apply the shared answer-object descriptor to the current task.
MIRROR_FLOCK_PREPARE_ANSWER:
        rst     $08
        dw      XT_SET_TASK_ACTIVE_BIT
        dw      XT_LITbyte
        db      $03
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_LIT
        dw      MIRROR_FLOCK_ANSWER_DESCRIPTOR
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_CLEAR_TASK_ACTIVE_BIT
        dw      XT_RETURN

MIRROR_FLOCK_IMAGE_ACTION_0:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $50AF                                                           ; $527E image descriptor
        dw      MIRROR_FLOCK_PREPARE_ANSWER
        dw      XT_RETURN
MIRROR_FLOCK_IMAGE_ACTION_1:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $50E5                                                           ; $5289 image descriptor
        dw      MIRROR_FLOCK_PREPARE_ANSWER
        dw      XT_RETURN
MIRROR_FLOCK_IMAGE_ACTION_2:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $5131                                                           ; $5294 image descriptor
        dw      MIRROR_FLOCK_PREPARE_ANSWER
        dw      XT_RETURN

MIRROR_FLOCK_IMAGE_ACTION_LIST:
        db      $03                                                             ; $529A count
        dw      MIRROR_FLOCK_IMAGE_ACTION_0
        dw      MIRROR_FLOCK_IMAGE_ACTION_1
        dw      MIRROR_FLOCK_IMAGE_ACTION_2

MIRROR_FLOCK_STYLE_TABLE:
        db      $08,$05,$0F,$0F,$03,$00,$0F,$0D,$00                             ; $52A1

; Stage 1 selects the prompt and creates the common three-slot scene.
MIRROR_FLOCK_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFBA                                                           ; $52AF task vector
        dw      XT_LITbyte
        db      $14
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      MIRROR_FLOCK_PROMPT_TABLE
        dw      XT_at
        dw      XT_LIT
        dw      MIRROR_FLOCK_IMAGE_TABLE
        dw      XT_LIT
        dw      MIRROR_FLOCK_STYLE_TABLE
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $FF86                                                           ; $52C8 task vector
        dw      XT_0
        dw      $1D54                                                           ; $52CC object position pair
        dw      XT_LIT
        dw      PPQ1_PRIMARY_FLOCK_BITMAP
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

; Stage 2 places the correct answer in a random slot and starts its three
; image components.
MIRROR_FLOCK_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD3                                                           ; $52E5 task vector
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1                                            ; $52F4 variant-dependent render mode
MIRROR_FLOCK_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      PPQ1_PRIMARY_FLOCK_BITMAP
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_OPTIONAL_OBJECT_DRAW
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_TASK_VECTOR_0D
        dw      $1A2C                                                           ; $530E task-state word
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PPQ1_DRAW_ANSWER_FRAMES
        dw      XT_LIT
        dw      MIRROR_FLOCK_IMAGE_ACTION_LIST
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LITbyte
        db      $07
        dw      XT_SET_TASK_VECTOR_0D
        dw      $1A2C                                                           ; $5321 task-state word
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

; Stage 3 occupies a second, distinct slot. Variant 0 selects object mode 1
; before applying the mirrored-flock bitmap.
MIRROR_FLOCK_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD3                                                           ; $532E task vector
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_SECOND_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
MIRROR_FLOCK_SECOND_ACTION_C:
        dw      XT_LIT
        dw      PPQ1_MIRRORED_FLOCK_BITMAP
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      MIRROR_FLOCK_ANSWER_DESCRIPTOR
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      PPQ1_CONFIGURE_ANSWER_OBJECT
        dw      XT_0
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

; Stage 4 occupies the one remaining slot. Variant 1 selects object mode 1
; before applying the primary-flock bitmap.
MIRROR_FLOCK_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD3                                                           ; $5366 task vector
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_0BRANCH
        dw      MIRROR_FLOCK_REMAINING_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
MIRROR_FLOCK_REMAINING_ACTION_C:
        dw      XT_LIT
        dw      PPQ1_PRIMARY_FLOCK_BITMAP
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      MIRROR_FLOCK_ANSWER_DESCRIPTOR
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      PPQ1_CONFIGURE_ANSWER_OBJECT
        dw      XT_0
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

MIRROR_FLOCK_ACTIONS:
        db      $04                                                             ; $5395 count
        dw      MIRROR_FLOCK_SETUP_ACTION
        dw      MIRROR_FLOCK_CORRECT_ACTION
        dw      MIRROR_FLOCK_SECOND_ACTION
        dw      MIRROR_FLOCK_REMAINING_ACTION

; Rooted by tier slots 0, 2.
MIRROR_FLOCK_V0_1_T0_2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ1_MIRROR_FLOCK_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; FILL_IN_THE_BLANK native 2-bpp image
; 2 bytes/row = 8 pixels, 12 rows; 24 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FILL_BLANK_IMG_01:
        db      $FE,$01,$02,$0C                                                 ; $53AC X reference, Y reference, source-byte width, height
        db      $0F,$D0                                                         ; $53B0 row 00: ..3331..
        db      $34,$34                                                         ; $53B2 row 01: .31..31.
        db      $D0,$0D                                                         ; $53B4 row 02: 31....31
        db      $D0,$0D                                                         ; $53B6 row 03: 31....31
        db      $00,$0D                                                         ; $53B8 row 04: ......31
        db      $00,$34                                                         ; $53BA row 05: .....31.
        db      $03,$D0                                                         ; $53BC row 06: ...331..
        db      $0D,$00                                                         ; $53BE row 07: ..31....
        db      $0D,$00                                                         ; $53C0 row 08: ..31....
        db      $00,$00                                                         ; $53C2 row 09: ........
        db      $00,$00                                                         ; $53C4 row 10: ........
        db      $0D,$00                                                         ; $53C6 row 11: ..31....
        db      $00,$00,$03,$0B,$00,$3F                                         ; $53C8 preserved bytes
        db      $00,$03,$FF,$F0,$0F,$FF,$FC,$0F,$FF,$FC,$3F,$FF,$FF,$3F,$FF,$FF ; $53CE
        db      $3F,$FF,$FF,$0F,$FF,$FC,$0F,$FF,$FC,$03,$FF,$F0,$00,$3F,$00,$00 ; $53DE
        db      $00,$03,$0B,$00,$3F,$00,$03,$FF,$F0,$0F,$FF,$FC,$0F,$FF,$C0,$3F ; $53EE
        db      $F0,$00,$3F,$C0,$00,$3F,$F0,$00,$0F,$FF,$C0,$0F,$FF,$FC,$03,$FF ; $53FE
        db      $F0,$00,$3F,$00,$00,$00,$03,$0C,$00,$00,$00,$03,$00,$30,$0F,$00 ; $540E
        db      $3C,$0F,$C0,$FC,$3F,$C0,$FF,$3F,$C0,$FF,$3F,$F3,$FF,$0F,$FF,$FC ; $541E
        db      $0F,$FF,$FC,$03,$FF,$F0,$00,$3F,$00,$00,$00,$00,$00,$00,$03,$0B ; $542E
        db      $03,$F0,$00,$3F,$FF,$00,$FF,$FF,$C0,$0F,$FF,$C0,$00,$3F,$F0,$00 ; $543E
        db      $03,$F0,$00,$3F,$F0,$0F,$FF,$C0,$FF,$FF,$C0,$3F,$FF,$00,$03,$F0 ; $544E
        db      $00,$00,$00,$03,$0A,$00,$FC,$00,$0F,$FF,$C0,$3F,$FF,$F0,$3F,$FF ; $545E
        db      $F0,$FF,$CF,$FC,$FF,$03,$FC,$FF,$03,$FC,$3F,$03,$F0,$3C,$00,$F0 ; $546E
        db      $0C,$00,$C0,$00,$00,$90,$50,$00,$FE,$FF,$00,$06,$00,$00,$94,$F5 ; $547E
        db      $FF,$06,$00,$24,$FA,$20,$03,$00,$00,$4C,$E3,$FF,$A3,$FF,$18,$FE ; $548E
        db      $A8,$F9,$00,$00,$B1,$EC,$FF,$35,$00,$A0,$FD,$30,$06,$00,$00,$4F ; $549E
        db      $EC,$FF,$CB,$FF,$A0,$FD,$D0,$F9,$00,$00,$9E,$DB,$FF,$22,$00,$14 ; $54AE
        db      $FB,$74,$04,$00,$00,$72,$F5,$FF,$FC,$FF,$C0,$F9,$C8,$FD,$00,$00 ; $54BE
        db      $00,$90,$50,$00,$E1,$FF,$80,$06,$00,$00,$9C,$F5,$FF,$09,$00,$E0 ; $54CE
        db      $FA,$30,$04,$00,$00,$51,$E3,$FF,$BD,$FF,$50,$FD,$F0,$F9,$00,$00 ; $54DE
        db      $B1,$ED,$FF,$31,$00,$A0,$FD,$30,$06,$00,$00,$54,$E6,$FF,$CF,$FF ; $54EE
        db      $E0,$FC,$24,$FA,$00,$00,$A0,$DF,$FF,$21,$00,$50,$FB,$B0,$04,$00 ; $54FE
        db      $00,$74,$F6,$FF,$FD,$FF,$A8,$F9,$18,$FE,$00,$00,$00,$90,$50,$00 ; $550E
        db      $C5,$FF,$40,$06,$00,$00,$96,$FB,$FF,$03,$00,$4C,$FA,$6C,$03,$00 ; $551E
        db      $00,$61,$DD,$FF,$DF,$FF,$38,$FB,$6C,$FB,$00,$00,$AA,$EF,$FF,$1D ; $552E
        db      $00,$9C,$FC,$A8,$05,$00,$00,$5B,$E9,$FF,$E3,$FF,$F8,$FB,$D0,$FA ; $553E
        db      $00,$00,$A7,$E7,$FF,$23,$00,$38,$FC,$64,$05,$00,$00,$77,$E9,$FF ; $554E
        db      $FB,$FF,$88,$F9,$90,$FE,$00,$00,$00,$00,$0D,$06,$06,$0F,$03,$07 ; $555E
        db      $00,$0F,$00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08 ; $556E
        db      $00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D ; $557E
        db      $00,$0F,$07,$00,$0F,$0F,$0F,$92,$FF,$DE,$FF,$92,$FF,$DE,$FF,$92 ; $558E
        db      $FF,$DE,$FF,$92,$FF,$DE,$FF,$92,$FF,$DE,$FF,$DE,$FF,$CB,$FF,$CB ; $559E
        db      $FF,$B8,$FF,$B8,$FF,$A5,$FF,$A5,$FF,$92,$FF,$92,$FF,$91,$FF,$DF ; $55AE
        db      $FF,$DF,$FF,$91,$FF,$91,$FF,$90,$FF,$E0,$FF,$E0,$FF,$90,$FF,$90 ; $55BE
        db      $FF,$02,$00,$02,$00,$F0,$FF,$F0,$FF,$DD,$FF,$DD,$FF,$CA,$FF,$CA ; $55CE
        db      $FF,$B6,$FF,$B6,$FF,$02,$00,$B6,$FF,$02,$00,$B6,$FF,$02,$00,$B6 ; $55DE
        db      $FF,$02,$00,$B6,$FF,$02,$00,$03,$00,$03,$00,$B5,$FF,$B5,$FF,$03 ; $55EE
        db      $00,$04,$00,$04,$00,$B4,$FF,$B4,$FF,$04,$00,$00,$08,$00,$08,$00 ; $55FE
        db      $08,$00,$08,$00,$08,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$01 ; $560E
        db      $01,$01,$01,$00,$02,$02,$02,$02,$96,$FF,$A9,$FF,$BC,$FF,$D0,$FF ; $561E
        db      $96,$FF,$A9,$FF,$BC,$FF,$D0,$FF,$96,$FF,$A9,$FF,$BC,$FF,$D0,$FF ; $562E
        db      $96,$FF,$A9,$FF,$BC,$FF,$D0,$FF,$FE,$FF,$FE,$FF,$FE,$FF,$FE,$FF ; $563E
        db      $EA,$FF,$EA,$FF,$EA,$FF,$EA,$FF,$D8,$FF,$D8,$FF,$D8,$FF,$D8,$FF ; $564E
        db      $C5,$FF,$C5,$FF,$C5,$FF,$C5,$FF,$76,$2E,$00,$2E,$55,$2F,$C5,$2D ; $565E
        db      $00,$2E,$55,$2F,$C5,$2D,$76,$2E,$55,$2F,$C5,$2D,$76,$2E,$00,$2E ; $566E
        db      $C5,$2D,$76,$2E,$00,$2E,$AC,$53,$90,$2F,$55,$2F,$90,$2F,$55,$2F ; $567E
        db      $55,$2F,$90,$2F,$90,$2F,$55,$2F,$90,$2F,$55,$2F,$55,$2F,$90,$2F ; $568E
        db      $55,$2F,$90,$2F,$55,$2F,$AC,$53,$76,$2E,$B1,$2E,$55,$2F,$1A,$2F ; $569E
        db      $1A,$2F,$55,$2F,$B1,$2E,$76,$2E,$76,$2E,$B1,$2E,$55,$2F,$1A,$2F ; $56AE
        db      $1A,$2F,$55,$2F,$B1,$2E,$AC,$53,$90,$2F,$1A,$2F,$55,$2F,$C5,$2D ; $56BE
        db      $1A,$2F,$90,$2F,$55,$2F,$C5,$2D,$1A,$2F,$90,$2F,$C5,$2D,$55,$2F ; $56CE
        db      $90,$2F,$1A,$2F,$C5,$2D,$AC,$53,$ED,$53,$C5,$2D,$90,$2F,$3A,$54 ; $56DE
        db      $90,$2F,$3A,$54,$ED,$53,$C5,$2D,$C5,$2D,$ED,$53,$3A,$54,$90,$2F ; $56EE
        db      $3A,$54,$90,$2F,$C5,$2D,$AC,$53,$55,$2F,$90,$2F,$90,$2F,$55,$2F ; $56FE
        db      $90,$2F,$90,$2F,$55,$2F,$55,$2F,$55,$2F,$55,$2F,$90,$2F,$90,$2F ; $570E
        db      $90,$2F,$55,$2F,$55,$2F,$AC,$53,$76,$2E,$C5,$2D,$00,$2E,$1A,$2F ; $571E
        db      $1A,$2F,$00,$2E,$C5,$2D,$76,$2E,$76,$2E,$C5,$2D,$00,$2E,$1A,$2F ; $572E
        db      $1A,$2F,$00,$2E,$C5,$2D,$AC,$53,$3B,$2E,$76,$2E,$1A,$2F,$1A,$2F ; $573E
        db      $1A,$2F,$3B,$2E,$76,$2E,$1A,$2F,$1A,$2F,$1A,$2F,$3B,$2E,$76,$2E ; $574E
        db      $76,$2E,$1A,$2F,$1A,$2F,$AC,$53,$3B,$2E,$1A,$2F,$C5,$2D,$00,$2E ; $575E
        db      $1A,$2F,$C5,$2D,$00,$2E,$3B,$2E,$C5,$2D,$00,$2E,$3B,$2E,$1A,$2F ; $576E
        db      $C5,$2D,$3B,$2E,$1A,$2F,$AC,$53,$3B,$2E,$1A,$2F,$1A,$2F,$90,$2F ; $577E
        db      $1A,$2F,$90,$2F,$3B,$2E,$1A,$2F,$90,$2F,$1A,$2F,$1A,$2F,$3B,$2E ; $578E
        db      $1A,$2F,$3B,$2E,$1A,$2F,$AC,$53,$C8,$53,$12,$54,$ED,$53,$5F,$54 ; $579E
        db      $12,$54,$ED,$53,$5F,$54,$C8,$53,$ED,$53,$5F,$54,$C8,$53,$12,$54 ; $57AE
        db      $5F,$54,$C8,$53,$12,$54,$AC,$53,$ED,$53,$12,$54,$3A,$54,$5F,$54 ; $57BE
        db      $5F,$54,$3A,$54,$12,$54,$ED,$53,$ED,$53,$12,$54,$3A,$54,$5F,$54 ; $57CE
        db      $5F,$54,$3A,$54,$12,$54,$AC,$53,$5F,$54,$12,$54,$12,$54,$5F,$54 ; $57DE
        db      $12,$54,$12,$54,$5F,$54,$5F,$54,$5F,$54,$5F,$54,$12,$54,$12,$54 ; $57EE
        db      $12,$54,$5F,$54,$5F,$54,$AC,$53,$81,$54,$CD,$54,$19,$55,$12,$66 ; $57FE
        db      $69,$6C,$6C,$20,$69,$6E,$20,$74,$68,$65,$20,$62,$6C,$61,$6E,$6B ; $580E
        db      $20,$66,$56,$86,$56,$A6,$56,$C6,$56,$E6,$56,$06,$57,$26,$57,$46 ; $581E
        db      $57,$66,$57,$86,$57,$A6,$57,$C6,$57,$E6,$57,$55,$2F,$90,$2F,$76 ; $582E
        db      $2E,$55,$2F,$ED,$53,$90,$2F,$76,$2E,$3B,$2E,$00,$2E,$90,$2F,$ED ; $583E
        db      $53,$ED,$53,$12,$54,$76,$2E,$55,$2F,$B1,$2E,$90,$2F,$3A,$54,$55 ; $584E
        db      $2F,$00,$2E,$76,$2E,$3B,$2E,$3B,$2E,$C8,$53,$5F,$54,$5F,$54,$C5 ; $585E
        db      $2D,$76,$2E,$1A,$2F,$C5,$2D,$90,$2F,$B1,$2E,$1A,$2F,$1A,$2F,$C5 ; $586E
        db      $2D,$1A,$2F,$5F,$54,$5F,$54,$3A,$54                             ; $587E preserved bytes

FILL_BLANK_SETUP_THREAD:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_0
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $1D
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $5595
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_I
        dw      XT_ARRAY
        dw      $55CF
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_I
        dw      XT_BARRAY
        dw      $5609
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LOOP
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

FILL_BLANK_SETUP_RENDER:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $581F
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_I
        dw      XT_ARRAY
        dw      $5626
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_I
        dw      XT_ARRAY
        dw      $5646
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LOOP
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

FILL_BLANK_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $5565
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FFC4
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $580C
        dw      XT_LIT
        dw      $5806
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      FILL_BLANK_SETUP_THREAD
        dw      FILL_BLANK_SETUP_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FILL_BLANK_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $14
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5839
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_1
        dw      XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $FFD0
        dw      XT_LIT
        dw      $FFC5
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $53AC
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      $36C8
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FILL_BLANK_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $14
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5853
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FILL_BLANK_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $14
        dw      XT_0
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $586D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FILL_BLANK_ACTIONS:
        db      $04                                                             ; $59B5 action count
        dw      FILL_BLANK_SETUP_ACTION                                         ; $59B6 setup action
        dw      FILL_BLANK_CORRECT_ACTION                                       ; $59B8 correct answer
        dw      FILL_BLANK_SECOND_ACTION                                        ; $59BA second answer
        dw      FILL_BLANK_REMAINING_ACTION                                     ; $59BC remaining answer

; Rooted by tier slots 1, 2.
FILL_BLANK_V0_3_T1_2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ1_FILL_BLANK_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 3, 4.
FILL_BLANK_V4_7_T3_4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ1_FILL_BLANK_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 5, 6.
FILL_BLANK_V8_12_T5_6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ1_FILL_BLANK_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 14 bytes/row = 56 pixels, 56 rows; 784 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_01:
        db      $36,$37,$0E,$38                                                 ; $59F2 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$07,$55,$54,$00,$00,$00,$00         ; $59F6 row 00: ..............................131111111.................
        db      $00,$00,$00,$00,$00,$00,$00,$07,$55,$54,$00,$00,$00,$00         ; $5A04 row 01: ..............................131111111.................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5A12 row 02: ........................................................
        db      $00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A20 row 03: ..............11111111111111111111111111111111111111111.
        db      $00,$00,$00,$47,$DD,$57,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A2E row 04: ............1.13313111131111111111111111111111111111111.
        db      $00,$00,$01,$47,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A3C row 05: ...........11.13111111111111111111111111111111111111111.
        db      $00,$00,$05,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A4A row 06: ..........111.11111111111111111111111111111111111111111.
        db      $00,$00,$15,$47,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A58 row 07: .........1111.13111111111111111111111111111111111111111.
        db      $00,$00,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A66 row 08: ........11111.11111111111111111111111111111111111111111.
        db      $00,$01,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A74 row 09: .......111111.11111111111111111111111111111111111111111.
        db      $00,$05,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A82 row 10: ......1111111.11111111111111111111111111111111111111111.
        db      $00,$15,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A90 row 11: .....11111111.11111111111111111111111111111111111111111.
        db      $00,$55,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5A9E row 12: ....111111111.11111111111111111111111111111111111111111.
        db      $01,$55,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5AAC row 13: ...1111111111.11111111111111111111111111111111111111111.
        db      $05,$55,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5ABA row 14: ..11111111111.11111111111111111111111111111111111111111.
        db      $15,$55,$57,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5AC8 row 15: .111111111131...........................................
        db      $75,$55,$5D,$15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $5AD6 row 16: 131111111131.111111111111111111111111111111111111111111.
        db      $55,$55,$74,$55,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $5AE4 row 17: 11111111131.111111111111111111.........1111111111111111.
        db      $D5,$55,$51,$55,$55,$55,$55,$47,$D5,$54,$55,$55,$55,$54         ; $5AF2 row 18: 3111111111.111111111111111111.133111111.111111111111111.
        db      $55,$55,$44,$41,$55,$55,$55,$47,$55,$54,$55,$55,$55,$54         ; $5B00 row 19: 111111111.1.1..11111111111111.131111111.111111111111111.
        db      $D5,$55,$55,$54,$15,$55,$55,$45,$55,$54,$55,$55,$55,$54         ; $5B0E row 20: 311111111111111..111111111111.111111111.111111111111111.
        db      $55,$55,$55,$55,$41,$54,$00,$00,$00,$00,$00,$00,$00,$00         ; $5B1C row 21: 11111111111111111..1111.................................
        db      $55,$55,$55,$55,$54,$04,$10,$05,$55,$54,$00,$00,$00,$00         ; $5B2A row 22: 1111111111111111111...1..1....111111111.................
        db      $55,$55,$55,$55,$55,$41,$50,$05,$55,$54,$00,$00,$00,$00         ; $5B38 row 23: 111111111111111111111..111....111111111.................
        db      $55,$55,$55,$55,$55,$55,$45,$05,$55,$54,$00,$00,$44,$44         ; $5B46 row 24: 1111111111111111111111111.11..111111111.........1.1.1.1.
        db      $55,$55,$55,$55,$55,$55,$15,$05,$55,$54,$00,$01,$11,$10         ; $5B54 row 25: 111111111111111111111111.111..111111111........1.1.1.1..
        db      $15,$55,$55,$55,$55,$54,$55,$05,$55,$54,$00,$04,$44,$44         ; $5B62 row 26: .1111111111111111111111.1111..111111111.......1.1.1.1.1.
        db      $45,$55,$55,$55,$55,$51,$54,$05,$55,$54,$00,$11,$11,$10         ; $5B70 row 27: 1.11111111111111111111.1111...111111111......1.1.1.1.1..
        db      $50,$55,$7F,$D5,$55,$05,$54,$05,$55,$54,$00,$44,$44,$44         ; $5B7E row 28: 11..1111133331111111..11111...111111111.....1.1.1.1.1.1.
        db      $55,$01,$55,$55,$40,$55,$50,$05,$55,$54,$01,$11,$11,$10         ; $5B8C row 29: 1111...1111111111...111111....111111111....1.1.1.1.1.1..
        db      $55,$54,$00,$00,$15,$55,$40,$05,$55,$54,$04,$44,$44,$44         ; $5B9A row 30: 1111111..........11111111.....111111111...1.1.1.1.1.1.1.
        db      $15,$55,$55,$55,$55,$55,$00,$55,$55,$54,$11,$11,$11,$10         ; $5BA8 row 31: .11111111111111111111111....11111111111..1.1.1.1.1.1.1..
        db      $05,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$55,$55,$54         ; $5BB6 row 32: ..111111111111111111111...11111111111111111111111111111.
        db      $00,$55,$77,$D5,$55,$40,$55,$55,$55,$55,$55,$55,$55,$54         ; $5BC4 row 33: ....11111313311111111...1111111111111111111111111111111.
        db      $00,$01,$55,$55,$50,$15,$55,$55,$55,$55,$55,$55,$55,$54         ; $5BD2 row 34: .......11111111111...1111111111111111111111111111111111.
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5BE0 row 35: ........................................................
        db      $00,$00,$00,$00,$03,$75,$D5,$55,$55,$55,$55,$55,$55,$54         ; $5BEE row 36: ...................313113111111111111111111111111111111.
        db      $00,$00,$00,$00,$13,$51,$11,$11,$11,$11,$11,$11,$11,$10         ; $5BFC row 37: .................1.311.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1..
        db      $00,$00,$00,$00,$51,$50,$00,$00,$00,$00,$00,$00,$00,$00         ; $5C0A row 38: ................11.111..................................
        db      $00,$00,$00,$01,$51,$52,$22,$22,$22,$22,$22,$22,$22,$20         ; $5C18 row 39: ...............111.111.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2..
        db      $00,$00,$00,$01,$51,$50,$88,$00,$00,$00,$00,$00,$00,$00         ; $5C26 row 40: ...............111.111..2.2.............................
        db      $00,$00,$00,$01,$51,$52,$22,$2A,$AA,$AA,$AA,$22,$AA,$A8         ; $5C34 row 41: ...............111.111.2.2.2.222222222222222.2.22222222.
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$00,$02,$02,$00,$00         ; $5C42 row 42: ...............111.111..2.2..2.............2...2........
        db      $00,$00,$00,$01,$51,$52,$22,$20,$00,$00,$02,$22,$00,$00         ; $5C50 row 43: ...............111.111.2.2.2.2.............2.2.2........
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$C0,$02,$02,$00,$FC         ; $5C5E row 44: ...............111.111..2.2..2......3......2...2....333.
        db      $00,$00,$00,$01,$51,$52,$22,$20,$03,$C0,$02,$22,$03,$00         ; $5C6C row 45: ...............111.111.2.2.2.2.....33......2.2.2...3....
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$C0,$02,$02,$00,$00         ; $5C7A row 46: ...............111.111..2.2..2......3......2...2........
        db      $00,$00,$00,$01,$51,$52,$22,$20,$00,$C0,$02,$22,$00,$00         ; $5C88 row 47: ...............111.111.2.2.2.2......3......2.2.2........
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$C0,$02,$02,$00,$FC         ; $5C96 row 48: ...............111.111..2.2..2......3......2...2....333.
        db      $00,$00,$00,$01,$51,$52,$22,$20,$00,$C0,$02,$22,$03,$00         ; $5CA4 row 49: ...............111.111.2.2.2.2......3......2.2.2...3....
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$C0,$02,$02,$03,$00         ; $5CB2 row 50: ...............111.111..2.2..2......3......2...2...3....
        db      $00,$00,$00,$01,$51,$52,$22,$20,$00,$C0,$02,$22,$03,$FC         ; $5CC0 row 51: ...............111.111.2.2.2.2......3......2.2.2...3333.
        db      $00,$00,$00,$01,$51,$50,$88,$20,$00,$00,$02,$02,$00,$00         ; $5CCE row 52: ...............111.111..2.2..2.............2...2........
        db      $00,$00,$00,$01,$51,$52,$22,$20,$00,$00,$02,$22,$00,$00         ; $5CDC row 53: ...............111.111.2.2.2.2.............2.2.2........
        db      $00,$00,$00,$01,$51,$50,$88,$2A,$AA,$AA,$AA,$02,$AA,$A8         ; $5CEA row 54: ...............111.111..2.2..222222222222222...22222222.
        db      $00,$00,$00,$01,$51,$52,$22,$00,$00,$00,$00,$20,$00,$00         ; $5CF8 row 55: ...............111.111.2.2.2.................2..........
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 17 bytes/row = 68 pixels, 57 rows; 969 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_02:
        db      $FF,$37,$11,$39                                                 ; $5D06 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$D5,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D0A row 00: ...............131111111............................................
        db      $00,$00,$00,$01,$D5,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D1B row 01: ...............131111111............................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D2C row 02: ....................................................................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00 ; $5D3D row 03: 1111111111111111111111111111111111111111............................
        db      $55,$55,$55,$55,$55,$55,$5F,$D5,$7D,$75,$10,$00,$00,$00,$00,$00,$00 ; $5D4E row 04: 1111111111111111111111111133311113311311.1..........................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$14,$00,$00,$00,$00,$00,$00 ; $5D5F row 05: 1111111111111111111111111111111111111111.11.........................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$00,$00,$00,$00,$00,$00 ; $5D70 row 06: 1111111111111111111111111111111111111111.111........................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$40,$00,$00,$00,$00,$00 ; $5D81 row 07: 1111111111111111111111111111111111111111.1111.......................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$50,$00,$00,$00,$00,$00 ; $5D92 row 08: 1111111111111111111111111111111111111111.11111......................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$54,$00,$00,$00,$00,$00 ; $5DA3 row 09: 1111111111111111111111111111111111111111.111111.....................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$55,$00,$00,$00,$00,$00 ; $5DB4 row 10: 1111111111111111111111111111111111111111.1111111....................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$55,$40,$00,$00,$00,$00 ; $5DC5 row 11: 1111111111111111111111111111111111111111.11111111...................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$55,$50,$00,$00,$00,$00 ; $5DD6 row 12: 1111111111111111111111111111111111111111.111111111..................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$57,$D5,$15,$55,$54,$00,$00,$00,$00 ; $5DE7 row 13: 1111111111111111111111111111111111133111.1111111111.................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$55,$55,$00,$00,$00,$00 ; $5DF8 row 14: 1111111111111111111111111111111111111111.11111111111................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$40,$00,$00,$00 ; $5E09 row 15: .........................................111111111111...............
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$45,$55,$55,$50,$00,$00,$00 ; $5E1A row 16: 11111111111111111111111111111111111111111.111111111111..............
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$51,$55,$55,$10,$00,$00,$00 ; $5E2B row 17: 111111111111111.........111111111111111111.111111111.1..............
        db      $55,$55,$55,$51,$F5,$55,$15,$55,$55,$55,$54,$55,$54,$00,$00,$00,$00 ; $5E3C row 18: 11111111111111.133111111.111111111111111111.1111111.................
        db      $55,$55,$55,$51,$D5,$55,$15,$55,$55,$54,$11,$15,$50,$75,$00,$00,$00 ; $5E4D row 19: 11111111111111.131111111.11111111111111..1.1.11111..1311............
        db      $55,$55,$55,$51,$55,$55,$15,$55,$55,$41,$55,$55,$54,$15,$40,$00,$00 ; $5E5E row 20: 11111111111111.111111111.111111111111..111111111111..1111...........
        db      $00,$00,$00,$00,$00,$00,$00,$01,$54,$15,$55,$55,$55,$01,$54,$00,$00 ; $5E6F row 21: ...............................1111..111111111111111...1111.........
        db      $00,$00,$00,$01,$55,$55,$00,$41,$01,$55,$55,$55,$55,$40,$54,$00,$00 ; $5E80 row 22: ...............111111111....1..1...111111111111111111...111.........
        db      $00,$00,$00,$01,$55,$55,$00,$54,$15,$55,$55,$55,$55,$50,$1D,$00,$00 ; $5E91 row 23: ...............111111111....111..111111111111111111111...131........
        db      $11,$11,$11,$11,$55,$55,$05,$15,$55,$55,$55,$55,$55,$54,$07,$40,$00 ; $5EA2 row 24: .1.1.1.1.1.1.1.111111111..11.11111111111111111111111111...131.......
        db      $44,$44,$44,$41,$55,$55,$05,$45,$55,$55,$55,$55,$55,$50,$03,$40,$00 ; $5EB3 row 25: 1.1.1.1.1.1.1..111111111..111.111111111111111111111111.....31.......
        db      $11,$11,$11,$11,$55,$55,$05,$51,$55,$55,$55,$55,$55,$44,$00,$50,$00 ; $5EC4 row 26: .1.1.1.1.1.1.1.111111111..1111.1111111111111111111111.1.....11......
        db      $44,$44,$44,$41,$55,$55,$01,$54,$55,$55,$55,$55,$55,$14,$00,$50,$00 ; $5ED5 row 27: 1.1.1.1.1.1.1..111111111...1111.11111111111111111111.11.....11......
        db      $11,$11,$11,$11,$55,$55,$01,$55,$05,$55,$7D,$55,$50,$54,$00,$50,$00 ; $5EE6 row 28: .1.1.1.1.1.1.1.111111111...11111..1111111331111111..111.....11......
        db      $44,$44,$44,$41,$55,$55,$00,$55,$50,$15,$55,$54,$05,$54,$00,$54,$00 ; $5EF7 row 29: 1.1.1.1.1.1.1..111111111....111111...1111111111...11111.....111.....
        db      $11,$11,$11,$11,$55,$55,$00,$15,$55,$40,$00,$01,$55,$50,$00,$54,$00 ; $5F08 row 30: .1.1.1.1.1.1.1.111111111.....11111111..........1111111......111.....
        db      $44,$44,$44,$41,$55,$55,$50,$05,$55,$55,$55,$55,$55,$40,$00,$54,$00 ; $5F19 row 31: 1.1.1.1.1.1.1..11111111111....11111111111111111111111.......111.....
        db      $55,$55,$55,$55,$55,$55,$55,$01,$55,$55,$55,$55,$55,$00,$01,$50,$00 ; $5F2A row 32: 1111111111111111111111111111...111111111111111111111.......111......
        db      $55,$55,$55,$55,$55,$55,$55,$50,$15,$55,$7D,$55,$50,$00,$01,$50,$00 ; $5F3B row 33: 111111111111111111111111111111...11111111331111111.........111......
        db      $55,$55,$55,$55,$55,$55,$55,$55,$40,$55,$55,$54,$00,$00,$07,$40,$00 ; $5F4C row 34: 111111111111111111111111111111111...11111111111...........131.......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$45,$00 ; $5F5D row 35: .........................................................1111.11....
        db      $55,$55,$55,$55,$55,$55,$55,$55,$50,$00,$55,$40,$00,$00,$5D,$05,$40 ; $5F6E row 36: 1111111111111111111111111111111111......11111...........1131..111...
        db      $45,$14,$51,$45,$14,$51,$44,$44,$14,$01,$50,$15,$00,$01,$D4,$15,$40 ; $5F7F row 37: 1.11.11.11.11.11.11.11.11.1.1.1..11....111...111.......1311..1111...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$74,$41,$41,$55,$40,$15,$50,$75,$00 ; $5F90 row 38: ................................131.1..11..111111....11111..1311....
        db      $88,$88,$88,$88,$88,$88,$88,$88,$74,$50,$45,$40,$00,$55,$41,$54,$00 ; $5FA1 row 39: 2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.131.11..1.111.......11111..1111.....
        db      $00,$00,$00,$00,$00,$00,$02,$20,$54,$54,$05,$05,$50,$14,$07,$50,$50 ; $5FB2 row 40: ...........................2.2..111.111...11..1111...11...1311..11..
        db      $AA,$A8,$8A,$AA,$AA,$AA,$88,$88,$74,$54,$14,$15,$54,$00,$55,$41,$50 ; $5FC3 row 41: 2222222.2.222222222222222.2.2.2.131.111..11..111111.....11111..111..
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54,$10,$54,$00,$01,$54,$05,$40 ; $5FD4 row 42: ......2...2.............2..2.2..111.111..1..111........1111...111...
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54,$11,$50,$55,$01,$40,$5D,$40 ; $5FE5 row 43: ......2.2.2.............2.2.2.2.111.111..1.111..1111...11...11311...
        db      $C0,$08,$08,$03,$FF,$00,$82,$20,$54,$54,$01,$41,$55,$40,$05,$D5,$00 ; $5FF6 row 44: 3.....2...2....33333....2..2.2..111.111....11..111111.....113111....
        db      $30,$08,$88,$0C,$00,$C0,$88,$88,$54,$54,$01,$05,$40,$01,$55,$50,$10 ; $6007 row 45: .3....2.2.2...3.....3...2.2.2.2.111.111....1..111......1111111...1..
        db      $30,$08,$08,$00,$00,$C0,$82,$20,$54,$54,$00,$1D,$01,$41,$54,$00,$50 ; $6018 row 46: .3....2...2.........3...2..2.2..111.111......131...11..1111.....11..
        db      $30,$08,$88,$00,$3F,$00,$88,$88,$54,$54,$00,$54,$15,$40,$00,$01,$50 ; $6029 row 47: .3....2.2.2......333....2.2.2.2.111.111.....111..1111..........111..
        db      $C0,$08,$08,$00,$00,$C0,$82,$20,$54,$54,$00,$50,$54,$11,$54,$15,$40 ; $603A row 48: 3.....2...2.........3...2..2.2..111.111.....11..111..1.1111..1111...
        db      $00,$08,$88,$00,$00,$C0,$88,$88,$54,$54,$00,$51,$50,$51,$57,$75,$00 ; $604B row 49: ......2.2.2.........3...2.2.2.2.111.111.....11.111..11.111131311....
        db      $00,$08,$08,$0C,$00,$C0,$82,$20,$54,$54,$00,$13,$41,$40,$05,$54,$00 ; $605C row 50: ......2...2...3.....3...2..2.2..111.111......1.31..11.....11111.....
        db      $F0,$08,$88,$03,$FF,$00,$88,$88,$54,$54,$00,$11,$C7,$45,$C0,$00,$40 ; $606D row 51: 33....2.2.2....33333....2.2.2.2.111.111......1.13.131.113.......1...
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54,$00,$01,$4D,$4D,$50,$15,$00 ; $607E row 52: ......2...2.............2..2.2..111.111........11.311.3111...111....
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54,$00,$01,$45,$41,$55,$54,$00 ; $608F row 53: ......2.2.2.............2.2.2.2.111.111........11.111..11111111.....
        db      $AA,$A8,$0A,$AA,$AA,$AA,$82,$20,$54,$54,$00,$00,$51,$40,$55,$50,$00 ; $60A0 row 54: 2222222...222222222222222..2.2..111.111.........11.11...111111......
        db      $00,$00,$80,$00,$00,$00,$08,$88,$54,$54,$00,$00,$54,$55,$04,$00,$00 ; $60B1 row 55: ........2.................2.2.2.111.111.........111.1111..1.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$50,$00,$00 ; $60C2 row 56: ..................................................1..11111..........
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 10 bytes/row = 40 pixels, 62 rows; 620 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_03:
        db      $FF,$FF,$0A,$3E                                                 ; $60D3 X reference, Y reference, source-byte width, height
        db      $22,$22,$22,$22,$22,$22,$22,$20,$54,$54                         ; $60D7 row 00: .2.2.2.2.2.2.2.2.2.2.2.2.2.2.2..111.111.
        db      $00,$00,$80,$00,$00,$00,$08,$88,$54,$54                         ; $60E1 row 01: ........2.................2.2.2.111.111.
        db      $AA,$A8,$0A,$AA,$AA,$AA,$82,$20,$54,$54                         ; $60EB row 02: 2222222...222222222222222..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $60F5 row 03: ......2.2.2.............2.2.2.2.111.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $60FF row 04: ......2...2.............2..2.2..111.111.
        db      $FC,$08,$88,$03,$FF,$00,$88,$88,$54,$54                         ; $6109 row 05: 333...2.2.2....33333....2.2.2.2.111.111.
        db      $00,$08,$08,$0C,$00,$C0,$82,$20,$54,$54                         ; $6113 row 06: ......2...2...3.....3...2..2.2..111.111.
        db      $00,$08,$88,$0C,$00,$00,$88,$88,$54,$54                         ; $611D row 07: ......2.2.2...3.........2.2.2.2.111.111.
        db      $F0,$08,$08,$0F,$FF,$00,$82,$20,$54,$54                         ; $6127 row 08: 33....2...2...333333....2..2.2..111.111.
        db      $0C,$08,$88,$0C,$00,$C0,$88,$88,$54,$54                         ; $6131 row 09: ..3...2.2.2...3.....3...2.2.2.2.111.111.
        db      $0C,$08,$08,$0C,$00,$C0,$82,$20,$54,$54                         ; $613B row 10: ..3...2...2...3.....3...2..2.2..111.111.
        db      $0C,$08,$88,$0C,$00,$C0,$88,$88,$74,$54                         ; $6145 row 11: ..3...2.2.2...3.....3...2.2.2.2.131.111.
        db      $F0,$08,$08,$03,$FF,$00,$82,$20,$54,$54                         ; $614F row 12: 33....2...2....33333....2..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$74,$54                         ; $6159 row 13: ......2.2.2.............2.2.2.2.131.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$74,$54                         ; $6163 row 14: ......2...2.............2..2.2..131.111.
        db      $AA,$A8,$8A,$AA,$AA,$AA,$88,$88,$74,$54                         ; $616D row 15: 2222222.2.222222222222222.2.2.2.131.111.
        db      $00,$02,$00,$00,$00,$00,$02,$20,$54,$54                         ; $6177 row 16: .......2...................2.2..111.111.
        db      $88,$88,$88,$88,$88,$88,$88,$88,$54,$54                         ; $6181 row 17: 2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.111.111.
        db      $00,$00,$00,$00,$00,$00,$02,$20,$54,$54                         ; $618B row 18: ...........................2.2..111.111.
        db      $AA,$A8,$8A,$AA,$AA,$AA,$88,$88,$54,$54                         ; $6195 row 19: 2222222.2.222222222222222.2.2.2.111.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $619F row 20: ......2...2.............2..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $61A9 row 21: ......2.2.2.............2.2.2.2.111.111.
        db      $F0,$08,$08,$03,$FF,$00,$82,$20,$54,$54                         ; $61B3 row 22: 33....2...2....33333....2..2.2..111.111.
        db      $0C,$08,$88,$0C,$00,$C0,$88,$88,$54,$54                         ; $61BD row 23: ..3...2.2.2...3.....3...2.2.2.2.111.111.
        db      $0C,$08,$08,$0C,$00,$C0,$82,$20,$54,$54                         ; $61C7 row 24: ..3...2...2...3.....3...2..2.2..111.111.
        db      $F0,$08,$88,$0C,$00,$C0,$88,$88,$54,$54                         ; $61D1 row 25: 33....2.2.2...3.....3...2.2.2.2.111.111.
        db      $0C,$08,$08,$03,$FF,$C0,$82,$20,$54,$54                         ; $61DB row 26: ..3...2...2....333333...2..2.2..111.111.
        db      $0C,$08,$88,$00,$00,$C0,$88,$88,$54,$54                         ; $61E5 row 27: ..3...2.2.2.........3...2.2.2.2.111.111.
        db      $0C,$08,$08,$00,$03,$00,$82,$20,$54,$54                         ; $61EF row 28: ..3...2...2........3....2..2.2..111.111.
        db      $F0,$08,$88,$03,$FC,$00,$88,$88,$54,$54                         ; $61F9 row 29: 33....2.2.2....3333.....2.2.2.2.111.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $6203 row 30: ......2...2.............2..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $620D row 31: ......2.2.2.............2.2.2.2.111.111.
        db      $AA,$A8,$0A,$AA,$AA,$AA,$82,$20,$54,$54                         ; $6217 row 32: 2222222...222222222222222..2.2..111.111.
        db      $00,$00,$80,$00,$00,$00,$08,$88,$54,$54                         ; $6221 row 33: ........2.................2.2.2.111.111.
        db      $22,$22,$22,$22,$22,$22,$22,$20,$54,$54                         ; $622B row 34: .2.2.2.2.2.2.2.2.2.2.2.2.2.2.2..111.111.
        db      $00,$00,$80,$00,$00,$00,$08,$88,$54,$54                         ; $6235 row 35: ........2.................2.2.2.111.111.
        db      $AA,$A8,$0A,$AA,$AA,$AA,$82,$20,$54,$54                         ; $623F row 36: 2222222...222222222222222..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $6249 row 37: ......2.2.2.............2.2.2.2.111.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $6253 row 38: ......2...2.............2..2.2..111.111.
        db      $C0,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $625D row 39: 3.....2.2.2.............2.2.2.2.111.111.
        db      $30,$08,$08,$00,$30,$C0,$82,$20,$54,$54                         ; $6267 row 40: .3....2...2......3..3...2..2.2..111.111.
        db      $0C,$08,$88,$0F,$FF,$F0,$88,$88,$54,$54                         ; $6271 row 41: ..3...2.2.2...33333333..2.2.2.2.111.111.
        db      $0C,$08,$08,$00,$C3,$00,$82,$20,$54,$54                         ; $627B row 42: ..3...2...2.....3..3....2..2.2..111.111.
        db      $0C,$08,$88,$03,$0C,$00,$88,$88,$54,$54                         ; $6285 row 43: ..3...2.2.2....3..3.....2.2.2.2.111.111.
        db      $0C,$08,$08,$3F,$FF,$C0,$82,$20,$54,$54                         ; $628F row 44: ..3...2...2..33333333...2..2.2..111.111.
        db      $30,$08,$88,$0C,$30,$00,$88,$88,$54,$54                         ; $6299 row 45: .3....2.2.2...3..3......2.2.2.2.111.111.
        db      $C0,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $62A3 row 46: 3.....2...2.............2..2.2..111.111.
        db      $00,$08,$88,$00,$00,$00,$88,$88,$54,$54                         ; $62AD row 47: ......2.2.2.............2.2.2.2.111.111.
        db      $00,$08,$08,$00,$00,$00,$82,$20,$54,$54                         ; $62B7 row 48: ......2...2.............2..2.2..111.111.
        db      $AA,$A8,$8A,$AA,$AA,$AA,$88,$88,$74,$54                         ; $62C1 row 49: 2222222.2.222222222222222.2.2.2.131.111.
        db      $00,$00,$00,$00,$00,$00,$02,$20,$74,$54                         ; $62CB row 50: ...........................2.2..131.111.
        db      $88,$88,$88,$88,$88,$88,$88,$88,$74,$54                         ; $62D5 row 51: 2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.131.111.
        db      $00,$00,$00,$00,$00,$00,$00,$00,$74,$54                         ; $62DF row 52: ................................131.111.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$F4,$54                         ; $62E9 row 53: 11111111111111111111111111111111331.111.
        db      $55,$55,$55,$55,$55,$D7,$FD,$FD,$D0,$54                         ; $62F3 row 54: 1111111111111111111131133331333131..111.
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$54                         ; $62FD row 55: ...................................1111.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$54                         ; $6307 row 56: 111111111111111111111111111111111111111.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$54                         ; $6311 row 57: 111111111111111111111111111111111111111.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$54                         ; $631B row 58: 111111111111111111111111111111111111111.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$50                         ; $6325 row 59: 11111111111111111111111111111111111111..
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40                         ; $632F row 60: 1111111111111111111111111111111111111...
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$00                         ; $6339 row 61: 111111111111111111111111111111111111....
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 62 rows; 682 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_04:
        db      $28,$FF,$0B,$3E                                                 ; $6343 X reference, Y reference, source-byte width, height
        db      $15,$15,$08,$88,$88,$88,$88,$88,$88,$88,$80                     ; $6347 row 00: .111.111..2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2...
        db      $15,$15,$22,$20,$00,$00,$00,$02,$00,$00,$00                     ; $6352 row 01: .111.111.2.2.2.................2............
        db      $15,$15,$08,$82,$AA,$AA,$AA,$A0,$2A,$AA,$80                     ; $635D row 02: .111.111..2.2..222222222222222...22222222...
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $6368 row 03: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $6373 row 04: .111.111..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$00,$03,$C0,$22,$20,$3F,$C0                     ; $637E row 05: .111.111.2.2.2.2.......33....2.2.2...3333...
        db      $15,$15,$08,$82,$00,$0C,$C0,$20,$20,$30,$00                     ; $6389 row 06: .111.111..2.2..2......3.3....2...2...3......
        db      $15,$15,$22,$22,$00,$30,$C0,$22,$20,$30,$00                     ; $6394 row 07: .111.111.2.2.2.2.....3..3....2.2.2...3......
        db      $15,$15,$08,$82,$00,$C0,$C0,$20,$20,$3F,$C0                     ; $639F row 08: .111.111..2.2..2....3...3....2...2...3333...
        db      $15,$15,$22,$22,$03,$FF,$F0,$22,$20,$00,$00                     ; $63AA row 09: .111.111.2.2.2.2...3333333...2.2.2..........
        db      $15,$15,$08,$82,$00,$00,$C0,$20,$20,$00,$00                     ; $63B5 row 10: .111.111..2.2..2........3....2...2..........
        db      $15,$15,$22,$22,$00,$00,$C0,$22,$20,$30,$00                     ; $63C0 row 11: .111.111.2.2.2.2........3....2.2.2...3......
        db      $15,$15,$08,$82,$00,$00,$C0,$20,$20,$0F,$C0                     ; $63CB row 12: .111.111..2.2..2........3....2...2....333...
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $63D6 row 13: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $63E1 row 14: .111.111..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$AA,$AA,$AA,$A2,$2A,$AA,$80                     ; $63EC row 15: .111.111.2.2.2.222222222222222.2.22222222...
        db      $15,$15,$08,$80,$00,$00,$00,$00,$80,$00,$00                     ; $63F7 row 16: .111.111..2.2...................2...........
        db      $15,$15,$22,$22,$22,$22,$22,$22,$22,$22,$00                     ; $6402 row 17: .111.111.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2....
        db      $15,$35,$08,$80,$00,$00,$00,$00,$00,$00,$00                     ; $640D row 18: .111.311..2.2...............................
        db      $15,$15,$22,$22,$AA,$AA,$AA,$A2,$2A,$AA,$80                     ; $6418 row 19: .111.111.2.2.2.222222222222222.2.22222222...
        db      $15,$35,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $6423 row 20: .111.311..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $642E row 21: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$00,$FF,$F0,$20,$20,$0F,$C0                     ; $6439 row 22: .111.111..2.2..2....333333...2...2....333...
        db      $15,$15,$22,$22,$00,$00,$30,$22,$20,$30,$00                     ; $6444 row 23: .111.111.2.2.2.2.........3...2.2.2...3......
        db      $15,$15,$08,$82,$00,$00,$30,$20,$20,$30,$00                     ; $644F row 24: .111.111..2.2..2.........3...2...2...3......
        db      $15,$15,$22,$22,$00,$00,$C0,$22,$20,$0F,$C0                     ; $645A row 25: .111.111.2.2.2.2........3....2.2.2....333...
        db      $15,$15,$08,$82,$00,$03,$00,$20,$20,$30,$00                     ; $6465 row 26: .111.111..2.2..2.......3.....2...2...3......
        db      $15,$15,$22,$22,$00,$0C,$00,$22,$20,$30,$00                     ; $6470 row 27: .111.111.2.2.2.2......3......2.2.2...3......
        db      $15,$15,$08,$82,$00,$30,$00,$20,$20,$30,$00                     ; $647B row 28: .111.111..2.2..2.....3.......2...2...3......
        db      $15,$15,$22,$22,$00,$C0,$00,$22,$20,$0F,$C0                     ; $6486 row 29: .111.111.2.2.2.2....3........2.2.2....333...
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $6491 row 30: .111.111..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $649C row 31: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$AA,$AA,$AA,$A0,$2A,$AA,$80                     ; $64A7 row 32: .111.111..2.2..222222222222222...22222222...
        db      $15,$15,$22,$20,$00,$00,$00,$02,$00,$00,$00                     ; $64B2 row 33: .111.111.2.2.2.................2............
        db      $15,$15,$08,$88,$88,$88,$88,$88,$88,$88,$80                     ; $64BD row 34: .111.111..2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2...
        db      $15,$15,$22,$20,$00,$00,$00,$02,$00,$00,$00                     ; $64C8 row 35: .111.111.2.2.2.................2............
        db      $15,$15,$08,$82,$AA,$AA,$AA,$A0,$2A,$AA,$80                     ; $64D3 row 36: .111.111..2.2..222222222222222...22222222...
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $64DE row 37: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $64E9 row 38: .111.111..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$03,$C0                     ; $64F4 row 39: .111.111.2.2.2.2.............2.2.2.....33...
        db      $15,$15,$08,$82,$00,$C0,$C0,$20,$20,$0C,$00                     ; $64FF row 40: .111.111..2.2..2....3...3....2...2....3.....
        db      $15,$15,$22,$22,$00,$33,$00,$22,$20,$30,$00                     ; $650A row 41: .111.111.2.2.2.2.....3.3.....2.2.2...3......
        db      $15,$15,$08,$82,$03,$FF,$F0,$20,$20,$30,$00                     ; $6515 row 42: .111.111..2.2..2...3333333...2...2...3......
        db      $15,$15,$22,$22,$00,$33,$00,$22,$20,$30,$00                     ; $6520 row 43: .111.111.2.2.2.2.....3.3.....2.2.2...3......
        db      $15,$15,$08,$82,$00,$C0,$C0,$20,$20,$30,$00                     ; $652B row 44: .111.111..2.2..2....3...3....2...2...3......
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$0C,$00                     ; $6536 row 45: .111.111.2.2.2.2.............2.2.2....3.....
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$03,$C0                     ; $6541 row 46: .111.111..2.2..2.............2...2.....33...
        db      $15,$15,$22,$22,$00,$00,$00,$22,$20,$00,$00                     ; $654C row 47: .111.111.2.2.2.2.............2.2.2..........
        db      $15,$15,$08,$82,$00,$00,$00,$20,$20,$00,$00                     ; $6557 row 48: .111.111..2.2..2.............2...2..........
        db      $15,$15,$22,$22,$AA,$AA,$AA,$A2,$2A,$AA,$80                     ; $6562 row 49: .111.111.2.2.2.222222222222222.2.22222222...
        db      $15,$15,$08,$80,$00,$00,$00,$00,$00,$00,$00                     ; $656D row 50: .111.111..2.2...............................
        db      $15,$15,$22,$22,$22,$22,$22,$22,$22,$22,$00                     ; $6578 row 51: .111.111.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2....
        db      $15,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00                     ; $6583 row 52: .111.111....................................
        db      $15,$1D,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $658E row 53: .111.131111111111111111111111111111111111...
        db      $15,$07,$7D,$55,$55,$55,$55,$55,$55,$5D,$C0                     ; $6599 row 54: .111..13133111111111111111111111111111313...
        db      $15,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00                     ; $65A4 row 55: .1111.......................................
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65AF row 56: .1111111111111111111111111111111111111111...
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65BA row 57: .1111111111111111111111111111111111111111...
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65C5 row 58: .1111111111111111111111111111111111111111...
        db      $05,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65D0 row 59: ..111111111111111111111111111111111111111...
        db      $01,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65DB row 60: ...11111111111111111111111111111111111111...
        db      $00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40                     ; $65E6 row 61: ....1111111111111111111111111111111111111...
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 14 bytes/row = 56 pixels, 34 rows; 476 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_05:
        db      $36,$34,$0E,$22                                                 ; $65F1 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $65F5 row 00: ..............1111111111111111.........1111111111111111.
        db      $00,$00,$00,$47,$DD,$57,$55,$50,$00,$01,$55,$55,$55,$54         ; $6603 row 01: ............1.1331311113111111.........1111111111111111.
        db      $00,$00,$01,$47,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $6611 row 02: ...........11.1311111111111111.........1111111111111111.
        db      $00,$00,$05,$45,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $661F row 03: ..........111.1111111111111111.........1111111111111111.
        db      $00,$00,$15,$47,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $662D row 04: .........1111.1311111111111111.........1111111111111111.
        db      $00,$00,$55,$45,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $663B row 05: ........11111.1111111111111111.........1111111111111111.
        db      $00,$01,$55,$45,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $6649 row 06: .......111111.1111111111111111.........1111111111111111.
        db      $00,$05,$55,$45,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54         ; $6657 row 07: ......1111111.11111111111111111111111111111111111111111.
        db      $00,$15,$55,$45,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54         ; $6665 row 08: .....11111111.1111111111111111.........1111111111111111.
        db      $00,$55,$55,$45,$55,$55,$55,$50,$15,$01,$55,$55,$55,$54         ; $6673 row 09: ....111111111.1111111111111111...111...1111111111111111.
        db      $01,$55,$55,$45,$55,$55,$55,$50,$59,$41,$55,$55,$55,$54         ; $6681 row 10: ...1111111111.1111111111111111..11211..1111111111111111.
        db      $05,$55,$55,$45,$55,$55,$55,$50,$6A,$41,$55,$55,$55,$54         ; $668F row 11: ..11111111111.1111111111111111..12221..1111111111111111.
        db      $15,$55,$57,$40,$01,$55,$55,$45,$0C,$14,$00,$00,$00,$00         ; $669D row 12: .111111111131......1111111111.11..3..11.................
        db      $75,$55,$5D,$15,$50,$00,$00,$10,$40,$41,$00,$00,$00,$00         ; $66AB row 13: 131111111131.11111...........1..1...1..1................
        db      $55,$55,$74,$55,$40,$00,$00,$10,$00,$01,$00,$00,$00,$00         ; $66B9 row 14: 11111111131.11111............1.........1................
        db      $D5,$55,$51,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $66C7 row 15: 3111111111.111111.......................................
        db      $55,$55,$44,$41,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $66D5 row 16: 111111111.1.1..11.......................................
        db      $D5,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $66E3 row 17: 311111111111111.........................................
        db      $55,$55,$55,$55,$54,$01,$55,$40,$00,$00,$55,$55,$55,$54         ; $66F1 row 18: 1111111111111111111....111111...........111111111111111.
        db      $55,$55,$55,$55,$41,$51,$45,$40,$00,$00,$55,$55,$55,$54         ; $66FF row 19: 11111111111111111..111.11.111...........111111111111111.
        db      $55,$55,$55,$55,$40,$14,$05,$40,$00,$00,$55,$55,$55,$54         ; $670D row 20: 11111111111111111....11...111...........111111111111111.
        db      $55,$55,$55,$55,$40,$00,$10,$40,$00,$00,$55,$55,$11,$10         ; $671B row 21: 11111111111111111........1..1...........11111111.1.1.1..
        db      $55,$55,$55,$55,$40,$00,$40,$40,$00,$00,$55,$54,$44,$44         ; $6729 row 22: 11111111111111111.......1...1...........1111111.1.1.1.1.
        db      $15,$55,$55,$55,$40,$01,$00,$40,$00,$00,$55,$51,$11,$10         ; $6737 row 23: .1111111111111111......1....1...........111111.1.1.1.1..
        db      $45,$55,$55,$55,$40,$04,$01,$40,$00,$00,$55,$44,$44,$44         ; $6745 row 24: 1.111111111111111.....1....11...........11111.1.1.1.1.1.
        db      $50,$55,$7F,$D5,$40,$50,$01,$40,$00,$00,$55,$11,$11,$10         ; $6753 row 25: 11..1111133331111...11.....11...........1111.1.1.1.1.1..
        db      $55,$01,$55,$55,$55,$00,$05,$40,$00,$00,$54,$44,$44,$44         ; $6761 row 26: 1111...1111111111111......111...........111.1.1.1.1.1.1.
        db      $55,$54,$00,$00,$00,$00,$14,$00,$00,$00,$51,$11,$11,$10         ; $676F row 27: 1111111..................11.............11.1.1.1.1.1.1..
        db      $15,$55,$55,$55,$40,$00,$40,$00,$00,$00,$04,$44,$44,$44         ; $677D row 28: .1111111111111111.......1.................1.1.1.1.1.1.1.
        db      $05,$55,$55,$55,$40,$00,$00,$00,$00,$00,$05,$55,$40,$00         ; $678B row 29: ..111111111111111.........................1111111.......
        db      $00,$55,$77,$D5,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $6799 row 30: ....1111131331111.......................................
        db      $00,$01,$55,$55,$41,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $67A7 row 31: .......1111111111..1....................................
        db      $00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $67B5 row 32: ..................1.....................................
        db      $00,$00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $67C3 row 33: .................11.....................................
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 17 bytes/row = 68 pixels, 54 rows; 918 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_06:
        db      $FF,$34,$11,$36                                                 ; $67D1 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00 ; $67D5 row 00: 111111111111111.........1111111111111111............................
        db      $55,$55,$55,$54,$00,$00,$5F,$D5,$7D,$75,$10,$00,$00,$00,$00,$00,$00 ; $67E6 row 01: 111111111111111.........1133311113311311.1..........................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$14,$00,$00,$00,$00,$00,$00 ; $67F7 row 02: 111111111111111.........1111111111111111.11.........................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$15,$00,$00,$00,$00,$00,$00 ; $6808 row 03: 111111111111111.........1111111111111111.111........................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$15,$40,$00,$00,$00,$00,$00 ; $6819 row 04: 111111111111111.........1111111111111111.1111.......................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$15,$50,$00,$00,$00,$00,$00 ; $682A row 05: 111111111111111.........1111111111111111.11111......................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$15,$54,$00,$00,$00,$00,$00 ; $683B row 06: 111111111111111.........1111111111111111.111111.....................
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$15,$55,$00,$00,$00,$00,$00 ; $684C row 07: 1111111111111111111111111111111111111111.1111111....................
        db      $55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$15,$55,$40,$00,$00,$00,$00 ; $685D row 08: 111111111111111.........1111111111111111.11111111...................
        db      $55,$55,$55,$54,$05,$40,$55,$55,$55,$55,$15,$55,$50,$00,$00,$00,$00 ; $686E row 09: 111111111111111...111...1111111111111111.111111111..................
        db      $55,$55,$55,$54,$16,$50,$55,$55,$57,$D5,$15,$55,$54,$00,$00,$00,$00 ; $687F row 10: 111111111111111..11211..1111111111133111.1111111111.................
        db      $55,$55,$55,$54,$1A,$90,$55,$55,$55,$55,$15,$55,$55,$00,$00,$00,$00 ; $6890 row 11: 111111111111111..12221..1111111111111111.11111111111................
        db      $00,$00,$00,$01,$43,$05,$15,$55,$54,$00,$15,$55,$55,$40,$00,$00,$00 ; $68A1 row 12: ...............11..3..11.1111111111......111111111111...............
        db      $00,$00,$00,$04,$10,$10,$40,$00,$00,$55,$45,$55,$55,$50,$00,$00,$00 ; $68B2 row 13: ..............1..1...1..1...........11111.111111111111..............
        db      $00,$00,$00,$04,$00,$00,$40,$00,$00,$15,$51,$55,$55,$10,$00,$00,$00 ; $68C3 row 14: ..............1.........1............11111.111111111.1..............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$55,$54,$00,$00,$00,$00 ; $68D4 row 15: .....................................111111.1111111.................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$11,$15,$50,$75,$00,$00,$00 ; $68E5 row 16: .....................................11..1.1.11111..1311............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$15,$40,$00,$00 ; $68F6 row 17: .......................................111111111111..1111...........
        db      $55,$55,$55,$50,$00,$00,$15,$54,$01,$55,$55,$55,$55,$01,$54,$00,$00 ; $6907 row 18: 11111111111111...........111111....11111111111111111...1111.........
        db      $55,$55,$55,$50,$00,$00,$15,$14,$54,$15,$55,$55,$55,$40,$54,$00,$00 ; $6918 row 19: 11111111111111...........111.11.111..1111111111111111...111.........
        db      $55,$55,$55,$50,$00,$00,$15,$01,$40,$15,$55,$55,$55,$50,$1D,$00,$00 ; $6929 row 20: 11111111111111...........111...11....11111111111111111...131........
        db      $44,$44,$44,$40,$00,$00,$10,$40,$00,$15,$55,$55,$55,$54,$07,$40,$00 ; $693A row 21: 1.1.1.1.1.1.1............1..1........111111111111111111...131.......
        db      $11,$11,$11,$10,$00,$00,$10,$10,$00,$15,$55,$55,$55,$50,$03,$40,$00 ; $694B row 22: .1.1.1.1.1.1.1...........1...1.......11111111111111111.....31.......
        db      $44,$44,$44,$40,$00,$00,$10,$04,$00,$15,$55,$55,$55,$44,$00,$50,$00 ; $695C row 23: 1.1.1.1.1.1.1............1....1......1111111111111111.1.....11......
        db      $11,$11,$11,$10,$00,$00,$14,$01,$00,$15,$55,$55,$55,$14,$00,$50,$00 ; $696D row 24: .1.1.1.1.1.1.1...........11....1.....111111111111111.11.....11......
        db      $44,$44,$44,$40,$00,$00,$14,$00,$50,$15,$7D,$55,$50,$54,$00,$50,$00 ; $697E row 25: 1.1.1.1.1.1.1............11.....11...1111331111111..111.....11......
        db      $11,$11,$11,$10,$00,$00,$15,$00,$05,$50,$15,$54,$05,$54,$00,$54,$00 ; $698F row 26: .1.1.1.1.1.1.1...........111......1111...111111...11111.....111.....
        db      $44,$44,$44,$40,$00,$00,$05,$40,$00,$04,$00,$01,$55,$50,$00,$54,$00 ; $69A0 row 27: 1.1.1.1.1.1.1.............111.........1........1111111......111.....
        db      $11,$11,$11,$40,$00,$00,$00,$50,$00,$14,$00,$55,$55,$40,$00,$54,$00 ; $69B1 row 28: .1.1.1.1.1.11...............11.......11.....111111111.......111.....
        db      $00,$55,$55,$00,$00,$00,$00,$04,$00,$10,$00,$15,$55,$00,$01,$50,$00 ; $69C2 row 29: ....11111111..................1......1.......1111111.......111......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$3D,$55,$50,$00,$01,$50,$00 ; $69D3 row 30: .....................................1...331111111.........111......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$10,$54,$00,$00,$00,$07,$40,$00 ; $69E4 row 31: ...................................1.1..111...............131.......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$15,$54,$00,$00,$15,$45,$00 ; $69F5 row 32: ...................................11....111111..........1111.11....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$40,$00,$00,$5D,$05,$40 ; $6A06 row 33: ....................................1.......1...........1131..111...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$D4,$15,$40 ; $6A17 row 34: .......................................................1311..1111...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$50,$75,$00 ; $6A28 row 35: .....................................................11111..1311....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$41,$54,$00 ; $6A39 row 36: ....................................................11111..1111.....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$07,$50,$50 ; $6A4A row 37: .....................................................11...1311..11..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$41,$50 ; $6A5B row 38: ........................................................11111..111..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$54,$05,$40 ; $6A6C row 39: .......................................................1111...111...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$5D,$40 ; $6A7D row 40: .......................................................11...11311...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$D5,$00 ; $6A8E row 41: ..........................................................113111....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$50,$10 ; $6A9F row 42: .......................................................1111111...1..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$11,$54,$00,$50 ; $6AB0 row 43: .....................................................1.1111.....11..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$01,$50 ; $6AC1 row 44: .....................................................11........111..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$11,$54,$15,$40 ; $6AD2 row 45: .....................................................1.1111..1111...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$51,$57,$75,$00 ; $6AE3 row 46: ....................................................11.111131311....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$05,$54,$00 ; $6AF4 row 47: ...................................................11.....11111.....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$07,$45,$C0,$00,$40 ; $6B05 row 48: ..................................................131.113.......1...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0D,$4D,$50,$15,$00 ; $6B16 row 49: ..................................................311.3111...111....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$41,$55,$54,$00 ; $6B27 row 50: ..................................................111..11111111.....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$11,$40,$55,$50,$00 ; $6B38 row 51: .................................................1.11...111111......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$55,$04,$00,$00 ; $6B49 row 52: ................................................111.1111..1.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$50,$00,$00 ; $6B5A row 53: ..................................................1..11111..........
        db      $00,$00,$03,$0C                                                 ; $6B6B preserved bytes
        db      $00,$00,$00,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$3F ; $6B6F
        db      $FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF ; $6B7F
        db      $FF,$00,$00,$00                                                 ; $6B8F preserved bytes
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 60 rows; 420 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_07:
        db      $CD,$05,$07,$3C                                                 ; $6B93 X reference, Y reference, source-byte width, height
        db      $00,$55,$00,$00,$00,$00,$00                                     ; $6B97 row 00: ....1111....................
        db      $05,$55,$40,$00,$00,$00,$00                                     ; $6B9E row 01: ..1111111...................
        db      $15,$55,$40,$00,$00,$00,$00                                     ; $6BA5 row 02: .11111111...................
        db      $15,$40,$00,$00,$00,$00,$00                                     ; $6BAC row 03: .1111.......................
        db      $74,$00,$54,$00,$00,$00,$00                                     ; $6BB3 row 04: 131.....111.................
        db      $74,$05,$55,$00,$00,$00,$00                                     ; $6BBA row 05: 131...111111................
        db      $50,$55,$55,$00,$00,$00,$00                                     ; $6BC1 row 06: 11..11111111................
        db      $51,$75,$40,$00,$00,$00,$00                                     ; $6BC8 row 07: 11.113111...................
        db      $01,$74,$01,$50,$00,$00,$00                                     ; $6BCF row 08: ...1131....111..............
        db      $05,$50,$15,$54,$00,$00,$00                                     ; $6BD6 row 09: ..1111...111111.............
        db      $05,$41,$55,$54,$00,$00,$00                                     ; $6BDD row 10: ..111..11111111.............
        db      $01,$17,$55,$50,$00,$00,$00                                     ; $6BE4 row 11: ...1.113111111..............
        db      $00,$55,$D4,$00,$00,$00,$00                                     ; $6BEB row 12: ....1111311.................
        db      $00,$55,$40,$15,$40,$00,$00                                     ; $6BF2 row 13: ....11111....1111...........
        db      $00,$14,$05,$55,$50,$00,$00                                     ; $6BF9 row 14: .....11...11111111..........
        db      $00,$01,$5D,$55,$50,$00,$00                                     ; $6C00 row 15: .......11131111111..........
        db      $00,$05,$57,$55,$50,$00,$00                                     ; $6C07 row 16: ......111113111111..........
        db      $00,$05,$57,$40,$00,$00,$00                                     ; $6C0E row 17: ......1111131...............
        db      $00,$01,$50,$05,$54,$00,$00                                     ; $6C15 row 18: .......111....11111.........
        db      $00,$00,$05,$D5,$55,$00,$00                                     ; $6C1C row 19: ..........1131111111........
        db      $00,$00,$55,$75,$55,$00,$00                                     ; $6C23 row 20: ........111113111111........
        db      $00,$00,$55,$75,$55,$00,$00                                     ; $6C2A row 21: ........111113111111........
        db      $00,$00,$15,$00,$00,$00,$00                                     ; $6C31 row 22: .........111................
        db      $00,$00,$10,$15,$55,$00,$00                                     ; $6C38 row 23: .........1...1111111........
        db      $00,$00,$05,$5D,$55,$40,$00                                     ; $6C3F row 24: ..........11113111111.......
        db      $00,$00,$15,$57,$55,$50,$00                                     ; $6C46 row 25: .........1111113111111......
        db      $00,$00,$05,$57,$55,$50,$00                                     ; $6C4D row 26: ..........111113111111......
        db      $00,$00,$05,$50,$00,$10,$00                                     ; $6C54 row 27: ..........1111.......1......
        db      $00,$00,$00,$01,$55,$40,$00                                     ; $6C5B row 28: ...............111111.......
        db      $00,$00,$01,$57,$55,$50,$00                                     ; $6C62 row 29: ...........11113111111......
        db      $00,$00,$05,$55,$D5,$54,$00                                     ; $6C69 row 30: ..........1111113111111.....
        db      $00,$00,$01,$55,$D5,$54,$00                                     ; $6C70 row 31: ...........111113111111.....
        db      $00,$00,$01,$55,$00,$04,$00                                     ; $6C77 row 32: ...........11111......1.....
        db      $00,$00,$00,$00,$15,$40,$00                                     ; $6C7E row 33: .................1111.......
        db      $00,$00,$00,$55,$75,$54,$00                                     ; $6C85 row 34: ............11111311111.....
        db      $00,$00,$01,$55,$5D,$55,$00                                     ; $6C8C row 35: ...........1111111311111....
        db      $00,$00,$00,$55,$5D,$55,$00                                     ; $6C93 row 36: ............111111311111....
        db      $00,$00,$01,$55,$50,$05,$00                                     ; $6C9A row 37: ...........1111111....11....
        db      $00,$00,$00,$50,$01,$40,$00                                     ; $6CA1 row 38: ............11.....11.......
        db      $00,$00,$00,$01,$5D,$55,$00                                     ; $6CA8 row 39: ...............111311111....
        db      $00,$00,$00,$15,$57,$55,$00                                     ; $6CAF row 40: .............11111131111....
        db      $00,$00,$00,$55,$57,$55,$40                                     ; $6CB6 row 41: ............1111111311111...
        db      $00,$00,$00,$55,$55,$55,$40                                     ; $6CBD row 42: ............1111111111111...
        db      $00,$00,$00,$55,$40,$00,$40                                     ; $6CC4 row 43: ............11111.......1...
        db      $00,$00,$00,$14,$05,$54,$00                                     ; $6CCB row 44: .............11...11111.....
        db      $00,$00,$00,$00,$57,$55,$40                                     ; $6CD2 row 45: ................111311111...
        db      $00,$00,$00,$05,$57,$55,$50                                     ; $6CD9 row 46: ..............111113111111..
        db      $00,$00,$00,$55,$55,$D5,$50                                     ; $6CE0 row 47: ............11111111311111..
        db      $00,$00,$05,$55,$55,$50,$50                                     ; $6CE7 row 48: ..........111111111111..11..
        db      $00,$00,$15,$55,$50,$00,$00                                     ; $6CEE row 49: .........111111111..........
        db      $00,$00,$1D,$54,$00,$00,$00                                     ; $6CF5 row 50: .........131111.............
        db      $00,$00,$75,$40,$00,$00,$00                                     ; $6CFC row 51: ........13111...............
        db      $00,$00,$54,$00,$00,$00,$00                                     ; $6D03 row 52: ........111.................
        db      $00,$00,$54,$00,$00,$00,$00                                     ; $6D0A row 53: ........111.................
        db      $00,$00,$10,$11,$00,$00,$00                                     ; $6D11 row 54: .........1...1.1............
        db      $00,$00,$14,$44,$54,$00,$00                                     ; $6D18 row 55: .........11.1.1.111.........
        db      $00,$00,$05,$11,$55,$55,$50                                     ; $6D1F row 56: ..........11.1.11111111111..
        db      $00,$00,$00,$51,$55,$55,$50                                     ; $6D26 row 57: ............11.11111111111..
        db      $00,$00,$00,$05,$55,$55,$50                                     ; $6D2D row 58: ..............111111111111..
        db      $00,$00,$00,$00,$05,$55,$50                                     ; $6D34 row 59: ..................11111111..
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 12 rows; 84 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_08:
        db      $B3,$D5,$07,$0C                                                 ; $6D3B X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$44,$40                                     ; $6D3F row 00: ....................1.1.1...
        db      $00,$00,$00,$00,$00,$11,$40                                     ; $6D46 row 01: .....................1.11...
        db      $00,$00,$00,$00,$01,$55,$00                                     ; $6D4D row 02: ...................11111....
        db      $00,$00,$00,$00,$15,$55,$00                                     ; $6D54 row 03: .................1111111....
        db      $00,$00,$00,$00,$55,$54,$00                                     ; $6D5B row 04: ................1111111.....
        db      $00,$00,$00,$01,$55,$50,$00                                     ; $6D62 row 05: ...............1111111......
        db      $00,$00,$00,$15,$55,$40,$00                                     ; $6D69 row 06: .............11111111.......
        db      $00,$00,$05,$55,$75,$00,$00                                     ; $6D70 row 07: ..........1111111311........
        db      $55,$55,$55,$57,$54,$00,$00                                     ; $6D77 row 08: 1111111111111113111.........
        db      $55,$55,$55,$75,$40,$00,$00                                     ; $6D7E row 09: 11111111111113111...........
        db      $F5,$55,$55,$54,$00,$00,$00                                     ; $6D85 row 10: 331111111111111.............
        db      $55,$55,$55,$00,$00,$00,$00                                     ; $6D8C row 11: 111111111111................
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 9 bytes/row = 36 pixels, 55 rows; 495 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_09:
        db      $AE,$37,$09,$37                                                 ; $6D93 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$55,$55,$54,$00,$00,$00                             ; $6D97 row 00: ............11111111111.............
        db      $00,$00,$05,$55,$55,$55,$40,$00,$00                             ; $6DA0 row 01: ..........111111111111111...........
        db      $00,$00,$55,$55,$55,$55,$54,$00,$00                             ; $6DA9 row 02: ........1111111111111111111.........
        db      $00,$05,$55,$50,$00,$15,$55,$40,$00                             ; $6DB2 row 03: ......11111111.......11111111.......
        db      $00,$17,$54,$01,$55,$00,$55,$50,$00                             ; $6DBB row 04: .....113111....11111....111111......
        db      $00,$55,$40,$55,$45,$54,$05,$54,$00                             ; $6DC4 row 05: ....11111...11111.11111...11111.....
        db      $01,$75,$05,$55,$55,$55,$41,$55,$00                             ; $6DCD row 06: ...11311..111111111111111..11111....
        db      $01,$D4,$14,$54,$54,$54,$50,$55,$00                             ; $6DD6 row 07: ...1311..11.111.111.111.11..1111....
        db      $05,$50,$55,$55,$55,$55,$54,$15,$40                             ; $6DDF row 08: ..1111..1111111111111111111..1111...
        db      $15,$41,$45,$45,$45,$45,$45,$05,$50                             ; $6DE8 row 09: .1111..11.111.111.111.111.11..1111..
        db      $15,$45,$55,$55,$55,$55,$55,$45,$50                             ; $6DF1 row 10: .1111.11111111111111111111111.1111..
        db      $15,$04,$54,$54,$54,$54,$54,$41,$50                             ; $6DFA row 11: .111..1.111.111.111.111.111.1..111..
        db      $55,$15,$55,$55,$55,$55,$55,$51,$54                             ; $6E03 row 12: 1111.1111111111111111111111111.1111.
        db      $55,$15,$45,$45,$45,$45,$45,$51,$54                             ; $6E0C row 13: 1111.1111.111.111.111.111.1111.1111.
        db      $54,$15,$55,$55,$55,$55,$55,$50,$54                             ; $6E15 row 14: 111..1111111111111111111111111..111.
        db      $54,$54,$54,$54,$54,$54,$54,$54,$54                             ; $6E1E row 15: 111.111.111.111.111.111.111.111.111.
        db      $54,$55,$55,$55,$55,$55,$55,$54,$54                             ; $6E27 row 16: 111.111111111111111111111111111.111.
        db      $54,$45,$45,$45,$45,$45,$45,$44,$54                             ; $6E30 row 17: 111.1.111.111.111.111.111.111.1.111.
        db      $54,$55,$55,$55,$55,$55,$55,$54,$54                             ; $6E39 row 18: 111.111111111111111111111111111.111.
        db      $54,$54,$54,$54,$54,$54,$54,$54,$54                             ; $6E42 row 19: 111.111.111.111.111.111.111.111.111.
        db      $54,$15,$55,$55,$55,$55,$55,$50,$54                             ; $6E4B row 20: 111..1111111111111111111111111..111.
        db      $55,$15,$45,$45,$45,$45,$45,$51,$54                             ; $6E54 row 21: 1111.1111.111.111.111.111.1111.1111.
        db      $55,$15,$55,$55,$55,$55,$55,$51,$54                             ; $6E5D row 22: 1111.1111111111111111111111111.1111.
        db      $15,$04,$54,$54,$54,$54,$54,$41,$50                             ; $6E66 row 23: .111..1.111.111.111.111.111.1..111..
        db      $15,$45,$55,$55,$55,$55,$55,$45,$50                             ; $6E6F row 24: .1111.11111111111111111111111.1111..
        db      $15,$41,$45,$45,$45,$45,$45,$05,$50                             ; $6E78 row 25: .1111..11.111.111.111.111.11..1111..
        db      $05,$50,$55,$55,$55,$55,$54,$15,$40                             ; $6E81 row 26: ..1111..1111111111111111111..1111...
        db      $01,$54,$14,$54,$54,$54,$50,$5D,$00                             ; $6E8A row 27: ...1111..11.111.111.111.11..1131....
        db      $01,$55,$05,$55,$55,$55,$41,$55,$00                             ; $6E93 row 28: ...11111..111111111111111..11111....
        db      $00,$55,$40,$55,$45,$54,$05,$54,$00                             ; $6E9C row 29: ....11111...11111.11111...11111.....
        db      $00,$15,$54,$01,$55,$00,$57,$50,$00                             ; $6EA5 row 30: .....111111....11111....111311......
        db      $00,$05,$55,$50,$00,$15,$75,$40,$00                             ; $6EAE row 31: ......11111111.......11113111.......
        db      $00,$00,$55,$55,$55,$55,$54,$00,$00                             ; $6EB7 row 32: ........1111111111111111111.........
        db      $00,$00,$05,$55,$55,$55,$40,$00,$00                             ; $6EC0 row 33: ..........111111111111111...........
        db      $00,$00,$00,$55,$55,$54,$00,$00,$00                             ; $6EC9 row 34: ............11111111111.............
        db      $00,$00,$50,$00,$00,$00,$50,$00,$00                             ; $6ED2 row 35: ........11..............11..........
        db      $00,$00,$50,$00,$00,$00,$50,$00,$00                             ; $6EDB row 36: ........11..............11..........
        db      $00,$00,$50,$55,$55,$50,$50,$00,$00                             ; $6EE4 row 37: ........11..1111111111..11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6EED row 38: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6EF6 row 39: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6EFF row 40: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F08 row 41: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F11 row 42: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F1A row 43: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F23 row 44: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F2C row 45: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F35 row 46: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F3E row 47: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F47 row 48: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F50 row 49: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F59 row 50: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F62 row 51: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F6B row 52: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F74 row 53: ........11.111111111111.11..........
        db      $00,$00,$51,$55,$55,$54,$50,$00,$00                             ; $6F7D row 54: ........11.111111111111.11..........
; -----------------------------------------------------------------------------
; DIALED_NUMBER_MEMORY native 2-bpp image
; 10 bytes/row = 40 pixels, 39 rows; 390 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DIALED_NUMBER_IMG_10:
        db      $14,$13,$0A,$27                                                 ; $6F86 X reference, Y reference, source-byte width, height
        db      $1A,$2C,$3D,$00,$00,$00,$03,$FF,$FF,$00                         ; $6F8A row 00: .122.23..331...............333333333....
        db      $00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FC                         ; $6F94 row 01: ........................333333333333333.
        db      $00,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$FF                         ; $6F9E row 02: ......................333333333333333333
        db      $C0,$00,$00,$00,$00,$3F,$FF,$FF,$FF,$FF                         ; $6FA8 row 03: 3....................3333333333333333333
        db      $F0,$00,$00,$00,$03,$FF,$FF,$FF,$FF,$FF                         ; $6FB2 row 04: 33.................333333333333333333333
        db      $FF,$00,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF                         ; $6FBC row 05: 3333..............3333333333333333333333
        db      $FF,$C0,$00,$00,$3F,$FF,$FF,$FF,$FF,$FF                         ; $6FC6 row 06: 33333............33333333333333333333333
        db      $FF,$F0,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF                         ; $6FD0 row 07: 333333..........333333333333333333333333
        db      $FF,$FC,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF                         ; $6FDA row 08: 3333333.........333333333333333333333333
        db      $FF,$FC,$00,$03,$FF,$FF,$FF,$FF,$FF,$FF                         ; $6FE4 row 09: 3333333........3333333333333333333333333
        db      $FF,$FF,$00,$0F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $6FEE row 10: 33333333......33333333333333333333333333
        db      $FF,$FF,$C0,$0F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $6FF8 row 11: 333333333.....33333333333333333333333333
        db      $FF,$FF,$C0,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7002 row 12: 333333333....333333333333333333333333333
        db      $FF,$FF,$F0,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $700C row 13: 3333333333...333333333333333333333333333
        db      $FF,$FF,$F0,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7016 row 14: 3333333333...333333333333333333333333333
        db      $FF,$FF,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7020 row 15: 3333333333..3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $702A row 16: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7034 row 17: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $703E row 18: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7048 row 19: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7052 row 20: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $705C row 21: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7066 row 22: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7070 row 23: 33333333333.3333333333333333333333333333
        db      $FF,$FF,$FC,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $707A row 24: 33333333333..333333333333333333333333333
        db      $FF,$FF,$F0,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7084 row 25: 3333333333...333333333333333333333333333
        db      $FF,$FF,$F0,$3F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $708E row 26: 3333333333...333333333333333333333333333
        db      $FF,$FF,$F0,$0F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $7098 row 27: 3333333333....33333333333333333333333333
        db      $FF,$FF,$C0,$0F,$FF,$FF,$FF,$FF,$FF,$FF                         ; $70A2 row 28: 333333333.....33333333333333333333333333
        db      $FF,$FF,$C0,$03,$FF,$FF,$FF,$FF,$FF,$FF                         ; $70AC row 29: 333333333......3333333333333333333333333
        db      $FF,$FF,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF                         ; $70B6 row 30: 33333333........333333333333333333333333
        db      $FF,$FC,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF                         ; $70C0 row 31: 3333333.........333333333333333333333333
        db      $FF,$FC,$00,$00,$3F,$FF,$FF,$FF,$FF,$FF                         ; $70CA row 32: 3333333..........33333333333333333333333
        db      $FF,$F0,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF                         ; $70D4 row 33: 333333............3333333333333333333333
        db      $FF,$C0,$00,$00,$03,$FF,$FF,$FF,$FF,$FF                         ; $70DE row 34: 33333..............333333333333333333333
        db      $FF,$00,$00,$00,$00,$3F,$FF,$FF,$FF,$FF                         ; $70E8 row 35: 3333.................3333333333333333333
        db      $F0,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$FF                         ; $70F2 row 36: 33....................333333333333333333
        db      $C0,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FC                         ; $70FC row 37: 3.......................333333333333333.
        db      $00,$00,$00,$00,$00,$00,$03,$FF,$FF,$00                         ; $7106 row 38: ...........................333333333....
        db      $00,$00,$00,$14,$0B,$07,$17,$1A,$2C,$3D,$00,$F0,$00,$00,$00     ; $7110 preserved bytes
        db      $00,$00,$03,$FF,$00,$00,$00,$00,$00,$0F,$FF,$F0,$00,$00,$00,$00 ; $711F
        db      $0F,$FF,$FF,$00,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$00,$3F,$FF ; $712F
        db      $FF,$FF,$00,$00,$00,$3F,$FF,$FF,$FF,$F0,$00,$00,$FF,$FF,$FF,$FF ; $713F
        db      $FF,$00,$00,$FF,$FF,$FF,$FF,$FF,$F0,$00,$FF,$FF,$FF,$FF,$FF,$FF ; $714F
        db      $00,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $715F
        db      $FF,$FF,$FF,$FF,$FF,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$00,$FF,$FF,$FF ; $716F
        db      $FF,$FF,$F0,$00,$FF,$FF,$FF,$FF,$FF,$00,$00,$3F,$FF,$FF,$FF,$F0 ; $717F
        db      $00,$00,$3F,$FF,$FF,$FF,$00,$00,$00,$3F,$FF,$FF,$F0,$00,$00,$00 ; $718F
        db      $0F,$FF,$FF,$00,$00,$00,$00,$0F,$FF,$F0,$00,$00,$00,$00,$03,$FF ; $719F
        db      $00,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00,$14,$05,$07,$0B ; $71AF
        db      $1A,$2C,$3D,$3C,$00,$00,$00,$00,$00,$00,$FF,$FF,$00,$00,$00,$00 ; $71BF
        db      $00,$FF,$FF,$FF,$C0,$00,$00,$00,$FF,$FF,$FF,$FF,$F0,$00,$00,$FF ; $71CF
        db      $FF,$FF,$FF,$FF,$FC,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $71DF
        db      $FF,$FF,$FC,$00,$FF,$FF,$FF,$FF,$F0,$00,$00,$FF,$FF,$FF,$C0,$00 ; $71EF
        db      $00,$00,$FF,$FF,$00,$00,$00,$00,$00,$3C,$00,$00,$00,$00,$00,$00 ; $71FF
        db      $30,$34,$30,$2B,$34,$30,$2B,$34,$30,$2B,$30,$30,$30,$34,$34,$34 ; $720F
        db      $2B,$2B,$2B,$2B,$2B,$30,$60,$60,$60,$68,$68,$68,$58,$58,$58,$60 ; $721F
        db      $CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$30,$F2,$2A,$12,$01 ; $722F
        db      $04,$09,$01,$FF,$00,$2E,$2B,$09,$01,$FA,$F2,$53,$01,$1A,$01,$0F ; $723F
        db      $72,$53,$01,$09,$01,$FA,$F2,$53,$01,$1A,$01,$19,$72,$53,$01,$09 ; $724F
        db      $01,$FA,$F2,$53,$01,$1A,$01,$25,$72,$53,$01,$71,$2B,$09,$01,$F9 ; $725F
        db      $F2,$53,$01,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$30,$01,$A8 ; $726F
        db      $2B,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$6D,$FD,$EF,$2B,$12,$01 ; $727F
        db      $30,$F2,$2A,$12,$01,$04,$09,$01,$FF,$00,$2E,$2B,$09,$01,$FA,$F2 ; $728F
        db      $53,$01,$1A,$01,$0F,$72,$53,$01,$09,$01,$FA,$F2,$53,$01,$1A,$01 ; $729F
        db      $19,$72,$53,$01,$09,$01,$FA,$F2,$53,$01,$1A,$01,$25,$72,$53,$01 ; $72AF
        db      $71,$2B,$09,$01,$F9,$F2,$53,$01,$A8,$2B,$12,$01,$00,$12,$01,$00 ; $72BF
        db      $2E,$2B,$30,$01,$A8,$2B,$8C,$2B,$FD,$00,$CF,$84,$72,$2F,$72,$FD ; $72CF
        db      $00                                                             ; $72DF preserved bytes

DIALED_NUMBER_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F5FE
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
DIALED_NUMBER_CORRECT_LOOP_1_R:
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
        dw      DIALED_NUMBER_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F5FE
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F8
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DIALED_NUMBER_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
DIALED_NUMBER_CORRECT_LOOP_2_R:
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8427
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_07
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8430
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_06
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F6
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DIALED_NUMBER_CORRECT_THREAD_1:
        rst     $08
        dw      DIALED_NUMBER_CORRECT_LOOP_1
        dw      DIALED_NUMBER_CORRECT_LOOP_2
        dw      XT_RETURN

DIALED_NUMBER_DIST_LOOP_1:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F5
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $36
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $60
        dw      XT_LITbyte
        db      $60
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_SET_CHANNEL_WORD_10
DIALED_NUMBER_DIST_LOOP_1_R:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $0B
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFF
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F5
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_DIST_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DIALED_NUMBER_DIST_LOOP_2:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F4
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $36
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $60
        dw      XT_LITbyte
        db      $60
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_SET_CHANNEL_WORD_10
DIALED_NUMBER_DIST_LOOP_2_R:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $0B
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFF
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F4
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_DIST_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
DIALED_NUMBER_DIST_THREAD_1:
        rst     $08
        dw      DIALED_NUMBER_DIST_LOOP_1
        dw      DIALED_NUMBER_DIST_LOOP_2
        dw      XT_RETURN

        db      $00,$00,$90,$59,$00,$EC,$FF,$00,$00                             ; $74F6 preserved bytes
        db      $00,$00,$00,$90,$59,$00,$CE,$FF,$00,$00,$00,$00,$00,$90,$59,$00 ; $74FF
        db      $B0,$FF,$00,$00,$00,$F6,$74,$00,$75,$0A,$75,$01,$2D,$01,$20,$00 ; $750F
        db      $00,$01,$01,$00,$04,$00,$81,$04,$BB,$71,$04,$13,$71,$04,$BB,$71 ; $751F
        db      $04,$1E,$75,$00,$26,$75,$85,$FF,$97,$FF,$A9,$FF,$85,$FF,$97,$FF ; $752F
        db      $A9,$FF,$85,$FF,$97,$FF,$A9,$FF,$97,$FF,$EC,$FF,$EC,$FF,$EC,$FF ; $753F
        db      $DB,$FF,$DB,$FF,$DB,$FF,$CA,$FF,$CA,$FF,$CA,$FF,$B9,$FF,$01,$31 ; $754F
        db      $01,$32,$01,$33,$01,$34,$01,$35,$01,$36,$01,$37,$01,$38,$01,$39 ; $755F
        db      $01,$30,$1A,$77,$68,$69,$63,$68,$20,$6E,$75,$6D,$62,$65,$72,$20 ; $756F
        db      $77,$61,$73,$20,$64,$69,$61,$6C,$65,$64,$20,$3F,$20,$0D,$00,$00 ; $757F
        db      $09,$09,$09,$0E,$0E,$0E,$0F,$0D,$00,$09,$09,$09,$0E,$0E,$0E,$00 ; $758F
        db      $0D,$0F,$09,$09,$09,$0E,$0E,$0E,$0F,$03,$07,$09,$09,$09,$0E,$0E ; $759F
        db      $0E,$06,$03,$00,$09,$09,$09,$0E,$0E,$0E,$0D,$05,$00,$09,$09,$09 ; $75AF
        db      $0E,$0E,$0E,$8C,$75,$95,$75,$9E,$75,$A7,$75,$B0,$75,$B9,$75     ; $75BF preserved bytes

DIALED_NUMBER_SETUP_LOOP:
        rst     $08
DIALED_NUMBER_SETUP_LOOP_R:
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_DUP
        dw      XT_LITbyte
        db      $02
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_1
        dw      XT_1plus
        dw      XT_LIT
        dw      $F2F3
        dw      XT_SBbang
        dw      XT_1
        dw      XT_BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_2
DIALED_NUMBER_SETUP_LOOP_C_1:
        dw      XT_DROP
        dw      XT_0
DIALED_NUMBER_SETUP_LOOP_C_2:
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_R
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $0A
        dw      XT_RANDOM_BELOW
        dw      XT_DUP
        dw      XT_I
        dw      XT_BARRAY
        dw      $F2EC
        dw      XT_SBbang
        dw      XT_I
        dw      XT_BARRAY
        dw      $F2E5
        dw      XT_SBbang
        dw      XT_I
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_5
        dw      XT_I
        dw      XT_BARRAY
        dw      $F2EC
        dw      XT_Bat
        dw      XT_I
        dw      XT_LITbyte
        db      $02
        dw      XT_minussign
        dw      XT_BARRAY
        dw      $F2EC
        dw      XT_Bat
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_3
        dw      XT_0
        dw      XT_BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_4
DIALED_NUMBER_SETUP_LOOP_C_3:
        dw      XT_1
DIALED_NUMBER_SETUP_LOOP_C_4:
        dw      XT_BRANCH
        dw      DIALED_NUMBER_SETUP_LOOP_C_6
DIALED_NUMBER_SETUP_LOOP_C_5:
        dw      XT_1
DIALED_NUMBER_SETUP_LOOP_C_6:
        dw      XT_plusLOOP
        dw      XT_RETURN

        db      $CF,$12,$01,$03,$2A                                             ; $764A preserved bytes
        db      $01,$6F,$02,$B8,$02,$12,$01,$04,$CF,$01,$EA,$03,$63,$76,$30,$01 ; $764F
        db      $E2,$03,$B4,$76,$12,$01,$0A,$32,$1B,$B8,$02,$09,$01,$F3,$F2,$53 ; $765F
        db      $01,$CF,$01,$EA,$03,$A2,$76,$36,$01,$B8,$02,$1A,$01,$EC,$F2,$53 ; $766F
        db      $01,$E5,$01,$CA,$02,$B8,$02,$1A,$01,$E5,$F2,$53,$01,$E5,$01,$79 ; $767F
        db      $01,$EA,$03,$9A,$76,$30,$01,$E2,$03,$9E,$76,$43,$01,$2A,$01,$E2 ; $768F
        db      $03,$A4,$76,$30,$01,$36,$01,$EA,$03,$B4,$76,$46,$01,$B8,$02,$1A ; $769F
        db      $01,$EC,$F2,$32,$05,$97,$03,$FD,$00,$CF,$12,$01,$05,$12,$01,$02 ; $76AF
        db      $6F,$02,$B8,$02,$12,$01,$02,$CF,$01,$EA,$03,$D2,$76,$30,$01,$E2 ; $76BF
        db      $03,$23,$77,$12,$01,$0A,$32,$1B,$B8,$02,$09,$01,$F3,$F2,$53,$01 ; $76CF
        db      $CF,$01,$EA,$03,$11,$77,$36,$01,$B8,$02,$1A,$01,$EC,$F2,$53,$01 ; $76DF
        db      $E5,$01,$CA,$02,$B8,$02,$1A,$01,$E5,$F2,$53,$01,$E5,$01,$79,$01 ; $76EF
        db      $EA,$03,$09,$77,$30,$01,$E2,$03,$0D,$77,$43,$01,$2A,$01,$E2,$03 ; $76FF
        db      $13,$77,$30,$01,$36,$01,$EA,$03,$23,$77,$46,$01,$B8,$02,$1A,$01 ; $770F
        db      $EC,$F2,$32,$05,$97,$03,$FD,$00,$CF,$12,$01,$06,$30,$01,$6F,$02 ; $771F
        db      $B8,$02,$12,$01,$03,$CF,$01,$EA,$03,$40,$77,$30,$01,$E2,$03,$91 ; $772F
        db      $77,$12,$01,$0A,$32,$1B,$B8,$02,$09,$01,$F3,$F2,$53,$01,$CF,$01 ; $773F
        db      $EA,$03,$7F,$77,$36,$01,$B8,$02,$1A,$01,$EC,$F2,$53,$01,$E5,$01 ; $774F
        db      $CA,$02,$B8,$02,$1A,$01,$E5,$F2,$53,$01,$E5,$01,$79,$01,$EA,$03 ; $775F
        db      $77,$77,$30,$01,$E2,$03,$7B,$77,$43,$01,$2A,$01,$E2,$03,$81,$77 ; $776F
        db      $30,$01,$36,$01,$EA,$03,$91,$77,$46,$01,$B8,$02,$1A,$01,$EC,$F2 ; $777F
        db      $32,$05,$97,$03,$FD,$00,$CF,$12,$01,$07,$12,$01,$02,$6F,$02,$B8 ; $778F
        db      $02,$12,$01,$02,$CF,$01,$EA,$03,$AF,$77,$30,$01,$E2,$03,$00,$78 ; $779F
        db      $12,$01,$0A,$32,$1B,$B8,$02,$09,$01,$F3,$F2,$53,$01,$CF,$01,$EA ; $77AF
        db      $03,$EE,$77,$36,$01,$B8,$02,$1A,$01,$EC,$F2,$53,$01,$E5,$01,$CA ; $77BF
        db      $02,$B8,$02,$1A,$01,$E5,$F2,$53,$01,$E5,$01,$79,$01,$EA,$03,$E6 ; $77CF
        db      $77,$30,$01,$E2,$03,$EA,$77,$43,$01,$2A,$01,$E2,$03,$F0,$77,$30 ; $77DF
        db      $01,$36,$01,$EA,$03,$00,$78,$46,$01,$B8,$02,$1A,$01,$EC,$F2,$32 ; $77EF
        db      $05,$97,$03,$FD,$00,$CF,$12,$01,$07,$12,$01,$04,$6F,$02,$B8,$02 ; $77FF
        db      $12,$01,$04,$CF,$01,$EA,$03,$1E,$78,$30,$01,$E2,$03,$6F,$78,$12 ; $780F
        db      $01,$0A,$32,$1B,$B8,$02,$09,$01,$F3,$F2,$53,$01,$CF,$01,$EA,$03 ; $781F
        db      $5D,$78,$36,$01,$B8,$02,$1A,$01,$EC,$F2,$53,$01,$E5,$01,$CA,$02 ; $782F
        db      $B8,$02,$1A,$01,$E5,$F2,$53,$01,$E5,$01,$79,$01,$EA,$03,$55,$78 ; $783F
        db      $30,$01,$E2,$03,$59,$78,$43,$01,$2A,$01,$E2,$03,$5F,$78,$30,$01 ; $784F
        db      $36,$01,$EA,$03,$6F,$78,$46,$01,$B8,$02,$1A,$01,$EC,$F2,$32,$05 ; $785F
        db      $97,$03,$FD,$00,$04,$78,$95,$77,$27,$77,$B8,$76,$4A,$76         ; $786F preserved bytes

DIALED_NUMBER_DIST_THREAD_2:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $08
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_BARRAY
        dw      $F2EC
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $755D
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_I
        dw      XT_LITbyte
        db      $02
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_DIST_THREAD_2_C
        dw      XT_LIT
        dw      $751A
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
DIALED_NUMBER_DIST_THREAD_2_C:
        dw      XT_LOOP
        dw      XT_RETURN

DIALED_NUMBER_CORRECT_THREAD_2:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $08
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_BARRAY
        dw      $F2E5
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $755D
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_I
        dw      XT_LITbyte
        db      $02
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DIALED_NUMBER_CORRECT_THREAD_2_C
        dw      XT_LIT
        dw      $751A
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
DIALED_NUMBER_CORRECT_THREAD_2_C:
        dw      XT_LOOP
        dw      XT_RETURN

        db      $CF,$99,$15,$A8,$1E,$21                                         ; $78E9 preserved bytes
        db      $1F,$30,$01,$2F,$1F,$30,$01,$40,$1F,$09,$01,$6B,$6B,$B4,$1C,$09 ; $78EF
        db      $01,$EA,$F6,$3F,$05,$09,$01,$F9,$F2,$53,$01,$DF,$1B,$2C,$1A,$09 ; $78FF
        db      $01,$EA,$F6,$53,$01,$1A,$01,$E5,$F2,$53,$01,$36,$01,$36,$01,$09 ; $790F
        db      $01,$FA,$F2,$32,$05,$D9,$72,$25,$01,$35,$75,$4C,$01,$24,$1D,$25 ; $791F
        db      $01,$49,$75,$4C,$01,$3C,$1D,$0C,$1E,$09,$01,$F9,$F2,$53,$01,$A6 ; $792F
        db      $01,$DF,$1B,$2C,$1A,$F3,$1D,$09,$01,$EA,$F6,$36,$01,$49,$05,$53 ; $793F
        db      $01,$12,$01,$06,$1C,$02,$EA,$03,$04,$79,$02,$23,$54,$22,$FD,$00 ; $794F
        db      $01,$E9,$78                                                     ; $795F preserved bytes

DIALED_NUMBER_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $06
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2E3
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FFF8
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $751C
        dw      XT_LIT
        dw      $7514
        dw      XT_LIT
        dw      $F2E3
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $75C2
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2E4
        dw      XT_SBbang
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $FF9D
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $59F2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $5D06
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $60D3
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6343
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      DIALED_NUMBER_SETUP_LOOP
        dw      XT_LIT
        dw      $795F
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $FFF8
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $7571
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      QUESTION_SLOT_TASK_TABLE_ADDR
        dw      XT_at
        dw      XT_REFRESH_TASK_DELAY
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DIALED_NUMBER_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE8
        dw      XT_LITbyte
        db      $10
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      DIALED_NUMBER_CORRECT_THREAD_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_REAPPLY_CACHED_OBJECT_SETUP
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $F2F9
        dw      XT_SBbang
        dw      XT_LIT
        dw      $795F
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $795F
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FF9D
        dw      XT_LIT
        dw      $FFDF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $65F1
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $67D1
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6B93
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6D3B
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFED
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $6D93
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_SET_OBJ_FLAG7_CLEAR_FLAG6
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFCA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6F86
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_LIT
        dw      $7523
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      DIALED_NUMBER_CORRECT_THREAD_1
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_LIT
        dw      $00AB
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DIALED_NUMBER_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE8
        dw      XT_LITbyte
        db      $10
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $F2E4
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $7873
        dw      XT_at
        dw      XT_EXECUTE
        dw      DIALED_NUMBER_DIST_THREAD_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      DIALED_NUMBER_DIST_THREAD_1
        dw      XT_LIT
        dw      $008C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
DIALED_NUMBER_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE8
        dw      XT_LITbyte
        db      $10
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $F2E4
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $7873
        dw      XT_at
        dw      XT_EXECUTE
        dw      DIALED_NUMBER_DIST_THREAD_2
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      DIALED_NUMBER_DIST_THREAD_1
        dw      XT_LIT
        dw      $008C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DIALED_NUMBER_ACTIONS:
        db      $04                                                             ; $7AF1 action count
        dw      DIALED_NUMBER_SETUP_ACTION                                      ; $7AF2 setup action
        dw      DIALED_NUMBER_CORRECT_ACTION                                    ; $7AF4 correct answer
        dw      DIALED_NUMBER_SECOND_ACTION                                     ; $7AF6 second answer
        dw      DIALED_NUMBER_REMAINING_ACTION                                  ; $7AF8 remaining answer

; Rooted by tier slot 1.
DIALED_NUMBER_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $F2F9
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ1_DIALED_NUMBER_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 2, 3.
DIALED_NUMBER_T2_3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_LIT
        dw      $F2F9
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ1_DIALED_NUMBER_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 4, 5.
DIALED_NUMBER_T4_5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $07
        dw      XT_LIT
        dw      $F2F9
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ1_DIALED_NUMBER_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 6, 7.
DIALED_NUMBER_T6_7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $06
        dw      XT_LIT
        dw      $F2F9
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ1_DIALED_NUMBER_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01                                                             ; $7B3A initializer count
        dw      MIRROR_FLOCK_V0_1_T0_2_INIT                                     ; $7B3B entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02                                                             ; $7B3D initializer count
        dw      DIALED_NUMBER_T1_INIT                                           ; $7B3E entry 0
        dw      FILL_BLANK_V0_3_T1_2_INIT                                       ; $7B40 entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $03                                                             ; $7B42 initializer count
        dw      MIRROR_FLOCK_V0_1_T0_2_INIT                                     ; $7B43 entry 0
        dw      DIALED_NUMBER_T2_3_INIT                                         ; $7B45 entry 1
        dw      FILL_BLANK_V0_3_T1_2_INIT                                       ; $7B47 entry 2

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $02                                                             ; $7B49 initializer count
        dw      DIALED_NUMBER_T2_3_INIT                                         ; $7B4A entry 0
        dw      FILL_BLANK_V4_7_T3_4_INIT                                       ; $7B4C entry 1

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02                                                             ; $7B4E initializer count
        dw      DIALED_NUMBER_T4_5_INIT                                         ; $7B4F entry 0
        dw      FILL_BLANK_V4_7_T3_4_INIT                                       ; $7B51 entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02                                                             ; $7B53 initializer count
        dw      DIALED_NUMBER_T4_5_INIT                                         ; $7B54 entry 0
        dw      FILL_BLANK_V8_12_T5_6_INIT                                      ; $7B56 entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02                                                             ; $7B58 initializer count
        dw      DIALED_NUMBER_T6_7_INIT                                         ; $7B59 entry 0
        dw      FILL_BLANK_V8_12_T5_6_INIT                                      ; $7B5B entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01                                                             ; $7B5D initializer count
        dw      DIALED_NUMBER_T6_7_INIT                                         ; $7B5E entry 0

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7B60 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7B62 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7B64 tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7B66 tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7B68 tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $7B6A tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $7B6C tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $7B6E tier 7
        db      $07,$0E,$13,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B70
        db      $00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01 ; $7B80
        db      $40,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00 ; $7B90
        db      $50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$50,$00 ; $7BA0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$54,$00,$00,$00 ; $7BB0
        db      $00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$55,$6A,$AA,$AA,$AA,$AA ; $7BC0
        db      $AA,$AA,$A8,$00,$00,$01,$40,$01,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA ; $7BD0
        db      $AA,$A0,$00,$00,$55,$55,$56,$A8,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA ; $7BE0
        db      $00,$00,$15,$54,$01,$A8,$28,$00,$00,$00,$00,$00,$00,$00,$00,$05 ; $7BF0
        db      $55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$15,$55,$55 ; $7C00
        db      $55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$54 ; $7C10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00,$00 ; $7C20
        db      $00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00,$00,$00,$00 ; $7C30
        db      $00,$00,$00,$00,$00,$14,$00,$00,$00,$50,$00,$00,$00,$00,$00,$00 ; $7C40
        db      $00,$00,$00,$05,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C50
        db      $00,$01,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C60
        db      $15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$90 ; $7C70
        db      $B0,$FF,$03,$00,$80,$03,$00,$00,$FE,$7D,$00,$06,$00,$78,$05,$40 ; $7C80
        db      $00,$0A,$00,$69,$D4,$FF,$E4,$FF,$98,$F9,$F0,$FB,$00,$00,$12,$3B ; $7C90
        db      $00,$E5,$FF,$38,$08,$20,$FC,$00,$00,$00,$90,$CE,$FF,$DB,$FF,$C0 ; $7CA0
        db      $03,$00,$00,$F6,$54,$00,$15,$00,$48,$05,$50,$01,$0A,$00,$67,$D9 ; $7CB0
        db      $FF,$E5,$FF,$30,$FC,$50,$FD,$00,$00,$03,$3F,$00,$FC,$FF,$70,$05 ; $7CC0
        db      $9C,$FF,$00,$00,$00,$90,$B0,$FF,$B3,$FF,$80,$03,$00,$00,$FF,$7E ; $7CD0
        db      $00,$01,$00,$78,$05,$20,$00,$0A,$00,$96,$D4,$FF,$1B,$00,$84,$FB ; $7CE0
        db      $B0,$02,$00,$00,$FE,$38,$00,$02,$00,$04,$06,$4C,$00,$00,$7D,$7C ; $7CF0
        db      $A8,$7C,$D3,$7C,$02,$00,$81,$06,$A4,$79,$04,$6F,$7B,$00,$07,$7D ; $7D00
        db      $0F,$07,$00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69,$63,$68,$20 ; $7D10
        db      $69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D ; $7D20
        db      $61,$67,$65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68 ; $7D30
        db      $65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F,$19,$7D,$34,$7D,$19,$7D ; $7D40
        db      $34,$7D,$00,$40,$40,$00,$CF,$99,$15,$09,$01,$B0,$FF,$12,$01,$17 ; $7D50
        db      $F7,$2C,$25,$01,$4A,$7D,$4C,$01,$09,$01,$FE,$7C,$09,$01,$10,$7D ; $7D60
        db      $17,$8C,$F7,$2C,$1A,$01,$52,$7D,$53,$01,$03,$1F,$A8,$1E,$12,$01 ; $7D70
        db      $5C,$09,$01,$F3,$FF,$54,$1D,$09,$01,$04,$7D,$B4,$1C,$12,$01,$02 ; $7D80
        db      $2F,$1F,$12,$01,$28,$DF,$1B,$E9,$19,$02,$23,$F7,$15,$30,$8C,$FD ; $7D90
        db      $00,$CF,$99,$15,$2F,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7 ; $7DA0
        db      $2C,$12,$01,$02,$08,$02,$EA,$03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79 ; $7DB0
        db      $F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$E0,$1D,$12,$01,$14,$DF ; $7DC0
        db      $1B,$2C,$1A,$09,$01,$04,$7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19 ; $7DD0
        db      $12,$01,$0F,$DF,$1B,$2C,$1A,$30,$8C,$FD,$00,$CF,$99,$15,$5B,$8B ; $7DE0
        db      $09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$30,$01,$1C,$02,$EA ; $7DF0
        db      $03,$09,$7E,$E9,$1E,$E2,$03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2 ; $7E00
        db      $2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D ; $7E10
        db      $0C,$1E,$30,$8C,$FD,$00,$CF,$99,$15,$F2,$8B,$09,$01,$C9,$FF,$12 ; $7E20
        db      $01,$05,$41,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9 ; $7E30
        db      $1E,$E2,$03,$47,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7 ; $7E40
        db      $15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01 ; $7E50
        db      $0F,$DF,$1B,$2C,$1A,$30,$8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D ; $7E60
        db      $26,$7E,$CF,$12,$01,$04,$32,$1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00 ; $7E70
        db      $02,$9E,$6E,$72,$7E,$02,$B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72 ; $7E80
        db      $7E,$03,$F3,$6E,$7C,$54,$29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02 ; $7E90
        db      $2F,$6F,$29,$68,$02,$4D,$6F,$29,$68,$02,$6B,$6F,$29,$68,$FF,$FF ; $7EA0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EB0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F00
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F10
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F20
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F30
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F40
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F50
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F60
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F70
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F80
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F90
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FF0
