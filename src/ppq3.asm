; Professor Pac-Man question ROM PPQ3
; CPU address $4000-$7FFF when selected through port $F3
; Complete figure, image mirror and juggler memory.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ3_COMPLETE_FIGURE_A_ACTIONS               equ     $51E2
PPQ3_IMAGE_MIRROR_A_ACTIONS                  equ     $5D5A
PPQ3_IMAGE_MIRROR_B_ACTIONS                  equ     $6717
PPQ3_JUGGLER_MEMORY_ACTIONS                  equ     $7934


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

; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_01:
        db      $11,$0C,$09,$19                                                 ; $4831 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $4835 row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $483E row 01: 23333333333333333333333333333333332.
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78                             ; $4847 row 02: 23111111111111111111111111111111132.
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78                             ; $4850 row 03: 23111111122222222222222221111111132.
        db      $B5,$55,$60,$00,$00,$00,$95,$55,$78                             ; $4859 row 04: 2311111112..............21111111132.
        db      $B5,$7F,$E2,$AA,$AA,$A8,$BF,$F5,$78                             ; $4862 row 05: 2311133332.222222222222.23333311132.
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78                             ; $486B row 06: 2311133332.233333333332.23333311132.
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78                             ; $4874 row 07: 2311133332.233333333332.23333311132.
        db      $AA,$AA,$A2,$55,$55,$58,$95,$55,$78                             ; $487D row 08: 2222222222.211111111112.21111111132.
        db      $00,$00,$02,$55,$55,$58,$95,$55,$78                             ; $4886 row 09: ...........211111111112.21111111132.
        db      $AA,$AA,$AA,$55,$55,$58,$95,$55,$78                             ; $488F row 10: 22222222222211111111112.21111111132.
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78                             ; $4898 row 11: 23111333333333333333332.23333311132.
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78                             ; $48A1 row 12: 23111333333333333333332.23333311132.
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78                             ; $48AA row 13: 23111333333333333333332.23333311132.
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78                             ; $48B3 row 14: 23111333333333333333332.23333311132.
        db      $B5,$55,$56,$AA,$AA,$A8,$95,$55,$78                             ; $48BC row 15: 23111111111222222222222.21111111132.
        db      $B5,$55,$56,$00,$00,$00,$95,$55,$78                             ; $48C5 row 16: 231111111112............21111111132.
        db      $B5,$55,$56,$2A,$AA,$AA,$95,$55,$78                             ; $48CE row 17: 231111111112.2222222222221111111132.
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78                             ; $48D7 row 18: 231113333332.2333333333333333311132.
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78                             ; $48E0 row 19: 231113333332.2333333333333333311132.
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78                             ; $48E9 row 20: 231113333332.2333333333333333311132.
        db      $B5,$55,$56,$25,$55,$55,$55,$55,$78                             ; $48F2 row 21: 231111111112.2111111111111111111132.
        db      $B5,$55,$56,$25,$55,$55,$55,$55,$78                             ; $48FB row 22: 231111111112.2111111111111111111132.
        db      $BF,$FF,$FE,$2F,$FF,$FF,$FF,$FF,$F8                             ; $4904 row 23: 233333333332.2333333333333333333332.
        db      $AA,$AA,$AA,$2A,$AA,$AA,$AA,$AA,$A8                             ; $490D row 24: 222222222222.2222222222222222222222.
        db      $11,$0C,$09,$19,$00,$00,$00,$00,$00,$00,$00,$00                 ; $4916 preserved bytes
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4922
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4932
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4942
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4952
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4962
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4972
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4982
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $4992
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $49A2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $49B2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $49C2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $49D2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $49E2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $49F2 preserved bytes
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_02:
        db      $11,$0C,$09,$19                                                 ; $49FB X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $49FF row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $4A08 row 01: 23333333333333333333333333333333332.
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78                             ; $4A11 row 02: 23111111111111111111111111111111132.
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78                             ; $4A1A row 03: 23111111122222222222222221111111132.
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78                             ; $4A23 row 04: 2311133332..............23333311132.
        db      $B5,$7F,$E2,$AA,$AA,$A8,$BF,$F5,$78                             ; $4A2C row 05: 2311133332.222222222222.23333311132.
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78                             ; $4A35 row 06: 2311111112.211111111112.21111111132.
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78                             ; $4A3E row 07: 2311111112.211111111112.21111111132.
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78                             ; $4A47 row 08: 2311133332.233333333332.23333311132.
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78                             ; $4A50 row 09: 2311133332.233333333332.23333311132.
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78                             ; $4A59 row 10: 2311111112.211111111112.21111111132.
        db      $AA,$AA,$A2,$55,$55,$58,$95,$55,$78                             ; $4A62 row 11: 2222222222.211111111112.21111111132.
        db      $00,$00,$02,$FF,$FF,$F8,$BF,$F5,$78                             ; $4A6B row 12: ...........233333333332.23333311132.
        db      $AA,$AA,$AA,$FF,$FF,$F8,$BF,$F5,$78                             ; $4A74 row 13: 22222222222233333333332.23333311132.
        db      $B5,$55,$55,$55,$55,$58,$95,$55,$78                             ; $4A7D row 14: 23111111111111111111112.21111111132.
        db      $B5,$55,$55,$5A,$AA,$A8,$95,$55,$78                             ; $4A86 row 15: 23111111111111222222222.21111111132.
        db      $B5,$7F,$FF,$F8,$00,$00,$BF,$F5,$78                             ; $4A8F row 16: 231113333333332.........23333311132.
        db      $B5,$7F,$FF,$F8,$AA,$AA,$BF,$F5,$78                             ; $4A98 row 17: 231113333333332.2222222223333311132.
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78                             ; $4AA1 row 18: 231111111111112.2111111111111111132.
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78                             ; $4AAA row 19: 231111111111112.2111111111111111132.
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78                             ; $4AB3 row 20: 231113333333332.2333333333333311132.
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78                             ; $4ABC row 21: 231113333333332.2333333333333311132.
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78                             ; $4AC5 row 22: 231111111111112.2111111111111111132.
        db      $BF,$FF,$FF,$F8,$BF,$FF,$FF,$FF,$F8                             ; $4ACE row 23: 233333333333332.2333333333333333332.
        db      $AA,$AA,$AA,$A8,$AA,$AA,$AA,$AA,$A8                             ; $4AD7 row 24: 222222222222222.2222222222222222222.
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_03:
        db      $11,$0C,$09,$19                                                 ; $4AE0 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $4AE4 row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $4AED row 01: 23333333333333333333333333333333332.
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78                             ; $4AF6 row 02: 23111111111111111111111111111111132.
        db      $B5,$55,$6A,$AA,$AA,$AA,$AA,$95,$78                             ; $4AFF row 03: 23111111122222222222222222222111132.
        db      $B5,$55,$60,$00,$00,$00,$00,$95,$78                             ; $4B08 row 04: 2311111112..................2111132.
        db      $B5,$7F,$E2,$AA,$AA,$AA,$A8,$B5,$78                             ; $4B11 row 05: 2311133332.2222222222222222.2311132.
        db      $B5,$7F,$E2,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B1A row 06: 2311133332.2333333333333332.2311132.
        db      $B5,$7F,$E2,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B23 row 07: 2311133332.2333333333333332.2311132.
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78                             ; $4B2C row 08: 2311111112.2111111111111112.2111132.
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78                             ; $4B35 row 09: 2311111112.2111111111111112.2111132.
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78                             ; $4B3E row 10: 2311111112.2111111111111112.2111132.
        db      $AA,$AA,$A2,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B47 row 11: 2222222222.2333333333333332.2311132.
        db      $00,$00,$02,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B50 row 12: ...........2333333333333332.2311132.
        db      $AA,$AA,$AA,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B59 row 13: 222222222222333333333333332.2311132.
        db      $B5,$7F,$FF,$FF,$FF,$FF,$F8,$B5,$78                             ; $4B62 row 14: 231113333333333333333333332.2311132.
        db      $B5,$55,$55,$5A,$AA,$AA,$A8,$95,$78                             ; $4B6B row 15: 231111111111112222222222222.2111132.
        db      $B5,$55,$55,$58,$00,$00,$00,$95,$78                             ; $4B74 row 16: 231111111111112.............2111132.
        db      $B5,$55,$55,$58,$AA,$AA,$AA,$95,$78                             ; $4B7D row 17: 231111111111112.2222222222222111132.
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78                             ; $4B86 row 18: 231113333333332.2333333333333311132.
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78                             ; $4B8F row 19: 231113333333332.2333333333333311132.
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78                             ; $4B98 row 20: 231113333333332.2333333333333311132.
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78                             ; $4BA1 row 21: 231111111111112.2111111111111111132.
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78                             ; $4BAA row 22: 231111111111112.2111111111111111132.
        db      $BF,$FF,$FF,$F8,$BF,$FF,$FF,$FF,$F8                             ; $4BB3 row 23: 233333333333332.2333333333333333332.
        db      $AA,$AA,$AA,$A8,$AA,$AA,$AA,$AA,$A8                             ; $4BBC row 24: 222222222222222.2222222222222222222.
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_04:
        db      $11,$0C,$09,$19                                                 ; $4BC5 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $4BC9 row 00: 22222222222222222222222222222222222.
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8                             ; $4BD2 row 01: 23333333333333333333333333333333332.
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78                             ; $4BDB row 02: 23111111111111111111111111111111132.
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78                             ; $4BE4 row 03: 23111111122222222222222221111111132.
        db      $B5,$55,$60,$00,$00,$00,$95,$55,$78                             ; $4BED row 04: 2311111112..............21111111132.
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78                             ; $4BF6 row 05: 2311133332..............23333311132.
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78                             ; $4BFF row 06: 2311133332..............23333311132.
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78                             ; $4C08 row 07: 2311133332..............23333311132.
        db      $AA,$AA,$A0,$00,$00,$00,$95,$55,$78                             ; $4C11 row 08: 2222222222..............21111111132.
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78                             ; $4C1A row 09: ........................21111111132.
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78                             ; $4C23 row 10: ........................21111111132.
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78                             ; $4C2C row 11: ........................23333311132.
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78                             ; $4C35 row 12: ........................23333311132.
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78                             ; $4C3E row 13: ........................23333311132.
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78                             ; $4C47 row 14: ........................23333311132.
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78                             ; $4C50 row 15: ........................21111111132.
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78                             ; $4C59 row 16: ........................21111111132.
        db      $00,$00,$00,$2A,$AA,$AA,$95,$55,$78                             ; $4C62 row 17: .............2222222222221111111132.
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78                             ; $4C6B row 18: .............2333333333333333311132.
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78                             ; $4C74 row 19: .............2333333333333333311132.
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78                             ; $4C7D row 20: .............2333333333333333311132.
        db      $00,$00,$00,$25,$55,$55,$55,$55,$78                             ; $4C86 row 21: .............2111111111111111111132.
        db      $00,$00,$00,$25,$55,$55,$55,$55,$78                             ; $4C8F row 22: .............2111111111111111111132.
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$FF,$F8                             ; $4C98 row 23: .............2333333333333333333332.
        db      $00,$00,$00,$2A,$AA,$AA,$AA,$AA,$A8                             ; $4CA1 row 24: .............2222222222222222222222.
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 6 bytes/row = 24 pixels, 20 rows; 120 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_05:
        db      $11,$07,$06,$14                                                 ; $4CAA X reference, Y reference, source-byte width, height
        db      $00,$00,$02,$AA,$AA,$A8                                         ; $4CAE row 00: ...........222222222222.
        db      $00,$00,$02,$FF,$FF,$F8                                         ; $4CB4 row 01: ...........233333333332.
        db      $00,$00,$02,$FF,$FF,$F8                                         ; $4CBA row 02: ...........233333333332.
        db      $00,$00,$02,$55,$55,$58                                         ; $4CC0 row 03: ...........211111111112.
        db      $00,$00,$02,$55,$55,$58                                         ; $4CC6 row 04: ...........211111111112.
        db      $AA,$AA,$AA,$55,$55,$58                                         ; $4CCC row 05: 22222222222211111111112.
        db      $B5,$7F,$FF,$FF,$FF,$F8                                         ; $4CD2 row 06: 23111333333333333333332.
        db      $B5,$7F,$FF,$FF,$FF,$F8                                         ; $4CD8 row 07: 23111333333333333333332.
        db      $B5,$7F,$FF,$FF,$FF,$F8                                         ; $4CDE row 08: 23111333333333333333332.
        db      $B5,$7F,$FF,$FF,$FF,$F8                                         ; $4CE4 row 09: 23111333333333333333332.
        db      $B5,$55,$56,$AA,$AA,$A8                                         ; $4CEA row 10: 23111111111222222222222.
        db      $B5,$55,$56,$00,$00,$00                                         ; $4CF0 row 11: 231111111112............
        db      $B5,$55,$56,$00,$00,$00                                         ; $4CF6 row 12: 231111111112............
        db      $B5,$7F,$FE,$00,$00,$00                                         ; $4CFC row 13: 231113333332............
        db      $B5,$7F,$FE,$00,$00,$00                                         ; $4D02 row 14: 231113333332............
        db      $B5,$7F,$FE,$00,$00,$00                                         ; $4D08 row 15: 231113333332............
        db      $B5,$55,$56,$00,$00,$00                                         ; $4D0E row 16: 231111111112............
        db      $B5,$55,$56,$00,$00,$00                                         ; $4D14 row 17: 231111111112............
        db      $BF,$FF,$FE,$00,$00,$00                                         ; $4D1A row 18: 233333333332............
        db      $AA,$AA,$AA,$00,$00,$00                                         ; $4D20 row 19: 222222222222............
        db      $0C,$11,$05,$17,$AA,$AA,$AA,$A8,$00,$BF,$FF,$FF                 ; $4D26 preserved bytes
        db      $F8,$00,$B5,$55,$55,$58,$00,$B5,$55,$55,$58,$00,$B5,$55,$55,$58 ; $4D32
        db      $00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00 ; $4D42
        db      $B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$AA ; $4D52
        db      $AA,$AF,$FA,$AA,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00 ; $4D62
        db      $2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F ; $4D72
        db      $F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5 ; $4D82
        db      $7E,$00,$00,$2F,$F5,$7E,$00,$00,$2A,$AA,$AA,$80,$40,$60,$30,$FF ; $4D92
        db      $80,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40 ; $4DA2
        db      $30                                                             ; $4DB2 preserved bytes

