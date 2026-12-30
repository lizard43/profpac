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
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer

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
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_01:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78
        db      $B5,$55,$60,$00,$00,$00,$95,$55,$78
        db      $B5,$7F,$E2,$AA,$AA,$A8,$BF,$F5,$78
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78
        db      $AA,$AA,$A2,$55,$55,$58,$95,$55,$78
        db      $00,$00,$02,$55,$55,$58,$95,$55,$78
        db      $AA,$AA,$AA,$55,$55,$58,$95,$55,$78
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$7F,$FF,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$55,$56,$AA,$AA,$A8,$95,$55,$78
        db      $B5,$55,$56,$00,$00,$00,$95,$55,$78
        db      $B5,$55,$56,$2A,$AA,$AA,$95,$55,$78
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78
        db      $B5,$7F,$FE,$2F,$FF,$FF,$FF,$F5,$78
        db      $B5,$55,$56,$25,$55,$55,$55,$55,$78
        db      $B5,$55,$56,$25,$55,$55,$55,$55,$78
        db      $BF,$FF,$FE,$2F,$FF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$2A,$AA,$AA,$AA,$AA,$A8
        db      $11,$0C,$09,$19,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_02:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78
        db      $B5,$7F,$E2,$AA,$AA,$A8,$BF,$F5,$78
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$7F,$E2,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$55,$62,$55,$55,$58,$95,$55,$78
        db      $AA,$AA,$A2,$55,$55,$58,$95,$55,$78
        db      $00,$00,$02,$FF,$FF,$F8,$BF,$F5,$78
        db      $AA,$AA,$AA,$FF,$FF,$F8,$BF,$F5,$78
        db      $B5,$55,$55,$55,$55,$58,$95,$55,$78
        db      $B5,$55,$55,$5A,$AA,$A8,$95,$55,$78
        db      $B5,$7F,$FF,$F8,$00,$00,$BF,$F5,$78
        db      $B5,$7F,$FF,$F8,$AA,$AA,$BF,$F5,$78
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78
        db      $BF,$FF,$FF,$F8,$BF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$A8,$AA,$AA,$AA,$AA,$A8
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_03:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78
        db      $B5,$55,$6A,$AA,$AA,$AA,$AA,$95,$78
        db      $B5,$55,$60,$00,$00,$00,$00,$95,$78
        db      $B5,$7F,$E2,$AA,$AA,$AA,$A8,$B5,$78
        db      $B5,$7F,$E2,$FF,$FF,$FF,$F8,$B5,$78
        db      $B5,$7F,$E2,$FF,$FF,$FF,$F8,$B5,$78
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78
        db      $B5,$55,$62,$55,$55,$55,$58,$95,$78
        db      $AA,$AA,$A2,$FF,$FF,$FF,$F8,$B5,$78
        db      $00,$00,$02,$FF,$FF,$FF,$F8,$B5,$78
        db      $AA,$AA,$AA,$FF,$FF,$FF,$F8,$B5,$78
        db      $B5,$7F,$FF,$FF,$FF,$FF,$F8,$B5,$78
        db      $B5,$55,$55,$5A,$AA,$AA,$A8,$95,$78
        db      $B5,$55,$55,$58,$00,$00,$00,$95,$78
        db      $B5,$55,$55,$58,$AA,$AA,$AA,$95,$78
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78
        db      $B5,$7F,$FF,$F8,$BF,$FF,$FF,$F5,$78
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78
        db      $B5,$55,$55,$58,$95,$55,$55,$55,$78
        db      $BF,$FF,$FF,$F8,$BF,$FF,$FF,$FF,$F8
        db      $AA,$AA,$AA,$A8,$AA,$AA,$AA,$AA,$A8
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 9 bytes/row = 36 pixels, 25 rows; 225 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_04:
        db      $11,$0C,$09,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8
        db      $B5,$55,$55,$55,$55,$55,$55,$55,$78
        db      $B5,$55,$6A,$AA,$AA,$AA,$95,$55,$78
        db      $B5,$55,$60,$00,$00,$00,$95,$55,$78
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78
        db      $B5,$7F,$E0,$00,$00,$00,$BF,$F5,$78
        db      $AA,$AA,$A0,$00,$00,$00,$95,$55,$78
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78
        db      $00,$00,$00,$00,$00,$00,$BF,$F5,$78
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78
        db      $00,$00,$00,$00,$00,$00,$95,$55,$78
        db      $00,$00,$00,$2A,$AA,$AA,$95,$55,$78
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$F5,$78
        db      $00,$00,$00,$25,$55,$55,$55,$55,$78
        db      $00,$00,$00,$25,$55,$55,$55,$55,$78
        db      $00,$00,$00,$2F,$FF,$FF,$FF,$FF,$F8
        db      $00,$00,$00,$2A,$AA,$AA,$AA,$AA,$A8
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 6 bytes/row = 24 pixels, 20 rows; 120 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_05:
        db      $11,$07,$06,$14    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$02,$AA,$AA,$A8
        db      $00,$00,$02,$FF,$FF,$F8
        db      $00,$00,$02,$FF,$FF,$F8
        db      $00,$00,$02,$55,$55,$58
        db      $00,$00,$02,$55,$55,$58
        db      $AA,$AA,$AA,$55,$55,$58
        db      $B5,$7F,$FF,$FF,$FF,$F8
        db      $B5,$7F,$FF,$FF,$FF,$F8
        db      $B5,$7F,$FF,$FF,$FF,$F8
        db      $B5,$7F,$FF,$FF,$FF,$F8
        db      $B5,$55,$56,$AA,$AA,$A8
        db      $B5,$55,$56,$00,$00,$00
        db      $B5,$55,$56,$00,$00,$00
        db      $B5,$7F,$FE,$00,$00,$00
        db      $B5,$7F,$FE,$00,$00,$00
        db      $B5,$7F,$FE,$00,$00,$00
        db      $B5,$55,$56,$00,$00,$00
        db      $B5,$55,$56,$00,$00,$00
        db      $BF,$FF,$FE,$00,$00,$00
        db      $AA,$AA,$AA,$00,$00,$00
        db      $0C,$11,$05,$17,$AA,$AA,$AA,$A8,$00,$BF,$FF,$FF
        db      $F8,$00,$B5,$55,$55,$58,$00,$B5,$55,$55,$58,$00,$B5,$55,$55,$58
        db      $00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00
        db      $B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$B5,$FD,$5F,$F8,$00,$AA
        db      $AA,$AF,$FA,$AA,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00
        db      $2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F
        db      $F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5,$7E,$00,$00,$2F,$F5
        db      $7E,$00,$00,$2F,$F5,$7E,$00,$00,$2A,$AA,$AA,$80,$40,$60,$30,$FF
        db      $80,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40
        db      $30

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

        db      $00,$00,$90,$3C,$00,$FD,$FF,$80,$05,$00,$00,$80,$A3,$FF,$00
        db      $00,$58,$FB,$00,$00,$00,$00,$DC,$11,$00,$15,$00,$D8,$02,$80,$03
        db      $00,$00,$33,$1E,$00,$A8,$FF,$68,$01,$B0,$FB,$00,$00,$68,$F4,$FF
        db      $FA,$FF,$38,$FC,$80,$FD,$00,$00,$97,$F0,$FF,$0A,$00,$40,$FC,$60
        db      $02,$01,$0A,$00,$F0,$36,$00,$17,$00,$90,$08,$80,$03,$00,$00,$00
        db      $90,$FB,$FF,$D3,$FF,$C0,$03,$1E,$00,$3E,$02,$00,$D7,$FF,$30,$00
        db      $18,$FC,$00,$00,$EA,$16,$00,$0D,$00,$58,$03,$00,$02,$00,$00,$1B
        db      $11,$00,$F3,$FF,$10,$03,$A0,$FD,$00,$00,$00,$90,$AA,$FF,$0A,$00
        db      $40,$03,$00,$00,$00,$3E,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$40
        db      $00,$00,$CA,$FF,$00,$00,$18,$FC,$00,$00,$00,$40,$00,$00,$00,$E8
        db      $03,$00,$00,$00,$00,$00,$90,$AA,$FF,$E2,$FF,$80,$01,$00,$00,$05
        db      $7C,$00,$F0,$FF,$E0,$03,$88,$FF,$00,$00,$00,$90,$AA,$FF,$BA,$FF
        db      $00,$03,$00,$00,$00,$39,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$C0
        db      $00,$00,$1C,$00,$00,$00,$E8,$03,$00,$00,$00,$44,$00,$00,$00,$E8
        db      $03,$00,$00,$00,$FB,$4F,$26,$50,$3B,$50,$1E,$77,$68,$69,$63,$68
        db      $20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65
        db      $64,$20,$66,$69,$67,$75,$72,$65,$20,$04,$00,$89,$00,$04,$AA,$4C
        db      $00,$04,$26,$4D,$C0,$04,$AA,$4C,$C0,$04,$26,$4D,$00,$00,$8E,$50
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
        db      $04    ; action count
        dw      COMPLETE_FIGURE_A_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_A_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_A_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_A_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 4.
