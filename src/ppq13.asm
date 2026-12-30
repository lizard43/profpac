; Professor Pac-Man question ROM PPQ13
; CPU address $4000-$7FFF when selected through port $F3
; Cube count, odd one out and visual progression.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ13_CUBE_COUNT_ACTIONS                     equ     $5101
PPQ13_ODD_ONE_OUT_ACTIONS                    equ     $7A92
PPQ13_VISUAL_PROGRESSION_ACTIONS             equ     $7E5F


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

        db      $0E
        db      $0E,$08,$0F,$AF,$78,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$04,$00,$00,$00,$00,$00,$00,$00,$80,$40,$00,$00,$00,$00,$00
        db      $08,$04,$04,$00,$00,$00,$00,$00,$80,$80,$40,$40,$00,$00,$00,$09
        db      $08,$04,$04,$04,$00,$00,$00,$90,$80,$40,$40,$40,$40,$00,$09,$29
        db      $24,$08,$04,$04,$04,$00,$00,$90,$80,$82,$40,$40,$40,$00,$00,$09
        db      $08,$04,$04,$04,$00,$00,$00,$00,$90,$82,$40,$40,$00,$00,$00,$00
        db      $09,$04,$04,$00,$00,$00,$00,$00,$00,$82,$80,$00,$00,$00,$00,$00
        db      $00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0F,$00,$00,$00,$00,$00,$00,$00,$FB,$F0,$00,$00,$00,$00,$00
        db      $0F,$FF,$BF,$00,$00,$00,$00,$00,$FF,$FB,$FB,$F0,$00,$00,$00,$0F
        db      $FF,$FF,$BF,$BF,$00,$00,$00,$FF,$FF,$FB,$FB,$FB,$F0,$00,$0F,$FF
        db      $FF,$BF,$BF,$BF,$BF,$00,$FF,$FF,$FB,$FF,$FB,$FB,$FB,$F0,$0F,$FF
        db      $FF,$FF,$BF,$BF,$BF,$00,$00,$FF,$FF,$FB,$FB,$FB,$F0,$00,$00,$0F
        db      $FF,$FF,$BF,$BF,$00,$00,$00,$00,$FF,$FB,$FB,$F0,$00,$00,$00,$00
        db      $0F,$FF,$FF,$00,$00,$00,$00,$00,$00,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$0F,$00,$00,$00,$00,$0E,$0E,$08,$0F,$1C,$29,$30,$00,$00,$00
        db      $05,$00,$00,$00,$00,$00,$00,$00,$59,$50,$00,$00,$00,$00,$00,$05
        db      $95,$95,$00,$00,$00,$00,$00,$59,$59,$59,$50,$00,$00,$00,$05,$95
        db      $95,$95,$95,$00,$00,$00,$59,$59,$59,$59,$59,$50,$00,$05,$95,$95
        db      $95,$95,$95,$95,$00,$59,$59,$59,$59,$59,$59,$59,$50,$05,$95,$95
        db      $95,$95,$95,$95,$00,$00,$59,$59,$59,$59,$59,$50,$00,$00,$05,$95
        db      $95,$95,$95,$00,$00,$00,$00,$59,$59,$59,$50,$00,$00,$00,$00,$05
        db      $95,$95,$00,$00,$00,$00,$00,$00,$59,$50,$00,$00,$00,$00,$00,$00
        db      $05,$00,$00,$00,$00,$FE,$05,$04,$16,$AF,$58,$00,$00,$00,$00,$10
        db      $00,$00,$00,$D0,$00,$00,$14,$D0,$00,$00,$D4,$D0,$00,$14,$D4,$D0
        db      $00,$D4,$D4,$D0,$04,$D4,$D4,$D0,$D4,$D4,$D4,$D0,$D4,$D4,$D4,$D0
        db      $D4,$D4,$D4,$D0,$D4,$D4,$D4,$D0,$D4,$D4,$D4,$D0,$D4,$D4,$D4,$D0
        db      $D4,$D4,$D4,$D0,$D4,$D4,$D4,$D0,$D4,$D4,$D4,$C0,$D4,$D4,$D4,$00
        db      $D4,$D4,$C0,$00,$D4,$D4,$00,$00,$D4,$C0,$00,$00,$D4,$00,$00,$00
        db      $C0,$00,$00,$00,$00,$00,$00,$20,$00,$00,$03,$20,$00,$00,$27,$20
        db      $00,$03,$27,$20,$00,$27,$27,$20,$03,$27,$27,$20,$07,$27,$27,$20
        db      $27,$27,$27,$20,$27,$27,$27,$20,$27,$27,$27,$20,$27,$27,$27,$20
        db      $27,$27,$27,$20,$27,$27,$27,$20,$27,$27,$27,$20,$27,$27,$27,$20
        db      $27,$27,$27,$00,$27,$27,$24,$00,$27,$27,$00,$00,$27,$24,$00,$00
        db      $27,$00,$00,$00,$24,$00,$00,$00,$00,$00,$00,$00,$0E,$05,$04,$16
        db      $AF,$58,$00,$40,$00,$00,$00,$78,$00,$00,$00,$79,$00,$00,$00,$79
        db      $1C,$00,$00,$79,$1E,$40,$00,$79,$1E,$44,$00,$79,$1E,$47,$80,$79
        db      $1E,$47,$90,$79,$1E,$47,$90,$79,$1E,$47,$90,$79,$1E,$47,$90,$79
        db      $1E,$47,$90,$79,$1E,$47,$90,$79,$1E,$47,$90,$79,$1E,$47,$90,$39
        db      $1E,$47,$90,$01,$1E,$47,$90,$00,$1E,$47,$90,$00,$02,$47,$90,$00
        db      $00,$07,$90,$00,$00,$03,$90,$00,$00,$00,$10,$40,$00,$00,$00,$4C
        db      $00,$00,$00,$4F,$C0,$00,$00,$4F,$D0,$00,$00,$4F,$D3,$C0,$00,$4F
        db      $D3,$F4,$00,$4F,$D3,$F4,$C0,$4F,$D3,$F4,$F0,$4F,$D3,$F4,$F0,$4F
        db      $D3,$F4,$F0,$4F,$D3,$F4,$F0,$4F,$D3,$F4,$F0,$4F,$D3,$F4,$F0,$4F
        db      $D3,$F4,$F0,$4F,$D3,$F4,$F0,$0F,$D3,$F4,$F0,$03,$D3,$F4,$F0,$00
        db      $13,$F4,$F0,$00,$03,$F4,$F0,$00,$00,$34,$F0,$00,$00,$00,$F0,$00
        db      $00,$00,$30,$00,$00,$90,$78,$00,$00,$00,$00,$00,$00,$00,$00,$90
        db      $78,$00,$E2,$FF,$00,$00,$00,$00,$00,$90,$78,$00,$C4,$FF,$00,$00
        db      $00,$15,$4B,$1F,$4B,$29,$4B,$26,$68,$6F,$77,$20,$6D,$61,$6E,$79
        db      $20,$63,$75,$62,$65,$73,$20,$61,$72,$65,$20,$69,$6E,$20,$74,$68
        db      $69,$73,$20,$73,$74,$72,$75,$63,$74,$75,$72,$65,$20,$3F,$06,$06
        db      $06,$04,$04,$04,$08,$00,$09,$00,$00,$00,$06,$06,$06,$04,$04,$04
        db      $08,$00,$09,$09,$00,$07,$0F,$00,$09,$00,$06,$00,$0C,$08,$06,$08
        db      $00,$00,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D
        db      $00,$0F,$07,$00,$0F,$0F,$0F,$A1,$FF,$B1,$FF,$C1,$FF,$B1,$FF,$C1
        db      $FF,$D1,$FF,$E1,$FF,$F1,$FF,$D1,$FF,$C1,$FF,$D1,$FF,$E1,$FF,$F1
        db      $FF,$01,$00,$91,$FF,$81,$FF,$A1,$FF,$91,$FF,$B1,$FF,$C1,$FF,$D1
        db      $FF,$E1,$FF,$F1,$FF,$02,$00,$11,$00,$01,$00,$12,$00,$22,$00,$22
        db      $00,$32,$00,$22,$00,$32,$00,$41,$00,$22,$00,$32,$00,$41,$00,$11
        db      $00,$21,$00,$32,$00,$41,$00,$C0,$FF,$B8,$FF,$B0,$FF,$C8,$FF,$C0
        db      $FF,$B8,$FF,$C0,$FF,$B8,$FF,$D9,$FF,$E1,$FF,$E9,$FF,$E1,$FF,$C8
        db      $FF,$C0,$FF,$C8,$FF,$D0,$FF,$D0,$FF,$D8,$FF,$E9,$FF,$F1,$FF,$0A
        db      $00,$02,$00,$FA,$FF,$D0,$FF,$C8,$FF,$02,$00,$D8,$FF,$D0,$FF,$C0
        db      $FF,$C8,$FF,$F1,$FF,$E9,$FF,$E1,$FF,$F1,$FF,$E9,$FF,$E1,$FF,$0A
        db      $00,$02,$00,$FA,$FF,$F2,$FF,$A1,$FF,$B1,$FF,$C1,$FF,$F1,$FF,$C1
        db      $FF,$D1,$FF,$91,$FF,$81,$FF,$B1,$FF,$D1,$FF,$E1,$FF,$F1,$FF,$22
        db      $00,$22,$00,$32,$00,$42,$00,$22,$00,$32,$00,$42,$00,$C0,$FF,$B8
        db      $FF,$B0,$FF,$B8,$FF,$E1,$FF,$D9,$FF,$C8,$FF,$D0,$FF,$E9,$FF,$0A
        db      $00,$02,$00,$FA,$FF,$C0,$FF,$F1,$FF,$E9,$FF,$E1,$FF,$02,$00,$FA
        db      $FF,$F2,$FF,$C1,$FF,$D1,$FF,$F1,$FF,$D1,$FF,$E1,$FF,$01,$00,$F1
        db      $FF,$F1,$FF,$11,$00,$01,$00,$01,$00,$21,$00,$21,$00,$11,$00,$22
        db      $00,$32,$00,$41,$00,$41,$00,$41,$00,$B0,$FF,$B8,$FF,$B8,$FF,$D9
        db      $FF,$E1,$FF,$C0,$FF,$FA,$FF,$E9,$FF,$C8,$FF,$02,$00,$F1,$FF,$D0
        db      $FF,$D0,$FF,$C8,$FF,$C0,$FF,$C8,$FF,$E1,$FF,$D0,$FF,$F2,$FF,$EF
        db      $FF,$DF,$FF,$CE,$FF,$FF,$FF,$EF,$FF,$DF,$FF,$0F,$00,$FF,$FF,$EF
        db      $FF,$BE,$FF,$AE,$FF,$9E,$FF,$CF,$FF,$DF,$FF,$8D,$FF,$9D,$FF,$AE
        db      $FF,$BF,$FF,$CF,$FF,$CF,$FF,$BF,$FF,$7D,$FF,$8D,$FF,$9E,$FF,$BF
        db      $FF,$CF,$FF,$9E,$FF,$9E,$FF,$AE,$FF,$EF,$FF,$FF,$FF,$0F,$00,$1F
        db      $00,$2F,$00,$3F,$00,$B0,$FF,$B8,$FF,$C0,$FF,$B8,$FF,$C0,$FF,$D9
        db      $FF,$D1,$FF,$D9,$FF,$E1,$FF,$C8,$FF,$C0,$FF,$B8,$FF,$E1,$FF,$E9
        db      $FF,$D1,$FF,$D9,$FF,$E1,$FF,$E9,$FF,$F1,$FF,$F1,$FF,$E9,$FF,$D9
        db      $FF,$E1,$FF,$E9,$FF,$FA,$FF,$02,$00,$E9,$FF,$FA,$FF,$02,$00,$02
        db      $00,$FA,$FF,$F2,$FF,$EA,$FF,$C0,$FF,$C8,$FF,$EF,$FF,$DF,$FF,$CE
        db      $FF,$DF,$FF,$FF,$FF,$0F,$00,$9E,$FF,$CF,$FF,$8D,$FF,$8D,$FF,$7D
        db      $FF,$7D,$FF,$BF,$FF,$9D,$FF,$EF,$FF,$FF,$FF,$0F,$00,$1F,$00,$2F
        db      $00,$B0,$FF,$B8,$FF,$C0,$FF,$D9,$FF,$D9,$FF,$D1,$FF,$B8,$FF,$E1
        db      $FF,$D1,$FF,$C0,$FF,$C8,$FF,$D9,$FF,$FA,$FF,$FA,$FF,$02,$00,$FA
        db      $FF,$F2,$FF,$EA,$FF,$C0,$FF,$EF,$FF,$FF,$FF,$0F,$00,$0F,$00,$DF
        db      $FF,$AE,$FF,$9E,$FF,$8D,$FF,$9D,$FF,$AE,$FF,$BF,$FF,$CF,$FF,$9E
        db      $FF,$1F,$00,$1F,$00,$1F,$00,$1F,$00,$2F,$00,$3F,$00,$B0,$FF,$B8
        db      $FF,$C0,$FF,$D1,$FF,$D9,$FF,$C0,$FF,$B8,$FF,$D1,$FF,$D9,$FF,$E1
        db      $FF,$FA,$FF,$02,$00,$FA,$FF,$EA,$FF,$D9,$FF,$C8,$FF,$C8,$FF,$C0
        db      $FF,$C8,$FF,$99,$4B,$D1,$4C,$99,$4B,$D1,$4C,$99,$4B,$D1,$4C,$99
        db      $4B,$D1,$4C,$99,$4B,$D1,$4C,$99,$4B,$D1,$4C,$99,$4B,$D1,$4C,$99
        db      $4B,$D1,$4C,$E9,$4B,$17,$4D,$E9,$4B,$17,$4D,$E9,$4B,$17,$4D,$E9
        db      $4B,$17,$4D,$E9,$4B,$17,$4D,$E9,$4B,$17,$4D,$E9,$4B,$17,$4D,$E9
        db      $4B,$17,$4D,$0A,$09,$0E,$0C,$14,$0E,$19,$13,$1C,$1A,$1E,$1D,$21
        db      $21,$28,$23,$39,$4C,$5D,$4D,$39,$4C,$5D,$4D,$39,$4C,$5D,$4D,$39
        db      $4C,$5D,$4D,$39,$4C,$5D,$4D,$39,$4C,$5D,$4D,$39,$4C,$5D,$4D,$39
        db      $4C,$5D,$4D,$5F,$4C,$83,$4D,$5F,$4C,$83,$4D,$5F,$4C,$83,$4D,$5F
        db      $4C,$83,$4D,$5F,$4C,$83,$4D,$5F,$4C,$83,$4D,$5F,$4C,$83,$4D,$5F
        db      $4C,$83,$4D,$06,$06,$06,$07,$09,$08,$0C,$0A,$0C,$0D,$0D,$0E,$10
        db      $12,$13,$13,$85,$4C,$A9,$4D,$85,$4C,$A9,$4D,$85,$4C,$A9,$4D,$85
        db      $4C,$A9,$4D,$85,$4C,$A9,$4D,$85,$4C,$A9,$4D,$85,$4C,$A9,$4D,$85
        db      $4C,$A9,$4D,$AB,$4C,$CF,$4D,$AB,$4C,$CF,$4D,$AB,$4C,$CF,$4D,$AB
        db      $4C,$CF,$4D,$AB,$4C,$CF,$4D,$AB,$4C,$CF,$4D,$AB,$4C,$CF,$4D,$AB
        db      $4C,$CF,$4D,$04,$05,$06,$07,$06,$07,$09,$0A,$0C,$0C,$10,$0D,$12
        db      $10,$13,$13,$02,$31,$30,$02,$31,$32,$02,$31,$33,$02,$31,$34,$02
        db      $31,$36,$02,$31,$38,$02,$32,$30,$02,$32,$31,$02,$32,$33,$02,$32
        db      $36,$02,$32,$38,$02,$33,$30,$02,$33,$32,$02,$33,$34,$02,$33,$37
        db      $02,$33,$38,$02,$34,$32,$02,$34,$34,$02,$34,$35,$02,$34,$38,$02
        db      $35,$30,$02,$35,$33,$02,$35,$34,$02,$35,$36,$02,$36,$30,$02,$36
        db      $32,$E8,$4E,$EB,$4E,$F4,$4E,$F1,$4E,$00,$4F,$F7,$4E,$0F,$4F,$06
        db      $4F,$15,$4F,$12,$4F,$18,$4F,$15,$4F,$21,$4F,$27,$4F,$24,$4F,$2A
        db      $4F,$E5,$4E,$E5,$4E,$EE,$4E,$EE,$4E,$09,$4F,$EE,$4E,$03,$4F,$FA
        db      $4E,$06,$4F,$0C,$4F,$09,$4F,$06,$4F,$15,$4F,$30,$4F,$30,$4F,$2D
        db      $4F,$EE,$4E,$E8,$4E,$F7,$4E,$F7,$4E,$FD,$4E,$F1,$4E,$09,$4F,$03
        db      $4F,$18,$4F,$15,$4F,$1E,$4F,$1E,$4F,$2A,$4F,$15,$4F,$1B,$4F,$1E
        db      $4F