COMPLETE_FIGURE_A_CORRECT_THREAD_1:
        rst     $08
        dw      XT_LIT
        dw      $F2FC
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_2:
        rst     $08
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4DA3
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_3:
        rst     $08
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4D9D
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4D9F
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4DA1
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_4:
        rst     $08
        dw      XT_LIT
        dw      $F2FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_5:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4DA3
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_6:
        rst     $08
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4D9D
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4D9F
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4DA1
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_PAIR_00_0F_TRIO_80
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
COMPLETE_FIGURE_A_CORRECT_LOOP_1_R_1:
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
COMPLETE_FIGURE_A_CORRECT_LOOP_1_R_2:
        dw      XT_SOUND_PAIR_00_0F
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_3
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_1_C
        dw      XT_SOUND_PAIR_0F_0F
COMPLETE_FIGURE_A_CORRECT_LOOP_1_C:
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_1
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_1_R_2
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_1_R_1
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_PAIR_00_0F_TRIO_80
        dw      XT_LIT
        dw      $F2FB
        dw      XT_BZERO
COMPLETE_FIGURE_A_CORRECT_LOOP_2_R_1:
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
COMPLETE_FIGURE_A_CORRECT_LOOP_2_R_2:
        dw      XT_SOUND_PAIR_00_0F
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_6
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_2_C
        dw      XT_SOUND_PAIR_0F_0F
COMPLETE_FIGURE_A_CORRECT_LOOP_2_C:
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_2_R_2
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_5
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_2_R_1
        dw      XT_LIT
        dw      $F2FB
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $12
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $0C
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $13
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_3:
        rst     $08
        dw      COMPLETE_FIGURE_A_DIST_THREAD_1
        dw      COMPLETE_FIGURE_A_DIST_THREAD_2
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_THREAD_7:
        rst     $08
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_2
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_1
        dw      XT_RETURN

        db      $00,$00,$90,$3C,$00,$FD,$FF,$80,$05,$00,$00,$80,$A3,$FF,$00     ; $4F83 preserved bytes
        db      $00,$58,$FB,$00,$00,$00,$00,$DC,$11,$00,$15,$00,$D8,$02,$80,$03 ; $4F92
        db      $00,$00,$33,$1E,$00,$A8,$FF,$68,$01,$B0,$FB,$00,$00,$68,$F4,$FF ; $4FA2
        db      $FA,$FF,$38,$FC,$80,$FD,$00,$00,$97,$F0,$FF,$0A,$00,$40,$FC,$60 ; $4FB2
        db      $02,$01,$0A,$00,$F0,$36,$00,$17,$00,$90,$08,$80,$03,$00,$00,$00 ; $4FC2
        db      $90,$FB,$FF,$D3,$FF,$C0,$03,$1E,$00,$3E,$02,$00,$D7,$FF,$30,$00 ; $4FD2
        db      $18,$FC,$00,$00,$EA,$16,$00,$0D,$00,$58,$03,$00,$02,$00,$00,$1B ; $4FE2
        db      $11,$00,$F3,$FF,$10,$03,$A0,$FD,$00,$00,$00,$90,$AA,$FF,$0A,$00 ; $4FF2
        db      $40,$03,$00,$00,$00,$3E,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$40 ; $5002
        db      $00,$00,$CA,$FF,$00,$00,$18,$FC,$00,$00,$00,$40,$00,$00,$00,$E8 ; $5012
        db      $03,$00,$00,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$80,$01,$00,$00,$05 ; $5022
        db      $7C,$00,$F0,$FF,$E0,$03,$88,$FF,$00,$00,$00,$90,$AA,$FF,$BA,$FF ; $5032
        db      $00,$03,$00,$00,$00,$39,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$C0 ; $5042
        db      $00,$00,$1C,$00,$00,$00,$E8,$03,$00,$00,$00,$44,$00,$00,$00,$E8 ; $5052
        db      $03,$00,$00,$00,$FB,$4F,$26,$50,$3B,$50,$1E,$77,$68,$69,$63,$68 ; $5062
        db      $20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65 ; $5072
        db      $64,$20,$66,$69,$67,$75,$72,$65,$20,$04,$00,$89,$00,$04,$AA,$4C ; $5082
        db      $00,$04,$26,$4D,$C0,$04,$AA,$4C,$C0,$04,$26,$4D,$00,$00,$8E,$50 ; $5092
COMPLETE_FIGURE_A_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $506C
        dw      XT_LIT
        dw      $5066
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $4BC5
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $4F83
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $4CAA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $508B
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $4CAA
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFD3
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
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4831
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $03
        dw      XT_SET_TASK_BYTE_0C
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_7
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $4831
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $1E
        dw      XT_LIT
        dw      $FFDD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $49FB
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $4FD0
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_A_DIST_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4AE0
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $4FD0
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      COMPLETE_FIGURE_A_DIST_THREAD_3
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
COMPLETE_FIGURE_A_ACTIONS:
        db      $04                                                             ; $51E2 action count
        dw      COMPLETE_FIGURE_A_SETUP_ACTION                                  ; $51E3 setup action
        dw      COMPLETE_FIGURE_A_CORRECT_ACTION                                ; $51E5 correct answer
        dw      COMPLETE_FIGURE_A_SECOND_ACTION                                 ; $51E7 second answer
        dw      COMPLETE_FIGURE_A_REMAINING_ACTION                              ; $51E9 remaining answer