COMPLETE_FIGURE_A_T0_4_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ3_COMPLETE_FIGURE_A_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_A native 2-bpp image
; 14 bytes/row = 56 pixels, 32 rows; 448 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_A_IMG_01:
        db      $1E,$00,$0E,$20    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0B,$AE,$AA,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$2E,$BA,$00,$AE,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$BA,$E0,$00,$0A,$80,$00,$00,$00,$00,$00,$00,$00,$00
        db      $02,$EB,$80,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0B,$AE,$80,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0B,$AE,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00
        db      $2C,$AE,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $2C,$AB,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $AB,$2A,$EA,$AA,$AA,$0A,$A8,$00,$00,$00,$00,$00,$00,$00
        db      $AA,$EA,$BC,$CC,$CC,$A8,$02,$00,$00,$00,$00,$00,$00,$00
        db      $AA,$F2,$AA,$AA,$A8,$CF,$A8,$80,$00,$00,$00,$00,$00,$00
        db      $AA,$AC,$CA,$AA,$AA,$AA,$8F,$88,$00,$00,$3A,$80,$00,$00
        db      $28,$AA,$B3,$3A,$AA,$AA,$A3,$E3,$AA,$00,$AA,$A0,$00,$00
        db      $1C,$AA,$AA,$CC,$EA,$AA,$AA,$8A,$02,$8A,$80,$A3,$A8,$E8
        db      $0C,$2A,$AA,$AB,$3C,$8F,$3E,$30,$F0,$80,$28,$0A,$08,$82
        db      $02,$AA,$AA,$AA,$AA,$FA,$A8,$83,$D0,$A2,$02,$AA,$0A,$82
        db      $02,$AA,$A8,$AA,$AA,$AA,$A8,$8F,$44,$08,$AA,$AA,$AA,$AA
        db      $0E,$AA,$02,$AA,$3A,$AA,$A8,$8F,$40,$AA,$AA,$A8,$00,$00
        db      $3A,$AA,$34,$AA,$3A,$AA,$AA,$00,$0A,$AA,$AA,$03,$DE,$EC
        db      $2A,$AA,$1F,$02,$2A,$AA,$AA,$AA,$AA,$AA,$00,$75,$D8,$00
        db      $2A,$A8,$0F,$7C,$02,$AA,$A0,$AA,$A8,$00,$DD,$56,$00,$00
        db      $3A,$AA,$00,$7D,$CA,$AA,$82,$A8,$00,$C5,$D5,$60,$00,$00
        db      $C3,$CF,$00,$0D,$C2,$AA,$80,$AA,$3D,$10,$00,$80,$00,$00
        db      $03,$03,$00,$00,$2A,$AA,$3D,$0A,$81,$C4,$55,$E0,$00,$00
        db      $00,$00,$00,$00,$AA,$A0,$7D,$F2,$A8,$D5,$55,$4C,$00,$00
        db      $00,$00,$00,$00,$AA,$A8,$00,$3C,$2A,$0D,$55,$52,$00,$00
        db      $00,$00,$00,$03,$EE,$EF,$00,$00,$FA,$A0,$F4,$0C,$C0,$00
        db      $00,$00,$00,$03,$0C,$C3,$00,$00,$03,$AA,$0D,$DF,$20,$00
        db      $00,$00,$00,$00,$0C,$C0,$00,$00,$00,$0A,$A0,$00,$28,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$A0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00
        db      $1E,$00,$0E,$20,$00
        db      $00,$FF,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE
        db      $AA,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2E,$BA,$00,$AE
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BA,$E0,$00,$0A,$80,$00
        db      $00,$00,$00,$00,$00,$00,$00,$02,$EB,$80,$00,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0B,$AE,$80,$00,$00,$28,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0B,$AE,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00
        db      $00,$2C,$AE,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2C
        db      $AB,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AB,$2A,$EA
        db      $AA,$AA,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$AA,$EA,$BC,$CC,$CC
        db      $A8,$02,$00,$00,$00,$00,$00,$00,$00,$AA,$F2,$AA,$AA,$A8,$CF,$A8
        db      $80,$00,$00,$00,$00,$00,$00,$AA,$AC,$CA,$AA,$AA,$AA,$8F,$88,$00
        db      $00,$3A,$80,$00,$00,$28,$AA,$B3,$3A,$AA,$AA,$A3,$E3,$AA,$00,$AA
        db      $A0,$00,$00,$1C,$AA,$AA,$CC,$EA,$AA,$AA,$8A,$02,$8A,$82,$A0,$00
        db      $00,$0C,$2A,$AA,$AB,$3C,$8F,$3E,$30,$F0,$8A,$A2,$A0,$00,$00,$02
        db      $AA,$AA,$AA,$AA,$FA,$A8,$83,$F0,$A2,$A0,$A0,$00,$00,$02,$AA,$A8
        db      $AA,$AA,$AA,$A8,$8D,$1C,$A8,$FE,$80,$00,$00,$0E,$AA,$02,$AA,$3A
        db      $AA,$A8,$8D,$10,$28,$AA,$A0,$00,$00,$3A,$AA,$34,$AA,$3A,$AA,$AA
        db      $00,$0A,$0A,$3F,$C8,$00,$00,$2A,$AA,$1F,$02,$2A,$AA,$AA,$AA,$AA
        db      $A8,$FA,$A8,$00,$00,$2A,$A8,$0F,$7C,$02,$AA,$A0,$A8,$2A,$A2,$AA
        db      $A3,$E0,$38,$3A,$AA,$00,$7D,$CA,$AA,$82,$AA,$52,$AA,$AA,$82,$A8
        db      $EA,$C3,$CF,$00,$0D,$C2,$AA,$80,$AA,$B0,$AA,$AA,$A2,$0A,$82,$03
        db      $03,$00,$00,$2A,$AA,$3D,$0A,$A1,$0A,$AA,$88,$02,$02,$00,$00,$00
        db      $00,$AA,$A0,$7D,$F2,$AA,$D0,$AA,$8A,$0A,$82,$00,$00,$00,$00,$AA
        db      $A8,$00,$3C,$2A,$8C,$02,$AA,$AA,$AA,$00,$00,$00,$03,$EE,$EF,$00
        db      $00,$FA,$A8,$70,$00,$00,$08,$00,$00,$00,$03,$0C,$C3,$00,$00,$03
        db      $AA,$8D,$C7,$5D,$CC,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$0A,$A8
        db      $00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$EA,$AA
        db      $A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$AA,$00
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_A native 2-bpp image
; 14 bytes/row = 56 pixels, 32 rows; 448 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_A_IMG_02:
        db      $19,$00,$0E,$20    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$AA,$BA,$E0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$BA,$00,$AE,$B8,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$0B,$AE,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$00,$02,$EB,$80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00,$02,$BA,$E0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$02,$BA,$E0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$BA,$38
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$EA,$38
        db      $00,$00,$00,$00,$00,$00,$00,$2A,$A0,$AA,$AA,$AB,$A8,$EA
        db      $00,$00,$00,$00,$00,$00,$00,$80,$2A,$33,$33,$3E,$AB,$AA
        db      $00,$00,$00,$00,$00,$00,$02,$2A,$F3,$2A,$AA,$AA,$8F,$AA
        db      $00,$00,$02,$AC,$00,$00,$22,$F2,$AA,$AA,$AA,$A3,$3A,$AA
        db      $00,$00,$0A,$AA,$00,$AA,$CB,$CA,$AA,$AA,$AC,$CE,$AA,$28
        db      $2B,$2A,$CA,$02,$A2,$80,$A2,$AA,$AA,$AB,$33,$AA,$AA,$34
        db      $82,$20,$A0,$28,$02,$0F,$0C,$BC,$F2,$3C,$EA,$AA,$A8,$30
        db      $82,$A0,$AA,$80,$8A,$0F,$42,$2A,$AF,$AA,$AA,$AA,$AA,$80
        db      $AA,$AA,$AA,$AA,$20,$3D,$12,$2A,$AA,$AA,$AA,$2A,$AA,$80
        db      $00,$00,$2A,$AA,$AA,$01,$12,$2A,$AA,$AC,$AA,$80,$AA,$B0
        db      $3B,$B7,$C0,$AA,$AA,$A0,$00,$AA,$AA,$AC,$AA,$1C,$AA,$AC
        db      $00,$27,$5D,$00,$AA,$AA,$AA,$AA,$AA,$A8,$80,$F4,$AA,$A8
        db      $00,$00,$95,$77,$00,$2A,$AA,$0A,$AA,$80,$3D,$F0,$2A,$A8
        db      $00,$00,$09,$57,$53,$00,$2A,$82,$AA,$A3,$7D,$00,$AA,$AC
        db      $00,$00,$02,$00,$04,$7C,$AA,$02,$AA,$83,$70,$00,$F3,$C3
        db      $00,$00,$0B,$55,$13,$42,$A0,$7C,$AA,$A8,$00,$00,$C0,$C0
        db      $00,$00,$31,$55,$57,$2A,$8F,$7D,$0A,$AA,$00,$00,$00,$00
        db      $00,$00,$85,$55,$70,$A8,$3C,$00,$2A,$AA,$00,$00,$00,$00
        db      $00,$03,$30,$1F,$0A,$AF,$00,$00,$FB,$BB,$C0,$00,$00,$00
        db      $00,$08,$F7,$70,$AA,$C0,$00,$00,$C3,$30,$C0,$00,$00,$00
        db      $00,$28,$00,$0A,$A0,$00,$00,$00,$03,$30,$00,$00,$00,$00
        db      $00,$0A,$AA,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $1E,$00,$0E,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$03,$BF,$FA,$C0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$2E,$BE,$BF,$80,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$BA,$EA,$AA,$E8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02
        db      $EB,$88,$00,$BC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE,$A0
        db      $00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0B,$AE,$A0,$00,$28
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$AE,$88,$00,$A0,$00,$03
        db      $00,$00,$00,$00,$00,$00,$00,$2C,$AB,$A2,$80,$8A,$A8,$0C,$00,$00
        db      $00,$00,$00,$00,$00,$AB,$2A,$EA,$AA,$AA,$0A,$A8,$F0,$00,$00,$00
        db      $00,$00,$00,$A8,$EA,$BC,$CC,$CC,$A8,$02,$02,$00,$00,$00,$00,$00
        db      $00,$82,$F2,$AA,$AA,$A8,$CF,$A8,$AA,$A0,$00,$00,$00,$00,$00,$0A
        db      $AC,$CA,$AA,$AA,$AA,$8F,$88,$00,$00,$3A,$80,$00,$00,$2A,$AA,$B3
        db      $3A,$AA,$AA,$A3,$E3,$AA,$00,$AA,$A0,$00,$00,$AA,$8A,$AA,$CC,$EA
        db      $AA,$AA,$8A,$02,$8A,$80,$A3,$A8,$E8,$AA,$0A,$AA,$AB,$3C,$8F,$3E
        db      $30,$F0,$80,$28,$0A,$08,$82,$AA,$02,$AA,$AA,$AA,$F8,$28,$83,$D0
        db      $A2,$02,$AA,$0A,$82,$AA,$A2,$A8,$AA,$AA,$AA,$80,$8F,$44,$08,$AA
        db      $AA,$AA,$AA,$AA,$F2,$A8,$AA,$3A,$AA,$A8,$8F,$40,$AA,$AA,$A8,$00
        db      $00,$EE,$30,$80,$AA,$3A,$2A,$A8,$00,$0A,$AA,$AA,$03,$DE,$EC,$CC
        db      $30,$13,$02,$28,$AA,$A8,$AA,$AA,$AA,$00,$75,$D8,$00,$0C,$00,$0F
        db      $7C,$02,$AA,$A0,$AA,$A8,$00,$DD,$56,$00,$00,$00,$00,$00,$7D,$F2
        db      $0A,$A8,$A8,$00,$C5,$D5,$60,$00,$00,$00,$00,$00,$0D,$F0,$AA,$A8
        db      $AA,$3D,$10,$00,$80,$00,$00,$00,$00,$00,$00,$30,$AA,$A9,$0A,$81
        db      $C4,$55,$E0,$00,$00,$00,$00,$00,$00,$02,$BA,$AD,$F2,$A8,$D5,$55
        db      $4C,$00,$00,$00,$00,$00,$00,$00,$BA,$EC,$3C,$2A,$0D,$55,$52,$00
        db      $00,$00,$00,$00,$00,$00,$33,$CC,$00,$FA,$A0,$F4,$CC,$C0,$00,$00
        db      $00,$00,$00,$00,$C3,$0C,$00,$03,$AA,$0D,$DF,$20,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$0A,$A0,$00,$28,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$AA,$AA,$A0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$AA,$80,$00,$80,$40,$60,$40,$FF,$80,$30,$40,$28
        db      $30,$30,$40,$28,$30,$30,$40,$28,$30,$30,$40,$28,$30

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

        db      $00,$00,$90,$50,$00,$11,$00,$00
        db      $02,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$40,$00
        db      $00,$DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$50,$00,$EC,$FF,$00
        db      $01,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$90
        db      $50,$00,$C6,$FF,$00,$02,$00,$00,$80,$83,$FF,$00,$00,$18,$FC,$00
        db      $00,$00,$00,$C0,$00,$00,$26,$00,$E8,$03,$00,$00,$00,$00,$00,$90
        db      $D3,$FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$B2,$FF,$00,$00,$18
        db      $FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00
        db      $00,$ED,$FF,$00,$00,$18,$FC,$00,$43,$5B,$63,$5B,$78,$5B,$0F,$00
        db      $00,$03,$07,$00,$0F,$0E,$05,$02,$00,$81,$02,$3E,$57,$02,$F2,$51
        db      $00,$D5,$5B,$04,$00,$81,$0A,$F2,$51,$0A,$B6,$53,$0A,$F2,$51,$0A
        db      $B6,$53,$00,$E1,$5B,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74
        db      $68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20
        db      $3F,$20,$77,$68,$69,$63,$68,$20,$6F,$6E,$20,$74,$68,$65,$20,$72
        db      $69,$67,$68,$74,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65
        db      $20,$3F,$F0,$5B,$0C,$5C,$F0,$5B,$0C,$5C,$00,$40,$40,$00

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
        db      $04    ; action count
        dw      IMAGE_MIRROR_A_SETUP_ACTION    ; setup action
        dw      IMAGE_MIRROR_A_CORRECT_ACTION    ; correct answer
        dw      IMAGE_MIRROR_A_SECOND_ACTION    ; second answer
        dw      IMAGE_MIRROR_A_REMAINING_ACTION    ; remaining answer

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
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_01:
        db      $1D,$00,$0F,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$00,$05,$54,$00,$00
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$00,$15,$51,$54,$00
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$01,$45,$45,$5D,$40
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$05,$50,$45,$5F,$50
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$04,$00,$05,$55,$D4
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$55,$54
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$01,$45,$55
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$01,$51,$55
        db      $50,$54,$00,$01,$00,$01,$15,$57,$54,$D9,$14,$00,$00,$54,$55
        db      $D4,$00,$00,$00,$51,$54,$55,$55,$55,$C5,$11,$40,$00,$15,$05
        db      $15,$D4,$00,$00,$00,$01,$41,$15,$55,$50,$10,$15,$00,$01,$00
        db      $17,$54,$00,$00,$00,$54,$04,$15,$55,$00,$55,$00,$50,$00,$00
        db      $00,$50,$00,$00,$55,$40,$50,$11,$50,$00,$00,$55,$01,$50,$00
        db      $00,$00,$00,$00,$00,$05,$00,$51,$50,$00,$00,$00,$50,$01,$55
        db      $00,$00,$00,$00,$05,$50,$01,$41,$50,$00,$00,$00,$05,$40,$00
        db      $00,$00,$00,$00,$00,$00,$05,$00,$50,$00,$00,$00,$00,$10,$00
        db      $00,$00,$00,$00,$00,$05,$50,$00,$45,$11,$17,$D5,$00,$01,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$45,$FD,$55,$50,$00,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$15,$55,$05,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$05,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_B native 2-bpp image