CUBE_COUNT_SETUP_RENDER:
        rst     $08
        dw      XT_0
        dw      XT_DO
        dw      XT_OVER
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_DUP
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LOOP
        dw      XT_2DROP
        dw      XT_RETURN

CUBE_COUNT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $4B69
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FF79
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $4B39
        dw      XT_LIT
        dw      $4B33
        dw      XT_LIT
        dw      $4B60
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $4831
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4E15
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4DF5
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $4E35
        dw      XT_Bat
        dw      CUBE_COUNT_SETUP_RENDER
        dw      XT_LIT
        dw      $4A5E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4E65
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4E45
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $4E85
        dw      XT_Bat
        dw      CUBE_COUNT_SETUP_RENDER
        dw      XT_LIT
        dw      $49A7
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4EB5
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4E95
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $4ED5
        dw      XT_Bat
        dw      CUBE_COUNT_SETUP_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CUBE_COUNT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFDD
        dw      XT_LITbyte
        db      $0F
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $48
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4F33
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CUBE_COUNT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFDD
        dw      XT_LITbyte
        db      $0F
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $48
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4F53
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4F53
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $0E
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CUBE_COUNT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFDD
        dw      XT_LITbyte
        db      $0F
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $48
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4F73
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $4F73
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $0E
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CUBE_COUNT_ACTIONS:
        db      $04    ; action count
        dw      CUBE_COUNT_SETUP_ACTION    ; setup action
        dw      CUBE_COUNT_CORRECT_ACTION    ; correct answer
        dw      CUBE_COUNT_SECOND_ACTION    ; second answer
        dw      CUBE_COUNT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 1.