; Rooted by tier slots 0, 4.
COMPLETE_FIGURE_A_T0_4_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ3_COMPLETE_FIGURE_A_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_A native 2-bpp image
; 14 bytes/row = 56 pixels, 32 rows; 448 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_A_IMG_01:
        db      $1E,$00,$0E,$20                                                 ; $51F2 X reference, Y reference, source-byte width, height
        db      $00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $51F6 row 00: ........33333332........................................
        db      $00,$0B,$AE,$AA,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5204 row 01: ......232232222233......................................
        db      $00,$2E,$BA,$00,$AE,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5212 row 02: .....2322322....2232....................................
        db      $00,$BA,$E0,$00,$0A,$80,$00,$00,$00,$00,$00,$00,$00,$00         ; $5220 row 03: ....232232........222...................................
        db      $02,$EB,$80,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00         ; $522E row 04: ...232232...........22..................................
        db      $0B,$AE,$80,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00         ; $523C row 05: ..2322322............22.................................
        db      $0B,$AE,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00         ; $524A row 06: ..2322322..............2................................
        db      $2C,$AE,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5258 row 07: .23.22322...............................................
        db      $2C,$AB,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5266 row 08: .23.222322..............................................
        db      $AB,$2A,$EA,$AA,$AA,$0A,$A8,$00,$00,$00,$00,$00,$00,$00         ; $5274 row 09: 2223.222322222222222..22222.............................
        db      $AA,$EA,$BC,$CC,$CC,$A8,$02,$00,$00,$00,$00,$00,$00,$00         ; $5282 row 10: 22223222233.3.3.3.3.222....2............................
        db      $AA,$F2,$AA,$AA,$A8,$CF,$A8,$80,$00,$00,$00,$00,$00,$00         ; $5290 row 11: 222233.222222222222.3.33222.2...........................
        db      $AA,$AC,$CA,$AA,$AA,$AA,$8F,$88,$00,$00,$3A,$80,$00,$00         ; $529E row 12: 2222223.3.222222222222222.332.2..........3222...........
        db      $28,$AA,$B3,$3A,$AA,$AA,$A3,$E3,$AA,$00,$AA,$A0,$00,$00         ; $52AC row 13: .22.222223.3.3222222222222.332.32222....222222..........
        db      $1C,$AA,$AA,$CC,$EA,$AA,$AA,$8A,$02,$8A,$80,$A3,$A8,$E8         ; $52BA row 14: .13.222222223.3.3222222222222.22...22.222...22.3222.322.
        db      $0C,$2A,$AA,$AB,$3C,$8F,$3E,$30,$F0,$80,$28,$0A,$08,$82         ; $52C8 row 15: ..3..22222222223.33.2.33.332.3..33..2....22...22..2.2..2
        db      $02,$AA,$AA,$AA,$AA,$FA,$A8,$83,$D0,$A2,$02,$AA,$0A,$82         ; $52D6 row 16: ...222222222222222223322222.2..331..22.2...22222..222..2
        db      $02,$AA,$A8,$AA,$AA,$AA,$A8,$8F,$44,$08,$AA,$AA,$AA,$AA         ; $52E4 row 17: ...22222222.222222222222222.2.331.1...2.2222222222222222
        db      $0E,$AA,$02,$AA,$3A,$AA,$A8,$8F,$40,$AA,$AA,$A8,$00,$00         ; $52F2 row 18: ..322222...22222.3222222222.2.331...22222222222.........
        db      $3A,$AA,$34,$AA,$3A,$AA,$AA,$00,$0A,$AA,$AA,$03,$DE,$EC         ; $5300 row 19: .3222222.31.2222.32222222222......2222222222...33132323.
        db      $2A,$AA,$1F,$02,$2A,$AA,$AA,$AA,$AA,$AA,$00,$75,$D8,$00         ; $530E row 20: .2222222.133...2.22222222222222222222222....1311312.....
        db      $2A,$A8,$0F,$7C,$02,$AA,$A0,$AA,$A8,$00,$DD,$56,$00,$00         ; $531C row 21: .222222...33133....2222222..2222222.....31311112........
        db      $3A,$AA,$00,$7D,$CA,$AA,$82,$A8,$00,$C5,$D5,$60,$00,$00         ; $532A row 22: .3222222....13313.2222222..2222.....3.11311112..........
        db      $C3,$CF,$00,$0D,$C2,$AA,$80,$AA,$3D,$10,$00,$80,$00,$00         ; $5338 row 23: 3..33.33......313..222222...2222.331.1......2...........
        db      $03,$03,$00,$00,$2A,$AA,$3D,$0A,$81,$C4,$55,$E0,$00,$00         ; $5346 row 24: ...3...3.........2222222.331..222..13.1.111132..........
        db      $00,$00,$00,$00,$AA,$A0,$7D,$F2,$A8,$D5,$55,$4C,$00,$00         ; $5354 row 25: ................222222..133133.2222.311111111.3.........
        db      $00,$00,$00,$00,$AA,$A8,$00,$3C,$2A,$0D,$55,$52,$00,$00         ; $5362 row 26: ................2222222......33..222..31111111.2........
        db      $00,$00,$00,$03,$EE,$EF,$00,$00,$FA,$A0,$F4,$0C,$C0,$00         ; $5370 row 27: ...............332323233........332222..331...3.3.......
        db      $00,$00,$00,$03,$0C,$C3,$00,$00,$03,$AA,$0D,$DF,$20,$00         ; $537E row 28: ...............3..3.3..3...........32222..313133.2......
        db      $00,$00,$00,$00,$0C,$C0,$00,$00,$00,$0A,$A0,$00,$28,$00         ; $538C row 29: ..................3.3.................2222.......22.....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$A0,$00         ; $539A row 30: ........................................2222222222......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00         ; $53A8 row 31: ............................................22222.......
        db      $1E,$00,$0E,$20,$00                                             ; $53B6 preserved bytes
        db      $00,$FF,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE ; $53BB
        db      $AA,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2E,$BA,$00,$AE ; $53CB
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BA,$E0,$00,$0A,$80,$00 ; $53DB
        db      $00,$00,$00,$00,$00,$00,$00,$02,$EB,$80,$00,$00,$A0,$00,$00,$00 ; $53EB
        db      $00,$00,$00,$00,$00,$0B,$AE,$80,$00,$00,$28,$00,$00,$00,$00,$00 ; $53FB
        db      $00,$00,$00,$0B,$AE,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00 ; $540B
        db      $00,$2C,$AE,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2C ; $541B
        db      $AB,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AB,$2A,$EA ; $542B
        db      $AA,$AA,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$EA,$BC,$CC,$CC ; $543B
        db      $A8,$02,$00,$00,$00,$00,$00,$00,$00,$AA,$F2,$AA,$AA,$A8,$CF,$A8 ; $544B
        db      $80,$00,$00,$00,$00,$00,$00,$AA,$AC,$CA,$AA,$AA,$AA,$8F,$88,$00 ; $545B
        db      $00,$3A,$80,$00,$00,$28,$AA,$B3,$3A,$AA,$AA,$A3,$E3,$AA,$00,$AA ; $546B
        db      $A0,$00,$00,$1C,$AA,$AA,$CC,$EA,$AA,$AA,$8A,$02,$8A,$82,$A0,$00 ; $547B
        db      $00,$0C,$2A,$AA,$AB,$3C,$8F,$3E,$30,$F0,$8A,$A2,$A0,$00,$00,$02 ; $548B
        db      $AA,$AA,$AA,$AA,$FA,$A8,$83,$F0,$A2,$A0,$A0,$00,$00,$02,$AA,$A8 ; $549B
        db      $AA,$AA,$AA,$A8,$8D,$1C,$A8,$FE,$80,$00,$00,$0E,$AA,$02,$AA,$3A ; $54AB
        db      $AA,$A8,$8D,$10,$28,$AA,$A0,$00,$00,$3A,$AA,$34,$AA,$3A,$AA,$AA ; $54BB
        db      $00,$0A,$0A,$3F,$C8,$00,$00,$2A,$AA,$1F,$02,$2A,$AA,$AA,$AA,$AA ; $54CB
        db      $A8,$FA,$A8,$00,$00,$2A,$A8,$0F,$7C,$02,$AA,$A0,$A8,$2A,$A2,$AA ; $54DB
        db      $A3,$E0,$38,$3A,$AA,$00,$7D,$CA,$AA,$82,$AA,$52,$AA,$AA,$82,$A8 ; $54EB
        db      $EA,$C3,$CF,$00,$0D,$C2,$AA,$80,$AA,$B0,$AA,$AA,$A2,$0A,$82,$03 ; $54FB
        db      $03,$00,$00,$2A,$AA,$3D,$0A,$A1,$0A,$AA,$88,$02,$02,$00,$00,$00 ; $550B
        db      $00,$AA,$A0,$7D,$F2,$AA,$D0,$AA,$8A,$0A,$82,$00,$00,$00,$00,$AA ; $551B
        db      $A8,$00,$3C,$2A,$8C,$02,$AA,$AA,$AA,$00,$00,$00,$03,$EE,$EF,$00 ; $552B
        db      $00,$FA,$A8,$70,$00,$00,$08,$00,$00,$00,$03,$0C,$C3,$00,$00,$03 ; $553B
        db      $AA,$8D,$C7,$5D,$CC,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$0A,$A8 ; $554B
        db      $00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$EA,$AA ; $555B
        db      $A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$00     ; $556B preserved bytes
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_A native 2-bpp image
; 14 bytes/row = 56 pixels, 32 rows; 448 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_A_IMG_02:
        db      $19,$00,$0E,$20                                                 ; $557A X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BF,$FF,$00,$00         ; $557E row 00: ........................................23333333........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$AA,$BA,$E0,$00         ; $558C row 01: ......................................332222232232......
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$BA,$00,$AE,$B8,$00         ; $559A row 02: ....................................2322....2232232.....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$0B,$AE,$00         ; $55A8 row 03: ...................................222........232232....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$00,$02,$EB,$80         ; $55B6 row 04: ..................................22...........232232...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00,$02,$BA,$E0         ; $55C4 row 05: .................................22............2232232..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$02,$BA,$E0         ; $55D2 row 06: ................................2..............2232232..
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$BA,$38         ; $55E0 row 07: ...............................................22322.32.
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$EA,$38         ; $55EE row 08: ..............................................223222.32.
        db      $00,$00,$00,$00,$00,$00,$00,$2A,$A0,$AA,$AA,$AB,$A8,$EA         ; $55FC row 09: .............................22222..222222222223222.3222
        db      $00,$00,$00,$00,$00,$00,$00,$80,$2A,$33,$33,$3E,$AB,$AA         ; $560A row 10: ............................2....222.3.3.3.3.33222232222
        db      $00,$00,$00,$00,$00,$00,$02,$2A,$F3,$2A,$AA,$AA,$8F,$AA         ; $5618 row 11: ...........................2.22233.3.222222222222.332222
        db      $00,$00,$02,$AC,$00,$00,$22,$F2,$AA,$AA,$AA,$A3,$3A,$AA         ; $5626 row 12: ...........2223..........2.233.222222222222222.3.3222222
        db      $00,$00,$0A,$AA,$00,$AA,$CB,$CA,$AA,$AA,$AC,$CE,$AA,$28         ; $5634 row 13: ..........222222....22223.233.2222222222223.3.322222.22.
        db      $2B,$2A,$CA,$02,$A2,$80,$A2,$AA,$AA,$AB,$33,$AA,$AA,$34         ; $5642 row 14: .223.2223.22...222.22...22.2222222222223.3.322222222.31.
        db      $82,$20,$A0,$28,$02,$0F,$0C,$BC,$F2,$3C,$EA,$AA,$A8,$30         ; $5650 row 15: 2..2.2..22...22....2..33..3.233.33.2.33.32222222222..3..
        db      $82,$A0,$AA,$80,$8A,$0F,$42,$2A,$AF,$AA,$AA,$AA,$AA,$80         ; $565E row 16: 2..222..22222...2.22..331..2.222223322222222222222222...
        db      $AA,$AA,$AA,$AA,$20,$3D,$12,$2A,$AA,$AA,$AA,$2A,$AA,$80         ; $566C row 17: 2222222222222222.2...331.1.2.222222222222222.22222222...
        db      $00,$00,$2A,$AA,$AA,$01,$12,$2A,$AA,$AC,$AA,$80,$AA,$B0         ; $567A row 18: .........22222222222...1.1.2.2222222223.22222...222223..
        db      $3B,$B7,$C0,$AA,$AA,$A0,$00,$AA,$AA,$AC,$AA,$1C,$AA,$AC         ; $5688 row 19: .32323133...2222222222......22222222223.2222.13.2222223.
        db      $00,$27,$5D,$00,$AA,$AA,$AA,$AA,$AA,$A8,$80,$F4,$AA,$A8         ; $5696 row 20: .....2131131....22222222222222222222222.2...331.2222222.
        db      $00,$00,$95,$77,$00,$2A,$AA,$0A,$AA,$80,$3D,$F0,$2A,$A8         ; $56A4 row 21: ........21111313.....2222222..2222222....33133...222222.
        db      $00,$00,$09,$57,$53,$00,$2A,$82,$AA,$A3,$7D,$00,$AA,$AC         ; $56B2 row 22: ..........21111311.3.....2222..2222222.31331....2222223.
        db      $00,$00,$02,$00,$04,$7C,$AA,$02,$AA,$83,$70,$00,$F3,$C3         ; $56C0 row 23: ...........2......1.133.2222...222222..313......33.33..3
        db      $00,$00,$0B,$55,$13,$42,$A0,$7C,$AA,$A8,$00,$00,$C0,$C0         ; $56CE row 24: ..........231111.1.31..222..133.2222222.........3...3...
        db      $00,$00,$31,$55,$57,$2A,$8F,$7D,$0A,$AA,$00,$00,$00,$00         ; $56DC row 25: .........3.111111113.2222.331331..222222................
        db      $00,$00,$85,$55,$70,$A8,$3C,$00,$2A,$AA,$00,$00,$00,$00         ; $56EA row 26: ........2.11111113..222..33......2222222................
        db      $00,$03,$30,$1F,$0A,$AF,$00,$00,$FB,$BB,$C0,$00,$00,$00         ; $56F8 row 27: .......3.3...133..222233........332323233...............
        db      $00,$08,$F7,$70,$AA,$C0,$00,$00,$C3,$30,$C0,$00,$00,$00         ; $5706 row 28: ......2.331313..22223...........3..3.3..3...............
        db      $00,$28,$00,$0A,$A0,$00,$00,$00,$03,$30,$00,$00,$00,$00         ; $5714 row 29: .....22.......2222.................3.3..................
        db      $00,$0A,$AA,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5722 row 30: ......2222222222........................................
        db      $00,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00         ; $5730 row 31: .......22222............................................
        db      $1E,$00,$0E,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00             ; $573E preserved bytes
        db      $00,$00,$00,$00,$00,$00,$03,$BF,$FA,$C0,$00,$00,$00,$00,$00,$00 ; $574B
        db      $00,$00,$00,$00,$2E,$BE,$BF,$80,$00,$00,$00,$00,$00,$00,$00,$00 ; $575B
        db      $00,$00,$BA,$EA,$AA,$E8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02 ; $576B
        db      $EB,$88,$00,$BC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE,$A0 ; $577B
        db      $00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE,$A0,$00,$28 ; $578B
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$AE,$88,$00,$A0,$00,$03 ; $579B
        db      $00,$00,$00,$00,$00,$00,$00,$2C,$AB,$A2,$80,$8A,$A8,$0C,$00,$00 ; $57AB
        db      $00,$00,$00,$00,$00,$AB,$2A,$EA,$AA,$AA,$0A,$A8,$F0,$00,$00,$00 ; $57BB
        db      $00,$00,$00,$A8,$EA,$BC,$CC,$CC,$A8,$02,$02,$00,$00,$00,$00,$00 ; $57CB
        db      $00,$82,$F2,$AA,$AA,$A8,$CF,$A8,$AA,$A0,$00,$00,$00,$00,$00,$0A ; $57DB
        db      $AC,$CA,$AA,$AA,$AA,$8F,$88,$00,$00,$3A,$80,$00,$00,$2A,$AA,$B3 ; $57EB
        db      $3A,$AA,$AA,$A3,$E3,$AA,$00,$AA,$A0,$00,$00,$AA,$8A,$AA,$CC,$EA ; $57FB
        db      $AA,$AA,$8A,$02,$8A,$80,$A3,$A8,$E8,$AA,$0A,$AA,$AB,$3C,$8F,$3E ; $580B
        db      $30,$F0,$80,$28,$0A,$08,$82,$AA,$02,$AA,$AA,$AA,$F8,$28,$83,$D0 ; $581B
        db      $A2,$02,$AA,$0A,$82,$AA,$A2,$A8,$AA,$AA,$AA,$80,$8F,$44,$08,$AA ; $582B
        db      $AA,$AA,$AA,$AA,$F2,$A8,$AA,$3A,$AA,$A8,$8F,$40,$AA,$AA,$A8,$00 ; $583B
        db      $00,$EE,$30,$80,$AA,$3A,$2A,$A8,$00,$0A,$AA,$AA,$03,$DE,$EC,$CC ; $584B
        db      $30,$13,$02,$28,$AA,$A8,$AA,$AA,$AA,$00,$75,$D8,$00,$0C,$00,$0F ; $585B
        db      $7C,$02,$AA,$A0,$AA,$A8,$00,$DD,$56,$00,$00,$00,$00,$00,$7D,$F2 ; $586B
        db      $0A,$A8,$A8,$00,$C5,$D5,$60,$00,$00,$00,$00,$00,$0D,$F0,$AA,$A8 ; $587B
        db      $AA,$3D,$10,$00,$80,$00,$00,$00,$00,$00,$00,$30,$AA,$A9,$0A,$81 ; $588B
        db      $C4,$55,$E0,$00,$00,$00,$00,$00,$00,$02,$BA,$AD,$F2,$A8,$D5,$55 ; $589B
        db      $4C,$00,$00,$00,$00,$00,$00,$00,$BA,$EC,$3C,$2A,$0D,$55,$52,$00 ; $58AB
        db      $00,$00,$00,$00,$00,$00,$33,$CC,$00,$FA,$A0,$F4,$CC,$C0,$00,$00 ; $58BB
        db      $00,$00,$00,$00,$C3,$0C,$00,$03,$AA,$0D,$DF,$20,$00,$00,$00,$00 ; $58CB
        db      $00,$00,$00,$00,$00,$00,$0A,$A0,$00,$28,$00,$00,$00,$00,$00,$00 ; $58DB
        db      $00,$00,$00,$00,$00,$AA,$AA,$A0,$00,$00,$00,$00,$00,$00,$00,$00 ; $58EB
        db      $00,$00,$00,$00,$AA,$80,$00,$80,$40,$60,$40,$FF,$80,$30,$40,$28 ; $58FB
        db      $30,$30,$40,$28,$30,$30,$40,$28,$30,$30,$40,$28,$30             ; $590B preserved bytes

