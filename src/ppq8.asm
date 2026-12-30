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

; Complete byte-identical image record: PPQ2:$4002 (PICTURE_COUNT_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4831:
        db      $0B,$0C,$06,$1A                                                 ; $4831 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF ; $4835
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9 ; $4845
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$FF,$E5,$40,$03,$FF,$94 ; $4855
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03 ; $4865
        db      $FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5 ; $4875
        db      $00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94 ; $4885
        db      $FF,$E5,$00,$03,$FF,$94,$FF,$E5,$00,$03,$FF,$94,$3F,$F5,$00,$0F ; $4895
        db      $FE,$94,$3F,$FF,$FF,$FF,$FE,$54,$0F,$FF,$FF,$FF,$FA,$54,$03,$FF ; $48A5
        db      $FF,$FF,$E9,$50,$01,$BF,$FF,$FE,$A5,$50,$00,$5A,$AA,$AA,$55,$40 ; $48B5
        db      $00,$55,$55,$55,$55,$00,$00,$05,$55,$55,$50,$00                 ; $48C5
REPLICATED_IMAGE_4831_END:
; Complete byte-identical image record: PPQ2:$40A2 (PPQ2_SHARED_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_48D1:
        db      $05,$0C,$03,$1A                                                 ; $48D1 X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00,$3F,$F8,$00,$3F,$F9,$00,$3F,$F9,$00,$3F,$F9,$00,$3F ; $48D5
        db      $F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9 ; $48E5
        db      $40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40 ; $48F5
        db      $3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F ; $4905
        db      $F9,$40,$3F,$F9,$40,$0A,$A9,$40,$01,$55,$40,$01,$55,$40         ; $4915
REPLICATED_IMAGE_48D1_END:
; Complete byte-identical image record: PPQ2:$40F4 (PPQ2_SHARED_IMG_02).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_4923:
        db      $0B,$0C,$06,$1A                                                 ; $4923 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF ; $4927
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9 ; $4937
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$2A,$A5,$40,$03,$FF,$94 ; $4947
        db      $05,$55,$00,$0F,$FF,$94,$05,$7F,$FF,$FF,$FE,$94,$03,$FF,$FF,$FF ; $4957
        db      $FE,$94,$0F,$FF,$FF,$FF,$FA,$54,$3F,$FF,$FF,$FF,$A5,$54,$3F,$FE ; $4967
        db      $AA,$AA,$95,$50,$FF,$FA,$55,$55,$55,$00,$FF,$E9,$55,$55,$54,$00 ; $4977
        db      $FF,$E5,$50,$00,$00,$00,$FF,$E5,$40,$00,$00,$00,$FF,$E5,$00,$00 ; $4987
        db      $00,$00,$FF,$FF,$FF,$FF,$FF,$80,$FF,$FF,$FF,$FF,$FF,$94,$FF,$FF ; $4997
        db      $FF,$FF,$FF,$94,$FF,$FF,$FF,$FF,$FF,$94,$2A,$AA,$AA,$AA,$AA,$94 ; $49A7
        db      $05,$55,$55,$55,$55,$54,$05,$55,$55,$55,$55,$54                 ; $49B7
REPLICATED_IMAGE_4923_END:
; Complete byte-identical image record: PPQ2:$4194 (PPQ2_SHARED_IMG_03).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_49C3:
        db      $0B,$0C,$06,$1A                                                 ; $49C3 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$0F,$FF,$FF,$FF ; $49C7
        db      $F0,$00,$3F,$FF,$FF,$FF,$FC,$00,$3F,$FA,$AA,$AF,$FE,$40,$FF,$E9 ; $49D7
        db      $55,$57,$FF,$50,$FF,$E5,$55,$57,$FF,$90,$2A,$A5,$40,$03,$FF,$94 ; $49E7
        db      $05,$55,$00,$0F,$FF,$94,$05,$57,$FF,$FF,$FE,$94,$00,$03,$FF,$FF ; $49F7
        db      $FE,$54,$00,$03,$FF,$FF,$FA,$50,$00,$03,$FF,$FF,$FD,$50,$00,$00 ; $4A07
        db      $AA,$AF,$FE,$40,$00,$00,$15,$57,$FF,$50,$00,$00,$15,$57,$FF,$90 ; $4A17
        db      $FF,$C0,$00,$03,$FF,$94,$FF,$E0,$00,$03,$FF,$94,$3F,$F5,$00,$0F ; $4A27
        db      $FE,$94,$3F,$FF,$FF,$FF,$FE,$54,$0F,$FF,$FF,$FF,$FA,$54,$07,$FF ; $4A37
        db      $FF,$FF,$E9,$50,$01,$BF,$FF,$FE,$A5,$40,$00,$5A,$AA,$AA,$55,$00 ; $4A47
        db      $00,$05,$55,$55,$54,$00,$00,$01,$55,$55,$40,$00                 ; $4A57
REPLICATED_IMAGE_49C3_END:
        db      $80,$40,$60,$40,$FF,$80,$28,$30,$28,$30,$28,$30,$28,$30,$28     ; $4A63
        db      $30,$28,$30,$28,$30,$28,$30                                     ; $4A72 preserved bytes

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_01:
        db      $0F,$0F,$08,$1F                                                 ; $4E7D X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $4E81 row 00: ...........333333333............
        db      $00,$00,$3F,$00,$03,$F0,$00,$00                                 ; $4E89 row 01: .........333.......333..........
        db      $00,$03,$C0,$00,$00,$0F,$00,$00                                 ; $4E91 row 02: .......33.............33........
        db      $00,$0F,$00,$00,$00,$03,$C0,$00                                 ; $4E99 row 03: ......33...............33.......
        db      $00,$F0,$00,$00,$00,$00,$3C,$00                                 ; $4EA1 row 04: ....33...................33.....
        db      $00,$C0,$00,$00,$00,$00,$0C,$00                                 ; $4EA9 row 05: ....3.....................3.....
        db      $03,$00,$00,$00,$00,$00,$03,$00                                 ; $4EB1 row 06: ...3.......................3....
        db      $0F,$00,$00,$00,$00,$00,$03,$C0                                 ; $4EB9 row 07: ..33.......................33...
        db      $0C,$00,$00,$00,$00,$00,$00,$C0                                 ; $4EC1 row 08: ..3.........................3...
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4EC9 row 09: .3...........................3..
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4ED1 row 10: .3...........................3..
        db      $F0,$00,$00,$00,$00,$00,$00,$3C                                 ; $4ED9 row 11: 33...........................33.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4EE1 row 12: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4EE9 row 13: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4EF1 row 14: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4EF9 row 15: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4F01 row 16: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4F09 row 17: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4F11 row 18: 3.............................3.
        db      $F0,$00,$00,$00,$00,$00,$00,$3C                                 ; $4F19 row 19: 33...........................33.
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4F21 row 20: .3...........................3..
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4F29 row 21: .3...........................3..
        db      $0C,$00,$00,$00,$00,$00,$00,$C0                                 ; $4F31 row 22: ..3.........................3...
        db      $0F,$00,$00,$00,$00,$00,$03,$C0                                 ; $4F39 row 23: ..33.......................33...
        db      $03,$00,$00,$00,$00,$00,$03,$00                                 ; $4F41 row 24: ...3.......................3....
        db      $00,$C0,$00,$00,$00,$00,$0C,$00                                 ; $4F49 row 25: ....3.....................3.....
        db      $00,$F0,$00,$00,$00,$00,$3C,$00                                 ; $4F51 row 26: ....33...................33.....
        db      $00,$0F,$00,$00,$00,$03,$C0,$00                                 ; $4F59 row 27: ......33...............33.......
        db      $00,$03,$C0,$00,$00,$0F,$00,$00                                 ; $4F61 row 28: .......33.............33........
        db      $00,$00,$3F,$00,$03,$F0,$00,$00                                 ; $4F69 row 29: .........333.......333..........
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $4F71 row 30: ...........333333333............
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 31 rows; 248 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_02:
        db      $0F,$0F,$08,$1F                                                 ; $4F79 X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $4F7D row 00: ...........333333333............
        db      $00,$00,$3F,$00,$03,$F0,$00,$00                                 ; $4F85 row 01: .........333.......333..........
        db      $00,$03,$C0,$00,$00,$0F,$00,$00                                 ; $4F8D row 02: .......33.............33........
        db      $00,$0F,$00,$00,$00,$03,$C0,$00                                 ; $4F95 row 03: ......33...............33.......
        db      $00,$F0,$00,$00,$00,$00,$3C,$00                                 ; $4F9D row 04: ....33...................33.....
        db      $00,$C0,$00,$00,$00,$00,$0C,$00                                 ; $4FA5 row 05: ....3.....................3.....
        db      $03,$00,$00,$00,$00,$00,$03,$00                                 ; $4FAD row 06: ...3.......................3....
        db      $0F,$00,$00,$00,$00,$00,$03,$C0                                 ; $4FB5 row 07: ..33.......................33...
        db      $0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0                                 ; $4FBD row 08: ..3...3333333333333333333...3...
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4FC5 row 09: .3...........................3..
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $4FCD row 10: .3...........................3..
        db      $F0,$00,$00,$00,$00,$00,$00,$3C                                 ; $4FD5 row 11: 33...........................33.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4FDD row 12: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4FE5 row 13: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4FED row 14: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4FF5 row 15: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $4FFD row 16: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $5005 row 17: 3.............................3.
        db      $C0,$00,$00,$00,$00,$00,$00,$0C                                 ; $500D row 18: 3.............................3.
        db      $F0,$00,$00,$00,$00,$00,$00,$3C                                 ; $5015 row 19: 33...........................33.
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $501D row 20: .3...........................3..
        db      $30,$00,$00,$00,$00,$00,$00,$30                                 ; $5025 row 21: .3...........................3..
        db      $0C,$00,$00,$00,$00,$00,$00,$C0                                 ; $502D row 22: ..3.........................3...
        db      $0F,$00,$00,$00,$00,$00,$03,$C0                                 ; $5035 row 23: ..33.......................33...
        db      $03,$00,$00,$00,$00,$00,$03,$00                                 ; $503D row 24: ...3.......................3....
        db      $00,$C0,$00,$00,$00,$00,$0C,$00                                 ; $5045 row 25: ....3.....................3.....
        db      $00,$F0,$00,$00,$00,$00,$3C,$00                                 ; $504D row 26: ....33...................33.....
        db      $00,$0F,$00,$00,$00,$03,$C0,$00                                 ; $5055 row 27: ......33...............33.......
        db      $00,$03,$C0,$00,$00,$0F,$00,$00                                 ; $505D row 28: .......33.............33........
        db      $00,$00,$3F,$00,$03,$F0,$00,$00                                 ; $5065 row 29: .........333.......333..........
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $506D row 30: ...........333333333............
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 37 rows; 296 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_03:
        db      $0F,$12,$08,$25                                                 ; $5075 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5079 row 00: ...............3................
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5081 row 01: ...............3................
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5089 row 02: ...............3................
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $5091 row 03: ...........333333333............
        db      $00,$00,$3F,$03,$03,$F0,$00,$00                                 ; $5099 row 04: .........333...3...333..........
        db      $00,$03,$C0,$03,$00,$0F,$00,$00                                 ; $50A1 row 05: .......33......3......33........
        db      $00,$0F,$00,$03,$00,$03,$C0,$00                                 ; $50A9 row 06: ......33.......3.......33.......
        db      $00,$F0,$00,$03,$00,$00,$3C,$00                                 ; $50B1 row 07: ....33.........3.........33.....
        db      $00,$C0,$00,$03,$00,$00,$0C,$00                                 ; $50B9 row 08: ....3..........3..........3.....
        db      $03,$00,$00,$03,$00,$00,$03,$00                                 ; $50C1 row 09: ...3...........3...........3....
        db      $0F,$00,$00,$03,$00,$00,$03,$C0                                 ; $50C9 row 10: ..33...........3...........33...
        db      $0C,$00,$00,$03,$00,$00,$00,$C0                                 ; $50D1 row 11: ..3............3............3...
        db      $30,$00,$00,$03,$00,$00,$00,$30                                 ; $50D9 row 12: .3.............3.............3..
        db      $30,$00,$00,$03,$00,$00,$00,$30                                 ; $50E1 row 13: .3.............3.............3..
        db      $F0,$00,$00,$03,$00,$00,$00,$3C                                 ; $50E9 row 14: 33.............3.............33.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $50F1 row 15: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $50F9 row 16: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $5101 row 17: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $5109 row 18: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $5111 row 19: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $5119 row 20: 3..............3..............3.
        db      $C0,$00,$00,$03,$00,$00,$00,$0C                                 ; $5121 row 21: 3..............3..............3.
        db      $F0,$00,$00,$03,$00,$00,$00,$3C                                 ; $5129 row 22: 33.............3.............33.
        db      $30,$00,$00,$03,$00,$00,$00,$30                                 ; $5131 row 23: .3.............3.............3..
        db      $30,$00,$00,$03,$00,$00,$00,$30                                 ; $5139 row 24: .3.............3.............3..
        db      $0C,$00,$00,$03,$00,$00,$00,$C0                                 ; $5141 row 25: ..3............3............3...
        db      $0F,$00,$00,$03,$00,$00,$03,$C0                                 ; $5149 row 26: ..33...........3...........33...
        db      $03,$00,$00,$03,$00,$00,$03,$00                                 ; $5151 row 27: ...3...........3...........3....
        db      $00,$C0,$00,$03,$00,$00,$0C,$00                                 ; $5159 row 28: ....3..........3..........3.....
        db      $00,$F0,$00,$03,$00,$00,$3C,$00                                 ; $5161 row 29: ....33.........3.........33.....
        db      $00,$0F,$00,$03,$00,$03,$C0,$00                                 ; $5169 row 30: ......33.......3.......33.......
        db      $00,$03,$C0,$03,$00,$0F,$00,$00                                 ; $5171 row 31: .......33......3......33........
        db      $00,$00,$3F,$03,$03,$F0,$00,$00                                 ; $5179 row 32: .........333...3...333..........
        db      $00,$00,$03,$FF,$FF,$00,$00,$00                                 ; $5181 row 33: ...........333333333............
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5189 row 34: ...............3................
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5191 row 35: ...............3................
        db      $00,$00,$00,$03,$00,$00,$00,$00                                 ; $5199 row 36: ...............3................
        db      $0F                                                             ; $51A1 preserved bytes
        db      $12,$08,$25,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00 ; $51A2
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$03,$FF,$FF ; $51B2
        db      $00,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00,$03,$C0,$03,$00 ; $51C2
        db      $0F,$00,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00,$F0,$00,$03,$00 ; $51D2
        db      $00,$3C,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$03,$00,$00,$03,$00 ; $51E2
        db      $00,$03,$00,$0F,$00,$00,$03,$00,$00,$03,$C0,$0C,$0F,$FF,$FF,$FF ; $51F2
        db      $FF,$C0,$C0,$30,$00,$00,$03,$00,$00,$00,$30,$30,$00,$00,$03,$00 ; $5202
        db      $00,$00,$30,$F0,$00,$00,$03,$00,$00,$00,$3C,$C0,$00,$00,$03,$00 ; $5212
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00 ; $5222
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00 ; $5232
        db      $00,$00,$0C,$C0,$00,$00,$03,$00,$00,$00,$0C,$C0,$00,$00,$03,$00 ; $5242
        db      $00,$00,$0C,$F0,$00,$00,$03,$00,$00,$00,$3C,$30,$00,$00,$03,$00 ; $5252
        db      $00,$00,$30,$30,$00,$00,$03,$00,$00,$00,$30,$0C,$00,$00,$03,$00 ; $5262
        db      $00,$00,$C0,$0F,$00,$00,$03,$00,$00,$03,$C0,$03,$00,$00,$03,$00 ; $5272
        db      $00,$03,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$00,$F0,$00,$03,$00 ; $5282
        db      $00,$3C,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00,$03,$C0,$03,$00 ; $5292
        db      $0F,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00,$00,$03,$FF,$FF ; $52A2
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00 ; $52B2
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$0F,$12,$08,$25,$00 ; $52C2
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00 ; $52D2
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00 ; $52E2
        db      $00,$3F,$03,$03,$F0,$00,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00 ; $52F2
        db      $0F,$00,$03,$00,$03,$C0,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00 ; $5302
        db      $C0,$00,$03,$00,$00,$0C,$00,$03,$00,$00,$03,$00,$00,$03,$00,$0F ; $5312
        db      $00,$00,$03,$00,$00,$03,$C0,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$30 ; $5322
        db      $0C,$00,$03,$00,$00,$00,$30,$30,$0C,$00,$03,$00,$00,$00,$30,$F0 ; $5332
        db      $0C,$00,$03,$00,$00,$00,$3C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0 ; $5342
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0 ; $5352
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0 ; $5362
        db      $0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$F0 ; $5372
        db      $0C,$00,$03,$00,$00,$00,$3C,$30,$0C,$00,$03,$00,$00,$00,$30,$30 ; $5382
        db      $0C,$00,$03,$00,$00,$00,$30,$0C,$0C,$00,$03,$00,$00,$00,$C0,$0F ; $5392
        db      $00,$00,$03,$00,$00,$03,$C0,$03,$00,$00,$03,$00,$00,$03,$00,$00 ; $53A2
        db      $C0,$00,$03,$00,$00,$0C,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00 ; $53B2
        db      $0F,$00,$03,$00,$03,$C0,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00 ; $53C2
        db      $00,$3F,$03,$03,$F0,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00 ; $53D2
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00 ; $53E2
        db      $00,$00,$03,$00,$00,$00,$00,$0F,$12,$08,$25,$00,$00,$00,$03,$00 ; $53F2
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00 ; $5402
        db      $00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00,$00,$3F,$03,$03 ; $5412
        db      $F0,$00,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00,$0F,$00,$03,$00 ; $5422
        db      $03,$C0,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00,$C0,$00,$03,$00 ; $5432
        db      $00,$0C,$00,$03,$00,$00,$03,$00,$00,$03,$00,$0F,$00,$00,$03,$00 ; $5442
        db      $00,$03,$C0,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$30,$0C,$00,$03,$00 ; $5452
        db      $00,$00,$30,$30,$0C,$00,$03,$00,$00,$00,$30,$F0,$0C,$00,$03,$00 ; $5462
        db      $00,$00,$3C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00 ; $5472
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00 ; $5482
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$C0,$0C,$00,$03,$00 ; $5492
        db      $00,$00,$0C,$C0,$0C,$00,$03,$00,$00,$00,$0C,$F0,$0C,$00,$03,$00 ; $54A2
        db      $00,$00,$3C,$30,$0C,$00,$03,$00,$00,$00,$30,$30,$0C,$00,$03,$00 ; $54B2
        db      $00,$00,$30,$0C,$0F,$FF,$FF,$FF,$FF,$C0,$C0,$0F,$00,$00,$03,$00 ; $54C2
        db      $00,$03,$C0,$03,$00,$00,$03,$00,$00,$03,$00,$00,$C0,$00,$03,$00 ; $54D2
        db      $00,$0C,$00,$00,$F0,$00,$03,$00,$00,$3C,$00,$00,$0F,$00,$03,$00 ; $54E2
        db      $03,$C0,$00,$00,$03,$C0,$03,$00,$0F,$00,$00,$00,$00,$3F,$03,$03 ; $54F2
        db      $F0,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00,$00,$00,$00,$03,$00 ; $5502
        db      $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00 ; $5512
        db      $00,$00,$00,$0F,$12,$08,$25,$00,$00,$00,$03,$00,$00,$00,$00,$00 ; $5522
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00 ; $5532
        db      $00,$03,$FF,$FF,$00,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00 ; $5542
        db      $03,$C0,$03,$00,$0F,$00,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00 ; $5552
        db      $F0,$00,$03,$00,$00,$3C,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$03 ; $5562
        db      $00,$00,$03,$00,$00,$03,$00,$0F,$00,$00,$03,$00,$00,$03,$C0,$0C ; $5572
        db      $0F,$FF,$FF,$FF,$FF,$C0,$C0,$30,$0C,$00,$03,$00,$00,$C0,$30,$30 ; $5582
        db      $0C,$00,$03,$00,$00,$C0,$30,$F0,$0C,$00,$03,$00,$00,$C0,$3C,$C0 ; $5592
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0 ; $55A2
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0 ; $55B2
        db      $0C,$00,$03,$00,$00,$C0,$0C,$C0,$0C,$00,$03,$00,$00,$C0,$0C,$C0 ; $55C2
        db      $0C,$00,$03,$00,$00,$C0,$0C,$F0,$0C,$00,$03,$00,$00,$C0,$3C,$30 ; $55D2
        db      $0C,$00,$03,$00,$00,$C0,$30,$30,$0C,$00,$03,$00,$00,$C0,$30,$0C ; $55E2
        db      $0F,$FF,$FF,$FF,$FF,$C0,$C0,$0F,$00,$00,$03,$00,$00,$03,$C0,$03 ; $55F2
        db      $00,$00,$03,$00,$00,$03,$00,$00,$C0,$00,$03,$00,$00,$0C,$00,$00 ; $5602
        db      $F0,$00,$03,$00,$00,$3C,$00,$00,$0F,$00,$03,$00,$03,$C0,$00,$00 ; $5612
        db      $03,$C0,$03,$00,$0F,$00,$00,$00,$00,$3F,$03,$03,$F0,$00,$00,$00 ; $5622
        db      $00,$03,$FF,$FF,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00 ; $5632
        db      $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00     ; $5642 preserved bytes
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_04:
        db      $11,$11,$09,$24                                                 ; $5651 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $5655 row 00: 11111111111111111111111111111111111.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $565E row 01: 13333333333333333333333333333333331.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $5667 row 02: 13111111111111111111111111111111131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $5670 row 03: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5679 row 04: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5682 row 05: 131.2...........2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $568B row 06: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5694 row 07: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $569D row 08: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56A6 row 09: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56AF row 10: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56B8 row 11: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56C1 row 12: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56CA row 13: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $56D3 row 14: 131.2.222222222.2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $56DC row 15: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $56E5 row 16: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $56EE row 17: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $56F7 row 18: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5700 row 19: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5709 row 20: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5712 row 21: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $571B row 22: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5724 row 23: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $572D row 24: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5736 row 25: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $573F row 26: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5748 row 27: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5751 row 28: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $575A row 29: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5763 row 30: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $576C row 31: 131.............................131.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $5775 row 32: 13111111111111111111111111111111131.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $577E row 33: 13333333333333333333333333333333331.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $5787 row 34: 11111111111111111111111111111111111.
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5790 row 35: ....................................
        db      $11,$11,$09,$23,$55,$55,$55,$55,$55                             ; $5799 preserved bytes
        db      $55,$55,$55,$54,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$75,$55,$55 ; $57A2
        db      $55,$55,$55,$55,$55,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74 ; $57B2
        db      $AA,$AA,$AA,$8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08 ; $57C2
        db      $74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA ; $57D2
        db      $AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00 ; $57E2
        db      $88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80 ; $57F2
        db      $00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74 ; $5802
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA ; $5812
        db      $88,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A ; $5822
        db      $AA,$AA,$A8,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA ; $5832
        db      $AA,$8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74 ; $5842
        db      $80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08 ; $5852
        db      $74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00 ; $5862
        db      $00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00 ; $5872
        db      $88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80 ; $5882
        db      $00,$00,$88,$00,$00,$08,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74 ; $5892
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA ; $58A2
        db      $A8,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$75,$55,$55,$55,$55 ; $58B2
        db      $55,$55,$55,$74,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$55,$55,$55 ; $58C2
        db      $55,$55,$55,$55,$55,$54                                         ; $58D2 preserved bytes
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_05:
        db      $11,$11,$09,$23                                                 ; $58D8 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $58DC row 00: 11111111111111111111111111111111111.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $58E5 row 01: 13333333333333333333333333333333331.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $58EE row 02: 13111111111111111111111111111111131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $58F7 row 03: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5900 row 04: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5909 row 05: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5912 row 06: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $591B row 07: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5924 row 08: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $592D row 09: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5936 row 10: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $593F row 11: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5948 row 12: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5951 row 13: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $595A row 14: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5963 row 15: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $596C row 16: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $5975 row 17: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $597E row 18: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5987 row 19: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5990 row 20: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5999 row 21: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59A2 row 22: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59AB row 23: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59B4 row 24: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59BD row 25: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59C6 row 26: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59CF row 27: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $59D8 row 28: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $59E1 row 29: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $59EA row 30: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $59F3 row 31: 131.............................131.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $59FC row 32: 13111111111111111111111111111111131.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $5A05 row 33: 13333333333333333333333333333333331.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $5A0E row 34: 11111111111111111111111111111111111.
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_06:
        db      $11,$11,$09,$23                                                 ; $5A17 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $5A1B row 00: 11111111111111111111111111111111111.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $5A24 row 01: 13333333333333333333333333333333331.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $5A2D row 02: 13111111111111111111111111111111131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $5A36 row 03: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5A3F row 04: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5A48 row 05: 131.2...........2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A51 row 06: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A5A row 07: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A63 row 08: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A6C row 09: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A75 row 10: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A7E row 11: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A87 row 12: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A90 row 13: 131.2.222222222.2.2...........2.131.
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74                             ; $5A99 row 14: 131.2.222222222.2.2...........2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5AA2 row 15: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5AAB row 16: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $5AB4 row 17: 131.............................131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5ABD row 18: 131.2222222222222.2222222222222.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5AC6 row 19: 131.2...........2.2...........2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5ACF row 20: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5AD8 row 21: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5AE1 row 22: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5AEA row 23: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5AF3 row 24: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5AFC row 25: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5B05 row 26: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5B0E row 27: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74                             ; $5B17 row 28: 131.2...........2.2.222222222.2.131.
        db      $74,$80,$00,$00,$88,$00,$00,$08,$74                             ; $5B20 row 29: 131.2...........2.2...........2.131.
        db      $74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74                             ; $5B29 row 30: 131.2222222222222.2222222222222.131.
        db      $74,$00,$00,$00,$00,$00,$00,$00,$74                             ; $5B32 row 31: 131.............................131.
        db      $75,$55,$55,$55,$55,$55,$55,$55,$74                             ; $5B3B row 32: 13111111111111111111111111111111131.
        db      $7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4                             ; $5B44 row 33: 13333333333333333333333333333333331.
        db      $55,$55,$55,$55,$55,$55,$55,$55,$54                             ; $5B4D row 34: 11111111111111111111111111111111111.
        db      $11,$11,$09,$23,$55,$55,$55,$55,$55,$55,$55,$55                 ; $5B56 preserved bytes
        db      $54,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$75,$55,$55,$55,$55,$55 ; $5B62
        db      $55,$55,$74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA,$AA ; $5B72
        db      $8A,$AA,$AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$80 ; $5B82
        db      $00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74 ; $5B92
        db      $74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA ; $5BA2
        db      $88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88 ; $5BB2
        db      $AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74,$80,$00 ; $5BC2
        db      $00,$88,$AA,$AA,$88,$74,$74,$80,$00,$00,$88,$AA,$AA,$88,$74,$74 ; $5BD2
        db      $80,$00,$00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA,$A8 ; $5BE2
        db      $74,$74,$00,$00,$00,$00,$00,$00,$00,$74,$74,$AA,$AA,$AA,$8A,$AA ; $5BF2
        db      $AA,$A8,$74,$74,$80,$00,$00,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8 ; $5C02
        db      $88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A ; $5C12
        db      $AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74 ; $5C22
        db      $74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00 ; $5C32
        db      $08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$8A,$AA,$A8,$88 ; $5C42
        db      $00,$00,$08,$74,$74,$8A,$AA,$A8,$88,$00,$00,$08,$74,$74,$80,$00 ; $5C52
        db      $00,$88,$00,$00,$08,$74,$74,$AA,$AA,$AA,$8A,$AA,$AA,$A8,$74,$74 ; $5C62
        db      $00,$00,$00,$00,$00,$00,$00,$74,$75,$55,$55,$55,$55,$55,$55,$55 ; $5C72
        db      $74,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F4,$55,$55,$55,$55,$55,$55 ; $5C82
        db      $55,$55,$54                                                     ; $5C92
; Complete byte-identical image record: PPQ5:$5106 (VISUAL_ANALOGY_IMG_06).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_5C95:
        db      $11,$08,$09,$1A                                                 ; $5C95 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$2A,$AA,$00,$00 ; $5C99
        db      $00,$00,$00,$00,$00,$A0,$02,$80,$00,$00,$00,$00,$00,$02,$80,$00 ; $5CA9
        db      $A0,$00,$00,$00,$00,$00,$02,$80,$00,$A0,$00,$00,$00,$00,$00,$00 ; $5CB9
        db      $00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00 ; $5CC9
        db      $00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00 ; $5CD9
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00 ; $5CE9
        db      $00,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$02 ; $5CF9
        db      $80,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00 ; $5D09
        db      $00,$02,$80,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00 ; $5D19
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D29
        db      $00,$00,$00,$00,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00,$02,$80 ; $5D39
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D49
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D59
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $5D69
        db      $00,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                         ; $5D79
REPLICATED_IMAGE_5C95_END:
        db      $05,$00,$81,$14,$25,$55,$14,$F9,$53,$14,$CD,$52,$14,$A1,$51     ; $5D83
        db      $14,$75,$50,$00,$86,$5D,$25,$55,$F9,$53,$CD,$52,$A1,$51,$00,$00 ; $5D92
        db      $00,$00,$04,$00,$89,$00,$2C,$51,$56,$00,$2C,$99,$57,$C0,$2C,$51 ; $5DA2
        db      $56,$C0,$2C,$99,$57,$00,$00,$A7,$5D,$04,$00,$89,$00,$2C,$17,$5A ; $5DB2
        db      $00,$2C,$56,$5B,$C0,$2C,$17,$5A,$C0,$2C,$56,$5B,$00,$00,$BE,$5D ; $5DC2
        db      $51,$56,$51,$56,$51,$56,$51,$56,$17,$5A,$17,$5A,$17,$5A,$17,$5A ; $5DD2
        db      $00,$40,$C0,$80,$00,$40,$00,$40,$A4,$5D,$BB,$5D,$83,$5D,$D2,$5D ; $5DE2
        db      $DA,$5D,$98,$5D,$E2,$5D,$E6,$5D,$A0,$5D,$51,$56,$17,$5A,$75,$50 ; $5DF2
        db      $00,$00,$00,$51,$56,$17,$5A,$7D,$4E,$C0,$40,$00,$51,$56,$D8,$58 ; $5E02
        db      $79,$4F,$40,$C0,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$C0,$03,$00,$00 ; $5E12
        db      $C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$A0,$00,$00,$00 ; $5E22
        db      $B0,$04,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00 ; $5E32
        db      $00,$00,$90,$00,$00,$BA,$FF,$C0,$03,$00,$00,$C0,$00,$00,$23,$00 ; $5E42
        db      $00,$00,$B0,$04,$00,$00,$00,$50,$00,$00,$00,$B0,$04,$00,$00,$00 ; $5E52
        db      $00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$50,$00 ; $5E62
        db      $BA,$FF,$C0,$01,$00,$00,$C0,$00,$00,$46,$00,$00,$00,$B0,$04,$00 ; $5E72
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

        db      $17,$5E,$42,$5E,$6D,$5E,$18,$63                                 ; $5EEA preserved bytes
        db      $6F,$6E,$74,$69,$6E,$75,$65,$20,$74,$68,$65,$20,$70,$72,$6F,$67 ; $5EF2
        db      $72,$65,$73,$73,$69,$6F,$6E                                     ; $5F02 preserved bytes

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
        db      $04                                                             ; $6014 action count
        dw      VISUAL_PROGRESSION_SETUP_ACTION                                 ; $6015 setup action
        dw      VISUAL_PROGRESSION_CORRECT_ACTION                               ; $6017 correct answer
        dw      VISUAL_PROGRESSION_SECOND_ACTION                                ; $6019 second answer
        dw      VISUAL_PROGRESSION_REMAINING_ACTION                             ; $601B remaining answer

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
        db      $10,$10,$09,$21                                                 ; $6043
        db      $00,$00,$00,$0C,$03,$00,$00,$00,$00,$00,$00,$00,$0C,$0C,$00,$00 ; $6047
        db      $00,$00,$00,$00,$0C,$03,$0C,$30,$00,$00,$00,$00,$00,$0C,$0C,$0C ; $6057
        db      $30,$00,$00,$00,$00,$00,$03,$0C,$0C,$0C,$00,$00,$00,$00,$00,$03 ; $6067
        db      $30,$30,$0C,$00,$00,$00,$00,$00,$03,$30,$30,$30,$00,$00,$00,$00 ; $6077
        db      $00,$03,$0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0,$00,$00 ; $6087
        db      $00,$00,$00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FF,$75,$5D,$DF ; $6097
        db      $C0,$00,$00,$00,$0F,$D5,$75,$5D,$75,$7C,$00,$00,$00,$3F,$55,$55 ; $60A7
        db      $55,$55,$5F,$00,$00,$00,$0F,$D5,$55,$55,$55,$FC,$00,$00,$00,$0C ; $60B7
        db      $FD,$55,$55,$7F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC,$FF,$40 ; $60C7
        db      $00,$0F,$FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$FF,$FF,$FF,$FF ; $60D7
        db      $00,$D0,$00,$0E,$BF,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF ; $60E7
        db      $FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$E7 ; $60F7
        db      $FF,$FF,$FF,$FD,$03,$40,$00,$F3,$FF,$FF,$FF,$FF,$F4,$0D,$00,$0F ; $6107
        db      $F3,$EB,$FF,$FF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$FF,$FF,$FF,$00 ; $6117
        db      $00,$FE,$7C,$3E,$7F,$FF,$FF,$40,$3F,$00,$F9,$FF,$0F,$E7,$FF,$F5 ; $6127
        db      $1F,$FF,$00,$FF,$FF,$C0,$FF,$FF,$D3,$FF,$FF,$00,$3E,$7F,$FF,$00 ; $6137
        db      $00,$0F,$FF,$FC,$00,$0F,$A7,$FF,$FF,$FF,$FF,$FF,$F0,$00,$03,$FE ; $6147
        db      $DF,$FF,$FF,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$F0,$00,$00 ; $6157
        db      $00,$00,$3F,$FF,$FF,$FC,$00,$00,$00,$10,$0D,$09,$1E,$00,$00,$00 ; $6167
        db      $00,$30,$00,$00,$00,$00,$00,$00,$00,$C0,$30,$C0,$00,$00,$00,$00 ; $6177
        db      $00,$00,$30,$C0,$C0,$00,$00,$00,$00,$00,$30,$30,$C3,$00,$00,$00 ; $6187
        db      $00,$00,$00,$0C,$0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0 ; $6197
        db      $00,$00,$00,$00,$00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$FF,$5D ; $61A7
        db      $75,$DF,$C0,$00,$00,$00,$0F,$D5,$5D,$57,$55,$7C,$00,$00,$00,$3F ; $61B7
        db      $55,$55,$55,$55,$5F,$00,$00,$00,$0F,$D5,$55,$55,$55,$FC,$00,$00 ; $61C7
        db      $00,$0C,$FD,$55,$55,$7F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC ; $61D7
        db      $FF,$40,$00,$0F,$FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$FF,$FF ; $61E7
        db      $FF,$FF,$00,$D0,$00,$0E,$BF,$FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F ; $61F7
        db      $FF,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FF,$FF,$FF,$FD,$00,$D0,$00 ; $6207
        db      $0F,$E7,$FF,$FF,$FF,$FD,$03,$40,$00,$F3,$FF,$FF,$FF,$FF,$F4,$0D ; $6217
        db      $00,$0F,$F3,$EB,$FF,$FF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$FF,$FF ; $6227
        db      $FF,$00,$00,$FE,$7C,$3E,$7F,$FF,$FF,$40,$3F,$00,$F9,$FF,$0F,$E7 ; $6237
        db      $FF,$F5,$1F,$FF,$00,$FF,$FF,$C0,$FF,$FF,$D3,$FF,$FF,$00,$3E,$7F ; $6247
        db      $FF,$00,$00,$0F,$FF,$FC,$00,$0F,$A7,$FF,$FF,$FF,$FF,$FF,$F0,$00 ; $6257
        db      $03,$FE,$DF,$FF,$FF,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$F0 ; $6267
        db      $00,$00,$00,$00,$3F,$FF,$FF,$FC,$00,$00,$00,$10,$10,$09,$21,$00 ; $6277
        db      $00,$00,$0C,$03,$00,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00,$00 ; $6287
        db      $00,$00,$00,$00,$C3,$0C,$03,$00,$00,$00,$00,$00,$00,$C3,$03,$03 ; $6297
        db      $00,$00,$00,$00,$00,$03,$03,$03,$0C,$00,$00,$00,$00,$00,$03,$00 ; $62A7
        db      $C0,$CC,$00,$00,$00,$00,$00,$00,$C0,$C0,$CC,$00,$00,$00,$00,$00 ; $62B7
        db      $00,$30,$C3,$0C,$00,$00,$00,$00,$00,$00,$30,$C3,$03,$00,$00,$00 ; $62C7
        db      $00,$00,$00,$FF,$FF,$F3,$00,$00,$00,$00,$00,$3F,$77,$55,$DF,$F0 ; $62D7
        db      $00,$00,$00,$03,$D5,$D7,$55,$D5,$7F,$00,$00,$00,$0F,$55,$55,$55 ; $62E7
        db      $55,$5F,$C0,$00,$00,$03,$F5,$55,$55,$55,$7F,$00,$00,$00,$03,$0F ; $62F7
        db      $D5,$55,$57,$F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$FC,$0F,$00,$00,$7C ; $6307
        db      $3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FF,$FF,$FF,$00 ; $6317
        db      $00,$70,$07,$EF,$FF,$FF,$FF,$FF,$00,$00,$70,$07,$E7,$FF,$FF,$FF ; $6327
        db      $FF,$00,$00,$70,$07,$F9,$FF,$FF,$FF,$FF,$00,$00,$1C,$07,$FA,$FF ; $6337
        db      $FF,$FF,$FF,$00,$00,$07,$01,$FF,$FF,$FF,$FF,$FC,$F0,$00,$01,$F1 ; $6347
        db      $F9,$FF,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$FF,$FF,$F3,$FF,$C0 ; $6357
        db      $0F,$C0,$1F,$EF,$FF,$FF,$C3,$FF,$F0,$0F,$FF,$45,$FF,$FF,$FF,$0F ; $6367
        db      $FF,$F0,$0F,$EF,$FC,$7F,$FF,$F0,$3F,$FF,$F0,$03,$E7,$FF,$C0,$00 ; $6377
        db      $03,$FF,$FF,$C0,$00,$FB,$9F,$FF,$FF,$FF,$FF,$FF,$00,$00,$3F,$E9 ; $6387
        db      $FF,$FF,$FF,$FF,$FC,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00,$00 ; $6397
        db      $00,$03,$FF,$FF,$FF,$C0,$00,$00,$10,$10,$09,$21,$00,$00,$03,$00 ; $63A7
        db      $03,$00,$00,$00,$00,$00,$00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00 ; $63B7
        db      $C0,$30,$0C,$00,$C0,$00,$00,$00,$03,$00,$30,$30,$00,$C0,$00,$00 ; $63C7
        db      $00,$03,$00,$0C,$30,$00,$30,$00,$00,$00,$00,$C0,$0C,$30,$00,$30 ; $63D7
        db      $00,$00,$00,$00,$C0,$0C,$0C,$00,$30,$00,$00,$00,$00,$30,$0C,$0C ; $63E7
        db      $00,$C0,$00,$00,$00,$00,$0C,$03,$03,$03,$00,$00,$00,$00,$00,$03 ; $63F7
        db      $FF,$FF,$F3,$00,$00,$00,$00,$00,$3F,$57,$55,$DF,$F0,$00,$00,$00 ; $6407
        db      $03,$D7,$55,$D5,$75,$7F,$00,$00,$00,$0F,$55,$55,$55,$55,$5F,$C0 ; $6417
        db      $00,$00,$03,$F5,$55,$55,$55,$7F,$00,$00,$00,$03,$0F,$D5,$55,$57 ; $6427
        db      $F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$FC,$0F,$00,$00,$7C,$3F,$FF,$C0 ; $6437
        db      $00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FF,$FF,$FF,$00,$00,$70,$07 ; $6447
        db      $EF,$FF,$FF,$FF,$FF,$00,$00,$70,$07,$E7,$FF,$FF,$FF,$FF,$00,$00 ; $6457
        db      $70,$07,$F9,$FF,$FF,$FF,$FF,$00,$00,$1C,$07,$FA,$FF,$FF,$FF,$FF ; $6467
        db      $00,$00,$07,$01,$FF,$FF,$FF,$FF,$FC,$F0,$00,$01,$F1,$F9,$FF,$FF ; $6477
        db      $FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$FF,$FF,$F3,$FF,$C0,$0F,$C0,$1F ; $6487
        db      $EF,$FF,$FF,$C3,$FF,$F0,$0F,$FF,$45,$FF,$FF,$FF,$0F,$FF,$F0,$0F ; $6497
        db      $EF,$FC,$7F,$FF,$F0,$3F,$FF,$F0,$03,$E7,$FF,$C0,$00,$03,$FF,$FF ; $64A7
        db      $C0,$00,$FB,$9F,$FF,$FF,$FF,$FF,$FF,$00,$00,$3F,$E9,$FF,$FF,$FF ; $64B7
        db      $FF,$FC,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$03,$FF ; $64C7
        db      $FF,$FF,$C0,$00,$00,$10,$0D,$09,$1E,$00,$00,$00,$00,$30,$00,$00 ; $64D7
        db      $00,$00,$00,$00,$00,$C0,$30,$C0,$00,$00,$00,$00,$00,$00,$30,$C0 ; $64E7
        db      $C0,$00,$00,$00,$00,$00,$30,$30,$C3,$00,$00,$00,$00,$00,$00,$0C ; $64F7
        db      $0C,$30,$C0,$00,$00,$00,$00,$00,$0C,$0C,$30,$C0,$00,$00,$00,$00 ; $6507
        db      $00,$0C,$FF,$FF,$F0,$00,$00,$00,$00,$00,$C3,$5D,$75,$DF,$C0,$00 ; $6517
        db      $00,$00,$0F,$D5,$5D,$57,$55,$3C,$00,$00,$00,$3F,$55,$55,$55,$55 ; $6527
        db      $4F,$00,$00,$00,$0F,$D5,$55,$55,$50,$FC,$00,$00,$00,$0C,$FD,$55 ; $6537
        db      $55,$3F,$0C,$00,$00,$00,$0F,$03,$FF,$FF,$C0,$FC,$FF,$40,$00,$0F ; $6547
        db      $FC,$00,$00,$3F,$FF,$C3,$D0,$00,$0F,$FF,$3F,$FF,$FF,$FF,$00,$D0 ; $6557
        db      $00,$0E,$BF,$C3,$FF,$FF,$FD,$00,$D0,$00,$0F,$9F,$FC,$03,$FF,$FD ; $6567
        db      $00,$D0,$00,$0F,$9F,$FF,$F3,$FF,$FD,$00,$D0,$00,$0F,$E7,$FF,$CF ; $6577
        db      $FF,$FD,$03,$40,$00,$F3,$FF,$FF,$CF,$FF,$F4,$0D,$00,$0F,$F3,$EB ; $6587
        db      $FF,$CF,$FF,$F4,$F4,$00,$3F,$FC,$F9,$FF,$C0,$0F,$FF,$00,$00,$FE ; $6597
        db      $7F,$3E,$7F,$FF,$F3,$40,$3F,$00,$F9,$FF,$CF,$E7,$FF,$F5,$1F,$FF ; $65A7
        db      $00,$FF,$FC,$00,$FF,$FF,$D3,$03,$FF,$00,$3E,$7C,$F0,$00,$00,$0F ; $65B7
        db      $FC,$FC,$00,$00,$03,$FF,$FC,$FF,$FF,$FF,$00,$00,$03,$FE,$DF,$FF ; $65C7
        db      $3F,$FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$00 ; $65D7
        db      $3F,$FF,$FF,$3C,$00,$00,$00,$11,$07,$09,$19,$00,$00,$00,$3F,$FF ; $65E7
        db      $FC,$00,$00,$00,$00,$00,$30,$C0,$00,$03,$F0,$00,$00,$00,$03,$F0 ; $65F7
        db      $00,$00,$00,$0F,$00,$00,$00,$0F,$C0,$00,$00,$00,$03,$C0,$00,$00 ; $6607
        db      $03,$F0,$00,$00,$00,$3F,$00,$00,$00,$03,$3F,$00,$00,$0F,$C3,$00 ; $6617
        db      $00,$00,$03,$C0,$FF,$FF,$F0,$3F,$3F,$D0,$00,$03,$FF,$00,$00,$0F ; $6627
        db      $FF,$F0,$F4,$00,$03,$FF,$CF,$FF,$FF,$FF,$C0,$34,$00,$03,$AF,$F0 ; $6637
        db      $FF,$FF,$FF,$40,$34,$00,$03,$E7,$FF,$00,$FF,$FF,$40,$34,$00,$03 ; $6647
        db      $E7,$FF,$FC,$FF,$FF,$40,$34,$00,$03,$F9,$FF,$F3,$FF,$FF,$40,$D0 ; $6657
        db      $00,$3C,$FF,$FF,$F3,$FF,$FD,$03,$40,$03,$FC,$FA,$FF,$F3,$FF,$FD ; $6667
        db      $3D,$00,$0F,$FF,$3E,$7F,$F0,$03,$FF,$C0,$00,$3F,$9F,$CF,$9F,$FF ; $6677
        db      $FC,$D0,$0F,$C0,$3E,$75,$73,$F9,$FF,$FD,$47,$FF,$D0,$55,$55,$50 ; $6687
        db      $3F,$FF,$F5,$54,$5F,$50,$15,$55,$55,$55,$50,$03,$FD,$15,$50,$55 ; $6697
        db      $15,$5F,$DF,$7F,$FF,$FD,$54,$00,$55,$55,$B7,$FF,$CF,$FF,$FF,$D5 ; $66A7
        db      $40,$41,$11,$FF,$FF,$F0,$3F,$FC,$15,$40,$11,$55,$0F,$FF,$FF,$CF ; $66B7
        db      $00,$01,$50,$00,$00,$00,$00,$00,$00,$00,$01,$00,$10,$0D,$09,$1E ; $66C7
        db      $00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$03,$0C,$00 ; $66D7
        db      $00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0 ; $66E7
        db      $CC,$00,$00,$00,$00,$00,$00,$30,$C3,$0C,$00,$00,$00,$00,$00,$00 ; $66F7
        db      $30,$C3,$03,$00,$00,$00,$00,$00,$00,$FF,$FC,$33,$00,$00,$00,$00 ; $6707
        db      $00,$3F,$77,$55,$0F,$F0,$00,$00,$00,$03,$D5,$D7,$55,$D5,$7F,$00 ; $6717
        db      $00,$00,$0F,$55,$55,$55,$55,$5F,$C0,$00,$00,$03,$F5,$55,$55,$55 ; $6727
        db      $7F,$00,$00,$00,$03,$0F,$D5,$55,$77,$F3,$00,$00,$1F,$F3,$F0,$3F ; $6737
        db      $FF,$3C,$0F,$00,$00,$7C,$3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F ; $6747
        db      $FF,$FF,$FC,$FF,$FF,$00,$00,$70,$07,$EF,$FF,$C0,$FF,$FF,$00,$00 ; $6757
        db      $70,$07,$E7,$FF,$0F,$FF,$FF,$00,$00,$70,$07,$F9,$FF,$3F,$FF,$FF ; $6767
        db      $00,$00,$1C,$07,$FA,$FC,$FF,$FF,$FF,$00,$00,$07,$01,$FF,$FC,$FF ; $6777
        db      $FF,$FC,$F0,$00,$01,$F1,$F9,$FC,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE ; $6787
        db      $7F,$03,$FF,$F3,$FF,$C0,$0F,$C0,$1F,$EF,$F3,$FF,$CF,$FF,$F0,$0F ; $6797
        db      $FF,$45,$FF,$CF,$FF,$3F,$FF,$F0,$0F,$EF,$FC,$7F,$0F,$F0,$FF,$FF ; $67A7
        db      $F0,$03,$E7,$F0,$00,$00,$03,$FF,$FF,$C0,$00,$FB,$0F,$FF,$FF,$0F ; $67B7
        db      $FF,$FF,$00,$00,$3C,$E9,$FF,$FF,$F0,$C3,$FC,$00,$00,$00,$FF,$FF ; $67C7
        db      $FF,$FC,$0F,$00,$00,$00,$00,$03,$FF,$FF,$FF,$C0,$00,$00,$10,$07 ; $67D7
        db      $09,$18,$00,$00,$00,$FF,$FC,$30,$00,$00,$00,$00,$00,$3F,$00,$00 ; $67E7
        db      $0F,$F0,$00,$00,$00,$03,$C0,$00,$00,$00,$3F,$00,$00,$00,$0F,$00 ; $67F7
        db      $00,$00,$00,$0F,$C0,$00,$00,$03,$F0,$00,$00,$00,$3F,$00,$00,$00 ; $6807
        db      $03,$0F,$C0,$00,$03,$F3,$00,$00,$1F,$F3,$F0,$3F,$FF,$3C,$0F,$00 ; $6817
        db      $00,$7C,$3F,$FF,$C0,$00,$03,$FF,$00,$00,$70,$0F,$FF,$FF,$FC,$FF ; $6827
        db      $FF,$00,$00,$70,$07,$EF,$FF,$C0,$FF,$FF,$00,$00,$70,$07,$E7,$FF ; $6837
        db      $0F,$FF,$FF,$00,$00,$70,$07,$F9,$FF,$3F,$FF,$FF,$00,$00,$1C,$07 ; $6847
        db      $FA,$FC,$FF,$FF,$FF,$00,$00,$07,$01,$FF,$FC,$FF,$FF,$FC,$F0,$00 ; $6857
        db      $01,$F1,$F9,$FC,$FF,$FF,$FC,$FF,$00,$00,$0F,$FE,$7F,$03,$FF,$F3 ; $6867
        db      $FF,$C0,$0F,$C0,$1F,$EF,$F7,$FF,$CF,$FF,$F0,$0F,$FF,$45,$FF,$5F ; $6877
        db      $FD,$7F,$FF,$F0,$0F,$E5,$54,$7F,$5F,$F4,$57,$FF,$F0,$03,$D5,$55 ; $6887
        db      $55,$55,$41,$55,$D5,$C0,$15,$55,$05,$55,$5F,$1D,$55,$55,$40,$55 ; $6897
        db      $5C,$E9,$55,$FF,$F0,$C5,$55,$54,$51,$50,$FF,$77,$FF,$FC,$0D,$41 ; $68A7
        db      $54,$05,$40,$03,$FF,$FF,$FF,$C0,$50,$50,$00,$00,$90,$51,$00,$05 ; $68B7
        db      $00,$00,$02,$00,$00,$80,$A7,$FF,$00,$00,$18,$FC,$00,$00,$00,$00 ; $68C7
        db      $40,$00,$00,$CB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$48,$00,$DD ; $68D7
        db      $FF,$00,$02,$00,$00,$80,$B0,$FF,$00,$00,$18,$FC,$00,$00,$00,$00 ; $68E7
        db      $40,$00,$00,$F3,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$51,$00,$B6 ; $68F7
        db      $FF,$00,$02,$00,$00,$80,$A7,$FF,$00,$00,$18,$FC,$00,$00,$00,$00 ; $6907
        db      $C0,$00,$00,$19,$00,$00,$00,$E8,$03,$00,$C1,$68,$E1,$68,$01,$69 ; $6917
        db      $09,$00,$00,$0F,$0F,$0F,$0B,$07,$06,$1C,$77,$68,$69,$63,$68,$20 ; $6927
        db      $69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D ; $6937
        db      $61,$67,$65,$20,$3F,$20,$14,$77,$68,$69,$63,$68,$20,$69,$73,$20 ; $6947
        db      $74,$68,$65,$20,$73,$61,$6D,$65,$20,$3F,$20,$30,$69,$4D,$69,$02 ; $6957
        db      $00,$81,$0A,$43,$60,$06,$70,$61,$00,$69,$69,$02,$00,$81,$0A,$82 ; $6967
        db      $62,$06,$AF,$63,$00,$75,$69,$03,$00,$81,$0A,$43,$60,$0A,$DC,$64 ; $6977
        db      $0A,$EE,$65,$00,$81,$69,$03,$00,$81,$0A,$82,$62,$0A,$D3,$66,$0A ; $6987
        db      $E5,$67,$00,$90,$69                                             ; $6997 preserved bytes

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
        db      $04                                                             ; $6ACF action count
        dw      IMAGE_MIRROR_SETUP_ACTION                                       ; $6AD0 setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION                                     ; $6AD2 correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION                                      ; $6AD4 second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION                                   ; $6AD6 remaining answer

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
        db      $0E,$0E,$08,$1E                                                 ; $6AE6 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$50,$40,$00,$00,$00,$00,$00,$00,$10 ; $6AEA
        db      $4F,$FF,$FF,$FF,$FF,$FF,$FF,$10,$4C,$00,$00,$00,$00,$00,$03,$10 ; $6AFA
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B0A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B1A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B2A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B3A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B4A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B5A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B6A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B7A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B8A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6B9A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $6BAA
        db      $4C,$00,$00,$00,$00,$00,$03,$10,$4F,$FF,$FF,$FF,$FF,$FF,$FF,$10 ; $6BBA
        db      $40,$00,$00,$00,$00,$00,$00,$10,$55,$55,$55,$55,$55,$55,$55,$50 ; $6BCA
REPLICATED_IMAGE_6AE6_END:
; Complete byte-identical image record: PPQ6:$6B6A (HAND_MEMORY_IMG_12).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6BDA:
        db      $0E,$0E,$08,$1D                                                 ; $6BDA X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$10,$40,$00,$00,$00 ; $6BDE
        db      $00,$00,$00,$10,$40,$00,$00,$00,$00,$00,$00,$4F,$10,$00,$00,$00 ; $6BEE
        db      $00,$00,$00,$4F,$10,$00,$00,$00,$00,$00,$01,$30,$C4,$00,$00,$00 ; $6BFE
        db      $00,$00,$01,$30,$C4,$00,$00,$00,$00,$00,$04,$CA,$31,$00,$00,$00 ; $6C0E
        db      $00,$00,$04,$CA,$31,$00,$00,$00,$00,$00,$13,$2A,$8C,$40,$00,$00 ; $6C1E
        db      $00,$00,$13,$2A,$8C,$40,$00,$00,$00,$00,$4C,$AA,$A3,$10,$00,$00 ; $6C2E
        db      $00,$00,$4C,$AA,$A3,$10,$00,$00,$00,$01,$32,$AA,$A8,$C4,$00,$00 ; $6C3E
        db      $00,$01,$32,$AA,$A8,$C4,$00,$00,$00,$04,$CA,$AA,$AA,$31,$00,$00 ; $6C4E
        db      $00,$04,$CA,$AA,$AA,$31,$00,$00,$00,$13,$2A,$AA,$AA,$8C,$40,$00 ; $6C5E
        db      $00,$13,$2A,$AA,$AA,$8C,$40,$00,$00,$4C,$AA,$AA,$AA,$A3,$10,$00 ; $6C6E
        db      $00,$4C,$AA,$AA,$AA,$A3,$10,$00,$01,$32,$AA,$AA,$AA,$A8,$C4,$00 ; $6C7E
        db      $01,$32,$AA,$AA,$AA,$A8,$C4,$00,$04,$CA,$AA,$AA,$AA,$AA,$31,$00 ; $6C8E
        db      $04,$CA,$AA,$AA,$AA,$AA,$31,$00,$13,$00,$00,$00,$00,$00,$0C,$40 ; $6C9E
        db      $13,$FF,$FF,$FF,$FF,$FF,$FC,$40,$40,$00,$00,$00,$00,$00,$00,$10 ; $6CAE
        db      $55,$55,$55,$55,$55,$55,$55,$50                                 ; $6CBE
REPLICATED_IMAGE_6BDA_END:
; Complete byte-identical image record: PPQ6:$6C56 (HAND_MEMORY_IMG_13).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6CC6:
        db      $0F,$0F,$08,$20                                                 ; $6CC6 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00,$00 ; $6CCA
        db      $00,$00,$00,$13,$C4,$00,$00,$00,$00,$00,$00,$4C,$31,$00,$00,$00 ; $6CDA
        db      $00,$00,$01,$32,$8C,$40,$00,$00,$00,$00,$04,$CA,$A3,$10,$00,$00 ; $6CEA
        db      $00,$00,$13,$2A,$A8,$C4,$00,$00,$00,$00,$4C,$AA,$AA,$31,$00,$00 ; $6CFA
        db      $00,$01,$32,$AA,$AA,$8C,$40,$00,$00,$04,$CA,$AA,$AA,$A3,$10,$00 ; $6D0A
        db      $00,$13,$2A,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$AA,$31,$00 ; $6D1A
        db      $01,$32,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$A3,$10 ; $6D2A
        db      $13,$2A,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$AA,$31 ; $6D3A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$AA,$31,$13,$2A,$AA,$AA,$AA,$AA,$A8,$C4 ; $6D4A
        db      $04,$CA,$AA,$AA,$AA,$AA,$A3,$10,$01,$32,$AA,$AA,$AA,$AA,$8C,$40 ; $6D5A
        db      $00,$4C,$AA,$AA,$AA,$AA,$31,$00,$00,$13,$2A,$AA,$AA,$A8,$C4,$00 ; $6D6A
        db      $00,$04,$CA,$AA,$AA,$A3,$10,$00,$00,$01,$32,$AA,$AA,$8C,$40,$00 ; $6D7A
        db      $00,$00,$4C,$AA,$AA,$31,$00,$00,$00,$00,$13,$2A,$A8,$C4,$00,$00 ; $6D8A
        db      $00,$00,$04,$CA,$A3,$10,$00,$00,$00,$00,$01,$32,$8C,$40,$00,$00 ; $6D9A
        db      $00,$00,$00,$4C,$31,$00,$00,$00,$00,$00,$00,$13,$C4,$00,$00,$00 ; $6DAA
        db      $00,$00,$00,$04,$10,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00 ; $6DBA
REPLICATED_IMAGE_6CC6_END:
; Complete byte-identical image record: PPQ6:$6D5A (HAND_MEMORY_IMG_14).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6DCA:
        db      $0F,$0F,$08,$1F                                                 ; $6DCA X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$55,$54,$00,$00,$00,$00,$00,$05,$40,$05,$40,$00,$00 ; $6DCE
        db      $00,$00,$54,$3F,$F0,$54,$00,$00,$00,$01,$43,$C0,$0F,$05,$00,$00 ; $6DDE
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00,$00,$14,$C2,$AA,$AA,$0C,$50,$00 ; $6DEE
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00,$01,$4C,$AA,$AA,$AA,$A8,$C5,$00 ; $6DFE
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $6E0E
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10 ; $6E1E
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6E2E
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6E3E
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6E4E
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10 ; $6E5E
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $6E6E
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40,$01,$4C,$AA,$AA,$AA,$A8,$C5,$00 ; $6E7E
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00,$00,$14,$C2,$AA,$AA,$0C,$50,$00 ; $6E8E
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00,$00,$01,$43,$C0,$0F,$05,$00,$00 ; $6E9E
        db      $00,$00,$54,$3F,$F0,$54,$00,$00,$00,$00,$05,$40,$05,$40,$00,$00 ; $6EAE
        db      $00,$00,$00,$55,$54,$00,$00,$00                                 ; $6EBE
REPLICATED_IMAGE_6DCA_END:
; Complete byte-identical image record: PPQ6:$6E56 (HAND_MEMORY_IMG_15).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6EC6:
        db      $0F,$0F,$08,$1F                                                 ; $6EC6 X reference, Y reference, source-byte width, height
        db      $00,$00,$15,$55,$55,$50,$00,$00,$00,$00,$40,$00,$00,$04,$00,$00 ; $6ECA
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00,$00,$04,$C0,$00,$00,$0C,$40,$00 ; $6EDA
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00 ; $6EEA
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $6EFA
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F0A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F1A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F2A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F3A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F4A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F5A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $6F6A
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $6F7A
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00 ; $6F8A
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$04,$C0,$00,$00,$0C,$40,$00 ; $6F9A
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00,$00,$00,$40,$00,$00,$04,$00,$00 ; $6FAA
        db      $00,$00,$15,$55,$55,$50,$00,$00                                 ; $6FBA
REPLICATED_IMAGE_6EC6_END:
; Complete byte-identical image record: PPQ6:$6F52 (HAND_MEMORY_IMG_16).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_6FC2:
        db      $0E,$0E,$08,$1E                                                 ; $6FC2 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$50,$50,$00,$00,$00 ; $6FC6
        db      $00,$00,$05,$0F,$05,$00,$00,$00,$00,$00,$50,$F0,$F0,$50,$00,$00 ; $6FD6
        db      $00,$05,$0F,$0A,$0F,$05,$00,$00,$00,$50,$F0,$AA,$A0,$F0,$50,$00 ; $6FE6
        db      $05,$0F,$0A,$AA,$AA,$0F,$05,$00,$10,$F0,$AA,$AA,$AA,$A0,$F0,$40 ; $6FF6
        db      $4F,$0A,$AA,$AA,$AA,$AA,$0F,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7006
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7016
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7026
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7036
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7046
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4C,$AA,$AA,$AA,$AA,$AA,$A3,$10 ; $7056
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10,$4F,$0A,$AA,$AA,$AA,$AA,$0F,$10 ; $7066
        db      $10,$F0,$AA,$AA,$AA,$A0,$F0,$40,$05,$0F,$0A,$AA,$AA,$0F,$05,$00 ; $7076
        db      $00,$50,$F0,$AA,$A0,$F0,$50,$00,$00,$05,$0F,$0A,$0F,$05,$00,$00 ; $7086
        db      $00,$00,$50,$F0,$F0,$50,$00,$00,$00,$00,$05,$0F,$05,$00,$00,$00 ; $7096
        db      $00,$00,$00,$50,$50,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00 ; $70A6
REPLICATED_IMAGE_6FC2_END:
; Complete byte-identical image record: PPQ6:$7046 (HAND_MEMORY_IMG_17).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_70B6:
        db      $0F,$0E,$08,$1E                                                 ; $70B6 X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$55,$54,$00,$00,$00,$01,$00,$00,$00,$01,$00,$00 ; $70BA
        db      $00,$04,$FF,$FF,$FF,$FC,$40,$00,$00,$04,$C0,$00,$00,$0C,$40,$00 ; $70CA
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$13,$2A,$AA,$AA,$A3,$10,$00 ; $70DA
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00 ; $70EA
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$01,$32,$AA,$AA,$AA,$AA,$31,$00 ; $70FA
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $710A
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10 ; $711A
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4,$4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4 ; $712A
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10,$13,$2A,$AA,$AA,$AA,$AA,$A3,$10 ; $713A
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40,$04,$CA,$AA,$AA,$AA,$AA,$8C,$40 ; $714A
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00,$01,$32,$AA,$AA,$AA,$AA,$31,$00 ; $715A
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00,$00,$4C,$AA,$AA,$AA,$A8,$C4,$00 ; $716A
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00,$00,$13,$2A,$AA,$AA,$A3,$10,$00 ; $717A
        db      $00,$04,$C0,$00,$00,$0C,$40,$00,$00,$04,$FF,$FF,$FF,$FC,$40,$00 ; $718A
        db      $00,$01,$00,$00,$00,$01,$00,$00,$00,$00,$55,$55,$55,$54,$00,$00 ; $719A
REPLICATED_IMAGE_70B6_END:
; -----------------------------------------------------------------------------
; TABLE_SETTING_MEMORY native 2-bpp image
; 4 bytes/row = 16 pixels, 31 rows; 124 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
TABLE_MEMORY_IMG_01:
        db      $EF,$10,$04,$1F                                                 ; $71AA X reference, Y reference, source-byte width, height
        db      $14,$25,$3E,$01                                                 ; $71AE row 00: .11..211.332...1
        db      $00,$00,$00,$06                                                 ; $71B2 row 01: ..............12
        db      $00,$00,$00,$0A                                                 ; $71B6 row 02: ..............22
        db      $00,$00,$00,$1A                                                 ; $71BA row 03: .............122
        db      $01,$A9,$00,$2A                                                 ; $71BE row 04: ...12221.....222
        db      $02,$5A,$00,$2A                                                 ; $71C2 row 05: ...21122.....222
        db      $06,$6A,$40,$6A                                                 ; $71C6 row 06: ..1212221...1222
        db      $09,$AA,$80,$6A                                                 ; $71CA row 07: ..2122222...1222
        db      $09,$AA,$80,$6A                                                 ; $71CE row 08: ..2122222...1222
        db      $09,$AA,$80,$6A                                                 ; $71D2 row 09: ..2122222...1222
        db      $09,$AA,$80,$6A                                                 ; $71D6 row 10: ..2122222...1222
        db      $09,$AA,$80,$66                                                 ; $71DA row 11: ..2122222...1212
        db      $06,$66,$40,$66                                                 ; $71DE row 12: ..1212121...1212
        db      $01,$A9,$00,$26                                                 ; $71E2 row 13: ...12221.....212
        db      $00,$64,$00,$16                                                 ; $71E6 row 14: ....121......112
        db      $00,$64,$00,$06                                                 ; $71EA row 15: ....121.......12
        db      $00,$64,$00,$06                                                 ; $71EE row 16: ....121.......12
        db      $00,$64,$00,$06                                                 ; $71F2 row 17: ....121.......12
        db      $00,$64,$00,$06                                                 ; $71F6 row 18: ....121.......12
        db      $00,$64,$00,$3F                                                 ; $71FA row 19: ....121......333
        db      $00,$FC,$00,$3F                                                 ; $71FE row 20: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7202 row 21: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7206 row 22: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $720A row 23: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $720E row 24: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7212 row 25: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7216 row 26: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $721A row 27: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $721E row 28: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7222 row 29: ....333......333
        db      $00,$FC,$00,$3F                                                 ; $7226 row 30: ....333......333
        db      $00,$FC,$00                                                     ; $722A preserved bytes
; -----------------------------------------------------------------------------
; TABLE_SETTING_MEMORY native 2-bpp image
; 2 bytes/row = 8 pixels, 28 rows; 56 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
TABLE_MEMORY_IMG_02:
        db      $15,$0D,$02,$1C                                                 ; $722D X reference, Y reference, source-byte width, height
        db      $14,$25                                                         ; $7231 row 00: .11..211
        db      $3E,$44                                                         ; $7233 row 01: .3321.1.
        db      $40,$88                                                         ; $7235 row 02: 1...2.2.
        db      $80,$88                                                         ; $7237 row 03: 2...2.2.
        db      $80,$88                                                         ; $7239 row 04: 2...2.2.
        db      $80,$88                                                         ; $723B row 05: 2...2.2.
        db      $80,$88                                                         ; $723D row 06: 2...2.2.
        db      $80,$88                                                         ; $723F row 07: 2...2.2.
        db      $80,$99                                                         ; $7241 row 08: 2...2121
        db      $80,$AA                                                         ; $7243 row 09: 2...2222
        db      $80,$99                                                         ; $7245 row 10: 2...2121
        db      $80,$6A                                                         ; $7247 row 11: 2...1222
        db      $40,$19                                                         ; $7249 row 12: 1....121
        db      $00,$19                                                         ; $724B row 13: .....121
        db      $00,$19                                                         ; $724D row 14: .....121
        db      $00,$19                                                         ; $724F row 15: .....121
        db      $00,$19                                                         ; $7251 row 16: .....121
        db      $00,$3F                                                         ; $7253 row 17: .....333
        db      $00,$3F                                                         ; $7255 row 18: .....333
        db      $00,$3F                                                         ; $7257 row 19: .....333
        db      $00,$3F                                                         ; $7259 row 20: .....333
        db      $00,$3F                                                         ; $725B row 21: .....333
        db      $00,$3F                                                         ; $725D row 22: .....333
        db      $00,$3F                                                         ; $725F row 23: .....333
        db      $00,$3F                                                         ; $7261 row 24: .....333
        db      $00,$3F                                                         ; $7263 row 25: .....333
        db      $00,$3F                                                         ; $7265 row 26: .....333
        db      $00,$3F                                                         ; $7267 row 27: .....333
        db      $00,$3F,$00,$08,$09,$03,$16,$08,$00,$00,$02,$00,$00,$02,$00     ; $7269 preserved bytes
        db      $00,$00,$80,$00,$00,$20,$00,$00,$20,$00,$00,$80,$2A,$00,$80,$80 ; $7278
        db      $00,$22,$00,$00,$0A,$00,$00,$08,$00,$00,$08,$00,$00,$20,$00,$00 ; $7288
        db      $80,$00,$00,$80,$00,$02,$00,$00,$08,$00,$00,$20,$00,$00,$20,$00 ; $7298
        db      $00,$80,$00,$00,$80,$00,$00,$80,$00,$00,$14,$13,$0C,$27,$1D,$20 ; $72A8
        db      $30,$00,$00,$00,$01,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $72B8
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55 ; $72C8
        db      $40,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$50,$00,$00,$00 ; $72D8
        db      $00,$00,$01,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00,$05,$55 ; $72E8
        db      $55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55 ; $72F8
        db      $55,$50,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00 ; $7308
        db      $00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$00,$01,$55,$55 ; $7318
        db      $55,$55,$55,$55,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55 ; $7328
        db      $55,$55,$40,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00 ; $7338
        db      $00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55 ; $7348
        db      $55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55,$55,$55,$55,$55 ; $7358
        db      $55,$55,$50,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00 ; $7368
        db      $00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55 ; $7378
        db      $55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55 ; $7388
        db      $55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00 ; $7398
        db      $00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55 ; $73A8
        db      $55,$55,$55,$55,$55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55 ; $73B8
        db      $55,$55,$54,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$54,$00 ; $73C8
        db      $00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55 ; $73D8
        db      $55,$55,$55,$55,$55,$55,$50,$00,$00,$15,$55,$55,$55,$55,$55,$55 ; $73E8
        db      $55,$55,$50,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00 ; $73F8
        db      $00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00,$01,$55,$55 ; $7408
        db      $55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55 ; $7418
        db      $55,$54,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$54,$00,$00 ; $7428
        db      $00,$00,$15,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$05,$55 ; $7438
        db      $55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$01,$55,$55,$55,$55,$55 ; $7448
        db      $55,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$50,$00,$00,$00 ; $7458
        db      $00,$00,$00,$05,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00 ; $7468
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$00 ; $7478
        db      $00,$00,$00,$00,$00,$13,$13,$0C,$27,$1D,$20,$30,$00,$00,$00,$05 ; $7488
        db      $55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$50,$00 ; $7498
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$00,$00,$00,$00,$00 ; $74A8
        db      $00,$00,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$05,$55,$55 ; $74B8
        db      $55,$55,$55,$54,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55 ; $74C8
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00,$00 ; $74D8
        db      $01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$01,$55,$55,$55 ; $74E8
        db      $55,$55,$55,$55,$50,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55 ; $74F8
        db      $54,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00 ; $7508
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$55,$55,$55,$55 ; $7518
        db      $55,$55,$55,$55,$55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55 ; $7528
        db      $55,$40,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00 ; $7538
        db      $00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$55 ; $7548
        db      $55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55 ; $7558
        db      $55,$50,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$50,$00,$00 ; $7568
        db      $00,$00,$00,$00,$00,$00,$01,$55,$55,$50,$00,$00,$00,$00,$00,$00 ; $7578
        db      $00,$05,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55 ; $7588
        db      $55,$50,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00 ; $7598
        db      $00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$05,$55,$55,$55 ; $75A8
        db      $55,$55,$55,$55,$55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55 ; $75B8
        db      $55,$40,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40,$00,$00 ; $75C8
        db      $15,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$15,$55,$55,$55 ; $75D8
        db      $55,$55,$55,$55,$55,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55 ; $75E8
        db      $54,$00,$00,$00,$01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00 ; $75F8
        db      $01,$55,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$55,$55,$55 ; $7608
        db      $55,$55,$55,$55,$40,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55,$55 ; $7618
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$54,$00,$00,$00,$00 ; $7628
        db      $00,$00,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$15,$55 ; $7638
        db      $55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$50,$00 ; $7648
        db      $00,$00,$00,$00,$00,$00,$00,$05,$55,$54,$00,$00,$00,$00,$00,$00 ; $7658
        db      $14,$13,$0C,$27,$1D,$20,$30,$00,$00,$00,$00,$55,$55,$40,$00,$00 ; $7668
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00 ; $7678
        db      $00,$01,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$05,$55,$55 ; $7688
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$40 ; $7698
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00 ; $76A8
        db      $00,$05,$55,$55,$55,$55,$55,$54,$00,$00,$00,$00,$00,$01,$55,$55 ; $76B8
        db      $55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$55,$55 ; $76C8
        db      $00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$40,$00,$00,$00 ; $76D8
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$15 ; $76E8
        db      $55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$55 ; $76F8
        db      $54,$00,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$54,$00,$00,$00 ; $7708
        db      $00,$00,$00,$00,$05,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00 ; $7718
        db      $01,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$55 ; $7728
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00 ; $7738
        db      $00,$00,$00,$00,$00,$00,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00 ; $7748
        db      $00,$00,$15,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55,$55 ; $7758
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00 ; $7768
        db      $00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00 ; $7778
        db      $01,$55,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55 ; $7788
        db      $54,$00,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$54,$00,$00,$00 ; $7798
        db      $00,$00,$00,$01,$55,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$15 ; $77A8
        db      $55,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$55,$55,$55,$55,$55 ; $77B8
        db      $50,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$40,$00,$00,$00 ; $77C8
        db      $00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00,$01,$55,$55 ; $77D8
        db      $55,$55,$55,$55,$00,$00,$00,$00,$00,$05,$55,$55,$55,$55,$55,$54 ; $77E8
        db      $00,$00,$00,$00,$00,$55,$55,$55,$55,$55,$55,$50,$00,$00,$00,$00 ; $77F8
        db      $00,$55,$55,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00,$05,$55,$55 ; $7808
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$55,$50,$00 ; $7818
        db      $00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$00,$00,$00,$00,$00,$00 ; $7828
        db      $00,$00,$00,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$90,$A6,$FF ; $7838
        db      $00,$00,$00,$00,$00,$00,$00,$90,$A6,$FF,$DA,$FF,$00,$00,$00,$00 ; $7848
        db      $00,$90,$A6,$FF,$B5,$FF,$00,$00,$00,$43,$78,$4D,$78,$57,$78,$00 ; $7858
        db      $00,$90,$A6,$FF,$CE,$FF,$00,$00,$00,$00,$00,$90,$00,$00,$EA,$FF ; $7868
        db      $00,$00,$00,$00,$00,$90,$5A,$00,$CE,$FF,$00,$00,$00,$67,$78,$71 ; $7878
        db      $78,$7B,$78,$04,$00,$81,$02,$B2,$72,$02,$8D,$74,$02,$68,$76,$02 ; $7888
        db      $8D,$74,$00,$8E,$78,$00,$00,$00,$0D,$06,$06,$0F,$03,$07,$00,$0F ; $7898
        db      $00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08,$00,$06 ; $78A8
        db      $00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D,$00,$0F ; $78B8
        db      $07,$00,$0F,$0F,$0F,$1A,$6C,$6F,$6F,$6B,$20,$61,$74,$20,$74,$68 ; $78C8
        db      $69,$73,$20,$74,$61,$62,$6C,$65,$20,$73,$65,$74,$74,$69,$6E,$67 ; $78D8
        db      $21,$77,$68,$69,$63,$68,$20,$70,$6C,$61,$74,$65,$20,$77,$61,$73 ; $78E8
        db      $20,$6E,$6F,$74,$20,$6F,$6E,$20,$74,$68,$65,$20,$74,$61,$62,$6C ; $78F8
        db      $65,$3F,$23,$77,$68,$69,$63,$68,$20,$73,$65,$72,$69,$65,$73,$20 ; $7908
        db      $6F,$66,$20,$70,$6C,$61,$74,$65,$73,$20,$69,$73,$20,$74,$68,$65 ; $7918
        db      $20,$73,$61,$6D,$65,$3F,$1C,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20 ; $7928
        db      $70,$6C,$61,$74,$65,$73,$20,$77,$65,$72,$65,$20,$72,$6F,$75,$6E ; $7938
        db      $64,$3F,$20,$1C,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$70,$6C,$61 ; $7948
        db      $74,$65,$73,$20,$77,$65,$72,$65,$20,$73,$71,$75,$61,$72,$65,$3F ; $7958
        db      $26,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$74,$68,$72,$65,$65,$20 ; $7968
        db      $73,$69,$64,$65,$64,$20,$70,$6C,$61,$74,$65,$73,$20,$61,$72,$65 ; $7978
        db      $20,$74,$68,$65,$72,$65,$3F,$31,$48,$D1,$48,$23,$49,$C3,$49,$E6 ; $7988
        db      $6A,$DA,$6B,$CA,$6D,$C6,$6E,$C6,$6C,$E6,$6A,$DA,$6B,$C6,$6E,$CA ; $7998
        db      $6D,$C2,$6F,$DA,$6B,$E6,$6A,$C2,$6F,$CA,$6D,$C6,$6E,$CA,$6D,$C6 ; $79A8
        db      $6E,$CA,$6D,$C6,$6C,$CA,$6D,$C6,$6E,$CA,$6D,$DA,$6B,$B6,$70,$E6 ; $79B8
        db      $6A,$B6,$70,$C6,$6E,$E6,$6A,$DA,$6B,$CA,$6D,$DA,$6B,$C6,$6C,$CA ; $79C8
        db      $6D,$C6,$6E,$B6,$70,$DA,$6B,$C6,$6C,$C6,$6E,$CA,$6D,$C2,$6F,$C2 ; $79D8
        db      $6F,$C6,$6E,$E6,$6A,$C6,$6C,$CA,$6D,$C2,$6F,$CA,$6D,$DA,$6B,$E6 ; $79E8
        db      $6A,$C6,$6E,$C6,$6C,$CA,$6D,$E6,$6A,$DA,$6B,$C6,$6C,$E6,$6A,$CA ; $79F8
        db      $6D,$C6,$6C,$DA,$6B,$C6,$6E,$C6,$6C,$E6,$6A,$C6,$6C,$B6,$70,$CA ; $7A08
        db      $6D,$B6,$70,$C6,$6E,$E6,$6A,$C6,$6C,$C6,$6E,$C2,$6F,$CA,$6D,$E6 ; $7A18
        db      $6A,$CA,$6D,$C6,$6C,$C6,$6E,$E6,$6A,$C6,$6C,$E6,$6A,$E6,$6A,$C6 ; $7A28
        db      $6C,$DA,$6B,$DA,$6B,$C2,$6F,$B6,$70,$97,$79,$19,$7A,$D3,$79,$E7 ; $7A38
        db      $79,$FB,$79,$A1,$79,$DD,$79,$C9,$79,$97,$79,$C9,$79,$23,$7A,$97 ; $7A48
        db      $79,$B5,$79,$BF,$79,$B5,$79,$23,$7A,$DD,$79,$2D,$7A,$37,$7A,$E7 ; $7A58
        db      $79,$97,$79,$19,$7A,$D3,$79,$E7,$79,$FB,$79,$A1,$79,$DD,$79,$C9 ; $7A68
        db      $79,$97,$79,$C9,$79,$D3,$79,$C9,$79,$E7,$79,$FB,$79,$95,$79,$93 ; $7A78
        db      $79,$8F,$79,$95,$79,$93,$79,$8F,$79,$A1,$79,$BF,$79,$DD,$79,$F1 ; $7A88
        db      $79,$D3,$79,$97,$79,$AB,$79,$E7,$79,$A1,$79,$19,$7A,$F1,$79,$FB ; $7A98
        db      $79,$BF,$79,$AB,$79,$93,$79,$95,$79,$91,$79,$91,$79,$95,$79,$93 ; $7AA8
        db      $79,$AB,$79,$C9,$79,$A1,$79,$FB,$79,$AB,$79,$05,$7A,$D3,$79,$BF ; $7AB8
        db      $79,$05,$7A,$23,$7A,$0F,$7A,$BF,$79,$FB,$79,$97,$79,$91,$79,$91 ; $7AC8
        db      $79,$93,$79,$93,$79,$91,$79,$91,$79,$0A,$79,$0A,$79,$0A,$79,$0A ; $7AD8
        db      $79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$0A,$79,$E8,$78,$E8 ; $7AE8
        db      $78,$E8,$78,$E8,$78,$2E,$79,$2E,$79,$4B,$79,$4B,$79,$68,$79,$68 ; $7AF8
        db      $79,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05 ; $7B08
        db      $05,$05,$05,$05,$05,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$01 ; $7B18
        db      $01,$01,$01,$01,$01,$01,$01,$01,$01                             ; $7B28 preserved bytes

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

        db      $CF,$36,$01,$12,$01,$04,$CF                                     ; $7B61 preserved bytes
        db      $01,$EA,$03,$77,$7B,$09,$01,$A5,$FF,$24,$1D,$E2,$03,$7D,$7B,$09 ; $7B68
        db      $01,$82,$FF,$24,$1D,$09,$01,$EB,$FF,$3C,$1D,$2A,$01,$6F,$02,$09 ; $7B78
        db      $01,$6C,$72,$F2,$2C,$0E,$1F,$9B,$1D,$12,$01,$3E,$5A,$01,$24,$1D ; $7B88
        db      $8A,$02,$FD,$00                                                 ; $7B98 preserved bytes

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

        db      $CF,$DB,$7B,$12,$01,$2D,$DF,$1B,$2C,$1A,$7B,$4D,$F7,$2C,$1A     ; $7C19 preserved bytes
        db      $01,$09,$7B,$53,$01,$61,$7B,$12,$01,$1E,$DF,$1B,$2C,$1A,$09,$01 ; $7C28
        db      $80,$00,$03,$1F,$A8,$1E,$7B,$4D,$F7,$2C,$1A,$01,$09,$7B,$53,$01 ; $7C38
        db      $61,$7B,$12,$01,$1E,$DF,$1B,$2C,$1A,$37,$23,$FD,$00             ; $7C48 preserved bytes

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
        db      $04                                                             ; $7DCD action count
        dw      TABLE_MEMORY_SETUP_ACTION                                       ; $7DCE setup action
        dw      TABLE_MEMORY_CORRECT_ACTION                                     ; $7DD0 correct answer
        dw      TABLE_MEMORY_SECOND_ACTION                                      ; $7DD2 second answer
        dw      TABLE_MEMORY_REMAINING_ACTION                                   ; $7DD4 remaining answer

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
        db      $01                                                             ; $7E1D initializer count
        dw      IMAGE_MIRROR_V0_1_T0_2_INIT                                     ; $7E1E entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $01                                                             ; $7E20 initializer count
        dw      VISUAL_PROGRESSION_V2_T1_INIT                                   ; $7E21 entry 0

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02                                                             ; $7E23 initializer count
        dw      IMAGE_MIRROR_V0_1_T0_2_INIT                                     ; $7E24 entry 0
        dw      TABLE_MEMORY_V10_19_T2_INIT                                     ; $7E26 entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01                                                             ; $7E28 initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T3_INIT                               ; $7E29 entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01                                                             ; $7E2B initializer count
        dw      TABLE_MEMORY_V5_19_T4_INIT                                      ; $7E2C entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01                                                             ; $7E2E initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T5_INIT                               ; $7E2F entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01                                                             ; $7E31 initializer count
        dw      TABLE_MEMORY_V14_19_T6_INIT                                     ; $7E32 entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01                                                             ; $7E34 initializer count
        dw      TABLE_MEMORY_V0_9_T7_INIT                                       ; $7E35 entry 0

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7E37 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7E39 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7E3B tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7E3D tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7E3F tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $7E41 tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $7E43 tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $7E45 tier 7
        db      $09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09 ; $7E47
        db      $01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C ; $7E57
        db      $FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32 ; $7E67
        db      $1B,$2B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7 ; $7E77
        db      $6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29 ; $7E87
        db      $68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F ; $7E97
        db      $29,$68,$02,$6B,$6F,$29,$68,$80,$7E,$85,$7E,$8A,$7E,$91,$7E,$98 ; $7EA7
        db      $7E,$9F,$7E,$A4,$7E,$A9,$7E,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EB7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F07
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F17
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F27
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F37
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F47
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F57
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F67
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F77
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F87
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F97
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF                             ; $7FF7