CUBE_COUNT_V0_2_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
CUBE_COUNT_V3_4_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $03
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
CUBE_COUNT_V5_7_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
CUBE_COUNT_V8_9_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
CUBE_COUNT_V10_11_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
CUBE_COUNT_V12_13_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0C
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
CUBE_COUNT_V14_15_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0E
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_CUBE_COUNT_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 12 bytes/row = 48 pixels, 47 rows; 564 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_01:
        db      $16,$16,$0C,$2F    ; X reference, Y reference, source-byte width, height
        db      $AF,$34,$02,$00,$00,$00,$00,$00,$00,$00,$00,$02
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2A
        db      $82,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
        db      $8A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$28
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08
        db      $28,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06
        db      $38,$00,$00,$00,$03,$FF,$F0,$00,$00,$00,$00,$14
        db      $CA,$80,$00,$00,$FF,$EF,$FF,$00,$00,$00,$00,$14
        db      $3A,$A8,$00,$03,$EB,$BA,$EF,$C0,$00,$00,$00,$55
        db      $A2,$95,$40,$0F,$AA,$AA,$BB,$F0,$00,$00,$00,$55
        db      $A2,$A4,$00,$3E,$80,$0A,$AB,$B0,$00,$00,$01,$56
        db      $62,$A0,$00,$3A,$00,$00,$AA,$FC,$00,$00,$01,$55
        db      $68,$A8,$00,$E8,$3F,$FF,$FA,$FC,$00,$00,$05,$59
        db      $A8,$A8,$00,$C3,$EF,$BF,$FF,$BC,$00,$00,$05,$56
        db      $68,$A8,$00,$CF,$EE,$EA,$AB,$FF,$00,$00,$25,$56
        db      $68,$A0,$00,$0E,$EA,$AA,$AB,$BF,$00,$03,$A6,$56
        db      $A9,$00,$00,$0F,$A2,$02,$AA,$BF,$00,$EA,$A9,$59
        db      $9A,$00,$00,$0C,$A0,$00,$0A,$9B,$1A,$AA,$A9,$A5
        db      $9B,$00,$00,$0C,$80,$FF,$C2,$A7,$55,$AA,$AA,$99
        db      $9F,$00,$00,$00,$0F,$FF,$F2,$A9,$55,$AA,$AA,$A9
        db      $BB,$00,$00,$00,$3F,$FF,$FE,$95,$56,$AA,$AA,$BB
        db      $EF,$00,$00,$00,$FF,$BA,$EF,$55,$55,$AA,$AA,$EB
        db      $FB,$00,$00,$00,$FB,$EA,$A7,$55,$62,$AA,$AA,$BF
        db      $EA,$00,$00,$03,$AE,$AA,$A9,$55,$69,$AA,$AA,$EB
        db      $E8,$00,$00,$03,$BE,$A0,$A9,$55,$99,$AA,$AA,$AF
        db      $A0,$00,$00,$00,$AE,$8F,$E9,$5A,$AA,$AA,$AA,$EA
        db      $80,$00,$00,$00,$BA,$3F,$D5,$59,$AA,$AA,$AA,$A8
        db      $00,$00,$00,$00,$A8,$FB,$56,$4A,$AA,$AA,$BB,$A0
        db      $00,$00,$00,$00,$28,$EA,$68,$2A,$AA,$AA,$AA,$80
        db      $00,$00,$00,$00,$28,$EA,$AA,$AA,$AA,$AA,$F8,$00
        db      $00,$00,$00,$00,$28,$E2,$AA,$AA,$AB,$FA,$A0,$00
        db      $00,$00,$00,$00,$20,$E2,$AA,$AB,$BF,$EA,$80,$00
        db      $00,$00,$00,$00,$00,$E0,$AA,$BF,$FA,$AA,$00,$00
        db      $00,$00,$00,$00,$00,$00,$2A,$AA,$AA,$A8,$00,$00
        db      $00,$00,$00,$00,$00,$00,$02,$AA,$AA,$A0,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$04,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$40,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$41,$00,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$00,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$11,$00,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$10,$40,$55,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$04,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00
        db      $00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$2A,$82,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$AA,$8A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$AA
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$0E,$38,$00,$00,$00,$02,$AA,$A0,$00,$00
        db      $00,$00,$3C,$CB,$C0,$00,$00,$AA,$9A,$AA,$00,$00,$00,$00,$3C,$3A
        db      $FC,$00,$02,$B6,$65,$9A,$80,$00,$00,$00,$FF,$FA,$BF,$C0,$0A,$D5
        db      $55,$26,$A0,$00,$00,$00,$FF,$FA,$AC,$00,$29,$40,$05,$52,$60,$00
        db      $00,$03,$FF,$FA,$A8,$00,$2D,$00,$00,$54,$A8,$00,$00,$03,$FF,$FE
        db      $A8,$00,$94,$2A,$AA,$A5,$A8,$00,$00,$0F,$FF,$FE,$A8,$00,$82,$BA
        db      $EA,$AA,$68,$00,$00,$0F,$FF,$FE,$A8,$00,$8A,$99,$95,$16,$AA,$00
        db      $00,$3F,$FF,$FE,$A8,$00,$0B,$95,$55,$52,$6A,$00,$01,$EE,$FF,$FF
        db      $A0,$00,$0A,$51,$01,$55,$2A,$00,$7F,$FF,$FF,$FF,$00,$00,$08,$50
        db      $00,$05,$76,$3F,$FF,$FF,$FF,$FE,$00,$00,$08,$40,$AA,$81,$4E,$FF
        db      $FF,$FF,$FF,$FA,$00,$00,$00,$0A,$AA,$A1,$57,$FF,$EF,$FF,$EF,$EE
        db      $00,$00,$00,$2A,$AA,$A9,$7F,$FE,$AE,$BF,$E6,$BA,$00,$00,$00,$AA
        db      $E5,$9A,$FF,$FF,$BB,$AE,$BE,$A6,$00,$00,$00,$AE,$95,$5E,$FF,$FB
        db      $AE,$E7,$6A,$95,$00,$00,$02,$7B,$55,$57,$FF,$EF,$EA,$A5,$96,$94
        db      $00,$00,$02,$69,$50,$37,$FF,$FF,$BA,$99,$5A,$50,$00,$00,$00,$79
        db      $4A,$9F,$FE,$EE,$E5,$65,$95,$40,$00,$00,$00,$65,$2A,$BF,$FF,$FA
        db      $69,$95,$54,$00,$00,$00,$00,$74,$A6,$FF,$EA,$69,$59,$66,$50,$00
        db      $00,$00,$00,$14,$95,$FE,$AA,$59,$55,$55,$40,$00,$00,$00,$00,$14
        db      $9D,$F5,$D5,$55,$55,$A4,$00,$00,$00,$00,$00,$14,$93,$D5,$55,$56
        db      $A5,$50,$00,$00,$00,$00,$00,$10,$93,$DD,$56,$6A,$95,$40,$00,$00
        db      $00,$00,$00,$00,$90,$D5,$6A,$A5,$55,$00,$00,$00,$00,$00,$00,$00
        db      $00,$15,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55
        db      $50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$54,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$0C,$30,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$0C,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$3C
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$30,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$C0,$30,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$C3,$00,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$00,$30
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$33,$00,$30,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$30,$C0,$FF,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $30,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 12 bytes/row = 48 pixels, 49 rows; 588 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_02:
        db      $17,$15,$0C,$31    ; X reference, Y reference, source-byte width, height
        db      $AF,$4C,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$AA,$AA,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0A,$55,$55,$AA,$00,$00,$00
        db      $00,$00,$00,$00,$00,$A5,$AA,$AA,$55,$A0,$00,$00
        db      $00,$00,$00,$00,$02,$5A,$55,$55,$AA,$58,$00,$00
        db      $00,$00,$00,$00,$09,$A5,$AA,$AA,$55,$A6,$00,$00
        db      $00,$00,$00,$00,$26,$5A,$AA,$AA,$AA,$59,$80,$00
        db      $00,$00,$00,$00,$99,$AA,$AA,$AA,$AA,$99,$80,$00
        db      $01,$A4,$00,$02,$66,$AA,$A5,$56,$AA,$A6,$60,$00
        db      $06,$AA,$00,$09,$9A,$AA,$50,$01,$5A,$A9,$98,$00
        db      $2A,$0A,$40,$09,$9A,$AA,$42,$A8,$06,$A9,$98,$00
        db      $28,$42,$80,$09,$9A,$A9,$2A,$AA,$A1,$A9,$98,$00
        db      $2A,$01,$90,$26,$6A,$A4,$AA,$AB,$FF,$FF,$FD,$00
        db      $2A,$80,$A0,$26,$6A,$92,$AA,$EF,$EA,$AF,$EF,$F0
        db      $0A,$A0,$20,$26,$6A,$42,$AB,$BE,$AB,$FF,$FE,$EC
        db      $0A,$A0,$20,$26,$6A,$4A,$AE,$FB,$AE,$FF,$FF,$DB
        db      $02,$A0,$20,$99,$AA,$4A,$BB,$EE,$AA,$AB,$FF,$BB
        db      $C2,$A8,$20,$99,$AA,$4A,$BB,$BA,$AA,$AB,$FF,$ED
        db      $B2,$28,$20,$99,$AA,$4A,$AF,$AA,$EA,$AA,$BA,$FE
        db      $F6,$80,$00,$99,$AA,$4A,$BA,$AB,$AA,$BA,$FF,$FF
        db      $5A,$AA,$00,$99,$AA,$4A,$AA,$AA,$A8,$AF,$EE,$FF
        db      $DA,$AA,$00,$99,$AA,$4A,$AE,$A8,$0F,$BA,$BF,$FF
        db      $DA,$80,$00,$99,$AA,$92,$AA,$8A,$2F,$BA,$FB,$FF
        db      $CA,$AA,$80,$99,$AA,$92,$AA,$80,$0F,$BA,$FB,$FF
        db      $F6,$00,$30,$99,$AA,$95,$5A,$A8,$80,$BA,$EA,$FF
        db      $F1,$AA,$B0,$99,$AA,$55,$56,$40,$02,$BA,$AF,$BE
        db      $BC,$AA,$30,$26,$6A,$99,$54,$AA,$08,$0A,$EF,$AA
        db      $EC,$6A,$20,$26,$69,$6A,$A6,$A6,$A0,$02,$EF,$AB
        db      $A8,$58,$E0,$09,$96,$66,$55,$59,$BF,$F2,$EE,$BB
        db      $AA,$02,$80,$02,$65,$55,$AA,$A6,$AA,$A2,$AE,$AB
        db      $AA,$AF,$C0,$00,$9A,$95,$55,$55,$28,$AA,$AA,$AA
        db      $AF,$FA,$00,$00,$25,$A6,$A9,$99,$6A,$AA,$AA,$AF
        db      $EF,$AF,$00,$00,$0A,$5F,$EA,$AA,$AA,$AA,$AA,$FF
        db      $FA,$BC,$00,$00,$00,$A5,$56,$AA,$AA,$AE,$AF,$EA
        db      $AF,$F0,$00,$00,$00,$0A,$AA,$56,$6A,$AF,$FE,$AA
        db      $AF,$C0,$00,$00,$00,$00,$25,$59,$A8,$AA,$AA,$BF
        db      $FF,$00,$00,$00,$00,$00,$95,$66,$A8,$AA,$AA,$AF
        db      $D5,$00,$00,$00,$00,$02,$55,$9A,$A8,$3F,$FF,$E9
        db      $94,$00,$00,$00,$00,$09,$56,$6A,$80,$A4,$A4,$26
        db      $50,$00,$00,$00,$00,$05,$59,$A8,$00,$24,$24,$19
        db      $40,$00,$00,$00,$00,$01,$66,$A0,$00,$08,$08,$05
        db      $40,$00,$00,$00,$00,$00,$9A,$80,$00,$08,$02,$01
        db      $00,$00,$00,$00,$00,$00,$2A,$00,$00,$02,$00,$80
        db      $00,$00,$00,$00,$00,$00,$08,$00,$00,$02,$00,$20
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$08
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$02
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$A0,$0A
        db      $A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$00
        db      $22,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$80
        db      $80,$80,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $AA,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$FF,$FF,$AA,$00
        db      $00,$00,$00,$00,$00,$00,$00,$AF,$FF,$FF,$FF,$A0,$00,$00,$00,$00
        db      $00,$00,$02,$FF,$FF,$FF,$FF,$F8,$00,$00,$00,$00,$00,$00,$0B,$FF
        db      $F0,$03,$FF,$F8,$00,$00,$03,$FC,$00,$00,$2F,$FF,$00,$00,$0F,$FE
        db      $00,$00,$0F,$FF,$00,$00,$BF,$FC,$0A,$A8,$03,$FF,$80,$00,$2B,$8F
        db      $C0,$00,$BF,$F0,$2A,$AA,$A0,$FF,$80,$00,$2E,$03,$C0,$00,$BF,$C0
        db      $AA,$AA,$A8,$3F,$80,$00,$2B,$A0,$F0,$02,$FF,$02,$AA,$AA,$AA,$AA
        db      $A8,$00,$2B,$AA,$F0,$02,$FF,$0A,$AA,$AA,$95,$56,$9A,$A0,$0A,$AA
        db      $B0,$02,$FC,$2A,$AA,$A9,$56,$5A,$A8,$98,$0B,$A2,$B0,$02,$FC,$2A
        db      $AA,$A5,$55,$AA,$AA,$86,$02,$A0,$B0,$0B,$FC,$2A,$AA,$99,$55,$56
        db      $AA,$22,$82,$E8,$30,$0B,$FC,$2A,$AA,$55,$55,$56,$AA,$88,$22,$BC
        db      $30,$0B,$FC,$2A,$AA,$55,$55,$41,$65,$A8,$A2,$AA,$00,$0B,$FC,$2A
        db      $A5,$55,$54,$25,$AA,$AA,$0A,$EA,$00,$0B,$FC,$2A,$96,$05,$50,$5A
        db      $99,$AA,$8A,$3F,$00,$0B,$FC,$2A,$88,$16,$0A,$65,$6A,$AA,$8B,$AA
        db      $00,$0B,$FF,$0A,$00,$0A,$9A,$65,$A6,$AA,$A8,$FF,$C0,$0B,$FF,$0A
        db      $A8,$AA,$AA,$65,$A6,$AA,$A2,$AA,$A0,$0B,$FF,$C0,$08,$FE,$EA,$65
        db      $95,$AA,$A8,$AA,$E0,$0B,$FF,$00,$00,$EA,$AB,$65,$5A,$69,$6A,$AB
        db      $A0,$02,$FF,$00,$00,$3F,$AE,$A9,$9A,$55,$9A,$2B,$90,$02,$FC,$00
        db      $00,$AF,$FA,$A9,$9A,$56,$56,$0E,$90,$00,$B0,$00,$00,$03,$EA,$A9
        db      $99,$66,$55,$A9,$40,$00,$2F,$00,$00,$00,$AA,$A0,$59,$56,$55,$5A
        db      $80,$00,$0A,$F0,$00,$00,$14,$05,$55,$55,$5A,$A5,$00,$00,$00,$AC
        db      $00,$00,$15,$55,$55,$5A,$9A,$5A,$00,$00,$00,$05,$40,$00,$15,$55
        db      $55,$AA,$A5,$68,$00,$00,$00,$00,$00,$00,$15,$59,$5A,$95,$5A,$A0
        db      $00,$00,$00,$00,$00,$00,$15,$5A,$A9,$55,$5A,$80,$00,$00,$00,$00
        db      $00,$00,$00,$55,$55,$6A,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $55,$5A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$AA,$80,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$BC,$BC,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$3C,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$03,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$00,$C0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$03,$00,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $C0,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30,$03,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$0C,$F0,$0F,$FC,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0F,$00,$33,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $30,$C0,$C0,$C0,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_03:
        db      $11,$11,$09,$24    ; X reference, Y reference, source-byte width, height
        db      $AF,$44,$01,$00,$00,$00,$00,$00,$00
        db      $02,$00,$80,$03,$00,$00,$00,$00,$00
        db      $08,$0A,$80,$03,$C0,$00,$00,$00,$00
        db      $22,$82,$08,$0F,$C0,$00,$00,$00,$00
        db      $8A,$88,$2A,$37,$C0,$00,$00,$00,$00
        db      $95,$70,$20,$37,$C0,$00,$00,$00,$00
        db      $9F,$FF,$80,$37,$F0,$00,$00,$00,$00
        db      $7F,$D7,$C0,$73,$FC,$00,$00,$00,$00
        db      $7F,$43,$E0,$77,$FC,$00,$00,$00,$01
        db      $FF,$FF,$A8,$7F,$FC,$00,$00,$00,$07
        db      $FF,$FF,$55,$FF,$FF,$40,$00,$00,$17
        db      $FF,$FD,$50,$4F,$F3,$FD,$00,$00,$DF
        db      $FF,$FE,$20,$73,$F3,$7F,$F5,$57,$FF
        db      $FF,$F4,$20,$7D,$F7,$FD,$CD,$7F,$FC
        db      $FF,$F6,$00,$1F,$3F,$DF,$FF,$3F,$F3
        db      $FF,$F6,$00,$17,$CF,$3F,$FF,$CF,$3F
        db      $FF,$DC,$00,$17,$FF,$CF,$FF,$FF,$FF
        db      $FF,$DC,$00,$05,$3F,$F0,$CF,$FF,$FF
        db      $FF,$F0,$00,$0C,$FF,$FF,$FF,$FF,$FF
        db      $7F,$70,$00,$01,$F3,$FC,$33,$FF,$FD
        db      $F3,$30,$00,$00,$CF,$3F,$FF,$5F,$F7
        db      $CF,$70,$00,$00,$3D,$FF,$C3,$FF,$5F
        db      $FC,$C0,$00,$00,$01,$FF,$FC,$7C,$FF
        db      $F3,$00,$00,$00,$03,$73,$FF,$DC,$FF
        db      $5C,$00,$00,$00,$00,$07,$FF,$F3,$FD
        db      $70,$00,$00,$00,$00,$0D,$FF,$CF,$F5
        db      $00,$00,$00,$00,$00,$01,$7F,$F5,$D4
        db      $00,$00,$00,$00,$00,$00,$7F,$F7,$D4
        db      $00,$00,$00,$00,$00,$00,$1D,$C1,$FC
        db      $00,$00,$00,$00,$00,$00,$1F,$00,$5C
        db      $00,$00,$00,$00,$00,$00,$1C,$00,$1D
        db      $00,$00,$00,$00,$00,$00,$18,$00,$0A
        db      $00,$00,$00,$00,$00,$00,$18,$00,$02
        db      $40,$00,$00,$00,$00,$00,$08,$00,$00
        db      $40,$00,$00,$00,$00,$00,$0A,$00,$00
        db      $A0,$00,$00,$00,$00,$00,$60,$A0,$02
        db      $0A,$40,$00
        db      $00,$00,$00,$00,$00,$00,$02,$82,$80,$03,$00,$00,$00,$00,$00,$0A
        db      $8B,$C0,$03,$C0,$00,$00,$00,$00,$2B,$EB,$A8,$0F,$C0,$00,$00,$00
        db      $00,$AF,$EE,$AE,$33,$C0,$00,$00,$00,$00,$95,$7A,$A0,$33,$C0,$00
        db      $00,$00,$00,$9F,$FF,$80,$33,$F0,$00,$00,$00,$00,$7F,$D7,$C0,$33
        db      $FC,$00,$00,$00,$00,$7F,$43,$F0,$37,$FC,$00,$00,$00,$01,$FF,$FF
        db      $FC,$7F,$FC,$00,$00,$00,$03,$FF,$FF,$FF,$FF,$FF,$40,$00,$00,$03
        db      $FF,$FF,$F0,$0F,$F3,$FC,$00,$00,$DF,$FF,$FF,$A0,$33,$F3,$7F,$F0
        db      $43,$FF,$FF,$F6,$A0,$3D,$F7,$FD,$CD,$3F,$FC,$FF,$F6,$80,$0F,$3F
        db      $DF,$FF,$3F,$F3,$FF,$F7,$80,$07,$CF,$3F,$FF,$CF,$3F,$FF,$DC,$00
        db      $03,$FF,$CF,$FF,$FF,$FF,$FF,$DC,$00,$04,$3F,$F0,$CF,$FF,$FF,$FF
        db      $F0,$00,$0C,$FF,$FF,$FF,$FF,$FF,$7F,$70,$00,$00,$F3,$FC,$33,$FF
        db      $FD,$F3,$30,$00,$00,$CF,$3F,$FF,$5F,$F7,$CF,$70,$00,$00,$3C,$FF
        db      $C3,$FF,$5F,$FC,$C0,$00,$00,$01,$FF,$FC,$7C,$FF,$F3,$00,$00,$00
        db      $03,$73,$FF,$DC,$FF,$0C,$00,$00,$00,$00,$03,$FF,$F3,$FC,$30,$00
        db      $00,$00,$00,$0C,$FF,$CF,$F0,$00,$00,$00,$00,$00,$01,$3F,$F1,$D0
        db      $00,$00,$00,$00,$00,$00,$3F,$F3,$C4,$00,$00,$00,$00,$00,$00,$0D
        db      $C0,$FC,$00,$00,$00,$00,$00,$00,$0F,$00,$0C,$00,$00,$00,$00,$00
        db      $00,$1C,$00,$0D,$00,$00,$00,$00,$00,$00,$3C,$00,$0F,$00,$00,$00
        db      $00,$00,$00,$3C,$00,$03,$C0,$00,$00,$00,$00,$00,$0C,$00,$00,$C0
        db      $00,$00,$00,$00,$00,$0F,$00,$00,$F0,$00,$00,$00,$00,$00,$F0,$F0
        db      $03,$0F,$C0,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 14 bytes/row = 56 pixels, 49 rows; 686 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_04:
        db      $22,$1C,$0E,$31    ; X reference, Y reference, source-byte width, height
        db      $AF,$AE,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $F3,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $F3,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $FF,$7F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $FC,$0F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $F0,$00,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $D0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $D0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $D0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $D0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $D0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $FC,$00,$00,$00,$00,$00,$00,$07,$FF,$F5,$00,$00,$00,$00
        db      $FC,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00
        db      $FF,$00,$00,$00,$00,$00,$00,$00,$1F,$FF,$FF,$FC,$00,$00
        db      $3F,$00,$00,$00,$00,$00,$00,$00,$0F,$7F,$FF,$FF,$C0,$00
        db      $0F,$C0,$00,$00,$00,$00,$00,$00,$03,$D7,$FF,$FF,$F0,$00
        db      $0F,$F0,$00,$00,$00,$00,$00,$00,$03,$FF,$7F,$FF,$FF,$00
        db      $03,$F0,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$C0
        db      $03,$FC,$00,$00,$00,$0F,$D3,$FF,$00,$3B,$FF,$DF,$FF,$F0
        db      $00,$FC,$00,$00,$00,$03,$FF,$FF,$FF,$5F,$FF,$FF,$7F,$FC
        db      $00,$FF,$00,$00,$00,$7F,$FF,$FF,$FF,$F1,$FF,$FF,$C7,$FF
        db      $00,$FF,$00,$00,$00,$3F,$FF,$FF,$FF,$FF,$55,$3F,$FD,$FF
        db      $00,$3F,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$FD,$5F,$FF,$FF
        db      $C0,$3F,$C0,$00,$00,$03,$FF,$FF,$FF,$FD,$FD,$D4,$FF,$FF
        db      $C0,$3F,$F0,$00,$00,$00,$FF,$FF,$FF,$FF,$DF,$F5,$7F,$FF
        db      $F0,$FF,$F0,$00,$00,$00,$3F,$FF,$FF,$FF,$FD,$FF,$5F,$FF
        db      $FD,$7F,$FC,$00,$00,$00,$3D,$FF,$FF,$FF,$FF,$DF,$F7,$FF
        db      $FF,$FF,$FC,$00,$00,$00,$3F,$FF,$FF,$FF,$FF,$FF,$DD,$7F
        db      $F7,$FF,$FC,$00,$00,$00,$0D,$DF,$FF,$FF,$FF,$FF,$FD,$DD
        db      $FF,$FF,$FC,$00,$00,$00,$01,$FD,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$DC,$00,$03,$F0,$03,$DD,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FC,$00,$01,$FF,$FF,$F7,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$DC,$00,$00,$DF,$FF,$DD,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FD,$FC,$00,$00,$37,$FF,$F7,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$74,$00,$00,$1F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$7F,$F0,$00,$00,$01,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FD,$C0,$00,$00,$00,$FF,$7F,$FF,$FF,$FF,$FF,$FF,$F7
        db      $FF,$77,$00,$00,$00,$00,$1F,$7F,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$DC,$00,$00,$00,$00,$01,$FF,$FF,$FF,$FF,$FF,$FF,$F7
        db      $77,$F0,$00,$00,$00,$00,$00,$C7,$FF,$FF,$FF,$FF,$0F,$FD
        db      $F4,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$50,$00
        db      $04,$00,$00,$00,$15,$54,$00,$00,$15,$55,$55,$55,$41,$10
        db      $00,$00,$00,$41,$50,$01,$51,$55,$50,$00,$00,$00,$01,$51
        db      $55,$55,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$10,$00
        db      $01,$40,$55,$00,$00,$00,$40,$00,$00,$00,$01,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$03,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $F0,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$FF,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$FC,$05,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$3F,$F0,$00,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$3F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$3F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$F0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$FC,$00,$00,$00,$00,$00,$00,$03
        db      $FF,$F0,$00,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$00,$00,$FF,$FD
        db      $F7,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$1F,$FF,$FF,$FC
        db      $00,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$0C,$7F,$FF,$FD,$C0,$00
        db      $0F,$C0,$00,$00,$00,$00,$00,$00,$03,$07,$FF,$FF,$F0,$00,$0F,$F0
        db      $00,$00,$00,$00,$00,$00,$03,$F0,$7F,$FF,$DF,$00,$03,$F0,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$C0,$03,$FC,$00,$00,$00,$0F
        db      $C3,$FF,$00,$03,$FC,$1F,$FF,$70,$00,$FC,$00,$00,$00,$03,$FF,$F5
        db      $FF,$00,$FF,$FC,$3F,$DC,$00,$FF,$00,$00,$00,$30,$FF,$FF,$77,$F0
        db      $0F,$FF,$C3,$FF,$00,$FF,$00,$00,$00,$3F,$FF,$FF,$FF,$DF,$00,$3F
        db      $FC,$FF,$00,$3F,$C0,$00,$00,$0F,$0F,$FF,$FF,$FF,$FC,$0F,$FF,$3F
        db      $C0,$3F,$C0,$00,$00,$03,$FF,$FF,$FF,$FC,$7D,$C0,$FF,$CF,$C0,$3F
        db      $F0,$00,$00,$00,$F0,$FF,$FF,$FF,$C7,$F0,$3F,$FF,$F0,$FF,$F0,$00
        db      $00,$00,$3F,$FF,$FF,$FF,$FC,$FF,$0F,$FF,$FC,$3F,$FC,$00,$00,$00
        db      $0C,$FF,$FF,$FF,$FF,$CF,$F3,$FF,$FF,$3F,$FC,$00,$00,$00,$3F,$03
        db      $FF,$FF,$FF,$FF,$DC,$3F,$F3,$FF,$FC,$00,$00,$00,$0C,$CF,$FF,$FF
        db      $FF,$FF,$FD,$CC,$FC,$FF,$FC,$00,$00,$00,$00,$F0,$3F,$FF,$FF,$FF
        db      $FF,$F3,$CF,$FF,$CC,$00,$03,$F0,$00,$CC,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FC,$00,$00,$FF,$FF,$33,$03,$FF,$FF,$FF,$FF,$CF,$FF,$FF
        db      $CC,$00,$00,$CF,$FF,$CC,$FF,$FF,$FF,$FF,$FF,$CF,$FF,$FC,$FC,$00
        db      $00,$30,$3F,$F3,$3F,$FF,$FF,$FF,$F0,$FF,$FF,$FF,$30,$00,$00,$0F
        db      $FF,$FC,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$33,$F0,$00,$00,$00,$C0,$FF
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$C0,$00,$00,$00,$FF,$3F,$FF,$FF
        db      $FF,$FF,$FF,$F3,$F3,$33,$00,$00,$00,$00,$0F,$03,$3F,$3C,$FF,$FF
        db      $FF,$FF,$FF,$CC,$00,$00,$00,$00,$00,$FC,$CC,$CF,$FF,$FF,$FF,$F3
        db      $33,$F0,$00,$00,$00,$00,$00,$C3,$33,$3F,$33,$FC,$FF,$3C,$F0,$00
        db      $00,$F0,$0C,$FF,$C3,$FF,$F3,$FF,$FF,$FC,$AF,$FF,$FB,$33,$C0,$3F
        db      $EA,$A8,$FF,$00,$2A,$AA,$AA,$AA,$8E,$EF,$FF,$FF,$FF,$82,$A3,$F2
        db      $A2,$AA,$A0,$00,$0F,$F0,$02,$AE,$AA,$AA,$00,$00,$00,$00,$FA,$3F
        db      $FF,$FF,$FC,$03,$E0,$FF,$FE,$80,$AA,$00,$00,$00,$BF,$F0,$00,$00
        db      $02,$30,$00,$F0,$0F,$FF,$C0
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 14 bytes/row = 56 pixels, 35 rows; 490 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_05:
        db      $16,$12,$0E,$23    ; X reference, Y reference, source-byte width, height
        db      $15,$27,$34,$00,$00,$00,$01,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$44,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$5A,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$40,$80,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$54,$00,$03,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$14,$00,$03,$F0,$D5,$50,$00
        db      $00,$00,$00,$00,$00,$00,$00,$15,$01,$50,$DD,$55,$55,$00
        db      $00,$00,$00,$00,$00,$01,$50,$15,$00,$55,$F7,$F5,$55,$40
        db      $00,$00,$00,$00,$00,$55,$55,$15,$00,$15,$7F,$7F,$D9,$50
        db      $00,$00,$00,$00,$05,$55,$55,$55,$00,$05,$57,$F5,$5D,$5C
        db      $00,$00,$00,$3C,$19,$55,$55,$55,$00,$01,$56,$BD,$FB,$5C
        db      $00,$00,$00,$37,$FF,$56,$E6,$55,$00,$00,$55,$6B,$6D,$54
        db      $00,$00,$00,$0D,$57,$FD,$57,$55,$00,$00,$05,$55,$55,$54
        db      $00,$00,$00,$15,$F5,$55,$7E,$D4,$00,$00,$01,$45,$40,$54
        db      $00,$00,$00,$51,$57,$7F,$DB,$50,$00,$00,$00,$41,$00,$14
        db      $00,$00,$00,$40,$15,$55,$55,$40,$00,$00,$00,$82,$00,$14
        db      $00,$15,$00,$00,$01,$51,$50,$00,$00,$00,$00,$82,$00,$05
        db      $00,$54,$80,$00,$00,$10,$40,$00,$00,$00,$00,$82,$00,$05
        db      $41,$55,$A0,$00,$00,$20,$80,$00,$00,$20,$00,$82,$00,$01
        db      $55,$00,$28,$00,$00,$20,$80,$00,$00,$0A,$AA,$A2,$00,$00
        db      $54,$00,$00,$00,$00,$20,$80,$00,$00,$20,$00,$00,$80,$00
        db      $00,$00,$00,$00,$00,$20,$80,$00,$00,$80,$00,$02,$00,$00
        db      $00,$00,$00,$00,$00,$28,$80,$00,$00,$00,$00,$02,$00,$00
        db      $00,$00,$00,$00,$00,$80,$20,$00,$00,$00,$00,$02,$00,$00
        db      $00,$00,$00,$00,$02,$00,$80,$00,$00,$00,$00,$0A,$00,$00
        db      $00,$00,$00,$00,$88,$00,$80,$00,$00,$00,$00,$20,$A8,$00
        db      $00,$00,$00,$00,$20,$00,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$08,$02,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$08,$08,$2A,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 12 bytes/row = 48 pixels, 35 rows; 420 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_06:
        db      $11,$0F,$0C,$23    ; X reference, Y reference, source-byte width, height
        db      $AF,$A4,$01,$00,$00,$00,$00,$00,$00,$55,$00,$00
        db      $15,$00,$00,$00,$00,$00,$00,$00,$05,$00,$50,$01
        db      $40,$50,$00,$00,$00,$00,$00,$00,$10,$00,$04,$04
        db      $00,$04,$00,$00,$00,$00,$00,$00,$40,$28,$84,$06
        db      $28,$04,$00,$00,$00,$00,$00,$00,$40,$AA,$FF,$FF
        db      $AA,$01,$00,$00,$00,$00,$00,$00,$40,$2F,$FF,$FF
        db      $FA,$01,$00,$00,$00,$0F,$FF,$00,$10,$BF,$FF,$FF
        db      $FE,$14,$00,$00,$00,$FF,$FF,$FF,$05,$FF,$FF,$FF
        db      $FF,$40,$00,$00,$0F,$FF,$FF,$FF,$F3,$FC,$0F,$C0
        db      $FF,$C0,$00,$00,$3F,$FF,$FF,$FF,$1F,$F0,$27,$60
        db      $3F,$F0,$00,$00,$FF,$FF,$FF,$FC,$4F,$F0,$0F,$C0
        db      $3F,$F0,$00,$01,$FF,$FF,$FF,$F1,$0F,$F0,$3F,$F0
        db      $3F,$F0,$00,$03,$FF,$FF,$FF,$F4,$4F,$FF,$FF,$FF
        db      $FF,$F0,$00,$07,$FF,$FF,$FF,$C1,$03,$FF,$FF,$FF
        db      $FF,$C0,$00,$0D,$FF,$FF,$FF,$10,$03,$FF,$C0,$0F
        db      $FF,$C0,$00,$07,$FF,$FF,$FF,$04,$00,$3F,$C0,$0F
        db      $FC,$50,$00,$0D,$FF,$FF,$FC,$40,$00,$0E,$F0,$3E
        db      $C0,$04,$00,$07,$FF,$FF,$FC,$10,$00,$03,$BF,$FB
        db      $00,$04,$00,$0F,$7F,$FF,$F1,$00,$00,$00,$EA,$AC
        db      $00,$01,$00,$09,$DF,$FF,$70,$00,$00,$00,$0F,$C0
        db      $00,$01,$00,$0B,$7F,$FD,$F1,$00,$00,$00,$00,$00
        db      $00,$00,$40,$0A,$F7,$FF,$70,$00,$00,$00,$00,$00
        db      $00,$08,$40,$22,$2F,$7D,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$40,$28,$02,$F7,$70,$00,$00,$00,$00,$00
        db      $00,$08,$40,$A2,$00,$2F,$DC,$00,$00,$00,$00,$00
        db      $00,$22,$40,$88,$00,$08,$3E,$00,$00,$0A,$AA,$00
        db      $00,$08,$40,$A0,$00,$20,$02,$00,$00,$28,$00,$A0
        db      $00,$22,$40,$88,$80,$20,$02,$00,$00,$80,$00,$28
        db      $00,$88,$40,$A2,$00,$20,$02,$00,$02,$80,$00,$08
        db      $00,$20,$40,$2A,$00,$20,$02,$80,$00,$A0,$00,$08
        db      $00,$09,$00,$06,$66,$40,$00,$A0,$02,$20,$00,$20
        db      $00,$81,$00,$00,$00,$00,$00,$A0,$00,$20,$00,$20
        db      $02,$24,$00,$00,$00,$00,$00,$28,$00,$88,$00,$20
        db      $00,$20,$00,$00,$00,$00,$00,$0A,$00,$08,$00,$10
        db      $00,$10,$00,$00,$00,$00,$00,$01,$99,$90,$00,$06
        db      $66,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$FF,$FF,$F0,$00,$00,$00,$00,$0F,$FF,$00
        db      $00,$3F,$FF,$FF,$FC,$00,$00,$00,$00,$FF,$FF,$FF,$00,$FF,$FF,$FF
        db      $FF,$00,$00,$00,$0F,$FF,$FF,$FF,$F3,$FC,$0F,$C0,$FF,$C0,$00,$00
        db      $3F,$FF,$FF,$FF,$0F,$F0,$23,$20,$3F,$F0,$00,$00,$FF,$FF,$FF,$FC
        db      $0F,$F0,$0F,$C0,$3F,$F0,$00,$00,$FF,$FF,$FF,$F0,$0F,$F0,$3F,$F0
        db      $3F,$F0,$00,$03,$FF,$FF,$FF,$F0,$0F,$FF,$FF,$FF,$FF,$F0,$00,$03
        db      $FF,$FF,$FF,$C0,$03,$FF,$FF,$FF,$FF,$C0,$00,$0C,$FF,$FF,$FF,$00
        db      $03,$FF,$C0,$0F,$FF,$C0,$00,$03,$FF,$FF,$FF,$00,$00,$3F,$C0,$0F
        db      $FC,$00,$00,$0C,$FF,$FF,$FC,$00,$00,$0E,$F0,$3E,$C0,$00,$00,$03
        db      $FF,$FF,$FC,$00,$00,$03,$BF,$FB,$00,$00,$00,$0F,$3F,$FF,$F0,$00
        db      $00,$00,$EA,$AC,$00,$00,$00,$00,$CF,$FF,$30,$00,$00,$00,$0F,$C0
        db      $00,$00,$00,$03,$3F,$FC,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $F3,$FF,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$3C,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$F3,$30,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$CC,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 15 bytes/row = 60 pixels, 25 rows; 375 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_07:
        db      $15,$0C,$0F,$19    ; X reference, Y reference, source-byte width, height
        db      $AF,$77,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$55,$55,$55,$55,$45,$55,$55,$55,$55,$54,$00
        db      $00,$00,$00,$05,$55,$55,$55,$40,$10,$05,$55,$55,$55,$50,$00
        db      $00,$54,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00
        db      $01,$01,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00
        db      $04,$00,$40,$00,$00,$00,$05,$55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$50,$40,$00,$00,$00,$55,$55,$55,$55,$55,$55,$55,$55,$40
        db      $04,$00,$40,$00,$00,$01,$55,$55,$55,$55,$55,$55,$54,$00,$00
        db      $01,$01,$00,$00,$00,$04,$01,$00,$10,$00,$05,$51,$00,$00,$00
        db      $00,$54,$00,$00,$00,$10,$F1,$0A,$90,$00,$05,$44,$00,$00,$00
        db      $00,$00,$00,$00,$00,$43,$31,$0C,$90,$00,$15,$50,$00,$00,$00
        db      $00,$00,$00,$00,$01,$03,$C1,$0F,$90,$00,$54,$40,$00,$00,$00
        db      $00,$00,$00,$00,$04,$00,$31,$00,$D0,$01,$51,$00,$00,$00,$00
        db      $00,$00,$00,$00,$04,$00,$F1,$03,$D0,$05,$54,$00,$00,$00,$00
        db      $00,$00,$00,$00,$15,$55,$55,$55,$55,$55,$70,$00,$00,$00,$00
        db      $00,$00,$00,$00,$3F,$FF,$FD,$FD,$DF,$FD,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$15,$55,$55,$55,$55,$57,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0F,$FF,$FD,$FF,$DF,$FC,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$55,$55,$55,$55,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$05,$55,$55,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$01,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$0A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$00
        db      $00,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$80,$00,$00,$00,$00,$00,$02
        db      $02,$00,$20,$00,$0A,$AA,$A8,$00,$00,$00,$00,$00,$00,$00,$08,$02
        db      $00,$20,$00,$0A,$82,$00,$00,$00,$00,$00,$00,$00,$00,$20,$02,$0A
        db      $A0,$00,$0A,$88,$00,$00,$00,$00,$00,$00,$00,$00,$81,$02,$04,$A0
        db      $00,$2A,$A0,$00,$00,$00,$00,$00,$00,$00,$02,$01,$42,$05,$A0,$00
        db      $A0,$80,$00,$00,$00,$00,$00,$00,$00,$08,$00,$12,$00,$60,$02,$82
        db      $00,$00,$00,$00,$00,$00,$00,$00,$08,$00,$52,$01,$60,$0A,$28,$00
        db      $00,$00,$00,$00,$00,$00,$00,$2A,$AA,$A8,$AA,$8A,$AA,$80,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2A,$AA,$A8,$AA,$8A,$A8,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$02,$AA,$AA,$AA,$AA,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$AA,$AA,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$0A,$AA,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 13 bytes/row = 52 pixels, 45 rows; 585 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_08:
        db      $19,$14,$0D,$2D    ; X reference, Y reference, source-byte width, height
        db      $1B,$2E,$36,$00,$00,$00,$00,$05,$40,$00,$15,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$40,$00,$25,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$40,$00,$35,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$40,$00,$25,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$14,$10,$00,$D5,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$90,$01,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$26,$50,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$14,$50,$01,$55,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$11,$50,$00,$51,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$11,$50,$00,$44,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$50,$00,$44,$00,$00
        db      $00,$00,$00,$03,$FF,$AC,$00,$05,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$3F,$3E,$F0,$04,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$03,$FF,$3F,$05,$50,$00,$74,$00,$00
        db      $00,$00,$00,$00,$00,$03,$FF,$C1,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$C1,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$0F,$FC,$3D,$50,$00,$64,$00,$3F
        db      $FB,$00,$00,$00,$03,$BF,$03,$BD,$D0,$00,$D4,$00,$FF
        db      $3F,$B0,$00,$00,$3B,$F0,$0B,$F3,$50,$00,$B4,$33,$00
        db      $FC,$FF,$00,$00,$FF,$00,$0F,$C2,$D0,$00,$C3,$FF,$C0
        db      $03,$FF,$C0,$0F,$F0,$00,$3F,$03,$50,$00,$3B,$F3,$F0
        db      $00,$03,$F0,$3F,$C0,$00,$BC,$02,$D0,$00,$EF,$CF,$F0
        db      $00,$00,$3C,$FC,$00,$00,$F0,$03,$50,$03,$FF,$33,$FC
        db      $00,$00,$00,$C0,$00,$03,$F0,$02,$50,$03,$FC,$30,$FC
        db      $00,$00,$00,$00,$00,$0F,$C0,$00,$50,$0F,$F0,$C0,$F8
        db      $00,$00,$00,$00,$00,$0F,$00,$01,$40,$3F,$07,$00,$FF
        db      $00,$00,$00,$00,$00,$0F,$00,$30,$20,$3F,$17,$00,$3B
        db      $00,$00,$00,$00,$00,$0C,$00,$3E,$90,$F0,$D4,$40,$3F
        db      $00,$00,$00,$00,$00,$0C,$00,$1D,$50,$C0,$51,$40,$0F
        db      $00,$00,$00,$00,$00,$00,$00,$0F,$50,$00,$05,$00,$0F
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$55,$00,$03
        db      $00,$00,$00,$00,$00,$00,$00,$01,$90,$00,$E4,$00,$03
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$74,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$90,$00,$E4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$74,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$D0,$00,$D4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$74,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$D0,$00,$E4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$74,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$D0,$00,$D4,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$03,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$50,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT native 2-bpp image
; 14 bytes/row = 56 pixels, 19 rows; 266 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
ODD_ONE_OUT_IMG_09:
        db      $09,$06,$0E,$13    ; X reference, Y reference, source-byte width, height
        db      $AF,$0A,$01,$00,$00,$00,$00,$00,$00,$7C,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$D5,$55,$55,$55,$55,$54,$00
        db      $00,$00,$00,$00,$00,$00,$01,$65,$00,$56,$55,$55,$55,$00
        db      $00,$00,$00,$00,$00,$00,$05,$65,$FC,$16,$55,$69,$55,$40
        db      $00,$00,$00,$00,$00,$00,$05,$65,$BF,$16,$55,$79,$D5,$40
        db      $00,$00,$00,$00,$00,$00,$15,$65,$B0,$16,$55,$F5,$55,$50
        db      $00,$00,$00,$00,$00,$00,$15,$65,$C0,$06,$55,$7A,$95,$50
        db      $00,$00,$00,$05,$55,$55,$55,$95,$50,$16,$55,$55,$59,$55
        db      $55,$57,$20,$45,$55,$55,$55,$BF,$00,$36,$55,$57,$D9,$55
        db      $55,$55,$00,$45,$55,$55,$55,$BF,$00,$26,$55,$54,$99,$55
        db      $55,$57,$20,$45,$55,$55,$55,$84,$01,$56,$55,$55,$59,$55
        db      $55,$57,$00,$05,$50,$00,$55,$91,$55,$56,$55,$55,$59,$55
        db      $55,$55,$20,$0E,$90,$00,$05,$94,$44,$56,$55,$55,$58,$00
        db      $01,$55,$00,$01,$40,$54,$05,$95,$55,$56,$55,$55,$50,$40
        db      $00,$58,$00,$74,$40,$94,$41,$94,$44,$56,$55,$55,$51,$05
        db      $44,$13,$F0,$00,$86,$E8,$50,$95,$55,$56,$55,$55,$45,$6E
        db      $84,$11,$10,$54,$15,$A1,$54,$00,$00,$00,$00,$00,$05,$6A
        db      $15,$01,$50,$00,$05,$55,$50,$00,$00,$00,$00,$00,$01,$55
        db      $54,$00,$00,$00,$01,$55,$40,$00,$00,$00,$00,$00,$00,$55
        db      $50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
        db      $FF,$FF,$FF,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$02,$FA,$00,$AF
        db      $AA,$AA,$AE,$00,$00,$00,$00,$00,$00,$00,$0A,$FA,$54,$2F,$AA,$FF
        db      $AE,$80,$00,$00,$00,$00,$00,$00,$0A,$FA,$D5,$EF,$AA,$9F,$EF,$80
        db      $00,$00,$00,$00,$00,$00,$2A,$FA,$90,$2F,$AA,$5F,$EF,$A0,$00,$00
        db      $00,$00,$00,$00,$2A,$FA,$6A,$8F,$AA,$9A,$AF,$F0,$00,$00,$00,$0F
        db      $FF,$FF,$FF,$3F,$FA,$3C,$FF,$FF,$F3,$FF,$FF,$FF,$20,$8F,$FF,$FF
        db      $FF,$35,$AA,$3C,$FF,$FF,$F3,$FF,$FF,$FE,$00,$8F,$FF,$FF,$FF,$15
        db      $A8,$7C,$FF,$FD,$F3,$FF,$FF,$FF,$20,$8F,$FF,$FF,$FF,$00,$03,$FC
        db      $FF,$FF,$F3,$FF,$FF,$FF,$00,$0F,$F0,$00,$FF,$33,$FF,$FC,$FF,$FF
        db      $F3,$FF,$FF,$FE,$20,$0F,$F0,$00,$0F,$3C,$CC,$FC,$FF,$FF,$F0,$00
        db      $03,$FE,$00,$03,$C0,$00,$0F,$3F,$FF,$FC,$FF,$FF,$F0,$00,$00,$FF
        db      $00,$B8,$C0,$00,$03,$3C,$CC,$FC,$FF,$FF,$F0,$00,$00,$33,$F0,$FC
        db      $C0,$C0,$00,$3F,$FF,$FC,$FF,$FF,$C0,$0C,$00,$32,$E0,$A8,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; ODD_ONE_OUT, VISUAL_PROGRESSION native 2-bpp image