IMAGE_MIRROR_A_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
IMAGE_MIRROR_A_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5902
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5904
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5906
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_1
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFD
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5908
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2F8
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_A_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
IMAGE_MIRROR_A_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5902
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5904
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5906
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_1
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFD
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $5908
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2F6
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_A_CORRECT_THREAD:
        rst     $08
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_1
        dw      IMAGE_MIRROR_A_CORRECT_LOOP_2
        dw      XT_RETURN

IMAGE_MIRROR_A_DIST_THREAD_1:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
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
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $40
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
IMAGE_MIRROR_A_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      IMAGE_MIRROR_A_DIST_THREAD_1
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_A_DIST_THREAD_3:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $0C
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $12
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_A_DIST_THREAD_4:
        rst     $08
        dw      IMAGE_MIRROR_A_DIST_THREAD_2
        dw      IMAGE_MIRROR_A_DIST_THREAD_3
        dw      XT_RETURN

        db      $00,$00,$90,$50,$00,$11,$00,$00                                 ; $5B43 preserved bytes
        db      $02,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$40,$00 ; $5B4B
        db      $00,$DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$50,$00,$EC,$FF,$00 ; $5B5B
        db      $01,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$90 ; $5B6B
        db      $50,$00,$C6,$FF,$00,$02,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00 ; $5B7B
        db      $00,$00,$00,$C0,$00,$00,$26,$00,$E8,$03,$00,$00,$00,$00,$00,$90 ; $5B8B
        db      $D3,$FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$B2,$FF,$00,$00,$18 ; $5B9B
        db      $FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00 ; $5BAB
        db      $00,$ED,$FF,$00,$00,$18,$FC,$00,$43,$5B,$63,$5B,$78,$5B,$0F,$00 ; $5BBB
        db      $00,$03,$07,$00,$0F,$0E,$05,$02,$00,$81,$02,$3E,$57,$02,$F2,$51 ; $5BCB
        db      $00,$D5,$5B,$04,$00,$81,$0A,$F2,$51,$0A,$B6,$53,$0A,$F2,$51,$0A ; $5BDB
        db      $B6,$53,$00,$E1,$5B,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74 ; $5BEB
        db      $68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20 ; $5BFB
        db      $3F,$20,$77,$68,$69,$63,$68,$20,$6F,$6E,$20,$74,$68,$65,$20,$72 ; $5C0B
        db      $69,$67,$68,$74,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65 ; $5C1B
        db      $20,$3F,$F0,$5B,$0C,$5C,$F0,$5B,$0C,$5C,$00,$40,$40,$00         ; $5C2B preserved bytes

IMAGE_MIRROR_A_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFAB
        dw      XT_LITbyte
        db      $16
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5C2D
        dw      XT_at
        dw      XT_LIT
        dw      $5BC3
        dw      XT_LIT
        dw      $5BC9
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5C35
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FF94
        dw      XT_LIT
        dw      $FFEC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $51F2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_A_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFFB
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_less
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_A_CORRECT_ACTION_C:
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $51F2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      IMAGE_MIRROR_A_CORRECT_THREAD
        dw      XT_LIT
        dw      $5BD2
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $5BDE
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $0064
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_A_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFFB
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_SECOND_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_A_SECOND_ACTION_C:
        dw      XT_LIT
        dw      $51F2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      IMAGE_MIRROR_A_DIST_THREAD_4
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $5B98
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_A_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFFB
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_A_REMAINING_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_A_REMAINING_ACTION_C:
        dw      XT_LIT
        dw      $557A
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      IMAGE_MIRROR_A_DIST_THREAD_4
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $5B98
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_A_ACTIONS:
        db      $04                                                             ; $5D5A action count
        dw      IMAGE_MIRROR_A_SETUP_ACTION                                     ; $5D5B setup action
        dw      IMAGE_MIRROR_A_CORRECT_ACTION                                   ; $5D5D correct answer
        dw      IMAGE_MIRROR_A_SECOND_ACTION                                    ; $5D5F second answer
        dw      IMAGE_MIRROR_A_REMAINING_ACTION                                 ; $5D61 remaining answer