; 15 bytes/row = 60 pixels, 26 rows; 390 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_02:
        db      $1D,$01,$0F,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$54,$00
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$55,$45,$5D,$40
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$05,$15,$05,$5F,$50
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$15,$45,$05,$55,$D4
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$15,$00,$05,$55,$54
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$54,$00,$05,$45,$55
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$00,$00,$01,$01,$55
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$00,$55
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$05,$00,$05
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$05,$00,$00
        db      $50,$54,$00,$01,$00,$01,$15,$57,$54,$D8,$14,$00,$04,$00,$00
        db      $D4,$00,$00,$00,$51,$54,$55,$55,$55,$C5,$11,$54,$00,$01,$54
        db      $15,$D4,$00,$00,$00,$01,$41,$15,$55,$50,$14,$41,$55,$54,$00
        db      $17,$54,$00,$00,$00,$54,$05,$15,$55,$00,$01,$50,$00,$00,$00
        db      $00,$50,$00,$00,$55,$40,$04,$11,$50,$00,$00,$05,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$14,$11,$50,$00,$00,$00,$15,$54,$00
        db      $00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00,$01,$40
        db      $00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$45,$11,$17,$D5,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$00,$15,$45,$FD,$55,$50,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$15,$55,$05,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$05,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00
        db      $1D,$09,$0F,$24,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$01,$5F,$55,$50,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$05,$F5,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$05,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$41,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        db      $50,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55
        db      $05,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$54,$00
        db      $55,$00,$00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$10,$00,$00,$01
        db      $50,$00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$55,$00,$00,$00,$00
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$55,$00,$00,$00,$00,$00
        db      $03,$35,$15,$45,$54,$55,$55,$FD,$50,$54,$00,$00,$00,$00,$00,$07
        db      $15,$15,$45,$51,$57,$55,$57,$DC,$10,$00,$00,$00,$00,$00,$45,$15
        db      $15,$45,$51,$5D,$55,$75,$F5,$00,$00,$00,$00,$00,$01,$C5,$05,$45
        db      $51,$51,$5D,$55,$D5,$40,$40,$00,$00,$00,$00,$03,$45,$41,$51,$51
        db      $51,$55,$55,$55,$15,$20,$00,$00,$00,$00,$51,$51,$54,$00,$14,$54
        db      $55,$57,$54,$40,$50,$00,$00,$00,$00,$50,$54,$00,$00,$00,$01,$15
        db      $57,$54,$D8,$14,$00,$00,$00,$00,$D4,$00,$00,$00,$50,$04,$15,$55
        db      $55,$C5,$11,$54,$00,$01,$54,$15,$D4,$00,$00,$05,$50,$11,$15,$55
        db      $50,$14,$41,$55,$54,$00,$17,$54,$00,$00,$00,$00,$41,$15,$55,$00
        db      $01,$50,$00,$00,$00,$00,$50,$00,$00,$00,$05,$04,$11,$54,$00,$00
        db      $05,$40,$00,$00,$00,$00,$00,$00,$15,$50,$14,$11,$50,$00,$00,$00
        db      $05,$54,$00,$00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00
        db      $01,$40,$00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$50,$00,$00,$55,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$00,$45,$00,$05,$55,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$51,$15,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$45,$D4,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$17,$55,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$15,$55,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$05,$55,$40,$00,$00
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH_B native 2-bpp image
; 15 bytes/row = 60 pixels, 28 rows; 420 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_B_IMG_03:
        db      $1D,$01,$0F,$1C    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$54,$00
        db      $00,$00,$00,$00,$54,$05,$50,$00,$00,$00,$00,$55,$45,$5D,$40
        db      $00,$00,$01,$47,$D1,$FF,$45,$55,$40,$00,$05,$15,$05,$5F,$50
        db      $00,$00,$0D,$35,$47,$55,$15,$7F,$55,$00,$15,$45,$05,$55,$D4
        db      $00,$03,$35,$15,$45,$54,$55,$55,$FD,$50,$15,$00,$05,$55,$54
        db      $00,$07,$15,$15,$45,$51,$57,$55,$57,$DC,$54,$00,$05,$45,$55
        db      $00,$45,$15,$15,$45,$51,$5D,$55,$75,$F5,$00,$00,$01,$01,$55
        db      $01,$C5,$05,$45,$51,$51,$5D,$55,$D5,$40,$40,$00,$05,$00,$55
        db      $03,$45,$41,$51,$51,$51,$55,$55,$55,$15,$20,$00,$05,$00,$05
        db      $51,$51,$54,$00,$14,$54,$55,$57,$54,$40,$50,$00,$05,$00,$00
        db      $50,$54,$00,$00,$00,$01,$15,$57,$54,$D8,$14,$00,$04,$00,$00
        db      $D4,$00,$00,$00,$50,$04,$15,$55,$55,$C5,$11,$54,$00,$01,$54
        db      $15,$D4,$00,$00,$05,$50,$11,$15,$55,$50,$14,$41,$55,$54,$00
        db      $17,$54,$00,$00,$00,$00,$41,$15,$55,$00,$01,$50,$00,$00,$00
        db      $00,$50,$00,$00,$00,$05,$04,$11,$54,$00,$00,$05,$40,$00,$00
        db      $00,$00,$00,$00,$15,$50,$14,$11,$50,$00,$00,$00,$05,$54,$00
        db      $00,$00,$00,$00,$00,$00,$50,$11,$50,$00,$00,$00,$00,$01,$40
        db      $00,$00,$00,$00,$01,$55,$00,$40,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$50,$00,$00,$55,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$00,$45,$00,$05,$55,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$51,$15,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$45,$D4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$17,$55,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$55,$50,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55,$50,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$40,$00,$00
        db      $50
        db      $81,$50,$81,$80,$80,$70,$80,$60,$81,$60,$81,$80,$80,$70,$80,$70
        db      $81,$70,$81,$D0,$80,$40,$81,$04,$0F,$FF,$42,$64,$4A,$64,$52,$64
        db      $30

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

        db      $00,$00,$90,$37,$00,$13,$00
        db      $80,$04,$00,$00,$71,$CE,$FF,$ED,$FF,$8C,$FE,$74,$FF,$00,$00,$56
        db      $FA,$FF,$F6,$FF,$34,$FF,$AC,$FE,$00,$00,$63,$F9,$FF,$FA,$FF,$D4
        db      $FE,$FC,$FE,$00,$00,$60,$F4,$FF,$F4,$FF,$E8,$FE,$E8,$FE,$00,$00
        db      $00,$90,$53,$00,$E8,$FF,$00,$03,$00,$00,$7E,$CD,$FF,$FD,$FF,$E0
        db      $FC,$D8,$FF,$00,$00,$70,$ED,$FF,$F8,$FF,$20,$FD,$D0,$FE,$00,$00
        db      $87,$DE,$FF,$06,$00,$F0,$FC,$88,$00,$00,$00,$00,$90,$EC,$FF,$E3
        db      $FF,$40,$04,$00,$00,$C9,$02,$00,$09,$00,$AC,$00,$0C,$03,$00,$00
        db      $41,$FF,$FF,$B2,$FF,$F0,$FF,$E0,$FC,$00,$00,$D3,$06,$00,$0C,$00
        db      $64,$01,$C8,$02,$00,$00,$33,$04,$00,$F4,$FF,$F8,$00,$0C,$FD,$00
        db      $00,$00,$90,$37,$00,$C2,$FF,$00,$03,$00,$00,$8E,$EA,$FF,$08,$00
        db      $10,$FD,$08,$01,$00,$00,$7E,$E9,$FF,$FF,$FF,$E0,$FC,$D8,$FF,$00
        db      $00,$9D,$E2,$FF,$1A,$00,$A8,$FD,$08,$02,$00,$CC,$64,$02,$65,$63
        db      $65,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D
        db      $69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20,$15,$77,$68,$69
        db      $63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61
        db      $73,$20,$07,$00,$81,$06,$75,$5D,$06,$F0,$5E,$06,$9A,$62,$05,$F0
        db      $5E,$0C,$7A,$60,$06,$9A,$62,$0A,$7A,$60,$00,$C8,$65,$F0,$5E,$75
        db      $5D,$75,$5D,$9A,$62,$94,$65,$AF,$65,$08,$00,$00,$0F,$0F,$0F,$0B
        db      $07,$06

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
        db      $04    ; action count
        dw      IMAGE_MIRROR_B_SETUP_ACTION    ; setup action
        dw      IMAGE_MIRROR_B_CORRECT_ACTION    ; correct answer
        dw      IMAGE_MIRROR_B_SECOND_ACTION    ; second answer
        dw      IMAGE_MIRROR_B_REMAINING_ACTION    ; remaining answer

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
        db      $10,$0E,$09,$29,$1A
        db      $21,$3C,$00,$01,$50,$00,$00,$00,$00,$00,$00,$00,$15,$40,$00,$00
        db      $00,$00,$00,$00,$00,$56,$A0,$00,$00,$00,$00,$00,$00,$00,$56,$28
        db      $00,$00,$00,$8A,$00,$00,$00,$56,$A8,$00,$00,$02,$A8,$00,$00,$00
        db      $55,$A4,$00,$00,$0A,$00,$00,$00,$00,$15,$A8,$00,$00,$A8,$00,$00
        db      $00,$00,$16,$A0,$00,$0A,$A0,$00,$00,$00,$00,$04,$85,$6A,$AA,$80
        db      $00,$00,$00,$00,$04,$55,$AA,$AA,$00,$00,$00,$00,$00,$14,$56,$A9
        db      $00,$00,$00,$00,$00,$05,$50,$15,$01,$00,$00,$00,$00,$00,$14,$00
        db      $15,$55,$00,$0F,$FF,$F0,$00,$40,$00,$05,$55,$40,$15,$55,$55,$00
        db      $40,$00,$01,$55,$1F,$FF,$FF,$F5,$C0,$40,$00,$01,$54,$55,$55,$55
        db      $5D,$D0,$10,$00,$00,$53,$FF,$FF,$FF,$5D,$D0,$04,$00,$00,$45,$55
        db      $55,$55,$DD,$D0,$00,$00,$00,$47,$FF,$FF,$FD,$DD,$D0,$00,$00,$00
        db      $05,$55,$55,$5D,$DD,$D0,$00,$00,$00,$05,$7F,$FF,$1D,$DD,$D0,$00
        db      $00,$00,$01,$55,$54,$1D,$DD,$C0,$00,$00,$00,$00,$77,$70,$0D,$DD
        db      $C0,$00,$00,$00,$03,$77,$74,$0D,$DD,$C0,$00,$00,$00,$03,$77,$74
        db      $01,$DD,$00,$00,$00,$00,$07,$77,$77,$00,$A0,$00,$00,$00,$00,$37
        db      $77,$77,$00,$A0,$00,$00,$00,$00,$37,$77,$77,$00,$A0,$00,$00,$00
        db      $00,$37,$77,$77,$00,$A0,$00,$00,$00,$00,$77,$77,$77,$02,$A8,$00
        db      $00,$00,$00,$77,$77,$77,$00,$28,$00,$00,$00,$00,$77,$77,$74,$00
        db      $0A,$00,$00,$00,$00,$37,$77,$70,$00,$00,$00,$00,$00,$00,$37,$77
        db      $70,$00,$00,$00,$00,$00,$00,$07,$77,$00,$00,$00,$00,$00,$00,$00
        db      $02,$74,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00
        db      $00,$00,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00,$00,$00
        db      $00,$00,$00,$00,$2A,$80,$00,$00,$00,$00,$00,$00,$00,$02,$A8,$00
        db      $00,$00,$00,$0E,$0E,$08,$29,$1A,$21,$3C,$00,$01,$50,$00,$00,$00
        db      $00,$00,$00,$15,$40,$00,$00,$00,$00,$00,$00,$56,$A0,$00,$00,$00
        db      $00,$00,$00,$56,$28,$00,$00,$00,$00,$00,$00,$56,$A8,$00,$00,$00
        db      $00,$00,$00,$55,$A4,$00,$00,$00,$80,$00,$00,$15,$A8,$00,$00,$0A
        db      $80,$00,$00,$12,$80,$00,$00,$AA,$AA,$00,$00,$11,$15,$40,$0A,$A0
        db      $00,$00,$00,$11,$5A,$AA,$AA,$80,$00,$00,$00,$51,$6A,$AA,$A8,$00
        db      $00,$00,$01,$41,$50,$00,$00,$00,$00,$00,$14,$01,$55,$50,$00,$FF
        db      $FF,$00,$10,$00,$55,$54,$01,$55,$55,$50,$40,$00,$15,$51,$FF,$FF
        db      $FF,$5C,$40,$00,$15,$45,$55,$55,$55,$DD,$40,$00,$15,$3F,$FF,$FF
        db      $F5,$DD,$10,$00,$04,$55,$55,$55,$5D,$DD,$04,$00,$04,$7F,$FF,$FF
        db      $DD,$DD,$00,$00,$00,$55,$55,$55,$DD,$DD,$00,$00,$00,$57,$FF,$F1
        db      $DD,$DD,$00,$00,$00,$15,$55,$41,$DD,$DC,$00,$00,$00,$07,$77,$00
        db      $DD,$DC,$00,$00,$00,$37,$77,$40,$DD,$DC,$00,$00,$00,$37,$77,$40
        db      $1D,$D0,$00,$00,$00,$77,$77,$70,$0A,$00,$00,$00,$03,$77,$77,$70
        db      $0A,$00,$00,$00,$03,$77,$77,$70,$0A,$00,$00,$00,$03,$77,$77,$70
        db      $0A,$00,$00,$00,$07,$77,$77,$70,$2A,$80,$00,$00,$07,$77,$77,$70
        db      $02,$80,$00,$00,$07,$77,$77,$40,$00,$A0,$00,$00,$03,$77,$77,$00
        db      $00,$00,$00,$00,$03,$77,$77,$00,$00,$00,$00,$00,$00,$77,$70,$00
        db      $00,$00,$00,$00,$00,$27,$40,$00,$00,$00,$00,$00,$00,$28,$00,$00
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00
        db      $00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$2A,$80,$00
        db      $00,$00,$11,$0E,$0C,$29,$1A,$21,$3C,$00,$00,$00,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$56,$90,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$56
        db      $28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$56,$A8,$00,$00,$20
        db      $A0,$00,$00,$00,$00,$00,$00,$55,$A4,$00,$00,$2A,$80,$00,$00,$00
        db      $00,$00,$00,$15,$A8,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$50
        db      $A0,$00,$2A,$80,$00,$00,$00,$00,$00,$00,$01,$01,$56,$AA,$A8,$00
        db      $00,$00,$00,$00,$00,$01,$54,$01,$6A,$AA,$80,$00,$00,$00,$00,$00
        db      $00,$15,$00,$01,$6A,$80,$00,$00,$00,$00,$00,$00,$00,$10,$00,$01
        db      $50,$00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$01,$55,$50,$00,$FF
        db      $FC,$0F,$FC,$00,$08,$40,$00,$01,$55,$50,$05,$55,$55,$55,$55,$00
        db      $02,$40,$00,$00,$55,$47,$FF,$FF,$FD,$FF,$FF,$F0,$2A,$50,$00,$00
        db      $55,$15,$55,$55,$55,$55,$55,$56,$A8,$10,$00,$00,$54,$FF,$FF,$FF
        db      $DF,$FF,$FF,$FE,$A0,$00,$00,$00,$11,$55,$55,$55,$55,$55,$55,$50
        db      $A0,$00,$00,$00,$11,$FF,$FF,$FF,$7F,$FF,$FF,$F0,$00,$00,$00,$00
        db      $01,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$01,$5F,$FF,$F4
        db      $0F,$FF,$FF,$C0,$00,$00,$00,$00,$00,$55,$55,$00,$01,$55,$55,$00
        db      $00,$00,$00,$00,$00,$1D,$DC,$00,$00,$0F,$F0,$00,$00,$00,$00,$00
        db      $00,$DD,$DD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$DD,$DD,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$DD,$DD,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DD,$C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$1D,$DD,$DD,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$1D,$DD,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $1D,$DD,$DD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DC,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0D,$DD,$DC,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$DD,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$9D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A0,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00
        db      $00,$00,$00,$00,$00,$0B,$16,$0A,$08,$1F,$2D,$3A,$00,$00,$00,$00
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40
        db      $00,$00,$00,$00,$00,$00,$2A,$00,$55,$40,$3F,$00,$00,$00,$00,$00
        db      $AA,$80,$55,$40,$FF,$C0,$00,$00,$00,$00,$AA,$80,$15,$00,$FF,$C0
        db      $00,$00,$00,$00,$AA,$80,$00,$00,$FF,$C0,$00,$00,$00,$00,$2A,$00
        db      $00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$23,$07,$16
        db      $1F,$2A,$3D,$00,$00,$54,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00
        db      $00,$00,$01,$55,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $2A,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$AA,$80
        db      $00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$2A,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $F0,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0F,$FC,$00
        db      $00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$03,$F0,$07,$1D,$0A
        db      $1D,$1F,$2A,$3D,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$02,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00
        db      $00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$3F,$00,$0B,$16,$0A,$08,$1D,$2A,$3F,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $40,$00,$00,$00,$00,$00,$00,$2A,$00,$55,$40,$3F,$00,$00,$00,$00
        db      $00,$AA,$80,$55,$40,$FF,$C0,$00,$00,$00,$00,$AA,$80,$15,$00,$FF
        db      $C0,$00,$00,$00,$00,$AA,$80,$00,$00,$FF,$C0,$00,$00,$00,$00,$2A
        db      $00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$23,$07
        db      $16,$1D,$2F,$3A,$00,$00,$54,$00,$00,$00,$00,$00,$01,$55,$00,$00
        db      $00,$00,$00,$01,$55,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00
        db      $00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$AA
        db      $80,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$AA,$80,$00
        db      $00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $03,$F0,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$0F,$FC
        db      $00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$03,$F0,$08,$1D
        db      $0A,$1D,$1D,$2F,$3A,$15,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $40,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00
        db      $00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$F0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$C0,$0B,$19,$09,$0B,$1A,$2F,$3D,$00,$00
        db      $00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$01,$55
        db      $00,$00,$00,$00,$00,$00,$00,$01,$55,$00,$00,$00,$00,$00,$00,$00
        db      $01,$55,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00
        db      $00,$A8,$00,$00,$3F,$00,$00,$00,$00,$02,$AA,$00,$00,$FF,$C0,$00
        db      $00,$00,$02,$AA,$00,$00,$FF,$C0,$00,$00,$00,$02,$AA,$00,$00,$FF
        db      $C0,$00,$00,$00,$00,$A8,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00
        db      $00,$02,$22,$08,$14,$1A,$2D,$3F,$00,$00,$05,$40,$00,$00,$00,$00
        db      $00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$15,$50,$00,$00,$00,$00
        db      $00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00
        db      $AA,$80,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$FF,$C0
        db      $00,$00,$00,$00,$00,$00,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$C0
        db      $00,$00,$00,$00,$00,$00,$3F,$00,$09,$1C,$0A,$1C,$1A,$2D,$3F,$15
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$40,$00,$00,$00,$00,$00,$00,$00,$00,$55,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0F,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$00,$00,$00,$03,$F0,$7E,$00,$5E,$00,$5E,$00,$7E,$00,$66
        db      $00,$BD,$00,$BD,$00,$66,$00,$3E,$00,$2E,$00,$2E,$00,$3E,$00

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

        db      $00,$00,$90,$B0,$FF,$C4
        db      $FF,$00,$00,$00,$00,$00,$90,$00,$00,$C4,$FF,$00,$00,$00,$00,$00
        db      $90,$50,$00,$C4,$FF,$00,$00,$00,$07,$74,$11,$74,$1B,$74,$0D,$07
        db      $07,$00,$00,$0C,$0D,$07,$07,$0D,$07,$07,$0F,$03,$07,$00,$0F,$00
        db      $04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08,$00,$06,$03
        db      $00,$81,$08,$38,$67,$08,$B0,$68,$08,$FF,$69,$00,$4F,$74,$09,$00
        db      $81,$08,$F2,$6B,$08,$49,$6C,$08,$EA,$6C,$08,$13,$6E,$08,$6A,$6E
        db      $08,$0B,$6F,$08,$34,$70,$08,$9E,$70,$08,$45,$71,$00,$5E,$74,$0A
        db      $79,$FF,$B5,$FF,$F1,$FF,$2D,$00,$69,$00,$7E,$FF,$BA,$FF,$F6,$FF
        db      $32,$00,$6E,$00,$07,$88,$FF,$D3,$FF,$2B,$00,$78,$00,$B0,$FF,$00
        db      $00,$50,$00,$06,$B5,$FF,$2D,$00,$BA,$FF,$32,$00,$7E,$FF,$6E,$00
        db      $05,$7B,$FF,$B5,$FF,$BA,$FF,$36,$00,$69,$00,$06,$6E,$00,$7E,$FF
        db      $F6,$FF,$F1,$FF,$2D,$00,$B5,$FF,$08,$B5,$FF,$2D,$00,$F1,$FF,$F6
        db      $FF,$32,$00,$BA,$FF,$7E,$FF,$6E,$00,$07,$00,$07,$00,$07,$00,$07
        db      $00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF,$07,$00,$07
        db      $00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$07,$00,$07,$00,$BA
        db      $FF,$BA,$FF,$E2,$FF,$E2,$FF,$EE,$FF,$BA,$FF,$07,$00,$BA,$FF,$EE
        db      $FF,$E2,$FF,$E2,$FF,$BA,$FF,$07,$00,$07,$00,$07,$00,$07,$00,$07
        db      $00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$E2,$FF,$E2,$FF,$09,$88,$FF
        db      $D3,$FF,$2B,$00,$78,$00,$7E,$FF,$BA,$FF,$F6,$FF,$32,$00,$6E,$00
        db      $07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF
        db      $BA,$FF,$38,$67,$38,$67,$FF,$69,$FF,$69,$38,$67,$FF,$69,$38,$67
        db      $FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67,$FF,$69,$38,$67,$FF,$69
        db      $FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67,$F2,$6B,$F2,$6B,$49,$6C
        db      $EA,$6C,$F2,$6B,$EA,$6C,$F2,$6B,$EA,$6C,$49,$6C,$49,$6C,$02,$33
        db      $30,$02,$31,$38,$02,$32,$31,$02,$32,$37,$02,$31,$35,$02,$31,$32
        db      $02,$32,$34,$01,$33,$01,$34,$01,$35,$02,$31,$30,$01,$36,$01,$37
        db      $01,$38,$01,$39,$23,$77,$68,$61,$74,$20,$77,$61,$73,$20,$74,$68
        db      $65,$20,$74,$6F,$74,$61,$6C,$20,$6E,$75,$6D,$62,$65,$72,$20,$6F
        db      $66,$20,$62,$61,$6C,$6C,$73,$3F,$21,$68,$6F,$77,$20,$6D,$61,$6E
        db      $79,$20,$72,$65,$64,$20,$62,$61,$6C,$6C,$73,$20,$64,$69,$64,$20
        db      $79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$27,$68,$6F,$77,$20,$6D
        db      $61,$6E,$79,$20,$6A,$75,$67,$67,$6C,$65,$72,$73,$20,$68,$61,$64
        db      $20,$74,$68,$65,$69,$72,$20,$66,$6F,$6F,$74,$20,$6F,$75,$74,$20
        db      $3F,$20,$12,$73,$74,$75,$64,$79,$20,$74,$68,$69,$73,$20,$70,$69
        db      $63,$74,$75,$72,$65,$8B,$75,$91,$75,$9D,$75,$94,$75,$8E,$75,$97
        db      $75,$8E,$75,$A4,$75,$A9,$75,$A9,$75,$A0,$75,$A2,$75,$AD,$75,$A9
        db      $75,$A6,$75,$AF,$75,$8E,$75,$8E,$75,$8B,$75,$8B,$75,$9A,$75,$8E
        db      $75,$97,$75,$A2,$75,$AB,$75,$A4,$75,$A4,$75,$A4,$75,$A9,$75,$A4
        db      $75,$AD,$75,$A6,$75,$91,$75,$8B,$75,$8E,$75,$9D,$75,$97,$75,$9A
        db      $75,$91,$75,$A9,$75,$A4,$75,$A2,$75,$A9,$75,$AB,$75,$AB,$75,$AF
        db      $75,$AF,$75,$9A,$75,$7C,$74,$91,$74,$C5,$74,$2A,$75,$A0,$74,$AD
        db      $74,$B8,$74,$7C,$74,$2A,$75,$7C,$74,$91,$74,$B8,$74,$C5,$74,$A0
        db      $74,$7C,$74,$2A,$75,$D6,$74,$EA,$74,$1A,$75,$3D,$75,$F8,$74,$04
        db      $75,$0E,$75,$D6,$74,$3D,$75,$D6,$74,$EA,$74,$0E,$75,$1A,$75,$F8
        db      $74,$D6,$74,$3D,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$4F
        db      $75,$4F,$75,$4F,$75,$63,$75,$63,$75,$4F,$75,$63,$75,$4F,$75,$4F
        db      $75,$4F,$75,$4F,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77
        db      $75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77
        db      $75,$77,$75,$77,$75,$B1,$75,$B1,$75,$B1,$75,$B1,$75,$B1,$75,$B1
        db      $75,$B1,$75,$F7,$75,$F7,$75,$F7,$75,$F7,$75,$F7,$75,$D5,$75,$D5
        db      $75,$D5,$75,$D5,$75,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$4C,$74
        db      $B4,$1C,$12,$01,$3C,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD
        db      $00,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$5B,$74,$B4,$1C,$12,$01
        db      $3C,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD,$00,$02,$32,$77
        db      $4E,$77,$CF,$4C,$01,$09,$01,$F1,$F2,$53,$01,$A6,$01,$5A,$01,$4C
        db      $01,$FD,$00,$CF,$A8,$1E,$F7,$2C,$25,$01,$92,$76,$4C,$01,$53,$01
        db      $09,$01,$F1,$F2,$32,$05,$09,$01,$F1,$F2,$44,$05,$F7,$2C,$25,$01
        db      $92,$76,$4C,$01,$95,$01,$09,$01,$F1,$F2,$53,$01,$A6,$01,$5A,$01
        db      $4C,$01,$24,$1D,$F7,$2C,$25,$01,$B2,$76,$6F,$77,$3C,$1D,$09,$01
        db      $6A,$77,$BB,$22,$F7,$15,$F7,$2C,$25,$01,$D2,$76,$6F,$77,$F2,$2C
        db      $F7,$2C,$25,$01,$F2,$76,$6F,$77,$F2,$2C,$09,$01,$F1,$F2,$53,$01
        db      $DE,$01,$EA,$03,$93,$77,$37,$23,$FD,$00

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
        db      $04    ; action count
        dw      JUGGLER_MEMORY_SETUP_ACTION    ; setup action
        dw      JUGGLER_MEMORY_CORRECT_ACTION    ; correct answer
        dw      JUGGLER_MEMORY_SECOND_ACTION    ; second answer
        dw      JUGGLER_MEMORY_REMAINING_ACTION    ; remaining answer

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
        db      $01    ; initializer count
        dw      COMPLETE_FIGURE_A_T0_4_INIT    ; entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02    ; initializer count
        dw      JUGGLER_MEMORY_V4_6_T1_INIT    ; entry 0
        dw      IMAGE_MIRROR_B_V1_T1_4_INIT    ; entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      IMAGE_MIRROR_A_V0_3_T2_6_INIT    ; entry 0
        dw      IMAGE_MIRROR_B_VFIXED_T2_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      JUGGLER_MEMORY_V0_3_T3_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02    ; initializer count
        dw      COMPLETE_FIGURE_A_T0_4_INIT    ; entry 0
        dw      IMAGE_MIRROR_B_V1_T1_4_INIT    ; entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01    ; initializer count
        dw      JUGGLER_MEMORY_V12_15_T5_INIT    ; entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01    ; initializer count
        dw      IMAGE_MIRROR_A_V0_3_T2_6_INIT    ; entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      JUGGLER_MEMORY_V7_11_T7_INIT    ; entry 0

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
        db      $F2,$2C,$02,$23,$F7,$15,$F3,$1D,$56,$79,$09,$01,$B2,$6C,$F2,$2C
        db      $91,$73,$12,$01,$32,$DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37,$23,$12
        db      $01,$14,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$F7
        db      $15,$09,$01,$D6,$FF,$12,$01,$09,$61,$8C,$F7,$2C,$25,$01,$23,$78
        db      $4C,$01,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$56,$79,$09,$01,$B2,$6C
        db      $F2,$2C,$91,$73,$12,$01,$32,$DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37
        db      $23,$12,$01,$14,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$04,$F2,$78,$64
        db      $79,$9A,$79,$DC,$79,$CF,$12,$01,$08,$32,$1B,$09,$01,$E9,$F6,$32
        db      $05,$09,$01,$1E,$7A,$FD,$00,$CF,$12,$01,$08,$32,$1B,$12,$01,$08
        db      $5A,$01,$09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A,$FD,$00,$CF,$12
        db      $01,$08,$32,$1B,$12,$01,$10,$5A,$01,$09,$01,$E9,$F6,$32,$05,$09
        db      $01,$1E,$7A,$FD,$00,$CF,$12,$01,$08,$32,$1B,$12,$01,$18,$5A,$01
        db      $09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A,$FD,$00,$00,$00,$90,$2D
        db      $00,$14,$00,$00,$02,$00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00
        db      $00,$00,$40,$00,$00,$DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$5F
        db      $00,$EE,$FF,$00,$01,$00,$00,$80,$6A,$FF,$00,$00,$18,$FC,$00,$00
        db      $00,$00,$00,$90,$2D,$00,$CC,$FF,$00,$02,$00,$00,$80,$9C,$FF,$00
        db      $00,$18,$FC,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$E8,$03,$00,$00
        db      $00,$00,$00,$90,$D3,$FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$AE
        db      $FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03
        db      $00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18,$FC,$00,$7E,$7A,$9E,$7A
        db      $B3,$7A,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20
        db      $6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$20,$3F,$18,$77
        db      $68,$69,$63,$68,$20,$74,$77,$6F,$20,$61,$72,$65,$20,$74,$68,$65
        db      $20,$73,$61,$6D,$65,$20,$3F,$0A,$02,$02,$00,$06,$09,$0D,$08,$05
        db      $02,$00,$81,$03,$B2,$6C,$03,$C0,$67,$00,$45,$7B,$0C,$00,$89,$00
        db      $0A,$71,$69,$00,$0A,$C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00
        db      $0A,$71,$69,$00,$0A,$C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00
        db      $0A,$01,$6B,$00,$0A,$6E,$6E,$00,$0A,$B2,$6C,$40,$0A,$6E,$6E,$00
        db      $00,$51,$7B,$04,$7B,$20,$7B,$04,$7B,$20,$7B,$00,$40,$40,$00,$CF
        db      $99,$15,$09,$01,$7E,$FF,$12,$01,$16,$F7,$2C,$25,$01,$85,$7B,$4C
        db      $01,$09,$01,$FE,$7A,$09,$01,$39,$7B,$37,$8C,$F7,$2C,$1A,$01,$8D
        db      $7B,$53,$01,$03,$1F,$09,$01,$97,$FF,$09,$01,$EE,$FF,$54,$1D,$09
        db      $01,$B2,$6C,$F2,$2C,$F6,$1E,$02,$23,$F7,$15,$50,$8C,$FD,$00,$CF
        db      $99,$15,$4F,$8B,$12,$01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$12
        db      $01,$02,$08,$02,$EA,$03,$EC,$7B,$CF,$1E,$09,$01,$B2,$6C,$F2,$2C
        db      $02,$23,$F7,$15,$F3,$1D,$09,$01,$42,$7B,$B4,$1C,$37,$23,$D3,$74
        db      $E7,$15,$34,$1E,$F6,$1E,$E0,$1D,$09,$01,$4E,$7B,$B4,$1C,$09,$01
        db      $73,$00,$DF,$1B,$E9,$19,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$12
        db      $01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03
        db      $36,$7C,$CF,$1E,$09,$01,$B2,$6C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D
        db      $37,$23,$5F,$74,$CF,$1E,$34,$1E,$12,$01,$1E,$DF,$1B,$2C,$1A,$09
        db      $01,$D3,$7A,$D4,$24,$E9,$1E,$34,$1E,$37,$23,$50,$8C,$FD,$00,$CF
        db      $99,$15,$12,$8C,$12,$01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$30
        db      $01,$1C,$02,$EA,$03,$7B,$7C,$CF,$1E,$09,$01,$2A,$70,$F2,$2C,$02
        db      $23,$F7,$15,$F3,$1D,$37,$23,$5F,$74,$CF,$1E,$34,$1E,$12,$01,$1E
        db      $DF,$1B,$2C,$1A,$09,$01,$D3,$7A,$D4,$24,$E9,$1E,$34,$1E,$37,$23
        db      $50,$8C,$FD,$00,$04,$91,$7B,$D1,$7B,$1C,$7C,$61,$7C,$CF,$12,$01
        db      $04,$32,$1B,$09,$01,$E9,$F6,$32,$05,$09,$01,$A6,$7C,$FD,$00,$03
        db      $3A,$5C,$AE,$67,$7E,$58,$03,$4E,$5C,$90,$58,$AF,$7C,$02,$67,$5C
        db      $27,$7A,$04,$B2,$5C,$AE,$67,$A7,$58,$39,$7A,$02,$80,$5C,$AF,$7C
        db      $03,$99,$5C,$BE,$58,$50,$7A,$03,$B2,$5C,$AF,$7C,$67,$7A,$03,$B2
        db      $5C,$BE,$58,$67,$7A,$C1,$7C,$C8,$7C,$CF,$7C,$D4,$7C,$DD,$7C,$E2
        db      $7C,$E9,$7C,$F0,$7C,$06,$A4,$79,$04,$6F,$7B,$00,$07,$7D,$0F,$07
        db      $00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73
        db      $20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67
        db      $65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20
        db      $73,$61,$6D,$65,$20,$61,$73,$3F,$19,$7D,$34,$7D,$19,$7D,$34,$7D
        db      $00,$40,$40,$00,$CF,$99,$15,$09,$01,$B0,$FF,$12,$01,$17,$F7,$2C
        db      $25,$01,$4A,$7D,$4C,$01,$09,$01,$FE,$7C,$09,$01,$10,$7D,$17,$8C
        db      $F7,$2C,$1A,$01,$52,$7D,$53,$01,$03,$1F,$A8,$1E,$12,$01,$5C,$09
        db      $01,$F3,$FF,$54,$1D,$09,$01,$04,$7D,$B4,$1C,$12,$01,$02,$2F,$1F
        db      $12,$01,$28,$DF,$1B,$E9,$19,$02,$23,$F7,$15,$30,$8C,$FD,$00,$CF
        db      $99,$15,$2F,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12
        db      $01,$02,$08,$02,$EA,$03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79,$F2,$2C
        db      $02,$23,$F7,$15,$F3,$1D,$37,$23,$E0,$1D,$12,$01,$14,$DF,$1B,$2C
        db      $1A,$09,$01,$04,$7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19,$12,$01
        db      $0F,$DF,$1B,$2C,$1A,$30,$8C,$FD,$00,$CF,$99,$15,$5B,$8B,$09,$01
        db      $C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$09
        db      $7E,$E9,$1E,$E2,$03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02
        db      $23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E
        db      $30,$8C,$FD,$00,$CF,$99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05
        db      $41,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2
        db      $03,$47,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3
        db      $1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF
        db      $1B,$2C,$1A,$30,$8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E
        db      $CF,$12,$01,$04,$32,$1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E
        db      $6E,$72,$7E,$02,$B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03
        db      $F3,$6E,$7C,$54,$29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F
        db      $29,$68,$02,$4D,$6F,$29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