; 15 bytes/row = 60 pixels, 28 rows; 420 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ13_SHARED_IMG_01:
        db      $17,$0D,$0F,$1C    ; X reference, Y reference, source-byte width, height
        db      $17,$2A,$32,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$00
        db      $00,$00,$00,$00,$00,$00,$00,$02,$AA,$A8,$00,$00,$00,$54,$14
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$2A,$00,$00,$54,$45,$45
        db      $40,$00,$00,$00,$00,$00,$00,$AA,$AA,$8A,$80,$05,$55,$45,$04
        db      $50,$00,$00,$00,$00,$00,$02,$80,$00,$A2,$A0,$15,$15,$55,$55
        db      $54,$00,$00,$00,$00,$00,$02,$02,$A8,$22,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$00,$00,$00,$00,$0A,$2A,$AA,$22,$00,$00,$00,$00,$00
        db      $00,$A0,$00,$00,$00,$00,$0A,$01,$1F,$22,$28,$A8,$A8,$A8,$A8
        db      $A8,$A0,$00,$00,$00,$00,$0A,$00,$57,$22,$28,$A8,$A8,$A8,$A8
        db      $A8,$A0,$00,$00,$00,$00,$2A,$80,$57,$22,$28,$A8,$A8,$A8,$A8
        db      $A8,$A0,$00,$00,$2A,$65,$AA,$20,$04,$22,$28,$A8,$A8,$A8,$A8
        db      $A8,$80,$00,$00,$AA,$A8,$22,$88,$14,$A0,$88,$A8,$A8,$A8,$A8
        db      $A2,$00,$00,$02,$00,$00,$22,$2A,$AA,$20,$20,$A8,$A8,$A8,$A8
        db      $88,$00,$00,$02,$2A,$80,$A2,$2A,$A8,$20,$08,$00,$00,$00,$00
        db      $20,$00,$00,$02,$AA,$AA,$A2,$2A,$AA,$20,$02,$AA,$AA,$AA,$AA
        db      $82,$A0,$00,$02,$AA,$AA,$A2,$2A,$AA,$20,$00,$00,$00,$00,$00
        db      $0A,$A0,$00,$00,$00,$2A,$22,$2A,$AA,$22,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A0,$00,$2A,$AA,$8A,$22,$2A,$AA,$22,$AA,$AA,$AA,$AA,$AA
        db      $AA,$A0,$00,$2A,$AA,$A2,$A2,$80,$00,$A2,$AA,$80,$CC,$AA,$83
        db      $32,$A0,$00,$03,$CC,$E8,$A2,$AA,$AA,$A2,$A8,$3F,$FF,$28,$3F
        db      $FC,$A0,$00,$0D,$FF,$FA,$00,$00,$00,$00,$00,$F7,$FF,$C0,$DF
        db      $FF,$00,$00,$37,$AB,$FE,$2A,$AA,$AA,$AA,$A3,$7E,$AF,$F3,$FA
        db      $BF,$C0,$00,$3E,$02,$FC,$00,$00,$00,$00,$03,$78,$0B,$F3,$E0
        db      $2F,$C0,$00,$DE,$02,$F3,$00,$00,$00,$00,$03,$F8,$0B,$FF,$E0
        db      $2F,$30,$00,$3F,$AB,$FC,$00,$00,$00,$00,$03,$FE,$AF,$F3,$FA
        db      $BF,$C0,$00,$3F,$FF,$CC,$00,$00,$00,$00,$00,$FF,$FF,$33,$FF
        db      $FC,$C0,$00,$0F,$FF,$F0,$00,$00,$00,$00,$00,$3F,$33,$C0,$FF
        db      $CF,$00,$00,$03,$33,$00,$00,$00,$00,$00,$00,$0C,$CC,$00,$33
        db      $30
        db      $00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 16 bytes/row = 64 pixels, 41 rows; 656 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_01:
        db      $17,$1A,$10,$29    ; X reference, Y reference, source-byte width, height
        db      $1A,$27,$32,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$04,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$41,$41,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$50,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$44,$10,$28
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$15,$04,$A8
        db      $0A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$14,$55,$41,$2A
        db      $20,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$11,$55,$10,$4A
        db      $2A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$54,$54,$10
        db      $AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$51,$55,$04
        db      $2A,$A0,$00,$00,$00,$00,$00,$55,$55,$40,$00,$01,$05,$45,$54,$41
        db      $2A,$88,$00,$00,$00,$00,$01,$40,$00,$50,$00,$00,$41,$15,$51,$50
        db      $6A,$AA,$80,$00,$00,$00,$01,$01,$54,$10,$00,$00,$10,$55,$45,$54
        db      $1A,$2A,$00,$00,$00,$00,$05,$15,$55,$10,$00,$00,$04,$15,$15,$51
        db      $06,$00,$A0,$00,$00,$00,$05,$02,$2F,$10,$00,$00,$01,$04,$55,$45
        db      $41,$20,$88,$00,$00,$00,$05,$00,$AB,$10,$00,$00,$00,$41,$55,$15
        db      $50,$4A,$A8,$00,$00,$00,$15,$40,$AB,$10,$00,$00,$00,$10,$54,$55
        db      $44,$10,$A8,$00,$15,$9A,$55,$10,$08,$10,$00,$00,$00,$04,$11,$55
        db      $15,$04,$AA,$00,$55,$54,$11,$44,$28,$50,$00,$00,$00,$01,$05,$54
        db      $55,$45,$A8,$01,$00,$00,$11,$15,$55,$10,$00,$00,$00,$00,$41,$51
        db      $55,$14,$60,$01,$15,$40,$51,$15,$54,$10,$00,$00,$00,$00,$10,$00
        db      $00,$50,$08,$01,$55,$55,$51,$15,$55,$10,$00,$00,$00,$00,$05,$55
        db      $55,$40,$28,$01,$55,$55,$51,$15,$55,$10,$00,$00,$00,$00,$00,$00
        db      $00,$00,$22,$00,$00,$15,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55
        db      $50,$00,$8A,$15,$55,$45,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55
        db      $50,$00,$A8,$15,$55,$51,$51,$40,$00,$51,$55,$40,$CC,$55,$43,$31
        db      $50,$00,$2A,$03,$CC,$D4,$51,$55,$55,$51,$54,$3F,$FF,$14,$3F,$FC
        db      $50,$00,$00,$0E,$FF,$F5,$00,$00,$00,$00,$00,$FB,$FF,$C0,$EF,$FF
        db      $00,$00,$08,$3B,$57,$FD,$15,$55,$55,$55,$53,$BD,$5F,$F3,$F5,$7F
        db      $C0,$00,$2A,$3D,$01,$FC,$00,$00,$00,$00,$03,$B4,$07,$F3,$D0,$1F
        db      $C0,$00,$02,$ED,$01,$F3,$00,$00,$00,$00,$03,$F4,$07,$FF,$D0,$1F
        db      $30,$00,$00,$3F,$57,$FC,$00,$00,$00,$00,$03,$FD,$5F,$F3,$F5,$7F
        db      $C0,$00,$00,$3F,$FF,$CC,$00,$00,$00,$00,$00,$FF,$FF,$33,$FF,$FC
        db      $C0,$00,$00,$0F,$FF,$F0,$00,$00,$00,$00,$00,$3F,$33,$C0,$FF,$CF
        db      $00,$00,$00,$03,$33,$00,$00,$00,$00,$00,$00,$0C,$CC,$00,$33,$30
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 18 bytes/row = 72 pixels, 42 rows; 756 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_02:
        db      $17,$1B,$12,$2A    ; X reference, Y reference, source-byte width, height
        db      $1A,$22,$37,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$04,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$41,$41,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$50,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$44,$10,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$15,$04,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$14,$55,$41,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$11,$55,$10,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$54,$54,$10,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$51,$55,$04,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$55,$55,$40,$00,$01,$05,$45,$54,$41,$00,$00
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00,$50,$00,$00,$41,$15,$51,$50,$40,$00
        db      $00,$00,$00,$00,$00,$00,$01,$01,$55,$10,$00,$00,$10,$55,$45,$54,$10,$00
        db      $00,$00,$00,$00,$00,$00,$05,$05,$55,$50,$00,$00,$04,$15,$15,$51,$04,$00
        db      $00,$00,$00,$00,$00,$00,$05,$0B,$33,$90,$00,$00,$01,$04,$55,$45,$41,$00
        db      $00,$00,$00,$00,$00,$00,$05,$02,$DE,$10,$00,$00,$00,$41,$55,$15,$50,$40
        db      $00,$00,$00,$00,$00,$00,$15,$40,$FE,$10,$00,$00,$00,$10,$54,$55,$44,$10
        db      $00,$00,$00,$00,$15,$DF,$55,$10,$0C,$10,$00,$00,$00,$04,$11,$55,$15,$04
        db      $00,$00,$00,$00,$55,$54,$11,$44,$3F,$D0,$00,$00,$00,$01,$05,$54,$55,$45
        db      $00,$00,$00,$01,$00,$00,$11,$15,$55,$D0,$00,$00,$00,$00,$41,$51,$55,$14
        db      $40,$00,$00,$01,$15,$40,$51,$15,$54,$30,$00,$00,$00,$00,$10,$00,$00,$50
        db      $00,$00,$00,$01,$55,$55,$51,$15,$55,$F0,$00,$00,$00,$00,$05,$55,$55,$40
        db      $00,$00,$00,$01,$55,$55,$51,$15,$55,$10,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55,$50,$00
        db      $00,$00,$00,$15,$55,$45,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55,$50,$00
        db      $00,$00,$00,$15,$55,$51,$51,$40,$00,$51,$55,$40,$88,$55,$42,$21,$50,$00
        db      $3F,$00,$00,$02,$88,$94,$51,$55,$55,$51,$54,$2A,$AA,$14,$2A,$A8,$50,$00
        db      $0F,$00,$00,$0B,$AA,$A5,$00,$00,$00,$00,$00,$AE,$AA,$80,$BA,$AA,$00,$03
        db      $FC,$F0,$00,$2E,$56,$A9,$15,$55,$55,$55,$52,$E9,$5A,$A2,$A5,$6A,$80,$03
        db      $FF,$CC,$00,$29,$01,$A8,$00,$00,$00,$00,$02,$E4,$06,$A2,$90,$1A,$80,$30
        db      $F3,$F3,$00,$B9,$01,$A2,$00,$00,$00,$00,$02,$A4,$06,$AA,$90,$1A,$20,$FC
        db      $3F,$FF,$00,$2A,$56,$A8,$00,$00,$00,$00,$02,$A9,$5A,$A2,$A5,$6A,$80,$FF
        db      $FC,$FC,$00,$2A,$AA,$88,$00,$00,$00,$00,$00,$AA,$AA,$22,$AA,$A8,$80,$33
        db      $FF,$03,$0C,$0A,$AA,$A0,$00,$00,$00,$00,$00,$2A,$22,$80,$AA,$8A,$0C,$FC
        db      $F0,$FC,$0F,$02,$22,$00,$00,$00,$00,$00,$00,$08,$88,$00,$22,$20,$03,$F3
        db      $FC,$CF,$3F
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 16 bytes/row = 64 pixels, 42 rows; 672 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_03:
        db      $17,$1B,$10,$2A    ; X reference, Y reference, source-byte width, height
        db      $1A,$22,$37,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$10,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$04,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$41,$41,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$50,$40,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$44,$10,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$15,$04,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$14,$55,$41,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$11,$55,$10,$40
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05,$54,$54,$10
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$15,$51,$55,$04
        db      $00,$00,$00,$00,$00,$00,$00,$55,$55,$40,$00,$01,$05,$45,$54,$41
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00,$50,$00,$00,$41,$15,$51,$50
        db      $40,$00,$00,$00,$00,$00,$01,$01,$55,$10,$00,$00,$10,$55,$45,$54
        db      $10,$00,$00,$00,$00,$00,$05,$05,$55,$50,$00,$00,$04,$15,$15,$51
        db      $04,$00,$00,$00,$00,$00,$05,$0B,$33,$90,$00,$00,$01,$04,$55,$45
        db      $41,$00,$00,$00,$00,$00,$05,$02,$DE,$10,$00,$00,$00,$41,$55,$15
        db      $50,$40,$00,$00,$00,$00,$15,$40,$FE,$10,$00,$00,$00,$10,$54,$55
        db      $44,$10,$00,$00,$15,$DF,$55,$10,$0C,$10,$00,$00,$00,$04,$11,$55
        db      $15,$04,$00,$00,$55,$54,$11,$44,$3F,$D0,$00,$00,$00,$01,$05,$54
        db      $55,$45,$00,$01,$00,$00,$11,$15,$55,$D0,$00,$00,$00,$00,$41,$51
        db      $55,$14,$40,$01,$15,$40,$51,$15,$54,$30,$00,$00,$00,$00,$10,$00
        db      $00,$50,$00,$01,$55,$55,$51,$15,$55,$F0,$00,$00,$00,$00,$05,$55
        db      $55,$40,$00,$01,$55,$55,$51,$15,$55,$10,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$15,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55
        db      $50,$00,$00,$15,$55,$45,$11,$15,$55,$11,$55,$55,$55,$55,$55,$55
        db      $50,$00,$00,$15,$55,$51,$51,$40,$00,$51,$55,$40,$88,$55,$42,$21
        db      $50,$00,$00,$02,$88,$94,$51,$55,$55,$51,$54,$2A,$AA,$14,$2A,$A8
        db      $50,$00,$00,$0B,$AA,$A5,$00,$00,$00,$00,$00,$AE,$AA,$80,$BA,$AA
        db      $00,$00,$00,$2E,$56,$A9,$15,$55,$55,$55,$52,$E9,$5A,$A2,$A5,$6A
        db      $80,$00,$00,$29,$01,$A8,$00,$00,$00,$00,$02,$E4,$06,$A2,$90,$1A
        db      $80,$00,$00,$B9,$01,$A2,$00,$00,$00,$00,$02,$A4,$06,$AA,$90,$1A
        db      $20,$00,$00,$2A,$56,$A8,$00,$00,$00,$00,$02,$A9,$5A,$A2,$A5,$6A
        db      $80,$00,$00,$2A,$AA,$88,$00,$00,$00,$00,$00,$AA,$AA,$22,$AA,$A8
        db      $80,$00,$00,$0A,$AA,$A0,$00,$00,$00,$00,$00,$2A,$22,$80,$AA,$8A
        db      $00,$00,$00,$02,$22,$00,$00,$00,$00,$00,$00,$08,$88,$00,$22,$20
        db      $00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 12 bytes/row = 48 pixels, 1 rows; 12 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_04:
        db      $00,$00,$0C,$01    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $00,$00,$90,$AE,$FF
        db      $D7,$FF,$00,$00,$00,$00,$00,$90,$0C,$00,$D7,$FF,$00,$00,$00,$00
        db      $00,$90,$6A,$00,$D7,$FF,$00,$00,$00,$3A,$79,$44,$79,$4E,$79,$24
        db      $77,$68,$61,$74,$20,$64,$6F,$65,$73,$20,$6E,$6F,$74,$20,$62,$65
        db      $6C,$6F,$6E,$67,$20,$69,$6E,$20,$74,$68,$69,$73,$20,$67,$72,$6F
        db      $75,$70,$20,$3F,$06,$06,$06,$04,$04,$04,$08,$00,$09,$00,$00,$00
        db      $06,$06,$06,$04,$04,$04,$08,$00,$09,$09,$00,$07,$0F,$00,$09,$00
        db      $06,$00,$0C,$08,$06,$08,$00,$00,$00,$0A,$0F,$0D,$00,$00,$00,$0A
        db      $00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F,$DB,$6A,$DB
        db      $6A,$97,$64,$43,$5D,$46,$6F,$A6,$51,$46,$6F,$E6,$67,$DB,$6A,$E6
        db      $67,$E6,$67,$97,$64,$43,$5D,$15,$56,$B4,$5A,$43,$5D,$43,$5D,$97
        db      $64,$E6,$67,$2B,$6D,$46,$6F,$43,$5D,$15,$56,$A6,$51,$A6,$51,$A6
        db      $62,$DB,$6A,$DB,$6A,$46,$6F,$46,$6F