; Rooted by tier slots 2, 6.
IMAGE_MIRROR_A_V0_3_T2_6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ3_IMAGE_MIRROR_A_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_B native 2-bpp image
; 15 bytes/row = 60 pixels, 25 rows; 375 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_01:
        db      $1D,$00,$0F,$19                                                 ; $5D75 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$00,$00,$00,$00     ; $5D79 row 00: ................111...1111..................................
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$00,$05,$54,$00,$00     ; $5D88 row 01: ...........11.1331.133331.1111111.............11111.........
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$00,$15,$51,$54,$00     ; $5D97 row 02: ..........31.3111.131111.11113331111.........11111.1111.....
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$01,$45,$45,$5D,$40     ; $5DA6 row 03: .......3.311.1111.11111.11111111333111.....11.111.1111311...
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$05,$50,$45,$5F,$50     ; $5DB5 row 04: ......13.111.1111.1111.1111311111113313...1111..1.11113311..
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$04,$00,$05,$55,$D4     ; $5DC4 row 05: ....1.11.111.1111.1111.11131111113113311..1.......111111311.
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$55,$54     ; $5DD3 row 06: ...13.11..111.1111.111.11131111131111...1.........111111111.
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$01,$45,$55     ; $5DE2 row 07: ...31.111..111.111.111.1111111111111.111.2.........11.111111
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$01,$51,$55     ; $5DF1 row 08: 11.111.1111......11.111.11111113111.1...11.........111.11111
        db      $50,$54,$00,$01,$00,$01,$15,$57,$54,$D9,$14,$00,$00,$54,$55     ; $5E00 row 09: 11..111........1.......1.1111113111.3121.11.........111.1111
        db      $D4,$00,$00,$00,$51,$54,$55,$55,$55,$C5,$11,$40,$00,$15,$05     ; $5E0F row 10: 311.............11.1111.1111111111113.11.1.11........111..11
        db      $15,$D4,$00,$00,$00,$01,$41,$15,$55,$50,$10,$15,$00,$01,$00     ; $5E1E row 11: .111311................11..1.111111111...1...111.......1....
        db      $17,$54,$00,$00,$00,$54,$04,$15,$55,$00,$55,$00,$50,$00,$00     ; $5E2D row 12: .113111.............111...1..1111111....1111....11..........
        db      $00,$50,$00,$00,$55,$40,$50,$11,$50,$00,$00,$55,$01,$50,$00     ; $5E3C row 13: ....11..........11111...11...1.111..........1111...111......
        db      $00,$00,$00,$00,$00,$05,$00,$51,$50,$00,$00,$00,$50,$01,$55     ; $5E4B row 14: ......................11....11.111..............11.....11111
        db      $00,$00,$00,$00,$05,$50,$01,$41,$50,$00,$00,$00,$05,$40,$00     ; $5E5A row 15: ..................1111.....11..111................111.......
        db      $00,$00,$00,$00,$00,$00,$05,$00,$50,$00,$00,$00,$00,$10,$00     ; $5E69 row 16: ..........................11....11...................1......
        db      $00,$00,$00,$00,$00,$05,$50,$00,$45,$11,$17,$D5,$00,$01,$00     ; $5E78 row 17: ......................1111......1.11.1.1.1133111.......1....
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$45,$FD,$55,$50,$00,$40     ; $5E87 row 18: .................................1111.113331111111......1...
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$15,$55,$05,$54,$00,$00     ; $5E96 row 19: .................................111.1111111..11111.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$05,$00,$00     ; $5EA5 row 20: ...................................1.111111111....11........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00     ; $5EB4 row 21: .....................................1111111111111..........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00     ; $5EC3 row 22: ......................................11111111111111........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00     ; $5ED2 row 23: .......................................111111111111.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00     ; $5EE1 row 24: ..........................................1111111...........
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_B native 2-bpp image
; 15 bytes/row = 60 pixels, 26 rows; 390 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_02:
        db      $1D,$01,$0F,$1A                                                 ; $5EF0 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$54,$00     ; $5EF4 row 00: .............................................11111.1111.....
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$55,$45,$5D,$40     ; $5F03 row 01: ................111...1111..................11111.1111311...
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$05,$15,$05,$5F,$50     ; $5F12 row 02: ...........11.1331.133331.1111111.........11.111..11113311..
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$15,$45,$05,$55,$D4     ; $5F21 row 03: ..........31.3111.131111.11113331111.....1111.11..111111311.
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$15,$00,$05,$55,$54     ; $5F30 row 04: .......3.311.1111.11111.11111111333111...111......111111111.
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$54,$00,$05,$45,$55     ; $5F3F row 05: ......13.111.1111.1111.1111311111113313.111.......111.111111
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$00,$00,$01,$01,$55     ; $5F4E row 06: ....1.11.111.1111.1111.11131111113113311...........1...11111
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$00,$55     ; $5F5D row 07: ...13.11..111.1111.111.11131111131111...1.........11....1111
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$05,$00,$05     ; $5F6C row 08: ...31.111..111.111.111.1111111111111.111.2........11......11
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$05,$00,$00     ; $5F7B row 09: 11.111.1111......11.111.11111113111.1...11........11........
        db      $50,$54,$00,$01,$00,$01,$15,$57,$54,$D8,$14,$00,$04,$00,$00     ; $5F8A row 10: 11..111........1.......1.1111113111.312..11.......1.........
        db      $D4,$00,$00,$00,$51,$54,$55,$55,$55,$C5,$11,$54,$00,$01,$54     ; $5F99 row 11: 311.............11.1111.1111111111113.11.1.1111........1111.
        db      $15,$D4,$00,$00,$00,$01,$41,$15,$55,$50,$14,$41,$55,$54,$00     ; $5FA8 row 12: .111311................11..1.111111111...11.1..11111111.....
        db      $17,$54,$00,$00,$00,$54,$05,$15,$55,$00,$01,$50,$00,$00,$00     ; $5FB7 row 13: .113111.............111...11.1111111.......111..............
        db      $00,$50,$00,$00,$55,$40,$04,$11,$50,$00,$00,$05,$40,$00,$00     ; $5FC6 row 14: ....11..........11111.....1..1.111............111...........
        db      $00,$00,$00,$00,$00,$00,$14,$11,$50,$00,$00,$00,$15,$54,$00     ; $5FD5 row 15: .........................11..1.111...............111111.....
        db      $00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00,$01,$40     ; $5FE4 row 16: ........................11...1.111.....................11...
        db      $00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00,$00     ; $5FF3 row 17: ...................11111....1...11..........................
        db      $00,$00,$00,$00,$00,$00,$01,$40,$45,$11,$17,$D5,$00,$00,$00     ; $6002 row 18: ...........................11...1.11.1.1.1133111............
        db      $00,$00,$00,$00,$00,$00,$15,$00,$15,$45,$FD,$55,$50,$00,$00     ; $6011 row 19: .........................111.....1111.113331111111..........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$15,$55,$05,$54,$00,$00     ; $6020 row 20: .................................111.1111111..11111.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$05,$00,$00     ; $602F row 21: ...................................1.111111111....11........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00     ; $603E row 22: .....................................1111111111111..........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00     ; $604D row 23: ......................................11111111111111........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00     ; $605C row 24: .......................................111111111111.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00     ; $606B row 25: ..........................................1111111...........
        db      $1D,$09,$0F,$24,$00,$00,$00,$00,$00                             ; $607A preserved bytes
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$00,$00,$00,$00,$00,$00,$00 ; $6083
        db      $00,$00,$00,$00,$00,$01,$5F,$55,$50,$00,$00,$00,$00,$00,$00,$00 ; $6093
        db      $00,$00,$00,$00,$05,$F5,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00 ; $60A3
        db      $00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $60B3
        db      $00,$00,$05,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $60C3
        db      $00,$41,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01 ; $60D3
        db      $50,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55 ; $60E3
        db      $05,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$54,$00 ; $60F3
        db      $55,$00,$00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$10,$00,$00,$01 ; $6103
        db      $50,$00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$55,$00,$00,$00,$00 ; $6113
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$55,$00,$00,$00,$00,$00 ; $6123
        db      $03,$35,$15,$45,$54,$55,$55,$FD,$50,$54,$00,$00,$00,$00,$00,$07 ; $6133
        db      $15,$15,$45,$51,$57,$55,$57,$DC,$10,$00,$00,$00,$00,$00,$45,$15 ; $6143
        db      $15,$45,$51,$5D,$55,$75,$F5,$00,$00,$00,$00,$00,$01,$C5,$05,$45 ; $6153
        db      $51,$51,$5D,$55,$D5,$40,$40,$00,$00,$00,$00,$03,$45,$41,$51,$51 ; $6163
        db      $51,$55,$55,$55,$15,$20,$00,$00,$00,$00,$51,$51,$54,$00,$14,$54 ; $6173
        db      $55,$57,$54,$40,$50,$00,$00,$00,$00,$50,$54,$00,$00,$00,$01,$15 ; $6183
        db      $57,$54,$D8,$14,$00,$00,$00,$00,$D4,$00,$00,$00,$50,$04,$15,$55 ; $6193
        db      $55,$C5,$11,$54,$00,$01,$54,$15,$D4,$00,$00,$05,$50,$11,$15,$55 ; $61A3
        db      $50,$14,$41,$55,$54,$00,$17,$54,$00,$00,$00,$00,$41,$15,$55,$00 ; $61B3
        db      $01,$50,$00,$00,$00,$00,$50,$00,$00,$00,$05,$04,$11,$54,$00,$00 ; $61C3
        db      $05,$40,$00,$00,$00,$00,$00,$00,$15,$50,$14,$11,$50,$00,$00,$00 ; $61D3
        db      $05,$54,$00,$00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00 ; $61E3
        db      $01,$40,$00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00 ; $61F3
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$50,$00,$00,$55,$54,$00,$00 ; $6203
        db      $00,$00,$00,$00,$00,$00,$15,$00,$45,$00,$05,$55,$00,$00,$00,$00 ; $6213
        db      $00,$00,$00,$00,$00,$00,$00,$15,$51,$15,$40,$00,$00,$00,$00,$00 ; $6223
        db      $00,$00,$00,$00,$00,$00,$15,$45,$D4,$00,$00,$00,$00,$00,$00,$00 ; $6233
        db      $00,$00,$00,$00,$00,$15,$17,$55,$00,$00,$00,$00,$00,$00,$00,$00 ; $6243
        db      $00,$00,$00,$00,$01,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00 ; $6253
        db      $00,$00,$00,$00,$15,$55,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00 ; $6263
        db      $00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6273
        db      $00,$00,$01,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6283
        db      $00,$00,$05,$55,$40,$00,$00                                     ; $6293 preserved bytes
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_B native 2-bpp image
; 15 bytes/row = 60 pixels, 28 rows; 420 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_03:
        db      $1D,$01,$0F,$1C                                                 ; $629A X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$54,$00     ; $629E row 00: .............................................11111.1111.....
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$55,$45,$5D,$40     ; $62AD row 01: ................111...1111..................11111.1111311...
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$05,$15,$05,$5F,$50     ; $62BC row 02: ...........11.1331.133331.1111111.........11.111..11113311..
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$15,$45,$05,$55,$D4     ; $62CB row 03: ..........31.3111.131111.11113331111.....1111.11..111111311.
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$15,$00,$05,$55,$54     ; $62DA row 04: .......3.311.1111.11111.11111111333111...111......111111111.
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$54,$00,$05,$45,$55     ; $62E9 row 05: ......13.111.1111.1111.1111311111113313.111.......111.111111
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$00,$00,$01,$01,$55     ; $62F8 row 06: ....1.11.111.1111.1111.11131111113113311...........1...11111
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$00,$55     ; $6307 row 07: ...13.11..111.1111.111.11131111131111...1.........11....1111
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$05,$00,$05     ; $6316 row 08: ...31.111..111.111.111.1111111111111.111.2........11......11
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$05,$00,$00     ; $6325 row 09: 11.111.1111......11.111.11111113111.1...11........11........
        db      $50,$54,$00,$00,$00,$01,$15,$57,$54,$D8,$14,$00,$04,$00,$00     ; $6334 row 10: 11..111................1.1111113111.312..11.......1.........
        db      $D4,$00,$00,$00,$50,$04,$15,$55,$55,$C5,$11,$54,$00,$01,$54     ; $6343 row 11: 311.............11....1..111111111113.11.1.1111........1111.
        db      $15,$D4,$00,$00,$05,$50,$11,$15,$55,$50,$14,$41,$55,$54,$00     ; $6352 row 12: .111311...........1111...1.1.111111111...11.1..11111111.....
        db      $17,$54,$00,$00,$00,$00,$41,$15,$55,$00,$01,$50,$00,$00,$00     ; $6361 row 13: .113111.................1..1.1111111.......111..............
        db      $00,$50,$00,$00,$00,$05,$04,$11,$54,$00,$00,$05,$40,$00,$00     ; $6370 row 14: ....11................11..1..1.1111...........111...........
        db      $00,$00,$00,$00,$15,$50,$14,$11,$50,$00,$00,$00,$05,$54,$00     ; $637F row 15: .................11111...11..1.111................11111.....
        db      $00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00,$01,$40     ; $638E row 16: ........................11...1.111.....................11...
        db      $00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00,$00     ; $639D row 17: ...................11111....1...11..........................
        db      $00,$00,$00,$00,$00,$00,$01,$40,$50,$00,$00,$55,$54,$00,$00     ; $63AC row 18: ...........................11...11..........1111111.........
        db      $00,$00,$00,$00,$00,$00,$15,$00,$45,$00,$05,$55,$00,$00,$00     ; $63BB row 19: .........................111....1.11......111111............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$15,$40,$00,$00,$00     ; $63CA row 20: .................................11111.1.1111...............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$45,$D4,$00,$00,$00,$00     ; $63D9 row 21: .................................1111.11311.................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$17,$55,$00,$00,$00,$00     ; $63E8 row 22: .................................111.1131111................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$00,$00,$00     ; $63F7 row 23: ...................................1.111111111..............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00     ; $6406 row 24: .....................................1111111111111..........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00     ; $6415 row 25: ......................................11111111111111........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00     ; $6424 row 26: .......................................111111111111.........
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00     ; $6433 row 27: ..........................................1111111...........
        db      $50                                                             ; $6442 preserved bytes
        db      $81,$50,$81,$80,$80,$70,$80,$60,$81,$60,$81,$80,$80,$70,$80,$70 ; $6443
        db      $81,$70,$81,$D0,$80,$40,$81,$04,$0F,$FF,$42,$64,$4A,$64,$52,$64 ; $6453
        db      $30                                                             ; $6463 preserved bytes

IMAGE_MIRROR_B_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1C
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $12
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_B_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $13
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_B_DIST_THREAD_3:
        rst     $08
        dw      IMAGE_MIRROR_B_DIST_THREAD_1
        dw      IMAGE_MIRROR_B_DIST_THREAD_2
        dw      XT_RETURN

        db      $00,$00,$90,$37,$00,$13,$00                                     ; $64CC preserved bytes
        db      $80,$04,$00,$00,$71,$CE,$FF,$ED,$FF,$8C,$FE,$74,$FF,$00,$00,$56 ; $64D3
        db      $FA,$FF,$F6,$FF,$34,$FF,$AC,$FE,$00,$00,$63,$F9,$FF,$FA,$FF,$D4 ; $64E3
        db      $FE,$FC,$FE,$00,$00,$60,$F4,$FF,$F4,$FF,$E8,$FE,$E8,$FE,$00,$00 ; $64F3
        db      $00,$90,$53,$00,$E8,$FF,$00,$03,$00,$00,$7E,$CD,$FF,$FD,$FF,$E0 ; $6503
        db      $FC,$D8,$FF,$00,$00,$70,$ED,$FF,$F8,$FF,$20,$FD,$D0,$FE,$00,$00 ; $6513
        db      $87,$DE,$FF,$06,$00,$F0,$FC,$88,$00,$00,$00,$00,$90,$EC,$FF,$E3 ; $6523
        db      $FF,$40,$04,$00,$00,$C9,$02,$00,$09,$00,$AC,$00,$0C,$03,$00,$00 ; $6533
        db      $41,$FF,$FF,$B2,$FF,$F0,$FF,$E0,$FC,$00,$00,$D3,$06,$00,$0C,$00 ; $6543
        db      $64,$01,$C8,$02,$00,$00,$33,$04,$00,$F4,$FF,$F8,$00,$0C,$FD,$00 ; $6553
        db      $00,$00,$90,$37,$00,$C2,$FF,$00,$03,$00,$00,$8E,$EA,$FF,$08,$00 ; $6563
        db      $10,$FD,$08,$01,$00,$00,$7E,$E9,$FF,$FF,$FF,$E0,$FC,$D8,$FF,$00 ; $6573
        db      $00,$9D,$E2,$FF,$1A,$00,$A8,$FD,$08,$02,$00,$CC,$64,$02,$65,$63 ; $6583
        db      $65,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D ; $6593
        db      $69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20,$15,$77,$68,$69 ; $65A3
        db      $63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61 ; $65B3
        db      $73,$20,$07,$00,$81,$06,$75,$5D,$06,$F0,$5E,$06,$9A,$62,$05,$F0 ; $65C3
        db      $5E,$0C,$7A,$60,$06,$9A,$62,$0A,$7A,$60,$00,$C8,$65,$F0,$5E,$75 ; $65D3
        db      $5D,$75,$5D,$9A,$62,$94,$65,$AF,$65,$08,$00,$00,$0F,$0F,$0F,$0B ; $65E3
        db      $07,$06                                                         ; $65F3 preserved bytes

IMAGE_MIRROR_B_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF6A
        dw      XT_LIT
        dw      $FFF6
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65E8
        dw      XT_at
        dw      XT_LIT
        dw      $658E
        dw      XT_LIT
        dw      $65EC
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $FFA4
        dw      XT_LIT
        dw      $FFE3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5D75
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_B_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $32
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65E8
        dw      XT_at
        dw      XT_LIT
        dw      $6594
        dw      XT_equal
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_B_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_B_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $5D75
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $65C5
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $645A
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $F6DD
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_B_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $32
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65E0
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      IMAGE_MIRROR_B_DIST_THREAD_3
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $65C5
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $652D
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $5D75
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_B_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $32
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65E4
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      IMAGE_MIRROR_B_DIST_THREAD_3
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $65C5
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $652D
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $5D75
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_B_ACTIONS:
        db      $04                                                             ; $6717 action count
        dw      IMAGE_MIRROR_B_SETUP_ACTION                                     ; $6718 setup action
        dw      IMAGE_MIRROR_B_CORRECT_ACTION                                   ; $671A correct answer
        dw      IMAGE_MIRROR_B_SECOND_ACTION                                    ; $671C second answer
        dw      IMAGE_MIRROR_B_REMAINING_ACTION                                 ; $671E remaining answer

