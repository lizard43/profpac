; Professor Pac-Man question ROM PPQ8
; CPU address $4000-$7FFF when selected through port $F3
; Visual progression, image mirror and table setting memory.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ8_VISUAL_PROGRESSION_ACTIONS              equ     $6014
PPQ8_IMAGE_MIRROR_ACTIONS                    equ     $6ACF
PPQ8_TABLE_MEMORY_ACTIONS                    equ     $7DCD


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

; Complete byte-identical image record: PPQ2:$4002 (PICTURE_COUNT_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4831:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03
        db      $FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5
        db      $00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$3F,$F5,$00,$0F
        db      $FE,$94,$3F,$FF,$FF,$FF,$FE,$54,$0F,$FF,$FF,$FF,$FA,$54,$03,$FF
        db      $FF,$FF,$E9,$50,$01,$BF,$FF,$FE,$A5,$50,$00,$5A,$AA,$AA,$55,$40
        db      $00,$55,$55,$55,$55,$00,$00,$05,$55,$55,$50,$00
REPLICATED_IMAGE_4831_END:
; Complete byte-identical image record: PPQ2:$40A2 (PPQ2_SHARED_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_48D1:
        db      $05,$0C,$03,$1A    ; X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00,$3F,$F8,$00,$3F,$F9,$00,$3F,$F9,$00,$3F,$F9,$00,$3F
        db      $F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9
        db      $40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40
        db      $3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F
        db      $F9,$40,$3F,$F9,$40,$0A,$A9,$40,$01,$55,$40,$01,$55,$40
REPLICATED_IMAGE_48D1_END:
; Complete byte-identical image record: PPQ2:$40F4 (PPQ2_SHARED_IMG_02).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4923:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94,$05,$7F,$FF,$FF,$FE,$94,$03,$FF,$FF,$FF
        db      $FE,$94,$0F,$FF,$FF,$FF,$FA,$54,$3F,$FF,$FF,$FF,$A5,$54,$3F,$FE
        db      $AA,$AA,$95,$50,$FF,$FA,$55,$55,$55,$00,$FF,$E9,$55,$55,$54,$00
        db      $FF,$E5,$50,$00,$00,$00,$FF,$E5,$40,$00,$00,$00,$FF,$E5,$00,$00
        db      $00,$00,$FF,$FF,$FF,$FF,$FF,$80,$FF,$FF,$FF,$FF,$FF,$94,$FF,$FF
        db      $FF,$FF,$FF,$94,$FF,$FF,$FF,$FF,$FF,$94,$2A,$AA,$AA,$AA,$AA,$94
        db      $05,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$54
REPLICATED_IMAGE_4923_END:
; Complete byte-identical image record: PPQ2:$4194 (PPQ2_SHARED_IMG_03).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_49C3:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94,$05,$57,$FF,$FF,$FE,$94,$00,$03,$FF,$FF
        db      $FE,$54,$00,$03,$FF,$FF,$FA,$50,$00,$03,$FF,$FF,$FD,$50,$00,$00
        db      $AA,$AF,$FE,$40,$00,$00,$15,$57,$FF,$50,$00,$00,$15,$57,$FF,$90
        db      $FF,$C0,$00,$03,$FF,$94,$FF,$E0,$00,$03,$FF,$94,$3F,$F5,$00,$0F
        db      $FE,$94,$3F,$FF,$FF,$FF,$FE,$54,$0F,$FF,$FF,$FF,$FA,$54,$07,$FF
        db      $FF,$FF,$E9,$50,$01,$BF,$FF,$FE,$A5,$40,$00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00,$00,$01,$55,$55,$40,$00
REPLICATED_IMAGE_49C3_END:
        db      $80,$40,$60,$40,$FF,$80,$28,$30,$28,$30,$28,$30,$28,$30,$28
        db      $30,$28,$30,$28,$30,$28,$30

VISUAL_PROGRESSION_CORRECT_LOOP_1:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $46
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
VISUAL_PROGRESSION_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $46
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A63
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A65
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A67
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_1
        dw      XT_LITbyte
        db      $02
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
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2FD
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A69
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2FC
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_LOOP_2:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FB
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $46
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
VISUAL_PROGRESSION_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $46
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A63
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A65
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A67
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_1
        dw      XT_LITbyte
        db      $02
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
        dw      $F2FB
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2FB
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4A69
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $07
        dw      XT_gt
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_THREAD:
        rst     $08
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_1
        dw      VISUAL_PROGRESSION_CORRECT_LOOP_2
        dw      XT_RETURN

IMAGE_MIRROR_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_01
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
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
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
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
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_01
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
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
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $3F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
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
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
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
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_DIST_THREAD_3:
        rst     $08
        dw      IMAGE_MIRROR_DIST_THREAD_1
        dw      IMAGE_MIRROR_DIST_THREAD_2
        dw      XT_RETURN
TABLE_MEMORY_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
TABLE_MEMORY_CORRECT_LOOP_1_R:
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8427
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_07
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $8430
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_06
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F8
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0A
        dw      XT_gt
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

TABLE_MEMORY_CORRECT_LOOP_2:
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
TABLE_MEMORY_CORRECT_LOOP_2_R:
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
        dw      TABLE_MEMORY_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0A
        dw      XT_gt
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

TABLE_MEMORY_CORRECT_THREAD:
        rst     $08
        dw      TABLE_MEMORY_CORRECT_LOOP_1
        dw      TABLE_MEMORY_CORRECT_LOOP_2
        dw      XT_RETURN

; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 31 rows; 248 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_01:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
        db      $00,$00,$3F,$00,$03,$F0,$00,$00
        db      $00,$03,$C0,$00,$00,$0F,$00,$00
        db      $00,$0F,$00,$00,$00,$03,$C0,$00
        db      $00,$F0,$00,$00,$00,$00,$3C,$00
        db      $00,$C0,$00,$00,$00,$00,$0C,$00
        db      $03,$00,$00,$00,$00,$00,$03,$00
        db      $0F,$00,$00,$00,$00,$00,$03,$C0
        db      $0C,$00,$00,$00,$00,$00,$00,$C0
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $F0,$00,$00,$00,$00,$00,$00,$3C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $F0,$00,$00,$00,$00,$00,$00,$3C
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $0C,$00,$00,$00,$00,$00,$00,$C0
        db      $0F,$00,$00,$00,$00,$00,$03,$C0
        db      $03,$00,$00,$00,$00,$00,$03,$00
        db      $00,$C0,$00,$00,$00,$00,$0C,$00
        db      $00,$F0,$00,$00,$00,$00,$3C,$00
        db      $00,$0F,$00,$00,$00,$03,$C0,$00
        db      $00,$03,$C0,$00,$00,$0F,$00,$00
        db      $00,$00,$3F,$00,$03,$F0,$00,$00
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 31 rows; 248 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_02:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
        db      $00,$00,$3F,$00,$03,$F0,$00,$00
        db      $00,$03,$C0,$00,$00,$0F,$00,$00
        db      $00,$0F,$00,$00,$00,$03,$C0,$00
        db      $00,$F0,$00,$00,$00,$00,$3C,$00
        db      $00,$C0,$00,$00,$00,$00,$0C,$00
        db      $03,$00,$00,$00,$00,$00,$03,$00
        db      $0F,$00,$00,$00,$00,$00,$03,$C0
        db      $0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $F0,$00,$00,$00,$00,$00,$00,$3C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$0C
        db      $F0,$00,$00,$00,$00,$00,$00,$3C
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $30,$00,$00,$00,$00,$00,$00,$30
        db      $0C,$00,$00,$00,$00,$00,$00,$C0
        db      $0F,$00,$00,$00,$00,$00,$03,$C0
        db      $03,$00,$00,$00,$00,$00,$03,$00
        db      $00,$C0,$00,$00,$00,$00,$0C,$00
        db      $00,$F0,$00,$00,$00,$00,$3C,$00
        db      $00,$0F,$00,$00,$00,$03,$C0,$00
        db      $00,$03,$C0,$00,$00,$0F,$00,$00
        db      $00,$00,$3F,$00,$03,$F0,$00,$00
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 37 rows; 296 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_03:
        db      $0F,$12,$08,$25    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
        db      $00,$00,$3F,$03,$03,$F0,$00,$00
        db      $00,$03,$C0,$03,$00,$0F,$00,$00
        db      $00,$0F,$00,$03,$00,$03,$C0,$00
        db      $00,$F0,$00,$03,$00,$00,$3C,$00
        db      $00,$C0,$00,$03,$00,$00,$0C,$00
        db      $03,$00,$00,$03,$00,$00,$03,$00
        db      $0F,$00,$00,$03,$00,$00,$03,$C0
        db      $0C,$00,$00,$03,$00,$00,$00,$C0
        db      $30,$00,$00,$03,$00,$00,$00,$30
        db      $30,$00,$00,$03,$00,$00,$00,$30
        db      $F0,$00,$00,$03,$00,$00,$00,$3C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $C0,$00,$00,$03,$00,$00,$00,$0C
        db      $F0,$00,$00,$03,$00,$00,$00,$3C
        db      $30,$00,$00,$03,$00,$00,$00,$30
        db      $30,$00,$00,$03,$00,$00,$00,$30
        db      $0C,$00,$00,$03,$00,$00,$00,$C0
        db      $0F,$00,$00,$03,$00,$00,$03,$C0
        db      $03,$00,$00,$03,$00,$00,$03,$00
        db      $00,$C0,$00,$03,$00,$00,$0C,$00
        db      $00,$F0,$00,$03,$00,$00,$3C,$00
        db      $00,$0F,$00,$03,$00,$03,$C0,$00
        db      $00,$03,$C0,$03,$00,$0F,$00,$00
        db      $00,$00,$3F,$03,$03,$F0,$00,$00
        db      $00,$00,$03,$FF,$FF,$00,$00,$00
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $00,$00,$00,$03,$00,$00,$00,$00
        db      $0F
        db      $12,$08,$25,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$03,$FF,$FF
        db      $00,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00,$03,$C0,$03,$00
        db      $0F,$00,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00,$F0,$00,$03,$00
        db      $00,$3C,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$03,$00,$00,$03,$00
        db      $00,$03,$00,$0F,$00,$00,$03,$00,$00,$03,$C0,$0C,$0F,$FF,$FF,$FF
        db      $FF,$C0,$C0,$30,$00,$00,$03,$00,$00,$00,$30,$30,$00,$00,$03,$00
        db      $00,$00,$30,$F0,$00,$00,$03,$00,$00,$00,$3C,$C0,$00,$00,$03,$00
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00
        db      $00,$00,$0C,$F0,$00,$00,$03,$00,$00,$00,$3C,$30,$00,$00,$03,$00
        db      $00,$00,$30,$30,$00,$00,$03,$00,$00,$00,$30,$0C,$00,$00,$03,$00
        db      $00,$00,$C0,$0F,$00,$00,$03,$00,$00,$03,$C0,$03,$00,$00,$03,$00
        db      $00,$03,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$00,$F0,$00,$03,$00
        db      $00,$3C,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00,$03,$C0,$03,$00
        db      $0F,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00,$00,$03,$FF,$FF
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$0F,$12,$08,$25,$00
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00
        db      $00,$3F,$03,$03,$F0,$00,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00
        db      $0F,$00,$03,$00,$03,$C0,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00
        db      $C0,$00,$03,$00,$00,$0C,$00,$03,$00,$00,$03,$00,$00,$03,$00,$0F
        db      $00,$00,$03,$00,$00,$03,$C0,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$30
        db      $0C,$00,$03,$00,$00,$00,$30,$30,$0C,$00,$03,$00,$00,$00,$30,$F0
        db      $0C,$00,$03,$00,$00,$00,$3C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$F0
        db      $0C,$00,$03,$00,$00,$00,$3C,$30,$0C,$00,$03,$00,$00,$00,$30,$30
        db      $0C,$00,$03,$00,$00,$00,$30,$0C,$0C,$00,$03,$00,$00,$00,$C0,$0F
        db      $00,$00,$03,$00,$00,$03,$C0,$03,$00,$00,$03,$00,$00,$03,$00,$00
        db      $C0,$00,$03,$00,$00,$0C,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00
        db      $0F,$00,$03,$00,$03,$C0,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00
        db      $00,$3F,$03,$03,$F0,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$00,$0F,$12,$08,$25,$00,$00,$00,$03,$00
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00
        db      $00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00,$00,$3F,$03,$03
        db      $F0,$00,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00,$0F,$00,$03,$00
        db      $03,$C0,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00,$C0,$00,$03,$00
        db      $00,$0C,$00,$03,$00,$00,$03,$00,$00,$03,$00,$0F,$00,$00,$03,$00
        db      $00,$03,$C0,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$30,$0C,$00,$03,$00
        db      $00,$00,$30,$30,$0C,$00,$03,$00,$00,$00,$30,$F0,$0C,$00,$03,$00
        db      $00,$00,$3C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$F0,$0C,$00,$03,$00
        db      $00,$00,$3C,$30,$0C,$00,$03,$00,$00,$00,$30,$30,$0C,$00,$03,$00
        db      $00,$00,$30,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$0F,$00,$00,$03,$00
        db      $00,$03,$C0,$03,$00,$00,$03,$00,$00,$03,$00,$00,$C0,$00,$03,$00
        db      $00,$0C,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00,$0F,$00,$03,$00
        db      $03,$C0,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00,$00,$3F,$03,$03
        db      $F0,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00,$00,$00,$03,$00
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00
        db      $00,$00,$00,$0F,$12,$08,$25,$00,$00,$00,$03,$00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00
        db      $00,$03,$FF,$FF,$00,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00
        db      $03,$C0,$03,$00,$0F,$00,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00
        db      $F0,$00,$03,$00,$00,$3C,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$03
        db      $00,$00,$03,$00,$00,$03,$00,$0F,$00,$00,$03,$00,$00,$03,$C0,$0C
        db      $0F,$FF,$FF,$FF,$FF,$C0,$C0,$30,$0C,$00,$03,$00,$00,$C0,$30,$30
        db      $0C,$00,$03,$00,$00,$C0,$30,$F0,$0C,$00,$03,$00,$00,$C0,$3C,$C0
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0
        db      $0C,$00,$03,$00,$00,$C0,$0C,$F0,$0C,$00,$03,$00,$00,$C0,$3C,$30
        db      $0C,$00,$03,$00,$00,$C0,$30,$30,$0C,$00,$03,$00,$00,$C0,$30,$0C
        db      $0F,$FF,$FF,$FF,$FF,$C0,$C0,$0F,$00,$00,$03,$00,$00,$03,$C0,$03
        db      $00,$00,$03,$00,$00,$03,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$00
        db      $F0,$00,$03,$00,$00,$3C,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00
        db      $03,$C0,$03,$00,$0F,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00
        db      $00,$03,$FF,$FF,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_04:
        db      $11,$11,$09,$24    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $11,$11,$09,$23,$55,$55,$55,$55,$55
        db      $55,$55,$55,$54,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$75,$55,$55
        db      $55,$55,$55,$55,$55,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74
        db      $AA,$AA,$AA,$8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08
        db      $74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA
        db      $AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00
        db      $88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80
        db      $00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA
        db      $88,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A
        db      $AA,$AA,$A8,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA
        db      $AA,$8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74
        db      $80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08
        db      $74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00
        db      $00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00
        db      $88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80
        db      $00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA
        db      $A8,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$75,$55,$55,$55,$55
        db      $55,$55,$55,$74,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$55,$55,$55
        db      $55,$55,$55,$55,$55,$54
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_05:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_06:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54
        db      $11,$11,$09,$23,$55,$55,$55,$55,$55,$55,$55,$55
        db      $54,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$75,$55,$55,$55,$55,$55
        db      $55,$55,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA,$AA
        db      $8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80
        db      $00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA
        db      $88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88
        db      $AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00
        db      $00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74
        db      $80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA,$A8
        db      $74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA,$AA,$8A,$AA
        db      $AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8
        db      $88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A
        db      $AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00
        db      $08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88
        db      $00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$80,$00
        db      $00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74,$74
        db      $00,$00,$00,$00,$00,$00,$00,$74,$75,$55,$55,$55,$55,$55,$55,$55
        db      $74,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$55,$55,$55,$55,$55,$55
        db      $55,$55,$54
; Complete byte-identical image record: PPQ5:$5106 (VISUAL_ANALOGY_IMG_06).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_5C95:
        db      $11,$08,$09,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$2A,$AA,$00,$00
        db      $00,$00,$00,$00,$00,$A0,$02,$80,$00,$00,$00,$00,$00,$02,$80,$00
        db      $A0,$00,$00,$00,$00,$00,$02,$80,$00,$A0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00
        db      $00,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$02
        db      $80,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00
        db      $00,$02,$80,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00,$02,$80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
REPLICATED_IMAGE_5C95_END:
        db      $05,$00,$81,$14,$25,$55,$14,$F9,$53,$14,$CD,$52,$14,$A1,$51
        db      $14,$75,$50,$00,$86,$5D,$25,$55,$F9,$53,$CD,$52,$A1,$51,$00,$00
        db      $00,$00,$04,$00,$89,$00,$2C,$51,$56,$00,$2C,$99,$57,$C0,$2C,$51
        db      $56,$C0,$2C,$99,$57,$00,$00,$A7,$5D,$04,$00,$89,$00,$2C,$17,$5A
        db      $00,$2C,$56,$5B,$C0,$2C,$17,$5A,$C0,$2C,$56,$5B,$00,$00,$BE,$5D
        db      $51,$56,$51,$56,$51,$56,$51,$56,$17,$5A,$17,$5A,$17,$5A,$17,$5A
        db      $00,$40,$C0,$80,$00,$40,$00,$40,$A4,$5D,$BB,$5D,$83,$5D,$D2,$5D
        db      $DA,$5D,$98,$5D,$E2,$5D,$E6,$5D,$A0,$5D,$51,$56,$17,$5A,$75,$50
        db      $00,$00,$00,$51,$56,$17,$5A,$7D,$4E,$C0,$40,$00,$51,$56,$D8,$58
        db      $79,$4F,$40,$C0,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$C0,$03,$00,$00
        db      $C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$A0,$00,$00,$00
        db      $B0,$04,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00
        db      $00,$00,$90,$00,$00,$BA,$FF,$C0,$03,$00,$00,$C0,$00,$00,$23,$00
        db      $00,$00,$B0,$04,$00,$00,$00,$50,$00,$00,$00,$B0,$04,$00,$00,$00
        db      $00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$50,$00
        db      $BA,$FF,$C0,$01,$00,$00,$C0,$00,$00,$46,$00,$00,$00,$B0,$04,$00
VISUAL_PROGRESSION_SETUP_RENDER:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $FF9C
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5DF0
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5DF6
        dw      XT_at
        dw      XT_I
        dw      XT_plus
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $2D
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_RETURN

VISUAL_PROGRESSION_PRESENT_THREAD:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $3C
        dw      XT_LIT
        dw      $FFEE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $0064
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFEE
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

        db      $17,$5E,$42,$5E,$6D,$5E,$18,$63
        db      $6F,$6E,$74,$69,$6E,$75,$65,$20,$74,$68,$65,$20,$70,$72,$6F,$67
        db      $72,$65,$73,$73,$69,$6F,$6E

VISUAL_PROGRESSION_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFBA
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $5EF0
        dw      XT_LIT
        dw      $5EEA
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      VISUAL_PROGRESSION_SETUP_RENDER
        dw      VISUAL_PROGRESSION_PRESENT_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5E02
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5DFC
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      VISUAL_PROGRESSION_PRESENT_THREAD
        dw      XT_LITbyte
        db      $50
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      VISUAL_PROGRESSION_CORRECT_THREAD
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5DEA
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      PORT_SCREEN_CONTROL_1
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5E0B
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5E05
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      VISUAL_PROGRESSION_PRESENT_THREAD
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $50
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5E14
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5E0E
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      VISUAL_PROGRESSION_PRESENT_THREAD
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $50
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_ACTIONS:
        db      $04    ; action count
        dw      VISUAL_PROGRESSION_SETUP_ACTION    ; setup action
        dw      VISUAL_PROGRESSION_CORRECT_ACTION    ; correct answer
        dw      VISUAL_PROGRESSION_SECOND_ACTION    ; second answer
        dw      VISUAL_PROGRESSION_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 3.
VISUAL_PROGRESSION_VFIXED_T3_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ8_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
VISUAL_PROGRESSION_VFIXED_T5_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BONE
        dw      XT_LIT
        dw      PPQ8_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
VISUAL_PROGRESSION_V2_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN
        db      $10,$10,$09,$21
        db      $00,$00,$00,$0C,$03,$00,$00,$00,$00,$00,$00,$00,$0C,$0C,$00,$00
        db      $00,$00,$00,$00,$0C,$03,$0C,$30,$00,$00,$00,$00,$00,$0C,$0C,$0C
        db      $30,$00,$00,$00,$00,$00,$03,$0C,$0C,$0C,$00,$00,$00,$00,$00,$03
        db      $30,$30,$0C,$00,$00,$00,$00,$00,$03,$30,$30,$30,$00,$00,$00,$00
        db      $00,$03,$0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0,$00,$00
        db      $00,$00,$00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FF,$75,$5D,$DF
        db      $C0,$00,$00,$00,$0F,$D5,$75,$5D,$75,$7C,$00,$00,$00,$3F,$55,$55
        db      $55,$55,$5F,$00,$00,$00,$0F,$D5,$55,$55,$55,$FC,$00,$00,$00,$0C
        db      $FD,$55,$55,$7F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC,$FF,$40
        db      $00,$0F,$FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$FF,$FF,$FF,$FF
        db      $00,$D0,$00,$0E,$BF,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF
        db      $FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$E7
        db      $FF,$FF,$FF,$FD,$03,$40,$00,$F3,$FF,$FF,$FF,$FF,$F4,$0D,$00,$0F
        db      $F3,$EB,$FF,$FF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$FF,$FF,$FF,$00
        db      $00,$FE,$7C,$3E,$7F,$FF,$FF,$40,$3F,$00,$F9,$FF,$0F,$E7,$FF,$F5
        db      $1F,$FF,$00,$FF,$FF,$C0,$FF,$FF,$D3,$FF,$FF,$00,$3E,$7F,$FF,$00
        db      $00,$0F,$FF,$FC,$00,$0F,$A7,$FF,$FF,$FF,$FF,$FF,$F0,$00,$03,$FE
        db      $DF,$FF,$FF,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$F0,$00,$00
        db      $00,$00,$3F,$FF,$FF,$FC,$00,$00,$00,$10,$0D,$09,$1E,$00,$00,$00
        db      $00,$30,$00,$00,$00,$00,$00,$00,$00,$C0,$30,$C0,$00,$00,$00,$00
        db      $00,$00,$30,$C0,$C0,$00,$00,$00,$00,$00,$30,$30,$C3,$00,$00,$00
        db      $00,$00,$00,$0C,$0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0
        db      $00,$00,$00,$00,$00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FF,$5D
        db      $75,$DF,$C0,$00,$00,$00,$0F,$D5,$5D,$57,$55,$7C,$00,$00,$00,$3F
        db      $55,$55,$55,$55,$5F,$00,$00,$00,$0F,$D5,$55,$55,$55,$FC,$00,$00
        db      $00,$0C,$FD,$55,$55,$7F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC
        db      $FF,$40,$00,$0F,$FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$FF,$FF
        db      $FF,$FF,$00,$D0,$00,$0E,$BF,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F
        db      $FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF,$FF,$FD,$00,$D0,$00
        db      $0F,$E7,$FF,$FF,$FF,$FD,$03,$40,$00,$F3,$FF,$FF,$FF,$FF,$F4,$0D
        db      $00,$0F,$F3,$EB,$FF,$FF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$FF,$FF
        db      $FF,$00,$00,$FE,$7C,$3E,$7F,$FF,$FF,$40,$3F,$00,$F9,$FF,$0F,$E7
        db      $FF,$F5,$1F,$FF,$00,$FF,$FF,$C0,$FF,$FF,$D3,$FF,$FF,$00,$3E,$7F
        db      $FF,$00,$00,$0F,$FF,$FC,$00,$0F,$A7,$FF,$FF,$FF,$FF,$FF,$F0,$00
        db      $03,$FE,$DF,$FF,$FF,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$F0
        db      $00,$00,$00,$00,$3F,$FF,$FF,$FC,$00,$00,$00,$10,$10,$09,$21,$00
        db      $00,$00,$0C,$03,$00,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00,$00
        db      $00,$00,$00,$00,$C3,$0C,$03,$00,$00,$00,$00,$00,$00,$C3,$03,$03
        db      $00,$00,$00,$00,$00,$03,$03,$03,$0C,$00,$00,$00,$00,$00,$03,$00
        db      $C0,$CC,$00,$00,$00,$00,$00,$00,$C0,$C0,$CC,$00,$00,$00,$00,$00
        db      $00,$30,$C3,$0C,$00,$00,$00,$00,$00,$00,$30,$C3,$03,$00,$00,$00
        db      $00,$00,$00,$FF,$FF,$F3,$00,$00,$00,$00,$00,$3F,$77,$55,$DF,$F0
        db      $00,$00,$00,$03,$D5,$D7,$55,$D5,$7F,$00,$00,$00,$0F,$55,$55,$55
        db      $55,$5F,$C0,$00,$00,$03,$F5,$55,$55,$55,$7F,$00,$00,$00,$03,$0F
        db      $D5,$55,$57,$F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$FC,$0F,$00,$00,$7C
        db      $3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FF,$FF,$FF,$00
        db      $00,$70,$07,$EF,$FF,$FF,$FF,$FF,$00,$00,$70,$07,$E7,$FF,$FF,$FF
        db      $FF,$00,$00,$70,$07,$F9,$FF,$FF,$FF,$FF,$00,$00,$1C,$07,$FA,$FF
        db      $FF,$FF,$FF,$00,$00,$07,$01,$FF,$FF,$FF,$FF,$FC,$F0,$00,$01,$F1
        db      $F9,$FF,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$FF,$FF,$F3,$FF,$C0
        db      $0F,$C0,$1F,$EF,$FF,$FF,$C3,$FF,$F0,$0F,$FF,$45,$FF,$FF,$FF,$0F
        db      $FF,$F0,$0F,$EF,$FC,$7F,$FF,$F0,$3F,$FF,$F0,$03,$E7,$FF,$C0,$00
        db      $03,$FF,$FF,$C0,$00,$FB,$9F,$FF,$FF,$FF,$FF,$FF,$00,$00,$3F,$E9
        db      $FF,$FF,$FF,$FF,$FC,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00,$00
        db      $00,$03,$FF,$FF,$FF,$C0,$00,$00,$10,$10,$09,$21,$00,$00,$03,$00
        db      $03,$00,$00,$00,$00,$00,$00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00
        db      $C0,$30,$0C,$00,$C0,$00,$00,$00,$03,$00,$30,$30,$00,$C0,$00,$00
        db      $00,$03,$00,$0C,$30,$00,$30,$00,$00,$00,$00,$C0,$0C,$30,$00,$30
        db      $00,$00,$00,$00,$C0,$0C,$0C,$00,$30,$00,$00,$00,$00,$30,$0C,$0C
        db      $00,$C0,$00,$00,$00,$00,$0C,$03,$03,$03,$00,$00,$00,$00,$00,$03
        db      $FF,$FF,$F3,$00,$00,$00,$00,$00,$3F,$57,$55,$DF,$F0,$00,$00,$00
        db      $03,$D7,$55,$D5,$75,$7F,$00,$00,$00,$0F,$55,$55,$55,$55,$5F,$C0
        db      $00,$00,$03,$F5,$55,$55,$55,$7F,$00,$00,$00,$03,$0F,$D5,$55,$57
        db      $F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$FC,$0F,$00,$00,$7C,$3F,$FF,$C0
        db      $00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FF,$FF,$FF,$00,$00,$70,$07
        db      $EF,$FF,$FF,$FF,$FF,$00,$00,$70,$07,$E7,$FF,$FF,$FF,$FF,$00,$00
        db      $70,$07,$F9,$FF,$FF,$FF,$FF,$00,$00,$1C,$07,$FA,$FF,$FF,$FF,$FF
        db      $00,$00,$07,$01,$FF,$FF,$FF,$FF,$FC,$F0,$00,$01,$F1,$F9,$FF,$FF
        db      $FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$FF,$FF,$F3,$FF,$C0,$0F,$C0,$1F
        db      $EF,$FF,$FF,$C3,$FF,$F0,$0F,$FF,$45,$FF,$FF,$FF,$0F,$FF,$F0,$0F
        db      $EF,$FC,$7F,$FF,$F0,$3F,$FF,$F0,$03,$E7,$FF,$C0,$00,$03,$FF,$FF
        db      $C0,$00,$FB,$9F,$FF,$FF,$FF,$FF,$FF,$00,$00,$3F,$E9,$FF,$FF,$FF
        db      $FF,$FC,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$03,$FF
        db      $FF,$FF,$C0,$00,$00,$10,$0D,$09,$1E,$00,$00,$00,$00,$30,$00,$00
        db      $00,$00,$00,$00,$00,$C0,$30,$C0,$00,$00,$00,$00,$00,$00,$30,$C0
        db      $C0,$00,$00,$00,$00,$00,$30,$30,$C3,$00,$00,$00,$00,$00,$00,$0C
        db      $0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0,$00,$00,$00,$00
        db      $00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$C3,$5D,$75,$DF,$C0,$00
        db      $00,$00,$0F,$D5,$5D,$57,$55,$3C,$00,$00,$00,$3F,$55,$55,$55,$55
        db      $4F,$00,$00,$00,$0F,$D5,$55,$55,$50,$FC,$00,$00,$00,$0C,$FD,$55
        db      $55,$3F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC,$FF,$40,$00,$0F
        db      $FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$3F,$FF,$FF,$FF,$00,$D0
        db      $00,$0E,$BF,$C3,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FC,$03,$FF,$FD
        db      $00,$D0,$00,$0F,$9F,$FF,$F3,$FF,$FD,$00,$D0,$00,$0F,$E7,$FF,$CF
        db      $FF,$FD,$03,$40,$00,$F3,$FF,$FF,$CF,$FF,$F4,$0D,$00,$0F,$F3,$EB
        db      $FF,$CF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$C0,$0F,$FF,$00,$00,$FE
        db      $7F,$3E,$7F,$FF,$F3,$40,$3F,$00,$F9,$FF,$CF,$E7,$FF,$F5,$1F,$FF
        db      $00,$FF,$FC,$00,$FF,$FF,$D3,$03,$FF,$00,$3E,$7C,$F0,$00,$00,$0F
        db      $FC,$FC,$00,$00,$03,$FF,$FC,$FF,$FF,$FF,$00,$00,$03,$FE,$DF,$FF
        db      $3F,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$00
        db      $3F,$FF,$FF,$3C,$00,$00,$00,$11,$07,$09,$19,$00,$00,$00,$3F,$FF
        db      $FC,$00,$00,$00,$00,$00,$30,$C0,$00,$03,$F0,$00,$00,$00,$03,$F0
        db      $00,$00,$00,$0F,$00,$00,$00,$0F,$C0,$00,$00,$00,$03,$C0,$00,$00
        db      $03,$F0,$00,$00,$00,$3F,$00,$00,$00,$03,$3F,$00,$00,$0F,$C3,$00
        db      $00,$00,$03,$C0,$FF,$FF,$F0,$3F,$3F,$D0,$00,$03,$FF,$00,$00,$0F
        db      $FF,$F0,$F4,$00,$03,$FF,$CF,$FF,$FF,$FF,$C0,$34,$00,$03,$AF,$F0
        db      $FF,$FF,$FF,$40,$34,$00,$03,$E7,$FF,$00,$FF,$FF,$40,$34,$00,$03
        db      $E7,$FF,$FC,$FF,$FF,$40,$34,$00,$03,$F9,$FF,$F3,$FF,$FF,$40,$D0
        db      $00,$3C,$FF,$FF,$F3,$FF,$FD,$03,$40,$03,$FC,$FA,$FF,$F3,$FF,$FD
        db      $3D,$00,$0F,$FF,$3E,$7F,$F0,$03,$FF,$C0,$00,$3F,$9F,$CF,$9F,$FF
        db      $FC,$D0,$0F,$C0,$3E,$75,$73,$F9,$FF,$FD,$47,$FF,$D0,$55,$55,$50
        db      $3F,$FF,$F5,$54,$5F,$50,$15,$55,$55,$55,$50,$03,$FD,$15,$50,$55
        db      $15,$5F,$DF,$7F,$FF,$FD,$54,$00,$55,$55,$B7,$FF,$CF,$FF,$FF,$D5
        db      $40,$41,$11,$FF,$FF,$F0,$3F,$FC,$15,$40,$11,$55,$0F,$FF,$FF,$CF
        db      $00,$01,$50,$00,$00,$00,$00,$00,$00,$00,$01,$00,$10,$0D,$09,$1E
        db      $00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$03,$0C,$00
        db      $00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0
        db      $CC,$00,$00,$00,$00,$00,$00,$30,$C3,$0C,$00,$00,$00,$00,$00,$00
        db      $30,$C3,$03,$00,$00,$00,$00,$00,$00,$FF,$FC,$33,$00,$00,$00,$00
        db      $00,$3F,$77,$55,$0F,$F0,$00,$00,$00,$03,$D5,$D7,$55,$D5,$7F,$00
        db      $00,$00,$0F,$55,$55,$55,$55,$5F,$C0,$00,$00,$03,$F5,$55,$55,$55
        db      $7F,$00,$00,$00,$03,$0F,$D5,$55,$77,$F3,$00,$00,$1F,$F3,$F0,$3F
        db      $FF,$3C,$0F,$00,$00,$7C,$3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F
        db      $FF,$FF,$FC,$FF,$FF,$00,$00,$70,$07,$EF,$FF,$C0,$FF,$FF,$00,$00
        db      $70,$07,$E7,$FF,$0F,$FF,$FF,$00,$00,$70,$07,$F9,$FF,$3F,$FF,$FF
        db      $00,$00,$1C,$07,$FA,$FC,$FF,$FF,$FF,$00,$00,$07,$01,$FF,$FC,$FF
        db      $FF,$FC,$F0,$00,$01,$F1,$F9,$FC,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE
        db      $7F,$03,$FF,$F3,$FF,$C0,$0F,$C0,$1F,$EF,$F3,$FF,$CF,$FF,$F0,$0F
        db      $FF,$45,$FF,$CF,$FF,$3F,$FF,$F0,$0F,$EF,$FC,$7F,$0F,$F0,$FF,$FF
        db      $F0,$03,$E7,$F0,$00,$00,$03,$FF,$FF,$C0,$00,$FB,$0F,$FF,$FF,$0F
        db      $FF,$FF,$00,$00,$3C,$E9,$FF,$FF,$F0,$C3,$FC,$00,$00,$00,$FF,$FF
        db      $FF,$FC,$0F,$00,$00,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$00,$10,$07
        db      $09,$18,$00,$00,$00,$FF,$FC,$30,$00,$00,$00,$00,$00,$3F,$00,$00
        db      $0F,$F0,$00,$00,$00,$03,$C0,$00,$00,$00,$3F,$00,$00,$00,$0F,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$03,$F0,$00,$00,$00,$3F,$00,$00,$00
        db      $03,$0F,$C0,$00,$03,$F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$3C,$0F,$00
        db      $00,$7C,$3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FC,$FF
        db      $FF,$00,$00,$70,$07,$EF,$FF,$C0,$FF,$FF,$00,$00,$70,$07,$E7,$FF
        db      $0F,$FF,$FF,$00,$00,$70,$07,$F9,$FF,$3F,$FF,$FF,$00,$00,$1C,$07
        db      $FA,$FC,$FF,$FF,$FF,$00,$00,$07,$01,$FF,$FC,$FF,$FF,$FC,$F0,$00
        db      $01,$F1,$F9,$FC,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$03,$FF,$F3
        db      $FF,$C0,$0F,$C0,$1F,$EF,$F7,$FF,$CF,$FF,$F0,$0F,$FF,$45,$FF,$5F
        db      $FD,$7F,$FF,$F0,$0F,$E5,$54,$7F,$5F,$F4,$57,$FF,$F0,$03,$D5,$55
        db      $55,$55,$41,$55,$D5,$C0,$15,$55,$05,$55,$5F,$1D,$55,$55,$40,$55
        db      $5C,$E9,$55,$FF,$F0,$C5,$55,$54,$51,$50,$FF,$77,$FF,$FC,$0D,$41
        db      $54,$05,$40,$03,$FF,$FF,$FF,$C0,$50,$50,$00,$00,$90,$51,$00,$05
        db      $00,$00,$02,$00,$00,$80,$A7,$FF,$00,$00,$18,$FC,$00,$00,$00,$00
        db      $40,$00,$00,$CB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$48,$00,$DD
        db      $FF,$00,$02,$00,$00,$80,$B0,$FF,$00,$00,$18,$FC,$00,$00,$00,$00
        db      $40,$00,$00,$F3,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$51,$00,$B6
        db      $FF,$00,$02,$00,$00,$80,$A7,$FF,$00,$00,$18,$FC,$00,$00,$00,$00
        db      $C0,$00,$00,$19,$00,$00,$00,$E8,$03,$00,$C1,$68,$E1,$68,$01,$69
        db      $09,$00,$00,$0F,$0F,$0F,$0B,$07,$06,$1C,$77,$68,$69,$63,$68,$20
        db      $69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D
        db      $61,$67,$65,$20,$3F,$20,$14,$77,$68,$69,$63,$68,$20,$69,$73,$20
        db      $74,$68,$65,$20,$73,$61,$6D,$65,$20,$3F,$20,$30,$69,$4D,$69,$02
        db      $00,$81,$0A,$43,$60,$06,$70,$61,$00,$69,$69,$02,$00,$81,$0A,$82
        db      $62,$06,$AF,$63,$00,$75,$69,$03,$00,$81,$0A,$43,$60,$0A,$DC,$64
        db      $0A,$EE,$65,$00,$81,$69,$03,$00,$81,$0A,$82,$62,$0A,$D3,$66,$0A
        db      $E5,$67,$00,$90,$69

IMAGE_MIRROR_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF74
        dw      XT_LIT
        dw      $FFF6
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6962
        dw      XT_at
        dw      XT_LIT
        dw      $6921
        dw      XT_LIT
        dw      $6927
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $6966
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $FFBE
        dw      XT_LIT
        dw      $FFD0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      PORT_PATTERN_SOURCE_LO
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6962
        dw      XT_at
        dw      XT_LIT
        dw      $6930
        dw      XT_equal
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $6966
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $50
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $6927
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6962
        dw      XT_at
        dw      XT_LIT
        dw      $694D
        dw      XT_equal
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_SECOND_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_SECOND_ACTION_C:
        dw      XT_LIT
        dw      $6972
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $50
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      IMAGE_MIRROR_DIST_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $698D
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $1D
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6962
        dw      XT_at
        dw      XT_LIT
        dw      $694D
        dw      XT_equal
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_REMAINING_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_REMAINING_ACTION_C:
        dw      XT_LIT
        dw      $6966
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $50
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      IMAGE_MIRROR_DIST_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $697E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $1D
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_ACTIONS:
        db      $04    ; action count
        dw      IMAGE_MIRROR_SETUP_ACTION    ; setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION    ; correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION    ; second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 2.
IMAGE_MIRROR_V0_1_T0_2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_IMAGE_MIRROR_ACTIONS
        dw      XT_RETURN
; Complete byte-identical image record: PPQ6:$6A76 (HAND_MEMORY_IMG_11).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6AE6:
        db      $0E,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$50,$40,$00,$00,$00,$00,$00,$00,$10
        db      $4F,$FF,$FF,$FF,$FF,$FF,$FF,$10,$4C,$00,$00,$00,$00,$00,$03,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$00,$00,$00,$00,$00,$03,$10,$4F,$FF,$FF,$FF,$FF,$FF,$FF,$10
        db      $40,$00,$00,$00,$00,$00,$00,$10,$55,$55,$55,$55,$55,$55,$55,$50
REPLICATED_IMAGE_6AE6_END:
; Complete byte-identical image record: PPQ6:$6B6A (HAND_MEMORY_IMG_12).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6BDA:
        db      $0E,$0E,$08,$1D    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$10,$40,$00,$00,$00
        db      $00,$00,$00,$10,$40,$00,$00,$00,$00,$00,$00,$4F,$10,$00,$00,$00
        db      $00,$00,$00,$4F,$10,$00,$00,$00,$00,$00,$01,$30,$C4,$00,$00,$00
        db      $00,$00,$01,$30,$C4,$00,$00,$00,$00,$00,$04,$CA,$31,$00,$00,$00
        db      $00,$00,$04,$CA,$31,$00,$00,$00,$00,$00,$13,$2A,$8C,$40,$00,$00
        db      $00,$00,$13,$2A,$8C,$40,$00,$00,$00,$00,$4C,$AA,$A3,$10,$00,$00
        db      $00,$00,$4C,$AA,$A3,$10,$00,$00,$00,$01,$32,$AA,$A8,$C4,$00,$00
        db      $00,$01,$32,$AA,$A8,$C4,$00,$00,$00,$04,$CA,$AA,$AA,$31,$00,$00
        db      $00,$04,$CA,$AA,$AA,$31,$00,$00,$00,$13,$2A,$AA,$AA,$8C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$8C,$40,$00,$00,$4C,$AA,$AA,$AA,$A3,$10,$00
        db      $00,$4C,$AA,$AA,$AA,$A3,$10,$00,$01,$32,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$A8,$C4,$00,$04,$CA,$AA,$AA,$AA,$AA,$31,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$31,$00,$13,$00,$00,$00,$00,$00,$0C,$40
        db      $13,$FF,$FF,$FF,$FF,$FF,$FC,$40,$40,$00,$00,$00,$00,$00,$00,$10
        db      $55,$55,$55,$55,$55,$55,$55,$50
REPLICATED_IMAGE_6BDA_END:
; Complete byte-identical image record: PPQ6:$6C56 (HAND_MEMORY_IMG_13).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6CC6:
        db      $0F,$0F,$08,$20    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00,$00
        db      $00,$00,$00,$13,$C4,$00,$00,$00,$00,$00,$00,$4C,$31,$00,$00,$00
        db      $00,$00,$01,$32,$8C,$40,$00,$00,$00,$00,$04,$CA,$A3,$10,$00,$00
        db      $00,$00,$13,$2A,$A8,$C4,$00,$00,$00,$00,$4C,$AA,$AA,$31,$00,$00
        db      $00,$01,$32,$AA,$AA,$8C,$40,$00,$00,$04,$CA,$AA,$AA,$A3,$10,$00
        db      $00,$13,$2A,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$AA,$31,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$A3,$10
        db      $13,$2A,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$AA,$31
        db      $4C,$AA,$AA,$AA,$AA,$AA,$AA,$31,$13,$2A,$AA,$AA,$AA,$AA,$A8,$C4
        db      $04,$CA,$AA,$AA,$AA,$AA,$A3,$10,$01,$32,$AA,$AA,$AA,$AA,$8C,$40
        db      $00,$4C,$AA,$AA,$AA,$AA,$31,$00,$00,$13,$2A,$AA,$AA,$A8,$C4,$00
        db      $00,$04,$CA,$AA,$AA,$A3,$10,$00,$00,$01,$32,$AA,$AA,$8C,$40,$00
        db      $00,$00,$4C,$AA,$AA,$31,$00,$00,$00,$00,$13,$2A,$A8,$C4,$00,$00
        db      $00,$00,$04,$CA,$A3,$10,$00,$00,$00,$00,$01,$32,$8C,$40,$00,$00
        db      $00,$00,$00,$4C,$31,$00,$00,$00,$00,$00,$00,$13,$C4,$00,$00,$00
        db      $00,$00,$00,$04,$10,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00
REPLICATED_IMAGE_6CC6_END:
; Complete byte-identical image record: PPQ6:$6D5A (HAND_MEMORY_IMG_14).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6DCA:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$05,$40,$05,$40,$00,$00
        db      $00,$00,$54,$3F,$F0,$54,$00,$00,$00,$01,$43,$C0,$0F,$05,$00,$00
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00,$00,$14,$C2,$AA,$AA,$0C,$50,$00
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00,$01,$4C,$AA,$AA,$AA,$A8,$C5,$00
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40,$01,$4C,$AA,$AA,$AA,$A8,$C5,$00
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00,$00,$14,$C2,$AA,$AA,$0C,$50,$00
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00,$00,$01,$43,$C0,$0F,$05,$00,$00
        db      $00,$00,$54,$3F,$F0,$54,$00,$00,$00,$00,$05,$40,$05,$40,$00,$00
        db      $00,$00,$00,$55,$54,$00,$00,$00
REPLICATED_IMAGE_6DCA_END:
; Complete byte-identical image record: PPQ6:$6E56 (HAND_MEMORY_IMG_15).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6EC6:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$15,$55,$55,$50,$00,$00,$00,$00,$40,$00,$00,$04,$00,$00
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00,$00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00,$00,$00,$40,$00,$00,$04,$00,$00
        db      $00,$00,$15,$55,$55,$50,$00,$00
REPLICATED_IMAGE_6EC6_END:
; Complete byte-identical image record: PPQ6:$6F52 (HAND_MEMORY_IMG_16).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6FC2:
        db      $0E,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$50,$50,$00,$00,$00
        db      $00,$00,$05,$0F,$05,$00,$00,$00,$00,$00,$50,$F0,$F0,$50,$00,$00
        db      $00,$05,$0F,$0A,$0F,$05,$00,$00,$00,$50,$F0,$AA,$A0,$F0,$50,$00
        db      $05,$0F,$0A,$AA,$AA,$0F,$05,$00,$10,$F0,$AA,$AA,$AA,$A0,$F0,$40
        db      $4F,$0A,$AA,$AA,$AA,$AA,$0F,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4F,$0A,$AA,$AA,$AA,$AA,$0F,$10
        db      $10,$F0,$AA,$AA,$AA,$A0,$F0,$40,$05,$0F,$0A,$AA,$AA,$0F,$05,$00
        db      $00,$50,$F0,$AA,$A0,$F0,$50,$00,$00,$05,$0F,$0A,$0F,$05,$00,$00
        db      $00,$00,$50,$F0,$F0,$50,$00,$00,$00,$00,$05,$0F,$05,$00,$00,$00
        db      $00,$00,$00,$50,$50,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00
REPLICATED_IMAGE_6FC2_END:
; Complete byte-identical image record: PPQ6:$7046 (HAND_MEMORY_IMG_17).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_70B6:
        db      $0F,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$55,$54,$00,$00,$00,$01,$00,$00,$00,$01,$00,$00
        db      $00,$04,$FF,$FF,$FF,$FC,$40,$00,$00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$04,$C0,$00,$00,$0C,$40,$00,$00,$04,$FF,$FF,$FF,$FC,$40,$00
        db      $00,$01,$00,$00,$00,$01,$00,$00,$00,$00,$55,$55,$55,$54,$00,$00
REPLICATED_IMAGE_70B6_END:
; -----------------------------------------------------------------------------
; TABLE_SETTING_MEMORY native 2-bpp image
; 4 bytes/row = 16 pixels, 31 rows; 124 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
TABLE_MEMORY_IMG_01:
        db      $EF,$10,$04,$1F    ; X reference, Y reference, source-byte width, height
        db      $14,$25,$3E,$01
        db      $00,$00,$00,$06
        db      $00,$00,$00,$0A
        db      $00,$00,$00,$1A
        db      $01,$A9,$00,$2A
        db      $02,$5A,$00,$2A
        db      $06,$6A,$40,$6A
        db      $09,$AA,$80,$6A
        db      $09,$AA,$80,$6A
        db      $09,$AA,$80,$6A
        db      $09,$AA,$80,$6A
        db      $09,$AA,$80,$66
        db      $06,$66,$40,$66
        db      $01,$A9,$00,$26
        db      $00,$64,$00,$16
        db      $00,$64,$00,$06
        db      $00,$64,$00,$06
        db      $00,$64,$00,$06
        db      $00,$64,$00,$06
        db      $00,$64,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00,$3F
        db      $00,$FC,$00
; -----------------------------------------------------------------------------
; TABLE_SETTING_MEMORY native 2-bpp image
; 2 bytes/row = 8 pixels, 28 rows; 56 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
TABLE_MEMORY_IMG_02:
        db      $15,$0D,$02,$1C    ; X reference, Y reference, source-byte width, height
        db      $14,$25
        db      $3E,$44
        db      $40,$88
        db      $80,$88
        db      $80,$88
        db      $80,$88
        db      $80,$88
        db      $80,$88
        db      $80,$99
        db      $80,$AA
        db      $80,$99
        db      $80,$6A
        db      $40,$19
        db      $00,$19
        db      $00,$19
        db      $00,$19
        db      $00,$19
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F
        db      $00,$3F,$00,$08,$09,$03,$16,$08,$00,$00,$02,$00,$00,$02,$00
        db      $00,$00,$80,$00,$00,$20,$00,$00,$20,$00,$00,$80,$2A,$00,$80,$80
        db      $00,$22,$00,$00,$0A,$00,$00,$08,$00,$00,$08,$00,$00,$20,$00,$00
        db      $80,$00,$00,$80,$00,$02,$00,$00,$08,$00,$00,$20,$00,$00,$20,$00
        db      $00,$80,$00,$00,$80,$00,$00,$80,$00,$00,$14,$13,$0C,$27,$1D,$20
        db      $30,$00,$00,$00,$01,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55
        db      $40,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$50,$00,$00,$00
        db      $00,$00,$01,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00,$05,$55
        db      $55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55
        db      $55,$50,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00
        db      $00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$00,$01,$55,$55
        db      $55,$55,$55,$55,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55
        db      $55,$55,$40,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00
        db      $00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55
        db      $55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55,$55,$55,$55,$55
        db      $55,$55,$50,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00
        db      $00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00
        db      $00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00
        db      $00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55
        db      $55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55,$55,$55,$55,$55
        db      $55,$55,$50,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00
        db      $00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00,$01,$55,$55
        db      $55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55
        db      $55,$54,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00
        db      $00,$00,$15,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$05,$55
        db      $55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$01,$55,$55,$55,$55,$55
        db      $55,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$50,$00,$00,$00
        db      $00,$00,$00,$05,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$00
        db      $00,$00,$00,$00,$00,$13,$13,$0C,$27,$1D,$20,$30,$00,$00,$00,$05
        db      $55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$50,$00
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$05,$55,$55
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00,$00
        db      $01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$01,$55,$55,$55
        db      $55,$55,$55,$55,$50,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55
        db      $54,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$40,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00
        db      $00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$55
        db      $55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55
        db      $55,$50,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$55,$55,$50,$00,$00,$00,$00,$00,$00
        db      $00,$05,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55
        db      $55,$50,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00
        db      $00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$05,$55,$55,$55
        db      $55,$55,$55,$55,$55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$15,$55,$55,$55
        db      $55,$55,$55,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55
        db      $54,$00,$00,$00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00
        db      $01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$55,$55,$55
        db      $55,$55,$55,$55,$40,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$54,$00,$00,$00,$00
        db      $00,$00,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$15,$55
        db      $55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$50,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$54,$00,$00,$00,$00,$00,$00
        db      $14,$13,$0C,$27,$1D,$20,$30,$00,$00,$00,$00,$55,$55,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00
        db      $00,$01,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$05,$55,$55
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$40
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00
        db      $00,$05,$55,$55,$55,$55,$55,$54,$00,$00,$00,$00,$00,$01,$55,$55
        db      $55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55
        db      $00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$40,$00,$00,$00
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15
        db      $55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$55
        db      $54,$00,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$54,$00,$00,$00
        db      $00,$00,$00,$00,$05,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00
        db      $01,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$15,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00
        db      $01,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55
        db      $54,$00,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$54,$00,$00,$00
        db      $00,$00,$00,$01,$55,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$15
        db      $55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55
        db      $50,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$40,$00,$00,$00
        db      $00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00,$01,$55,$55
        db      $55,$55,$55,$55,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$54
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00
        db      $00,$55,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$05,$55,$55
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$55,$50,$00
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$90,$A6,$FF
        db      $00,$00,$00,$00,$00,$00,$00,$90,$A6,$FF,$DA,$FF,$00,$00,$00,$00
        db      $00,$90,$A6,$FF,$B5,$FF,$00,$00,$00,$43,$78,$4D,$78,$57,$78,$00
        db      $00,$90,$A6,$FF,$CE,$FF,$00,$00,$00,$00,$00,$90,$00,$00,$EA,$FF
        db      $00,$00,$00,$00,$00,$90,$5A,$00,$CE,$FF,$00,$00,$00,$67,$78,$71
        db      $78,$7B,$78,$04,$00,$81,$02,$B2,$72,$02,$8D,$74,$02,$68,$76,$02
        db      $8D,$74,$00,$8E,$78,$00,$00,$00,$0D,$06,$06,$0F,$03,$07,$00,$0F
        db      $00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08,$00,$06
        db      $00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F
        db      $07,$00,$0F,$0F,$0F,$1A,$6C,$6F,$6F,$6B,$20,$61,$74,$20,$74,$68
        db      $69,$73,$20,$74,$61,$62,$6C,$65,$20,$73,$65,$74,$74,$69,$6E,$67
        db      $21,$77,$68,$69,$63,$68,$20,$70,$6C,$61,$74,$65,$20,$77,$61,$73
        db      $20,$6E,$6F,$74,$20,$6F,$6E,$20,$74,$68,$65,$20,$74,$61,$62,$6C
        db      $65,$3F,$23,$77,$68,$69,$63,$68,$20,$73,$65,$72,$69,$65,$73,$20
        db      $6F,$66,$20,$70,$6C,$61,$74,$65,$73,$20,$69,$73,$20,$74,$68,$65
        db      $20,$73,$61,$6D,$65,$3F,$1C,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20
        db      $70,$6C,$61,$74,$65,$73,$20,$77,$65,$72,$65,$20,$72,$6F,$75,$6E
        db      $64,$3F,$20,$1C,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$70,$6C,$61
        db      $74,$65,$73,$20,$77,$65,$72,$65,$20,$73,$71,$75,$61,$72,$65,$3F
        db      $26,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$74,$68,$72,$65,$65,$20
        db      $73,$69,$64,$65,$64,$20,$70,$6C,$61,$74,$65,$73,$20,$61,$72,$65
        db      $20,$74,$68,$65,$72,$65,$3F,$31,$48,$D1,$48,$23,$49,$C3,$49,$E6
        db      $6A,$DA,$6B,$CA,$6D,$C6,$6E,$C6,$6C,$E6,$6A,$DA,$6B,$C6,$6E,$CA
        db      $6D,$C2,$6F,$DA,$6B,$E6,$6A,$C2,$6F,$CA,$6D,$C6,$6E,$CA,$6D,$C6
        db      $6E,$CA,$6D,$C6,$6C,$CA,$6D,$C6,$6E,$CA,$6D,$DA,$6B,$B6,$70,$E6
        db      $6A,$B6,$70,$C6,$6E,$E6,$6A,$DA,$6B,$CA,$6D,$DA,$6B,$C6,$6C,$CA
        db      $6D,$C6,$6E,$B6,$70,$DA,$6B,$C6,$6C,$C6,$6E,$CA,$6D,$C2,$6F,$C2
        db      $6F,$C6,$6E,$E6,$6A,$C6,$6C,$CA,$6D,$C2,$6F,$CA,$6D,$DA,$6B,$E6
        db      $6A,$C6,$6E,$C6,$6C,$CA,$6D,$E6,$6A,$DA,$6B,$C6,$6C,$E6,$6A,$CA
        db      $6D,$C6,$6C,$DA,$6B,$C6,$6E,$C6,$6C,$E6,$6A,$C6,$6C,$B6,$70,$CA
        db      $6D,$B6,$70,$C6,$6E,$E6,$6A,$C6,$6C,$C6,$6E,$C2,$6F,$CA,$6D,$E6
        db      $6A,$CA,$6D,$C6,$6C,$C6,$6E,$E6,$6A,$C6,$6C,$E6,$6A,$E6,$6A,$C6
        db      $6C,$DA,$6B,$DA,$6B,$C2,$6F,$B6,$70,$97,$79,$19,$7A,$D3,$79,$E7
        db      $79,$FB,$79,$A1,$79,$DD,$79,$C9,$79,$97,$79,$C9,$79,$23,$7A,$97
        db      $79,$B5,$79,$BF,$79,$B5,$79,$23,$7A,$DD,$79,$2D,$7A,$37,$7A,$E7
        db      $79,$97,$79,$19,$7A,$D3,$79,$E7,$79,$FB,$79,$A1,$79,$DD,$79,$C9
        db      $79,$97,$79,$C9,$79,$D3,$79,$C9,$79,$E7,$79,$FB,$79,$95,$79,$93
        db      $79,$8F,$79,$95,$79,$93,$79,$8F,$79,$A1,$79,$BF,$79,$DD,$79,$F1
        db      $79,$D3,$79,$97,$79,$AB,$79,$E7,$79,$A1,$79,$19,$7A,$F1,$79,$FB
        db      $79,$BF,$79,$AB,$79,$93,$79,$95,$79,$91,$79,$91,$79,$95,$79,$93
        db      $79,$AB,$79,$C9,$79,$A1,$79,$FB,$79,$AB,$79,$05,$7A,$D3,$79,$BF
        db      $79,$05,$7A,$23,$7A,$0F,$7A,$BF,$79,$FB,$79,$97,$79,$91,$79,$91
        db      $79,$93,$79,$93,$79,$91,$79,$91,$79,$0A,$79,$0A,$79,$0A,$79,$0A
        db      $79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$E8,$78,$E8
        db      $78,$E8,$78,$E8,$78,$2E,$79,$2E,$79,$4B,$79,$4B,$79,$68,$79,$68
        db      $79,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05
        db      $05,$05,$05,$05,$05,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$01
        db      $01,$01,$01,$01,$01,$01,$01,$01,$01

TABLE_MEMORY_PRESENT_RENDER:
        rst     $08
        dw      XT_0
        dw      XT_DO
        dw      XT_DUP
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      $722D
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $71AA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $3E
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_RETURN

        db      $CF,$36,$01,$12,$01,$04,$CF
        db      $01,$EA,$03,$77,$7B,$09,$01,$A5,$FF,$24,$1D,$E2,$03,$7D,$7B,$09
        db      $01,$82,$FF,$24,$1D,$09,$01,$EB,$FF,$3C,$1D,$2A,$01,$6F,$02,$09
        db      $01,$6C,$72,$F2,$2C,$0E,$1F,$9B,$1D,$12,$01,$3E,$5A,$01,$24,$1D
        db      $8A,$02,$FD,$00

TABLE_MEMORY_CORRECT_RENDER:
        rst     $08
        dw      XT_DUP
        dw      XT_LITbyte
        db      $04
        dw      XT_equal
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_CORRECT_RENDER_C_1
        dw      XT_LIT
        dw      $FF9B
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_BRANCH
        dw      TABLE_MEMORY_CORRECT_RENDER_C_2
TABLE_MEMORY_CORRECT_RENDER_C_1:
        dw      XT_LIT
        dw      $FF79
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
TABLE_MEMORY_CORRECT_RENDER_C_2:
        dw      XT_LIT
        dw      $FFEF
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $3188
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $3E
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_RETURN

TABLE_MEMORY_PRESENT_THREAD:
        rst     $08
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7B09
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LITbyte
        db      $05
        dw      XT_equal
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_PRESENT_THREAD_C_1
        dw      XT_LIT
        dw      $FF7E
        dw      XT_BRANCH
        dw      TABLE_MEMORY_PRESENT_THREAD_C_2
TABLE_MEMORY_PRESENT_THREAD_C_1:
        dw      XT_LIT
        dw      $FF9F
TABLE_MEMORY_PRESENT_THREAD_C_2:
        dw      XT_LIT
        dw      $FFEC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $7A41
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $7B09
        dw      XT_Bat
        dw      TABLE_MEMORY_PRESENT_RENDER
        dw      XT_RETURN

        db      $CF,$DB,$7B,$12,$01,$2D,$DF,$1B,$2C,$1A,$7B,$4D,$F7,$2C,$1A
        db      $01,$09,$7B,$53,$01,$61,$7B,$12,$01,$1E,$DF,$1B,$2C,$1A,$09,$01
        db      $80,$00,$03,$1F,$A8,$1E,$7B,$4D,$F7,$2C,$1A,$01,$09,$7B,$53,$01
        db      $61,$7B,$12,$01,$1E,$DF,$1B,$2C,$1A,$37,$23,$FD,$00

TABLE_MEMORY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $789D
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FF9C
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $78CD
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7B1D
        dw      XT_Bat
        dw      XT_LITbyte
        db      $04
        dw      XT_equal
        dw      XT_0BRANCH
        dw      TABLE_MEMORY_SETUP_ACTION_C_1
        dw      XT_LIT
        dw      $7861
        dw      XT_BRANCH
        dw      TABLE_MEMORY_SETUP_ACTION_C_2
TABLE_MEMORY_SETUP_ACTION_C_1:
        dw      XT_LIT
        dw      $7885
TABLE_MEMORY_SETUP_ACTION_C_2:
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      TABLE_MEMORY_PRESENT_THREAD
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_LIT
        dw      $00B4
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_REAPPLY_CACHED_OBJECT_SETUP
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FF9C
        dw      XT_LITbyte
        db      $16
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7AE1
        dw      XT_at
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
TABLE_MEMORY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $7A69
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $7B1D
        dw      XT_Bat
        dw      TABLE_MEMORY_PRESENT_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      TABLE_MEMORY_PRESENT_THREAD
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7B09
        dw      XT_Bat
        dw      TABLE_MEMORY_CORRECT_RENDER
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $0086
        dw      XT_LIT
        dw      $FFEC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LIT
        dw      $7668
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $2D
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LIT
        dw      $007F
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FDB2
        dw      XT_STORE_CONVERTED_OBJ_WORD_23
        dw      XT_LIT
        dw      $FF7B
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_1
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_LIT
        dw      $788B
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      TABLE_MEMORY_CORRECT_THREAD
        dw      XT_SET_OBJECT_FLAGS_0F_10_BIT3
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

TABLE_MEMORY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $7A91
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $7B1D
        dw      XT_Bat
        dw      TABLE_MEMORY_PRESENT_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $7C19
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

TABLE_MEMORY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $7AB9
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $7B1D
        dw      XT_Bat
        dw      TABLE_MEMORY_PRESENT_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $7C19
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

TABLE_MEMORY_ACTIONS:
        db      $04    ; action count
        dw      TABLE_MEMORY_SETUP_ACTION    ; setup action
        dw      TABLE_MEMORY_CORRECT_ACTION    ; correct answer
        dw      TABLE_MEMORY_SECOND_ACTION    ; second answer
        dw      TABLE_MEMORY_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 2.
TABLE_MEMORY_V10_19_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_TABLE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
TABLE_MEMORY_V5_19_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_TABLE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
TABLE_MEMORY_V0_9_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_TABLE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
TABLE_MEMORY_V14_19_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $06
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0E
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ8_TABLE_MEMORY_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01    ; initializer count
        dw      IMAGE_MIRROR_V0_1_T0_2_INIT    ; entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_PROGRESSION_V2_T1_INIT    ; entry 0

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      IMAGE_MIRROR_V0_1_T0_2_INIT    ; entry 0
        dw      TABLE_MEMORY_V10_19_T2_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T3_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01    ; initializer count
        dw      TABLE_MEMORY_V5_19_T4_INIT    ; entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T5_INIT    ; entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01    ; initializer count
        dw      TABLE_MEMORY_V14_19_T6_INIT    ; entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      TABLE_MEMORY_V0_9_T7_INIT    ; entry 0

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
        db      $09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09
        db      $01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C
        db      $FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32
        db      $1B,$2B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7
        db      $6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29
        db      $68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F
        db      $29,$68,$02,$6B,$6F,$29,$68,$80,$7E,$85,$7E,$8A,$7E,$91,$7E,$98
        db      $7E,$9F,$7E,$A4,$7E,$A9,$7E,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