ODD_ONE_OUT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $798C
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FF72
        dw      XT_LITbyte
        db      $02
        dw      XT_LIT
        dw      $795E
        dw      XT_LIT
        dw      $7958
        dw      XT_LIT
        dw      $7983
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

ODD_ONE_OUT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFCE
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $79BC
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

ODD_ONE_OUT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFCE
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $79D0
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

ODD_ONE_OUT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFCE
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $79E4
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

ODD_ONE_OUT_ACTIONS:
        db      $04    ; action count
        dw      ODD_ONE_OUT_SETUP_ACTION    ; setup action
        dw      ODD_ONE_OUT_CORRECT_ACTION    ; correct answer
        dw      ODD_ONE_OUT_SECOND_ACTION    ; second answer
        dw      ODD_ONE_OUT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
ODD_ONE_OUT_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_ODD_ONE_OUT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 0.
ODD_ONE_OUT_V2_3_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_ODD_ONE_OUT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
ODD_ONE_OUT_V4_5_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_ODD_ONE_OUT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
ODD_ONE_OUT_V6_7_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $06
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_ODD_ONE_OUT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
ODD_ONE_OUT_V8_9_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ13_ODD_ONE_OUT_ACTIONS
        dw      XT_RETURN
VISUAL_PROGRESSION_SETUP_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $38
        dw      XT_LIT
        dw      $F2FD
        dw      XT_SBbang