; Rooted by tier slot 2.
IMAGE_MIRROR_B_VFIXED_T2_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ3_IMAGE_MIRROR_B_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 1, 4.
IMAGE_MIRROR_B_V1_T1_4_INIT:
        rst     $08
        dw      XT_1
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ3_IMAGE_MIRROR_B_ACTIONS
        dw      XT_RETURN
        db      $10,$0E,$09,$29,$1A                                             ; $6738
        db      $21,$3C,$00,$01,$50,$00,$00,$00,$00,$00,$00,$00,$15,$40,$00,$00 ; $673D
        db      $00,$00,$00,$00,$00,$56,$A0,$00,$00,$00,$00,$00,$00,$00,$56,$28 ; $674D
        db      $00,$00,$00,$8A,$00,$00,$00,$56,$A8,$00,$00,$02,$A8,$00,$00,$00 ; $675D
        db      $55,$A4,$00,$00,$0A,$00,$00,$00,$00,$15,$A8,$00,$00,$A8,$00,$00 ; $676D
        db      $00,$00,$16,$A0,$00,$0A,$A0,$00,$00,$00,$00,$04,$85,$6A,$AA,$80 ; $677D
        db      $00,$00,$00,$00,$04,$55,$AA,$AA,$00,$00,$00,$00,$00,$14,$56,$A9 ; $678D
        db      $00,$00,$00,$00,$00,$05,$50,$15,$01,$00,$00,$00,$00,$00,$14,$00 ; $679D
        db      $15,$55,$00,$0F,$FF,$F0,$00,$40,$00,$05,$55,$40,$15,$55,$55,$00 ; $67AD
        db      $40,$00,$01,$55,$1F,$FF,$FF,$F5,$C0,$40,$00,$01,$54,$55,$55,$55 ; $67BD
        db      $5D,$D0,$10,$00,$00,$53,$FF,$FF,$FF,$5D,$D0,$04,$00,$00,$45,$55 ; $67CD
        db      $55,$55,$DD,$D0,$00,$00,$00,$47,$FF,$FF,$FD,$DD,$D0,$00,$00,$00 ; $67DD
        db      $05,$55,$55,$5D,$DD,$D0,$00,$00,$00,$05,$7F,$FF,$1D,$DD,$D0,$00 ; $67ED
        db      $00,$00,$01,$55,$54,$1D,$DD,$C0,$00,$00,$00,$00,$77,$70,$0D,$DD ; $67FD
        db      $C0,$00,$00,$00,$03,$77,$74,$0D,$DD,$C0,$00,$00,$00,$03,$77,$74 ; $680D
        db      $01,$DD,$00,$00,$00,$00,$07,$77,$77,$00,$A0,$00,$00,$00,$00,$37 ; $681D
        db      $77,$77,$00,$A0,$00,$00,$00,$00,$37,$77,$77,$00,$A0,$00,$00,$00 ; $682D
        db      $00,$37,$77,$77,$00,$A0,$00,$00,$00,$00,$77,$77,$77,$02,$A8,$00 ; $683D
        db      $00,$00,$00,$77,$77,$77,$00,$28,$00,$00,$00,$00,$77,$77,$74,$00 ; $684D
        db      $0A,$00,$00,$00,$00,$37,$77,$70,$00,$00,$00,$00,$00,$00,$37,$77 ; $685D
        db      $70,$00,$00,$00,$00,$00,$00,$07,$77,$00,$00,$00,$00,$00,$00,$00 ; $686D
        db      $02,$74,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00 ; $687D
        db      $00,$00,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00,$00,$00 ; $688D
        db      $00,$00,$00,$00,$2A,$80,$00,$00,$00,$00,$00,$00,$00,$02,$A8,$00 ; $689D
        db      $00,$00,$00,$0E,$0E,$08,$29,$1A,$21,$3C,$00,$01,$50,$00,$00,$00 ; $68AD
        db      $00,$00,$00,$15,$40,$00,$00,$00,$00,$00,$00,$56,$A0,$00,$00,$00 ; $68BD
        db      $00,$00,$00,$56,$28,$00,$00,$00,$00,$00,$00,$56,$A8,$00,$00,$00 ; $68CD
        db      $00,$00,$00,$55,$A4,$00,$00,$00,$80,$00,$00,$15,$A8,$00,$00,$0A ; $68DD
        db      $80,$00,$00,$12,$80,$00,$00,$AA,$AA,$00,$00,$11,$15,$40,$0A,$A0 ; $68ED
        db      $00,$00,$00,$11,$5A,$AA,$AA,$80,$00,$00,$00,$51,$6A,$AA,$A8,$00 ; $68FD
        db      $00,$00,$01,$41,$50,$00,$00,$00,$00,$00,$14,$01,$55,$50,$00,$FF ; $690D
        db      $FF,$00,$10,$00,$55,$54,$01,$55,$55,$50,$40,$00,$15,$51,$FF,$FF ; $691D
        db      $FF,$5C,$40,$00,$15,$45,$55,$55,$55,$DD,$40,$00,$15,$3F,$FF,$FF ; $692D
        db      $F5,$DD,$10,$00,$04,$55,$55,$55,$5D,$DD,$04,$00,$04,$7F,$FF,$FF ; $693D
        db      $DD,$DD,$00,$00,$00,$55,$55,$55,$DD,$DD,$00,$00,$00,$57,$FF,$F1 ; $694D
        db      $DD,$DD,$00,$00,$00,$15,$55,$41,$DD,$DC,$00,$00,$00,$07,$77,$00 ; $695D
        db      $DD,$DC,$00,$00,$00,$37,$77,$40,$DD,$DC,$00,$00,$00,$37,$77,$40 ; $696D
        db      $1D,$D0,$00,$00,$00,$77,$77,$70,$0A,$00,$00,$00,$03,$77,$77,$70 ; $697D
        db      $0A,$00,$00,$00,$03,$77,$77,$70,$0A,$00,$00,$00,$03,$77,$77,$70 ; $698D
        db      $0A,$00,$00,$00,$07,$77,$77,$70,$2A,$80,$00,$00,$07,$77,$77,$70 ; $699D
        db      $02,$80,$00,$00,$07,$77,$77,$40,$00,$A0,$00,$00,$03,$77,$77,$00 ; $69AD
        db      $00,$00,$00,$00,$03,$77,$77,$00,$00,$00,$00,$00,$00,$77,$70,$00 ; $69BD
        db      $00,$00,$00,$00,$00,$27,$40,$00,$00,$00,$00,$00,$00,$28,$00,$00 ; $69CD
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00 ; $69DD
        db      $00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$2A,$80,$00 ; $69ED
        db      $00,$00,$11,$0E,$0C,$29,$1A,$21,$3C,$00,$00,$00,$40,$00,$00,$00 ; $69FD
        db      $00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00 ; $6A0D
        db      $00,$00,$00,$56,$90,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$56 ; $6A1D
        db      $28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$56,$A8,$00,$00,$20 ; $6A2D
        db      $A0,$00,$00,$00,$00,$00,$00,$55,$A4,$00,$00,$2A,$80,$00,$00,$00 ; $6A3D
        db      $00,$00,$00,$15,$A8,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$50 ; $6A4D
        db      $A0,$00,$2A,$80,$00,$00,$00,$00,$00,$00,$01,$01,$56,$AA,$A8,$00 ; $6A5D
        db      $00,$00,$00,$00,$00,$01,$54,$01,$6A,$AA,$80,$00,$00,$00,$00,$00 ; $6A6D
        db      $00,$15,$00,$01,$6A,$80,$00,$00,$00,$00,$00,$00,$00,$10,$00,$01 ; $6A7D
        db      $50,$00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$01,$55,$50,$00,$FF ; $6A8D
        db      $FC,$0F,$FC,$00,$08,$40,$00,$01,$55,$50,$05,$55,$55,$55,$55,$00 ; $6A9D
        db      $02,$40,$00,$00,$55,$47,$FF,$FF,$FD,$FF,$FF,$F0,$2A,$50,$00,$00 ; $6AAD
        db      $55,$15,$55,$55,$55,$55,$55,$56,$A8,$10,$00,$00,$54,$FF,$FF,$FF ; $6ABD
        db      $DF,$FF,$FF,$FE,$A0,$00,$00,$00,$11,$55,$55,$55,$55,$55,$55,$50 ; $6ACD
        db      $A0,$00,$00,$00,$11,$FF,$FF,$FF,$7F,$FF,$FF,$F0,$00,$00,$00,$00 ; $6ADD
        db      $01,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$01,$5F,$FF,$F4 ; $6AED
        db      $0F,$FF,$FF,$C0,$00,$00,$00,$00,$00,$55,$55,$00,$01,$55,$55,$00 ; $6AFD
        db      $00,$00,$00,$00,$00,$1D,$DC,$00,$00,$0F,$F0,$00,$00,$00,$00,$00 ; $6B0D
        db      $00,$DD,$DD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$DD,$DD,$00 ; $6B1D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$DD,$DD,$C0,$00,$00,$00,$00 ; $6B2D
        db      $00,$00,$00,$00,$0D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00 ; $6B3D
        db      $0D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DD,$C0 ; $6B4D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$1D,$DD,$DD,$C0,$00,$00,$00,$00 ; $6B5D
        db      $00,$00,$00,$00,$1D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00 ; $6B6D
        db      $1D,$DD,$DD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DC,$00 ; $6B7D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DC,$00,$00,$00,$00,$00 ; $6B8D
        db      $00,$00,$00,$00,$01,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6B9D
        db      $00,$9D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A0,$00,$00 ; $6BAD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00 ; $6BBD
        db      $00,$00,$00,$00,$0A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6BCD
        db      $0A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00 ; $6BDD
        db      $00,$00,$00,$00,$00,$0B,$16,$0A,$08,$1F,$2D,$3A,$00,$00,$00,$00 ; $6BED
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40 ; $6BFD
        db      $00,$00,$00,$00,$00,$00,$2A,$00,$55,$40,$3F,$00,$00,$00,$00,$00 ; $6C0D
        db      $AA,$80,$55,$40,$FF,$C0,$00,$00,$00,$00,$AA,$80,$15,$00,$FF,$C0 ; $6C1D
        db      $00,$00,$00,$00,$AA,$80,$00,$00,$FF,$C0,$00,$00,$00,$00,$2A,$00 ; $6C2D
        db      $00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$23,$07,$16 ; $6C3D
        db      $1F,$2A,$3D,$00,$00,$54,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00 ; $6C4D
        db      $00,$00,$01,$55,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00,$00 ; $6C5D
        db      $00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6C6D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6C7D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6C8D
        db      $2A,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$AA,$80 ; $6C9D
        db      $00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$2A,$00,$00,$00 ; $6CAD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03 ; $6CBD
        db      $F0,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0F,$FC,$00 ; $6CCD
        db      $00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$03,$F0,$07,$1D,$0A ; $6CDD
        db      $1D,$1F,$2A,$3D,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40 ; $6CED
        db      $00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00 ; $6CFD
        db      $00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00 ; $6D0D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D1D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D2D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D3D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D4D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D5D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6D6D
        db      $00,$00,$00,$02,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00 ; $6D7D
        db      $00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00 ; $6D8D
        db      $00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00 ; $6D9D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6DAD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6DBD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6DCD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$00,$00,$00 ; $6DDD
        db      $00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00 ; $6DED
        db      $FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00 ; $6DFD
        db      $00,$00,$00,$00,$3F,$00,$0B,$16,$0A,$08,$1D,$2A,$3F,$00,$00,$00 ; $6E0D
        db      $00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55 ; $6E1D
        db      $40,$00,$00,$00,$00,$00,$00,$2A,$00,$55,$40,$3F,$00,$00,$00,$00 ; $6E2D
        db      $00,$AA,$80,$55,$40,$FF,$C0,$00,$00,$00,$00,$AA,$80,$15,$00,$FF ; $6E3D
        db      $C0,$00,$00,$00,$00,$AA,$80,$00,$00,$FF,$C0,$00,$00,$00,$00,$2A ; $6E4D
        db      $00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$23,$07 ; $6E5D
        db      $16,$1D,$2F,$3A,$00,$00,$54,$00,$00,$00,$00,$00,$01,$55,$00,$00 ; $6E6D
        db      $00,$00,$00,$01,$55,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00 ; $6E7D
        db      $00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6E8D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6E9D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6EAD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$AA ; $6EBD
        db      $80,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$AA,$80,$00 ; $6ECD
        db      $00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6EDD
        db      $03,$F0,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0F,$FC ; $6EED
        db      $00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$03,$F0,$08,$1D ; $6EFD
        db      $0A,$1D,$1D,$2F,$3A,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55 ; $6F0D
        db      $40,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00 ; $6F1D
        db      $00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$15,$00,$00 ; $6F2D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F3D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F4D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F5D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F6D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F7D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6F8D
        db      $00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA ; $6F9D
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00 ; $6FAD
        db      $00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00 ; $6FBD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6FCD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6FDD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6FED
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$C0,$00 ; $6FFD
        db      $00,$00,$00,$00,$00,$00,$00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00 ; $700D
        db      $00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$F0,$00,$00,$00 ; $701D
        db      $00,$00,$00,$00,$00,$0F,$C0,$0B,$19,$09,$0B,$1A,$2F,$3D,$00,$00 ; $702D
        db      $00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$01,$55 ; $703D
        db      $00,$00,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00,$00,$00,$00 ; $704D
        db      $01,$55,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00 ; $705D
        db      $00,$A8,$00,$00,$3F,$00,$00,$00,$00,$02,$AA,$00,$00,$FF,$C0,$00 ; $706D
        db      $00,$00,$02,$AA,$00,$00,$FF,$C0,$00,$00,$00,$02,$AA,$00,$00,$FF ; $707D
        db      $C0,$00,$00,$00,$00,$A8,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00 ; $708D
        db      $00,$02,$22,$08,$14,$1A,$2D,$3F,$00,$00,$05,$40,$00,$00,$00,$00 ; $709D
        db      $00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$15,$50,$00,$00,$00,$00 ; $70AD
        db      $00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00 ; $70BD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $70CD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $70DD
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00 ; $70ED
        db      $AA,$80,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00 ; $70FD
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $710D
        db      $00,$00,$00,$00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$FF,$C0 ; $711D
        db      $00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$C0 ; $712D
        db      $00,$00,$00,$00,$00,$00,$3F,$00,$09,$1C,$0A,$1C,$1A,$2D,$3F,$15 ; $713D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00 ; $714D
        db      $00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00 ; $715D
        db      $00,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00 ; $716D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $717D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $718D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $719D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $71AD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $71BD
        db      $00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA ; $71CD
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00 ; $71DD
        db      $00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00 ; $71ED
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $71FD
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $720D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $721D
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$F0,$00 ; $722D
        db      $00,$00,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$00,$00 ; $723D
        db      $00,$0F,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00 ; $724D
        db      $00,$00,$00,$00,$00,$03,$F0,$7E,$00,$5E,$00,$5E,$00,$7E,$00,$66 ; $725D
        db      $00,$BD,$00,$BD,$00,$66,$00,$3E,$00,$2E,$00,$2E,$00,$3E,$00     ; $726D preserved bytes