VISUAL_PROGRESSION_SETUP_LOOP_1_R:
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $00F0
        dw      XT_LIT
        dw      $00D8
        dw      XT_LIT
        dw      $00E0
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00AF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_LITbyte
        db      $20
        dw      XT_less
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_SETUP_LOOP_1_C
        dw      XT_LITbyte
        db      $08
        dw      XT_LIT
        dw      $00A8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
VISUAL_PROGRESSION_SETUP_LOOP_1_C:
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_2slash
        dw      XT_2slash
        dw      XT_2slash
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FD
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $18
        dw      XT_less
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_SETUP_LOOP_1_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

VISUAL_PROGRESSION_SETUP_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $38
        dw      XT_LIT
        dw      $F2FC
        dw      XT_SBbang
VISUAL_PROGRESSION_SETUP_LOOP_2_R:
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $00F0
        dw      XT_LIT
        dw      $00D8
        dw      XT_LIT
        dw      $00E0
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00AF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_LITbyte
        db      $20
        dw      XT_less
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_SETUP_LOOP_2_C
        dw      XT_LITbyte
        db      $08
        dw      XT_LIT
        dw      $00A8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
VISUAL_PROGRESSION_SETUP_LOOP_2_C:
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_2slash
        dw      XT_2slash
        dw      XT_2slash
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FC
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $18
        dw      XT_less
        dw      XT_0BRANCH
        dw      VISUAL_PROGRESSION_SETUP_LOOP_2_R
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

VISUAL_PROGRESSION_SETUP_THREAD_1:
        rst     $08
        dw      VISUAL_PROGRESSION_SETUP_LOOP_1
        dw      VISUAL_PROGRESSION_SETUP_LOOP_2
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_THREAD_1:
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
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_1
        dw      XT_LITbyte
        db      $05
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $02
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_THREAD_2:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      VISUAL_PROGRESSION_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

VISUAL_PROGRESSION_CORRECT_THREAD_3:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      VISUAL_PROGRESSION_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
VISUAL_PROGRESSION_CORRECT_THREAD_4:
        rst     $08
        dw      VISUAL_PROGRESSION_CORRECT_THREAD_2
        dw      VISUAL_PROGRESSION_CORRECT_THREAD_3
        dw      XT_RETURN

        db      $00,$00,$90,$65,$00,$07,$00,$11,$01
        db      $00,$00,$67,$AE,$FF,$C6,$FF,$D0,$FC,$C8,$FD,$00,$00,$00,$90,$65
        db      $00,$DB,$FF,$00,$01,$00,$00,$79,$AD,$FF,$F2,$FF,$28,$FC,$58,$FF
        db      $00,$00,$00,$90,$65,$00,$B3,$FF,$C0,$01,$00,$00,$8C,$AD,$FF,$1A
        db      $00,$48,$FC,$20,$01,$00