JUGGLER_MEMORY_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F5
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F4
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $36
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
JUGGLER_MEMORY_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2F5
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $7264
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F5
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $726C
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F5
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $7274
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LIT
        dw      $F2F4
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_1_C_1
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
JUGGLER_MEMORY_CORRECT_LOOP_1_C_1:
        dw      XT_LIT
        dw      $F2F4
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_equal
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_1_C_2
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
JUGGLER_MEMORY_CORRECT_LOOP_1_C_2:
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F5
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F5
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F4
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

JUGGLER_MEMORY_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F3
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F2
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $36
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
JUGGLER_MEMORY_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2F3
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $7264
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F3
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $726C
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F3
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $7274
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LIT
        dw      $F2F2
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_2_C_1
        dw      XT_LITbyte
        db      $0F
        dw      XT_LITbyte
        db      $0F
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
JUGGLER_MEMORY_CORRECT_LOOP_2_C_1:
        dw      XT_LIT
        dw      $F2F2
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_equal
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_2_C_2
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
JUGGLER_MEMORY_CORRECT_LOOP_2_C_2:
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F3
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F3
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F2
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      JUGGLER_MEMORY_CORRECT_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

JUGGLER_MEMORY_CORRECT_THREAD:
        rst     $08
        dw      JUGGLER_MEMORY_CORRECT_LOOP_1
        dw      JUGGLER_MEMORY_CORRECT_LOOP_2
        dw      XT_RETURN

        db      $00,$00,$90,$B0,$FF,$C4                                         ; $7407 preserved bytes
        db      $FF,$00,$00,$00,$00,$00,$90,$00,$00,$C4,$FF,$00,$00,$00,$00,$00 ; $740D
        db      $90,$50,$00,$C4,$FF,$00,$00,$00,$07,$74,$11,$74,$1B,$74,$0D,$07 ; $741D
        db      $07,$00,$00,$0C,$0D,$07,$07,$0D,$07,$07,$0F,$03,$07,$00,$0F,$00 ; $742D
        db      $04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08,$00,$06,$03 ; $743D
        db      $00,$81,$08,$38,$67,$08,$B0,$68,$08,$FF,$69,$00,$4F,$74,$09,$00 ; $744D
        db      $81,$08,$F2,$6B,$08,$49,$6C,$08,$EA,$6C,$08,$13,$6E,$08,$6A,$6E ; $745D
        db      $08,$0B,$6F,$08,$34,$70,$08,$9E,$70,$08,$45,$71,$00,$5E,$74,$0A ; $746D
        db      $79,$FF,$B5,$FF,$F1,$FF,$2D,$00,$69,$00,$7E,$FF,$BA,$FF,$F6,$FF ; $747D
        db      $32,$00,$6E,$00,$07,$88,$FF,$D3,$FF,$2B,$00,$78,$00,$B0,$FF,$00 ; $748D
        db      $00,$50,$00,$06,$B5,$FF,$2D,$00,$BA,$FF,$32,$00,$7E,$FF,$6E,$00 ; $749D
        db      $05,$7B,$FF,$B5,$FF,$BA,$FF,$36,$00,$69,$00,$06,$6E,$00,$7E,$FF ; $74AD
        db      $F6,$FF,$F1,$FF,$2D,$00,$B5,$FF,$08,$B5,$FF,$2D,$00,$F1,$FF,$F6 ; $74BD
        db      $FF,$32,$00,$BA,$FF,$7E,$FF,$6E,$00,$07,$00,$07,$00,$07,$00,$07 ; $74CD
        db      $00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF,$07,$00,$07 ; $74DD
        db      $00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$07,$00,$07,$00,$BA ; $74ED
        db      $FF,$BA,$FF,$E2,$FF,$E2,$FF,$EE,$FF,$BA,$FF,$07,$00,$BA,$FF,$EE ; $74FD
        db      $FF,$E2,$FF,$E2,$FF,$BA,$FF,$07,$00,$07,$00,$07,$00,$07,$00,$07 ; $750D
        db      $00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$E2,$FF,$E2,$FF,$09,$88,$FF ; $751D
        db      $D3,$FF,$2B,$00,$78,$00,$7E,$FF,$BA,$FF,$F6,$FF,$32,$00,$6E,$00 ; $752D
        db      $07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF ; $753D
        db      $BA,$FF,$38,$67,$38,$67,$FF,$69,$FF,$69,$38,$67,$FF,$69,$38,$67 ; $754D
        db      $FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67,$FF,$69,$38,$67,$FF,$69 ; $755D
        db      $FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67,$F2,$6B,$F2,$6B,$49,$6C ; $756D
        db      $EA,$6C,$F2,$6B,$EA,$6C,$F2,$6B,$EA,$6C,$49,$6C,$49,$6C,$02,$33 ; $757D
        db      $30,$02,$31,$38,$02,$32,$31,$02,$32,$37,$02,$31,$35,$02,$31,$32 ; $758D
        db      $02,$32,$34,$01,$33,$01,$34,$01,$35,$02,$31,$30,$01,$36,$01,$37 ; $759D
        db      $01,$38,$01,$39,$23,$77,$68,$61,$74,$20,$77,$61,$73,$20,$74,$68 ; $75AD
        db      $65,$20,$74,$6F,$74,$61,$6C,$20,$6E,$75,$6D,$62,$65,$72,$20,$6F ; $75BD
        db      $66,$20,$62,$61,$6C,$6C,$73,$3F,$21,$68,$6F,$77,$20,$6D,$61,$6E ; $75CD
        db      $79,$20,$72,$65,$64,$20,$62,$61,$6C,$6C,$73,$20,$64,$69,$64,$20 ; $75DD
        db      $79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$27,$68,$6F,$77,$20,$6D ; $75ED
        db      $61,$6E,$79,$20,$6A,$75,$67,$67,$6C,$65,$72,$73,$20,$68,$61,$64 ; $75FD
        db      $20,$74,$68,$65,$69,$72,$20,$66,$6F,$6F,$74,$20,$6F,$75,$74,$20 ; $760D
        db      $3F,$20,$12,$73,$74,$75,$64,$79,$20,$74,$68,$69,$73,$20,$70,$69 ; $761D
        db      $63,$74,$75,$72,$65,$8B,$75,$91,$75,$9D,$75,$94,$75,$8E,$75,$97 ; $762D
        db      $75,$8E,$75,$A4,$75,$A9,$75,$A9,$75,$A0,$75,$A2,$75,$AD,$75,$A9 ; $763D
        db      $75,$A6,$75,$AF,$75,$8E,$75,$8E,$75,$8B,$75,$8B,$75,$9A,$75,$8E ; $764D
        db      $75,$97,$75,$A2,$75,$AB,$75,$A4,$75,$A4,$75,$A4,$75,$A9,$75,$A4 ; $765D
        db      $75,$AD,$75,$A6,$75,$91,$75,$8B,$75,$8E,$75,$9D,$75,$97,$75,$9A ; $766D
        db      $75,$91,$75,$A9,$75,$A4,$75,$A2,$75,$A9,$75,$AB,$75,$AB,$75,$AF ; $767D
        db      $75,$AF,$75,$9A,$75,$7C,$74,$91,$74,$C5,$74,$2A,$75,$A0,$74,$AD ; $768D
        db      $74,$B8,$74,$7C,$74,$2A,$75,$7C,$74,$91,$74,$B8,$74,$C5,$74,$A0 ; $769D
        db      $74,$7C,$74,$2A,$75,$D6,$74,$EA,$74,$1A,$75,$3D,$75,$F8,$74,$04 ; $76AD
        db      $75,$0E,$75,$D6,$74,$3D,$75,$D6,$74,$EA,$74,$0E,$75,$1A,$75,$F8 ; $76BD
        db      $74,$D6,$74,$3D,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$4F ; $76CD
        db      $75,$4F,$75,$4F,$75,$63,$75,$63,$75,$4F,$75,$63,$75,$4F,$75,$4F ; $76DD
        db      $75,$4F,$75,$4F,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77 ; $76ED
        db      $75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77 ; $76FD
        db      $75,$77,$75,$77,$75,$B1,$75,$B1,$75,$B1,$75,$B1,$75,$B1,$75,$B1 ; $770D
        db      $75,$B1,$75,$F7,$75,$F7,$75,$F7,$75,$F7,$75,$F7,$75,$D5,$75,$D5 ; $771D
        db      $75,$D5,$75,$D5,$75,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$4C,$74 ; $772D
        db      $B4,$1C,$12,$01,$3C,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD ; $773D
        db      $00,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$5B,$74,$B4,$1C,$12,$01 ; $774D
        db      $3C,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD,$00,$02,$32,$77 ; $775D
        db      $4E,$77,$CF,$4C,$01,$09,$01,$F1,$F2,$53,$01,$A6,$01,$5A,$01,$4C ; $776D
        db      $01,$FD,$00,$CF,$A8,$1E,$F7,$2C,$25,$01,$92,$76,$4C,$01,$53,$01 ; $777D
        db      $09,$01,$F1,$F2,$32,$05,$09,$01,$F1,$F2,$44,$05,$F7,$2C,$25,$01 ; $778D
        db      $92,$76,$4C,$01,$95,$01,$09,$01,$F1,$F2,$53,$01,$A6,$01,$5A,$01 ; $779D
        db      $4C,$01,$24,$1D,$F7,$2C,$25,$01,$B2,$76,$6F,$77,$3C,$1D,$09,$01 ; $77AD
        db      $6A,$77,$BB,$22,$F7,$15,$F7,$2C,$25,$01,$D2,$76,$6F,$77,$F2,$2C ; $77BD
        db      $F7,$2C,$25,$01,$F2,$76,$6F,$77,$F2,$2C,$09,$01,$F1,$F2,$53,$01 ; $77CD
        db      $DE,$01,$EA,$03,$93,$77,$37,$23,$FD,$00                         ; $77DD preserved bytes