VISUAL_PROGRESSION_SETUP_THREAD_2:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_SET_OBJECT_FLAGS_0F_10_BIT3
        dw      XT_RETURN

        db      $99,$7C,$AE
        db      $7C,$C3,$7C,$19,$63,$6F,$6D,$70,$6C,$65,$74,$65,$20,$74,$68,$69
        db      $73,$20,$70,$72,$6F,$67,$72,$65,$73,$73,$69,$6F,$6E,$06,$06,$06
        db      $05,$05,$05,$08,$00,$09,$00,$00,$00,$06,$06,$06,$05,$05,$05,$08
        db      $00,$09,$09,$00,$07,$0F,$00,$09,$00,$06,$00,$0C,$08,$06,$08,$00
        db      $00,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D,$00
        db      $0F,$07,$00,$0F,$0F,$0F,$03,$00,$81,$32,$46,$6F,$0A,$F1,$70,$4B
        db      $88,$73,$00,$3B,$7D

VISUAL_PROGRESSION_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $7D08
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FF79
        dw      XT_LIT
        dw      $FFF6
        dw      XT_LIT
        dw      $7CE5
        dw      XT_LIT
        dw      $7CDF
        dw      XT_LIT
        dw      $7CFF
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      VISUAL_PROGRESSION_SETUP_THREAD_1
        dw      XT_LIT
        dw      $0064
        dw      XT_LIT
        dw      $FFCD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6F46
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $FE70
        dw      XT_STORE_CONVERTED_OBJ_WORD_23
        dw      XT_LIT
        dw      $FF8B
        dw      VISUAL_PROGRESSION_SETUP_THREAD_2
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $FFCC
        dw      XT_LIT
        dw      $FFCD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $70F1
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFFE
        dw      XT_LIT
        dw      $FFBE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $792A
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
VISUAL_PROGRESSION_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      PORT_PATTERN_DEST_HI
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $7388
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6F46
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      VISUAL_PROGRESSION_CORRECT_THREAD_4
        dw      XT_LIT
        dw      $7D38
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      PORT_PATTERN_SOURCE_LO
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_DIST_RENDER:
        rst     $08
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFFE
        dw      XT_LIT
        dw      $FFBE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $792A
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_PROGRESSION_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      PORT_PATTERN_DEST_HI
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $7683
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      VISUAL_PROGRESSION_DIST_RENDER
        dw      XT_RETURN

VISUAL_PROGRESSION_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      PORT_PATTERN_DEST_HI
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6F46
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      VISUAL_PROGRESSION_DIST_RENDER
        dw      XT_RETURN

VISUAL_PROGRESSION_ACTIONS:
        db      $04    ; action count
        dw      VISUAL_PROGRESSION_SETUP_ACTION    ; setup action
        dw      VISUAL_PROGRESSION_CORRECT_ACTION    ; correct answer
        dw      VISUAL_PROGRESSION_SECOND_ACTION    ; second answer
        dw      VISUAL_PROGRESSION_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 1, 2.
VISUAL_PROGRESSION_T0_1_2_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ13_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $03    ; initializer count
        dw      ODD_ONE_OUT_V0_1_T0_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_T0_1_2_INIT    ; entry 1
        dw      ODD_ONE_OUT_V2_3_T0_INIT    ; entry 2

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $04    ; initializer count
        dw      ODD_ONE_OUT_V4_5_T1_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_T0_1_2_INIT    ; entry 1
        dw      ODD_ONE_OUT_V6_7_T1_INIT    ; entry 2
        dw      CUBE_COUNT_V0_2_T1_INIT    ; entry 3

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $03    ; initializer count
        dw      ODD_ONE_OUT_V8_9_T2_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_T0_1_2_INIT    ; entry 1
        dw      CUBE_COUNT_V3_4_T2_INIT    ; entry 2

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $01    ; initializer count
        dw      CUBE_COUNT_V5_7_T3_INIT    ; entry 0

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01    ; initializer count
        dw      CUBE_COUNT_V8_9_T4_INIT    ; entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01    ; initializer count
        dw      CUBE_COUNT_V10_11_T5_INIT    ; entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01    ; initializer count
        dw      CUBE_COUNT_V12_13_T6_INIT    ; entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      CUBE_COUNT_V14_15_T7_INIT    ; entry 0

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