JUGGLER_MEMORY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFC4
        dw      XT_LIT
        dw      $FFDF
        dw      XT_LIT
        dw      $761F
        dw      XT_LIT
        dw      $7425
        dw      XT_LIT
        dw      $742B
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $7434
        dw      CFG0_XT_LOAD_PRESENTATION_TABLE
        dw      XT_LIT
        dw      $83F2
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7780
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FF9C
        dw      XT_LITbyte
        db      $0F
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7712
        dw      XT_at
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LIT
        dw      $F6DD
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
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

JUGGLER_MEMORY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $04
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $4E
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7632
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $1C
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      JUGGLER_MEMORY_CORRECT_THREAD
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_LIT
        dw      $776A
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $776A
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

JUGGLER_MEMORY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $04
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $4E
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7652
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $07
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

JUGGLER_MEMORY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $04
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $4E
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7672
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $07
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

JUGGLER_MEMORY_ACTIONS:
        db      $04                                                             ; $7934 action count
        dw      JUGGLER_MEMORY_SETUP_ACTION                                     ; $7935 setup action
        dw      JUGGLER_MEMORY_CORRECT_ACTION                                   ; $7937 correct answer
        dw      JUGGLER_MEMORY_SECOND_ACTION                                    ; $7939 second answer
        dw      JUGGLER_MEMORY_REMAINING_ACTION                                 ; $793B remaining answer

; Rooted by tier slot 1.
JUGGLER_MEMORY_V4_6_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ3_JUGGLER_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
JUGGLER_MEMORY_V0_3_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ3_JUGGLER_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
JUGGLER_MEMORY_V12_15_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0C
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ3_JUGGLER_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
JUGGLER_MEMORY_V7_11_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $07
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ3_JUGGLER_MEMORY_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01                                                             ; $7984 initializer count
        dw      COMPLETE_FIGURE_A_T0_4_INIT                                     ; $7985 entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02                                                             ; $7987 initializer count
        dw      JUGGLER_MEMORY_V4_6_T1_INIT                                     ; $7988 entry 0
        dw      IMAGE_MIRROR_B_V1_T1_4_INIT                                     ; $798A entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02                                                             ; $798C initializer count
        dw      IMAGE_MIRROR_A_V0_3_T2_6_INIT                                   ; $798D entry 0
        dw      IMAGE_MIRROR_B_VFIXED_T2_INIT                                   ; $798F entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01                                                             ; $7991 initializer count
        dw      JUGGLER_MEMORY_V0_3_T3_INIT                                     ; $7992 entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02                                                             ; $7994 initializer count
        dw      COMPLETE_FIGURE_A_T0_4_INIT                                     ; $7995 entry 0
        dw      IMAGE_MIRROR_B_V1_T1_4_INIT                                     ; $7997 entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01                                                             ; $7999 initializer count
        dw      JUGGLER_MEMORY_V12_15_T5_INIT                                   ; $799A entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01                                                             ; $799C initializer count
        dw      IMAGE_MIRROR_A_V0_3_T2_6_INIT                                   ; $799D entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01                                                             ; $799F initializer count
        dw      JUGGLER_MEMORY_V7_11_T7_INIT                                    ; $79A0 entry 0

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $79A2 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $79A4 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $79A6 tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $79A8 tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $79AA tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $79AC tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $79AE tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $79B0 tier 7
        db      $F2,$2C,$02,$23,$F7,$15,$F3,$1D,$56,$79,$09,$01,$B2,$6C,$F2,$2C ; $79B2
        db      $91,$73,$12,$01,$32,$DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37,$23,$12 ; $79C2
        db      $01,$14,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$F7 ; $79D2
        db      $15,$09,$01,$D6,$FF,$12,$01,$09,$61,$8C,$F7,$2C,$25,$01,$23,$78 ; $79E2
        db      $4C,$01,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$56,$79,$09,$01,$B2,$6C ; $79F2
        db      $F2,$2C,$91,$73,$12,$01,$32,$DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37 ; $7A02
        db      $23,$12,$01,$14,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$04,$F2,$78,$64 ; $7A12
        db      $79,$9A,$79,$DC,$79,$CF,$12,$01,$08,$32,$1B,$09,$01,$E9,$F6,$32 ; $7A22
        db      $05,$09,$01,$1E,$7A,$FD,$00,$CF,$12,$01,$08,$32,$1B,$12,$01,$08 ; $7A32
        db      $5A,$01,$09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A,$FD,$00,$CF,$12 ; $7A42
        db      $01,$08,$32,$1B,$12,$01,$10,$5A,$01,$09,$01,$E9,$F6,$32,$05,$09 ; $7A52
        db      $01,$1E,$7A,$FD,$00,$CF,$12,$01,$08,$32,$1B,$12,$01,$18,$5A,$01 ; $7A62
        db      $09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A,$FD,$00,$00,$00,$90,$2D ; $7A72
        db      $00,$14,$00,$00,$02,$00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00 ; $7A82
        db      $00,$00,$40,$00,$00,$DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$5F ; $7A92
        db      $00,$EE,$FF,$00,$01,$00,$00,$80,$6A,$FF,$00,$00,$18,$FC,$00,$00 ; $7AA2
        db      $00,$00,$00,$90,$2D,$00,$CC,$FF,$00,$02,$00,$00,$80,$9C,$FF,$00 ; $7AB2
        db      $00,$18,$FC,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$E8,$03,$00,$00 ; $7AC2
        db      $00,$00,$00,$90,$D3,$FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$AE ; $7AD2
        db      $FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03 ; $7AE2
        db      $00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18,$FC,$00,$7E,$7A,$9E,$7A ; $7AF2
        db      $B3,$7A,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20 ; $7B02
        db      $6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20,$3F,$18,$77 ; $7B12
        db      $68,$69,$63,$68,$20,$74,$77,$6F,$20,$61,$72,$65,$20,$74,$68,$65 ; $7B22
        db      $20,$73,$61,$6D,$65,$20,$3F,$0A,$02,$02,$00,$06,$09,$0D,$08,$05 ; $7B32
        db      $02,$00,$81,$03,$B2,$6C,$03,$C0,$67,$00,$45,$7B,$0C,$00,$89,$00 ; $7B42
        db      $0A,$71,$69,$00,$0A,$C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00 ; $7B52
        db      $0A,$71,$69,$00,$0A,$C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00 ; $7B62
        db      $0A,$01,$6B,$00,$0A,$6E,$6E,$00,$0A,$B2,$6C,$40,$0A,$6E,$6E,$00 ; $7B72
        db      $00,$51,$7B,$04,$7B,$20,$7B,$04,$7B,$20,$7B,$00,$40,$40,$00,$CF ; $7B82
        db      $99,$15,$09,$01,$7E,$FF,$12,$01,$16,$F7,$2C,$25,$01,$85,$7B,$4C ; $7B92
        db      $01,$09,$01,$FE,$7A,$09,$01,$39,$7B,$37,$8C,$F7,$2C,$1A,$01,$8D ; $7BA2
        db      $7B,$53,$01,$03,$1F,$09,$01,$97,$FF,$09,$01,$EE,$FF,$54,$1D,$09 ; $7BB2
        db      $01,$B2,$6C,$F2,$2C,$F6,$1E,$02,$23,$F7,$15,$50,$8C,$FD,$00,$CF ; $7BC2
        db      $99,$15,$4F,$8B,$12,$01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$12 ; $7BD2
        db      $01,$02,$08,$02,$EA,$03,$EC,$7B,$CF,$1E,$09,$01,$B2,$6C,$F2,$2C ; $7BE2
        db      $02,$23,$F7,$15,$F3,$1D,$09,$01,$42,$7B,$B4,$1C,$37,$23,$D3,$74 ; $7BF2
        db      $E7,$15,$34,$1E,$F6,$1E,$E0,$1D,$09,$01,$4E,$7B,$B4,$1C,$09,$01 ; $7C02
        db      $73,$00,$DF,$1B,$E9,$19,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$12 ; $7C12
        db      $01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03 ; $7C22
        db      $36,$7C,$CF,$1E,$09,$01,$B2,$6C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D ; $7C32
        db      $37,$23,$5F,$74,$CF,$1E,$34,$1E,$12,$01,$1E,$DF,$1B,$2C,$1A,$09 ; $7C42
        db      $01,$D3,$7A,$D4,$24,$E9,$1E,$34,$1E,$37,$23,$50,$8C,$FD,$00,$CF ; $7C52
        db      $99,$15,$12,$8C,$12,$01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$30 ; $7C62
        db      $01,$1C,$02,$EA,$03,$7B,$7C,$CF,$1E,$09,$01,$2A,$70,$F2,$2C,$02 ; $7C72
        db      $23,$F7,$15,$F3,$1D,$37,$23,$5F,$74,$CF,$1E,$34,$1E,$12,$01,$1E ; $7C82
        db      $DF,$1B,$2C,$1A,$09,$01,$D3,$7A,$D4,$24,$E9,$1E,$34,$1E,$37,$23 ; $7C92
        db      $50,$8C,$FD,$00,$04,$91,$7B,$D1,$7B,$1C,$7C,$61,$7C,$CF,$12,$01 ; $7CA2
        db      $04,$32,$1B,$09,$01,$E9,$F6,$32,$05,$09,$01,$A6,$7C,$FD,$00,$03 ; $7CB2
        db      $3A,$5C,$AE,$67,$7E,$58,$03,$4E,$5C,$90,$58,$AF,$7C,$02,$67,$5C ; $7CC2
        db      $27,$7A,$04,$B2,$5C,$AE,$67,$A7,$58,$39,$7A,$02,$80,$5C,$AF,$7C ; $7CD2
        db      $03,$99,$5C,$BE,$58,$50,$7A,$03,$B2,$5C,$AF,$7C,$67,$7A,$03,$B2 ; $7CE2
        db      $5C,$BE,$58,$67,$7A,$C1,$7C,$C8,$7C,$CF,$7C,$D4,$7C,$DD,$7C,$E2 ; $7CF2
        db      $7C,$E9,$7C,$F0,$7C,$06,$A4,$79,$04,$6F,$7B,$00,$07,$7D,$0F,$07 ; $7D02
        db      $00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73 ; $7D12
        db      $20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67 ; $7D22
        db      $65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20 ; $7D32
        db      $73,$61,$6D,$65,$20,$61,$73,$3F,$19,$7D,$34,$7D,$19,$7D,$34,$7D ; $7D42
        db      $00,$40,$40,$00,$CF,$99,$15,$09,$01,$B0,$FF,$12,$01,$17,$F7,$2C ; $7D52
        db      $25,$01,$4A,$7D,$4C,$01,$09,$01,$FE,$7C,$09,$01,$10,$7D,$17,$8C ; $7D62
        db      $F7,$2C,$1A,$01,$52,$7D,$53,$01,$03,$1F,$A8,$1E,$12,$01,$5C,$09 ; $7D72
        db      $01,$F3,$FF,$54,$1D,$09,$01,$04,$7D,$B4,$1C,$12,$01,$02,$2F,$1F ; $7D82
        db      $12,$01,$28,$DF,$1B,$E9,$19,$02,$23,$F7,$15,$30,$8C,$FD,$00,$CF ; $7D92
        db      $99,$15,$2F,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12 ; $7DA2
        db      $01,$02,$08,$02,$EA,$03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79,$F2,$2C ; $7DB2
        db      $02,$23,$F7,$15,$F3,$1D,$37,$23,$E0,$1D,$12,$01,$14,$DF,$1B,$2C ; $7DC2
        db      $1A,$09,$01,$04,$7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19,$12,$01 ; $7DD2
        db      $0F,$DF,$1B,$2C,$1A,$30,$8C,$FD,$00,$CF,$99,$15,$5B,$8B,$09,$01 ; $7DE2
        db      $C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$09 ; $7DF2
        db      $7E,$E9,$1E,$E2,$03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02 ; $7E02
        db      $23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E ; $7E12
        db      $30,$8C,$FD,$00,$CF,$99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05 ; $7E22
        db      $41,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2 ; $7E32
        db      $03,$47,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3 ; $7E42
        db      $1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF ; $7E52
        db      $1B,$2C,$1A,$30,$8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E ; $7E62
        db      $CF,$12,$01,$04,$32,$1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E ; $7E72
        db      $6E,$72,$7E,$02,$B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03 ; $7E82
        db      $F3,$6E,$7C,$54,$29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F ; $7E92
        db      $29,$68,$02,$4D,$6F,$29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF ; $7EA2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EB2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F02
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F12
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F22
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F32
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F42
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F52
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F62
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F72
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F82
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F92
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE2
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; $7FF2
