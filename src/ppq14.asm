; Professor Pac-Man question ROM PPQ14
; CPU address $4000-$7FFF when selected through port $F3
; Visual progression, visual analogy, dog mirror and deer mirror.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ14_VISUAL_PROGRESSION_ACTIONS             equ     $5505
PPQ14_VISUAL_ANALOGY_ACTIONS                 equ     $5751
PPQ14_DOG_MIRROR_MATCH_ACTIONS               equ     $6373
PPQ14_DEER_MIRROR_MATCH_ACTIONS              equ     $71C5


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
        db      $16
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

        db      $80
        db      $40,$60,$40,$FF,$80,$28,$30,$28,$30,$28,$30,$28,$30,$28,$30,$28
        db      $30,$28,$30,$28,$30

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
        dw      $4831
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4833
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4835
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
        dw      $4837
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
        dw      $4831
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4833
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $4835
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
        dw      $4837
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

; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_01:
        db      $10,$12,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$0A,$A0,$0F,$C0,$00,$00,$00,$00
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00
        db      $00,$0A,$A0,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_02:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_01:
        db      $11,$11,$09,$24    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1
        db      $68,$AA,$A2,$AA,$A2,$AA,$A2,$AA,$A9
        db      $62,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$21
        db      $6A,$AA,$AA,$AA,$8F,$FF,$FF,$FC,$A9
        db      $6A,$AA,$AA,$AA,$2F,$FF,$FF,$F3,$A9
        db      $6A,$AA,$AA,$A8,$AF,$F3,$FF,$CF,$A9
        db      $6A,$AA,$AA,$A2,$AF,$FF,$FF,$3F,$A9
        db      $6A,$AA,$AA,$8A,$AF,$FF,$FC,$F3,$A9
        db      $6A,$AA,$AA,$2A,$2F,$FF,$F3,$FF,$A9
        db      $62,$AA,$A8,$AA,$AF,$FF,$CF,$FF,$A1
        db      $6A,$AA,$22,$AA,$AF,$FF,$3F,$FF,$A9
        db      $6A,$AA,$8A,$AA,$AF,$FC,$FF,$FF,$A9
        db      $6A,$AA,$2A,$AA,$AF,$F3,$FF,$FF,$A9
        db      $6A,$A8,$AA,$AA,$AF,$CF,$FF,$FF,$A9
        db      $6A,$A2,$AA,$AA,$AF,$3F,$FF,$FF,$A9
        db      $6A,$8A,$AA,$A2,$AC,$FF,$FC,$FF,$A9
        db      $6A,$2A,$AA,$AA,$A3,$FF,$FF,$FF,$A9
        db      $62,$FF,$FF,$FF,$CA,$AA,$AA,$A8,$A1
        db      $6A,$FF,$FF,$FF,$3A,$AA,$AA,$A2,$A9
        db      $6A,$FF,$FF,$CC,$FA,$AA,$2A,$8A,$A9
        db      $6A,$FF,$FF,$F3,$FA,$AA,$AA,$2A,$A9
        db      $6A,$FF,$F3,$CF,$FA,$AA,$A8,$AA,$A9
        db      $6A,$F3,$FF,$3F,$FA,$AA,$A2,$AA,$A9
        db      $6A,$FF,$FC,$FF,$FA,$A2,$8A,$AA,$A9
        db      $6A,$FF,$F3,$FF,$FA,$AA,$2A,$A2,$A9
        db      $62,$FF,$CF,$FF,$3A,$A8,$AA,$AA,$A1
        db      $6A,$FF,$3F,$FF,$FA,$A2,$AA,$AA,$A9
        db      $6A,$FC,$FF,$FF,$FA,$8A,$AA,$AA,$A9
        db      $6A,$F3,$FF,$FF,$FA,$2A,$AA,$AA,$A9
        db      $6A,$CF,$CF,$FF,$F8,$A8,$AA,$AA,$A9
        db      $6A,$3F,$FF,$FF,$F2,$AA,$AA,$AA,$A9
        db      $68,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1
        db      $48,$AA,$A2,$AA,$A2,$AA,$A2,$AA,$89
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_02:
        db      $11,$11,$09,$24    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$29
        db      $6A,$AA,$AA,$AA,$8F,$FF,$FF,$FC,$A9
        db      $6A,$AA,$AA,$AA,$2F,$FF,$FF,$F3,$A9
        db      $6A,$AA,$AA,$A8,$AF,$FF,$FF,$CF,$A9
        db      $6A,$AA,$AA,$A2,$AF,$FF,$FF,$3F,$A9
        db      $6A,$AA,$AA,$8A,$AF,$FF,$FC,$FF,$A9
        db      $6A,$AA,$AA,$2A,$AF,$FF,$F3,$FF,$A9
        db      $6A,$AA,$A8,$AA,$AF,$FF,$CF,$FF,$A9
        db      $6A,$AA,$A2,$AA,$AF,$FF,$3F,$FF,$A9
        db      $6A,$AA,$8A,$AA,$AF,$FC,$FF,$FF,$A9
        db      $6A,$AA,$2A,$AA,$AF,$F3,$FF,$FF,$A9
        db      $6A,$A8,$AA,$AA,$AF,$CF,$FF,$FF,$A9
        db      $6A,$A2,$AA,$AA,$AF,$3F,$FF,$FF,$A9
        db      $6A,$8A,$AA,$AA,$AC,$FF,$FF,$FF,$A9
        db      $6A,$2A,$AA,$AA,$A3,$FF,$FF,$FF,$A9
        db      $6A,$FF,$FF,$FF,$CA,$AA,$AA,$A8,$A9
        db      $6A,$FF,$FF,$FF,$3A,$AA,$AA,$A2,$A9
        db      $6A,$FF,$FF,$FC,$FA,$AA,$AA,$8A,$A9
        db      $6A,$FF,$FF,$F3,$FA,$AA,$AA,$2A,$A9
        db      $6A,$FF,$FF,$CF,$FA,$AA,$A8,$AA,$A9
        db      $6A,$FF,$FF,$3F,$FA,$AA,$A2,$AA,$A9
        db      $6A,$FF,$FC,$FF,$FA,$AA,$8A,$AA,$A9
        db      $6A,$FF,$F3,$FF,$FA,$AA,$2A,$AA,$A9
        db      $6A,$FF,$CF,$FF,$FA,$A8,$AA,$AA,$A9
        db      $6A,$FF,$3F,$FF,$FA,$A2,$AA,$AA,$A9
        db      $6A,$FC,$FF,$FF,$FA,$8A,$AA,$AA,$A9
        db      $6A,$F3,$FF,$FF,$FA,$2A,$AA,$AA,$A9
        db      $6A,$CF,$FF,$FF,$F8,$AA,$AA,$AA,$A9
        db      $6A,$3F,$FF,$FF,$F2,$AA,$AA,$AA,$A9
        db      $68,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9
        db      $4A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 10 bytes/row = 40 pixels, 37 rows; 370 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_03:
        db      $12,$12,$0A,$25    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40
        db      $77,$FF,$F7,$FF,$FF,$DF,$FF,$FF,$7F,$40
        db      $50,$00,$00,$00,$00,$00,$00,$00,$23,$40
        db      $70,$00,$00,$00,$00,$00,$00,$00,$83,$40
        db      $70,$00,$00,$00,$25,$55,$55,$56,$21,$40
        db      $70,$00,$00,$00,$8C,$00,$00,$0C,$83,$40
        db      $70,$00,$00,$02,$24,$00,$00,$33,$43,$40
        db      $70,$00,$00,$08,$84,$00,$00,$CC,$43,$40
        db      $70,$00,$00,$22,$04,$00,$03,$30,$43,$40
        db      $70,$00,$00,$A8,$04,$00,$0C,$C0,$43,$40
        db      $70,$00,$02,$20,$04,$00,$33,$00,$43,$40
        db      $50,$00,$08,$80,$04,$00,$CC,$00,$41,$40
        db      $70,$00,$22,$00,$04,$03,$30,$00,$43,$40
        db      $70,$00,$88,$00,$04,$0F,$C0,$00,$43,$40
        db      $70,$02,$20,$00,$04,$33,$00,$00,$43,$40
        db      $70,$08,$80,$00,$04,$CC,$00,$00,$43,$40
        db      $70,$22,$00,$00,$07,$30,$00,$00,$43,$40
        db      $70,$88,$00,$00,$08,$C0,$00,$00,$43,$40
        db      $70,$75,$55,$55,$62,$55,$55,$57,$43,$40
        db      $72,$40,$00,$00,$C8,$00,$00,$08,$81,$40
        db      $70,$40,$00,$03,$34,$00,$00,$22,$03,$40
        db      $50,$40,$00,$0C,$C4,$00,$00,$88,$03,$40
        db      $70,$40,$00,$33,$04,$00,$02,$20,$03,$40
        db      $70,$40,$00,$CC,$04,$00,$08,$80,$03,$40
        db      $70,$40,$03,$30,$04,$00,$22,$00,$03,$40
        db      $70,$40,$0C,$C0,$04,$00,$88,$00,$03,$40
        db      $70,$40,$33,$00,$04,$02,$20,$00,$03,$40
        db      $70,$40,$CC,$00,$04,$08,$80,$00,$01,$40
        db      $70,$43,$30,$00,$04,$22,$00,$00,$03,$40
        db      $70,$4C,$C0,$00,$04,$88,$00,$00,$03,$40
        db      $70,$73,$00,$00,$06,$20,$00,$00,$03,$40
        db      $70,$8C,$00,$00,$08,$80,$00,$00,$03,$40
        db      $52,$25,$55,$55,$56,$00,$00,$00,$03,$40
        db      $78,$80,$00,$00,$00,$00,$00,$00,$03,$40
        db      $70,$00,$00,$00,$00,$00,$00,$00,$01,$40
        db      $7F,$7F,$FD,$FF,$FD,$FF,$FD,$FF,$F7,$40
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 10 bytes/row = 40 pixels, 37 rows; 370 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_04:
        db      $12,$12,$0A,$25    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40
        db      $77,$FF,$F7,$FF,$FF,$DF,$FF,$FF,$7F,$40
        db      $50,$00,$00,$00,$00,$00,$00,$00,$23,$40
        db      $70,$80,$02,$00,$02,$00,$02,$00,$83,$40
        db      $72,$00,$00,$00,$25,$55,$55,$56,$21,$40
        db      $70,$00,$00,$00,$8C,$00,$00,$0C,$83,$40
        db      $70,$00,$00,$02,$24,$00,$00,$33,$43,$40
        db      $70,$00,$00,$08,$84,$03,$00,$CC,$43,$40
        db      $70,$00,$00,$22,$04,$00,$03,$30,$43,$40
        db      $70,$00,$00,$A8,$04,$00,$0C,$C3,$43,$40
        db      $70,$00,$02,$20,$24,$00,$33,$00,$43,$40
        db      $52,$00,$08,$80,$04,$00,$CC,$00,$41,$40
        db      $70,$00,$02,$00,$04,$03,$30,$00,$43,$40
        db      $70,$00,$88,$00,$04,$0F,$C0,$00,$43,$40
        db      $70,$02,$20,$00,$04,$33,$00,$00,$43,$40
        db      $70,$08,$80,$00,$04,$CC,$00,$00,$43,$40
        db      $70,$22,$00,$00,$07,$30,$00,$00,$43,$40
        db      $70,$88,$00,$02,$08,$C0,$00,$C0,$43,$40
        db      $70,$75,$55,$55,$62,$55,$55,$57,$43,$40
        db      $72,$40,$00,$00,$C8,$00,$00,$08,$81,$40
        db      $70,$40,$00,$03,$34,$00,$00,$22,$03,$40
        db      $50,$40,$00,$00,$C4,$00,$20,$88,$03,$40
        db      $70,$40,$00,$33,$04,$00,$02,$20,$03,$40
        db      $70,$40,$03,$CC,$04,$00,$08,$80,$03,$40
        db      $70,$43,$03,$30,$04,$00,$22,$00,$03,$40
        db      $70,$40,$0C,$C0,$04,$02,$88,$00,$03,$40
        db      $70,$40,$33,$00,$04,$02,$20,$02,$03,$40
        db      $72,$40,$CC,$00,$34,$08,$80,$00,$01,$40
        db      $70,$43,$30,$00,$04,$22,$00,$00,$03,$40
        db      $70,$4C,$C0,$00,$04,$88,$00,$00,$03,$40
        db      $70,$73,$00,$00,$06,$20,$00,$00,$03,$40
        db      $70,$8C,$0C,$00,$0C,$80,$80,$00,$03,$40
        db      $52,$25,$55,$55,$56,$00,$00,$00,$03,$40
        db      $78,$80,$00,$00,$00,$00,$00,$00,$03,$40
        db      $70,$00,$00,$00,$00,$00,$00,$00,$01,$40
        db      $7F,$7F,$FD,$FF,$FD,$FF,$FD,$FF,$F7,$40
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 26 rows; 234 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_05:
        db      $11,$08,$09,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00
        db      $00,$00,$00,$2A,$AA,$00,$00,$00,$00
        db      $00,$00,$00,$A0,$02,$80,$00,$00,$00
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$02,$80,$00,$00,$00
        db      $00,$00,$00,$00,$0A,$00,$00,$00,$00
        db      $00,$00,$00,$00,$28,$00,$00,$00,$00
        db      $00,$00,$00,$00,$A0,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8
        db      $04,$00,$89,$00,$14,$BC,$49,$80,$14,$BC,$49,$C0,$14,$BC
        db      $49,$40,$14,$BC,$49,$00,$00,$A7,$52,$04,$00,$89,$00,$14,$FB,$4A
        db      $80,$14,$FB,$4A,$C0,$14,$FB,$4A,$40,$14,$FB,$4A,$00,$00,$BE,$52
        db      $BC,$49,$BC,$49,$BC,$49,$BC,$49,$FB,$4A,$FB,$4A,$FB,$4A,$FB,$4A
        db      $00,$80,$C0,$40,$00,$80,$C0,$40,$A4,$52,$BB,$52,$D2,$52,$DA,$52
        db      $E2,$52,$E6,$52,$BC,$49,$FB,$4A,$00,$00,$BC,$49,$FB,$4A,$40,$40
        db      $BC,$49,$FB,$4A,$80,$80,$00,$00,$90,$B0,$FF,$BA,$FF,$C0,$03,$00
        db      $00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$A0,$00,$00
        db      $00,$B0,$04,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04
        db      $00,$00,$00,$90,$00,$00,$BA,$FF,$C0,$03,$00,$00,$C0,$00,$00,$23
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$50,$00,$00,$00,$B0,$04,$00,$00
        db      $00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$50
        db      $00,$BA,$FF,$C0,$01,$00,$00,$C0,$00,$00,$46,$00,$00,$00,$B0,$04
        db      $00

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
        dw      $52EE
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $52F2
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

        db      $08,$53,$33,$53,$5E,$53,$18
        db      $63,$6F,$6E,$74,$69,$6E,$75,$65,$20,$74,$68,$65,$20,$70,$72,$6F
        db      $67,$72,$65,$73,$73,$69,$6F,$6E

VISUAL_PROGRESSION_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFBA
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $53E1
        dw      XT_LIT
        dw      $53DB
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
        dw      $52FA
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $52F6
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
        dw      $52EA
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $00B3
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
        dw      $5300
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $52FC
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
        dw      $5306
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5302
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

; Rooted by tier slots 2, 6.
VISUAL_PROGRESSION_VFIXED_T2_6_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ14_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 1, 3, 7.
VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BONE
        dw      XT_LIT
        dw      PPQ14_VISUAL_PROGRESSION_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90
        db      $6E,$00,$0F,$00,$00,$01,$00,$00,$68,$9C,$FF,$C4,$FF,$20,$FB,$C0
        db      $FC,$00,$00,$00,$90,$6E,$00,$E2,$FF,$00,$01,$00,$00,$78,$9C,$FF
        db      $F1,$FF,$44,$FA,$DC,$FE,$00,$00,$00,$90,$6E,$00,$B5,$FF,$C0,$01
        db      $00,$00,$8A,$9C,$FF,$1E,$00,$54,$FA,$68,$01,$00,$40,$50,$40,$50
        db      $CA,$4E,$3A,$4C,$3A,$4C,$CA,$4E,$00,$00,$00,$00,$00,$00,$82,$4D
        db      $82,$4D,$82,$4D,$CA,$4E,$3A,$4C,$82,$4D,$00,$00,$40,$40,$40,$40
        db      $28,$55,$3D,$55,$52,$55

VISUAL_ANALOGY_SETUP_THREAD_1:
        rst     $08
        dw      XT_LITbyte
        db      $17
        dw      XT_plus
        dw      XT_Bat
        dw      XT_RETURN
VISUAL_ANALOGY_SETUP_THREAD_2:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      VISUAL_ANALOGY_SETUP_THREAD_1
        dw      XT_0
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LITbyte
        db      $08
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

        db      $01,$20,$06,$69,$73,$20,$74,$6F,$20,$03
        db      $61,$73,$20

VISUAL_ANALOGY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $55B1
        dw      XT_LIT
        dw      $558B
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LIT
        dw      $FF88
        dw      XT_LITbyte
        db      $05
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5573
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5567
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $55B3
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FFA1
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      VISUAL_ANALOGY_SETUP_THREAD_2
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5575
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FFDB
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_ARRAY
        dw      $556B
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $55BA
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FF88
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      VISUAL_ANALOGY_SETUP_THREAD_2
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5577
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FFAF
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_ARRAY
        dw      $556F
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $55B3
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FFC9
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      VISUAL_ANALOGY_SETUP_THREAD_2
        dw      XT_LITbyte
        db      $09
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_0
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $51B6
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5585
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5579
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5587
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $557D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5589
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5581
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

VISUAL_ANALOGY_ACTIONS:
        db      $04    ; action count
        dw      VISUAL_ANALOGY_SETUP_ACTION    ; setup action
        dw      VISUAL_ANALOGY_CORRECT_ACTION    ; correct answer
        dw      VISUAL_ANALOGY_SECOND_ACTION    ; second answer
        dw      VISUAL_ANALOGY_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 5.
VISUAL_ANALOGY_VFIXED_T5_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ14_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 3, 7.
VISUAL_ANALOGY_VFIXED_T3_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_BONE
        dw      XT_LIT
        dw      PPQ14_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN
        db      $3E,$3E,$00
        db      $2E,$2E,$00,$3E,$3E,$00,$4A,$4A,$00,$5E,$5E,$5E,$5E,$5E,$00,$37
        db      $00,$3E,$00,$4A,$00,$3E,$3E,$3E,$00,$54,$54,$54,$54,$00,$00,$00
        db      $BD,$BD,$BD,$BD,$BD,$00,$7E,$7E,$00,$BD,$BD,$BD,$BD,$BD,$00,$70
        db      $00,$7E,$00,$96,$00,$7E,$7E,$7E,$00,$A8,$A8,$A8,$A8,$74,$57,$84
        db      $57,$94,$57,$A4,$57,$02,$0F,$FF,$B4,$57,$B4,$57,$B8,$57,$30

DOG_MIRROR_MATCH_SETUP_THREAD_1:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $48
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0088
        dw      XT_LITbyte
        db      $50
        dw      XT_LIT
        dw      $0064
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DOG_MIRROR_MATCH_SETUP_THREAD_2:
        rst     $08
        dw      XT_1
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $48
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0088
        dw      XT_LITbyte
        db      $50
        dw      XT_LIT
        dw      $0064
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DOG_MIRROR_MATCH_SETUP_THREAD_3:
        rst     $08
        dw      DOG_MIRROR_MATCH_SETUP_THREAD_1
        dw      DOG_MIRROR_MATCH_SETUP_THREAD_2
        dw      XT_RETURN

        db      $CF,$30,$01,$09,$01,$6D,$FD,$EF,$2B,$12
        db      $01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$48,$F2,$2A,$09,$01,$88
        db      $00,$12,$01,$50,$09,$01,$64,$00,$71,$2B,$12,$01,$03,$A8,$2B,$12
        db      $01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01
        db      $FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B
        db      $12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01
        db      $03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12
        db      $01,$60,$F2,$2A,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09
        db      $A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$06,$A8,$2B,$12,$01
        db      $0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09,$A8,$2B,$8C,$2B,$FD,$00
        db      $CF,$30,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$00,$36,$01,$2E,$2B
        db      $12,$01,$04,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01
        db      $48,$F2,$2A,$09,$01,$88,$00,$12,$01,$50,$09,$01,$64,$00,$71,$2B
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8
        db      $2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12
        db      $01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01
        db      $FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B
        db      $12,$01,$02,$A8,$2B,$12,$01,$60,$F2,$2A,$12,$01,$0A,$09,$01,$FF
        db      $00,$2E,$2B,$12,$01,$09,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12
        db      $01,$06,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09
        db      $A8,$2B,$8C,$2B,$FD,$00,$CF,$0D,$59,$A7,$59,$FD,$00
; -----------------------------------------------------------------------------
; DOG_MIRROR_MATCH native 2-bpp image
; 12 bytes/row = 48 pixels, 43 rows; 516 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DOG_MIRROR_MATCH_IMG_01:
        db      $15,$14,$0C,$2B    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$15,$01,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$01,$55,$45,$55,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$55,$55,$55,$40,$00,$00,$00,$00
        db      $00,$00,$00,$05,$01,$55,$01,$40,$00,$00,$00,$00
        db      $00,$00,$00,$14,$FC,$54,$FC,$50,$00,$00,$00,$00
        db      $00,$00,$00,$17,$FF,$13,$FF,$54,$00,$00,$00,$00
        db      $00,$00,$00,$5F,$C3,$DF,$0F,$D4,$00,$00,$00,$00
        db      $00,$00,$00,$5F,$00,$DC,$03,$D5,$00,$00,$00,$00
        db      $00,$00,$01,$5F,$00,$DC,$03,$D5,$40,$00,$00,$00
        db      $00,$00,$05,$47,$00,$54,$03,$45,$40,$00,$00,$00
        db      $00,$00,$05,$45,$55,$01,$55,$45,$50,$00,$00,$00
        db      $00,$00,$25,$41,$54,$00,$55,$05,$50,$00,$00,$00
        db      $00,$00,$15,$41,$56,$02,$55,$05,$54,$00,$00,$00
        db      $00,$00,$55,$45,$55,$55,$55,$45,$54,$00,$00,$00
        db      $00,$00,$65,$46,$65,$45,$66,$45,$55,$00,$00,$00
        db      $00,$01,$E5,$45,$99,$45,$99,$45,$55,$00,$00,$00
        db      $00,$01,$95,$41,$55,$21,$55,$05,$55,$40,$00,$00
        db      $00,$05,$55,$40,$54,$A8,$54,$05,$59,$60,$00,$00
        db      $00,$07,$55,$41,$01,$A9,$01,$01,$55,$50,$00,$00
        db      $00,$06,$55,$41,$40,$54,$15,$01,$99,$50,$00,$00
        db      $00,$05,$56,$45,$54,$01,$55,$01,$95,$54,$00,$00
        db      $00,$05,$56,$45,$55,$55,$55,$00,$69,$54,$00,$00
        db      $00,$01,$59,$05,$55,$55,$55,$00,$79,$54,$00,$00
        db      $00,$01,$55,$05,$55,$55,$55,$00,$16,$94,$00,$00
        db      $05,$54,$54,$05,$A5,$55,$65,$00,$01,$50,$00,$00
        db      $15,$55,$00,$05,$46,$55,$95,$00,$50,$00,$00,$00
        db      $59,$55,$55,$05,$51,$98,$55,$05,$55,$55,$00,$00
        db      $75,$55,$55,$45,$54,$01,$55,$15,$55,$55,$40,$00
        db      $65,$55,$55,$45,$55,$85,$55,$15,$55,$55,$40,$00
        db      $55,$55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$00
        db      $69,$55,$55,$45,$55,$45,$55,$15,$55,$56,$40,$00
        db      $79,$55,$55,$45,$55,$45,$55,$15,$55,$55,$00,$00
        db      $1A,$55,$55,$85,$55,$45,$55,$25,$A5,$59,$00,$00
        db      $06,$55,$6A,$45,$55,$45,$55,$16,$55,$54,$00,$00
        db      $01,$55,$5A,$05,$59,$85,$95,$2A,$95,$90,$00,$00
        db      $00,$15,$56,$85,$A5,$41,$69,$29,$55,$40,$00,$00
        db      $00,$01,$55,$85,$55,$41,$55,$25,$55,$00,$00,$00
        db      $00,$00,$15,$05,$55,$01,$55,$05,$54,$00,$00,$00
        db      $00,$05,$55,$05,$55,$01,$55,$05,$40,$00,$00,$00
        db      $00,$04,$40,$55,$55,$01,$55,$51,$54,$00,$01,$40
        db      $00,$01,$11,$45,$54,$01,$95,$54,$55,$15,$54,$00
        db      $00,$00,$01,$14,$64,$00,$51,$44,$44,$00,$00,$00
        db      $00,$00,$00,$51,$50,$00,$14,$50,$00,$00,$00,$00
        db      $17,$14,$0B,$2B,$00,$00,$00,$00,$01,$50,$15
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$55,$50,$00,$00,$00,$00
        db      $00,$00,$00,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$50,$15
        db      $50,$14,$00,$00,$00,$00,$00,$00,$01,$4F,$C5,$4F,$C5,$00,$00,$00
        db      $00,$00,$00,$01,$7F,$F1,$3F,$F5,$40,$00,$00,$00,$00,$00,$05,$FC
        db      $3D,$F0,$FD,$40,$00,$00,$00,$00,$00,$05,$F0,$0D,$C0,$3D,$50,$00
        db      $00,$00,$00,$00,$15,$F0,$0D,$C0,$3D,$54,$00,$00,$00,$00,$00,$54
        db      $70,$05,$40,$34,$54,$00,$00,$00,$00,$00,$54,$55,$50,$15,$54,$55
        db      $00,$00,$00,$00,$02,$54,$15,$40,$05,$50,$55,$00,$00,$00,$00,$01
        db      $54,$15,$60,$25,$50,$55,$40,$00,$00,$00,$05,$54,$55,$55,$55,$54
        db      $55,$40,$00,$00,$00,$06,$54,$66,$54,$56,$64,$55,$50,$00,$00,$00
        db      $1E,$54,$59,$94,$59,$94,$55,$50,$00,$00,$00,$19,$54,$15,$52,$15
        db      $50,$55,$54,$00,$00,$00,$55,$54,$05,$4A,$85,$40,$55,$96,$00,$00
        db      $00,$75,$54,$10,$1A,$90,$10,$15,$55,$00,$00,$00,$65,$54,$14,$05
        db      $41,$50,$19,$95,$00,$00,$00,$55,$64,$55,$40,$15,$50,$19,$55,$40
        db      $00,$00,$55,$64,$55,$55,$55,$50,$06,$95,$40,$00,$00,$15,$90,$55
        db      $55,$55,$50,$07,$95,$40,$00,$00,$15,$50,$55,$55,$55,$50,$01,$69
        db      $40,$00,$55,$45,$40,$5A,$55,$56,$50,$00,$15,$00,$01,$55,$50,$00
        db      $54,$65,$59,$50,$05,$00,$00,$05,$95,$55,$50,$55,$19,$85,$50,$55
        db      $55,$50,$07,$55,$55,$54,$55,$40,$15,$51,$55,$55,$54,$06,$55,$55
        db      $54,$55,$58,$55,$51,$55,$55,$54,$05,$55,$55,$54,$55,$54,$55,$51
        db      $55,$55,$54,$06,$95,$55,$54,$55,$54,$55,$51,$55,$55,$64,$07,$95
        db      $55,$54,$55,$54,$55,$51,$55,$55,$50,$01,$A5,$55,$58,$55,$54,$55
        db      $52,$5A,$55,$90,$00,$65,$56,$A4,$55,$54,$55,$51,$65,$55,$40,$00
        db      $15,$55,$A0,$55,$98,$59,$52,$A9,$59,$00,$00,$01,$55,$68,$5A,$54
        db      $16,$92,$95,$54,$00,$00,$00,$15,$58,$55,$54,$15,$52,$55,$50,$00
        db      $40,$00,$01,$50,$55,$50,$15,$50,$55,$40,$00,$15,$00,$55,$50,$55
        db      $50,$15,$50,$54,$00,$00,$00,$54,$44,$05,$55,$50,$15,$55,$15,$40
        db      $00,$00,$00,$11,$14,$55,$40,$19,$55,$45,$50,$00,$00,$00,$00,$11
        db      $46,$40,$05,$14,$44,$40,$00,$00,$00,$00,$05,$15,$00,$01,$45,$00
        db      $00,$00,$15,$12,$0B,$29,$00,$00,$00,$00,$54,$00,$54,$00,$00,$00
        db      $00,$00,$00,$00,$05,$55,$05,$55,$00,$00,$00,$00,$00,$00,$00,$05
        db      $55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$50,$00
        db      $00,$00,$00,$00,$00,$55,$51,$55,$15,$50,$00,$00,$00,$00,$00,$00
        db      $55,$54,$54,$55,$54,$00,$00,$00,$00,$00,$01,$55,$41,$11,$05,$54
        db      $00,$00,$00,$00,$00,$05,$43,$00,$44,$03,$05,$00,$00,$00,$00,$00
        db      $15,$57,$00,$44,$03,$55,$00,$00,$00,$00,$00,$55,$45,$41,$DD,$05
        db      $45,$40,$00,$00,$00,$01,$55,$41,$55,$01,$55,$05,$50,$00,$00,$00
        db      $07,$55,$41,$54,$00,$55,$05,$54,$00,$00,$00,$19,$55,$05,$56,$02
        db      $55,$45,$55,$00,$00,$01,$75,$54,$05,$95,$55,$65,$45,$55,$50,$00
        db      $1E,$55,$90,$06,$59,$66,$59,$41,$55,$54,$00,$19,$56,$50,$05,$95
        db      $A9,$65,$01,$65,$55,$00,$15,$69,$40,$01,$54,$A8,$54,$00,$79,$55
        db      $40,$05,$54,$00,$00,$01,$55,$01,$00,$17,$55,$40,$00,$00,$00,$01
        db      $54,$00,$55,$00,$05,$A5,$40,$00,$00,$00,$05,$55,$55,$55,$00,$00
        db      $55,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$55,$40
        db      $05,$55,$55,$55,$00,$00,$00,$00,$05,$55,$54,$05,$A5,$55,$65,$00
        db      $15,$40,$00,$15,$55,$55,$05,$46,$55,$95,$01,$55,$54,$00,$59,$55
        db      $55,$45,$51,$98,$55,$05,$55,$55,$00,$75,$55,$55,$45,$54,$01,$55
        db      $15,$55,$55,$40,$65,$55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$55
        db      $55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$69,$55,$55,$45,$55,$45
        db      $55,$15,$55,$56,$40,$79,$55,$55,$45,$55,$45,$55,$15,$55,$55,$00
        db      $1A,$55,$55,$85,$55,$45,$55,$25,$A5,$59,$00,$06,$55,$6A,$45,$55
        db      $45,$55,$16,$55,$54,$00,$01,$55,$5A,$05,$59,$85,$95,$2A,$95,$90
        db      $00,$00,$15,$56,$85,$A5,$41,$69,$29,$55,$40,$00,$00,$01,$55,$85
        db      $55,$41,$55,$25,$55,$00,$00,$00,$00,$15,$05,$55,$01,$55,$05,$54
        db      $00,$00,$00,$05,$55,$05,$55,$01,$55,$05,$40,$00,$00,$00,$04,$40
        db      $55,$55,$01,$55,$51,$54,$00,$00,$00,$01,$11,$45,$54,$01,$95,$54
        db      $55,$00,$00,$00,$00,$01,$14,$64,$00,$51,$44,$44,$00,$00,$00,$00
        db      $00,$51,$50,$00,$14,$50,$00,$00,$00,$15,$12,$0B,$29,$00,$00,$00
        db      $00,$54,$00,$54,$00,$00,$00,$00,$00,$00,$00,$05,$55,$05,$55,$00
        db      $00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$40,$00,$00,$00,$00,$00
        db      $00,$15,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$55,$01,$55,$01
        db      $50,$00,$00,$00,$00,$00,$00,$54,$FC,$54,$FC,$54,$00,$00,$00,$00
        db      $00,$01,$57,$C3,$13,$0F,$54,$00,$00,$00,$00,$00,$05,$43,$00,$CC
        db      $03,$05,$00,$00,$00,$00,$00,$15,$57,$00,$CC,$03,$55,$00,$00,$00
        db      $00,$00,$55,$45,$41,$DD,$05,$45,$40,$00,$00,$00,$01,$55,$41,$55
        db      $01,$55,$05,$50,$00,$00,$00,$07,$55,$41,$54,$00,$55,$05,$54,$00
        db      $00,$00,$19,$55,$05,$56,$02,$55,$45,$55,$00,$00,$01,$75,$54,$05
        db      $95,$55,$65,$45,$55,$50,$00,$1E,$55,$90,$06,$59,$66,$59,$41,$55
        db      $54,$00,$19,$56,$50,$05,$95,$A9,$65,$01,$65,$55,$00,$15,$69,$40
        db      $01,$54,$A8,$54,$00,$79,$55,$40,$05,$54,$00,$00,$01,$55,$01,$00
        db      $17,$55,$40,$00,$00,$00,$01,$54,$00,$55,$00,$05,$A5,$40,$00,$00
        db      $00,$05,$55,$55,$55,$00,$00,$55,$00,$00,$00,$00,$05,$55,$55,$55
        db      $00,$00,$00,$00,$00,$55,$40,$05,$55,$55,$55,$00,$00,$00,$00,$05
        db      $55,$54,$05,$A5,$55,$65,$00,$15,$40,$00,$15,$55,$55,$05,$46,$55
        db      $95,$01,$55,$54,$00,$59,$55,$55,$45,$51,$98,$55,$05,$55,$55,$00
        db      $75,$55,$55,$45,$54,$01,$55,$15,$55,$55,$40,$65,$55,$55,$45,$55
        db      $45,$55,$15,$55,$55,$40,$55,$55,$55,$45,$55,$45,$55,$15,$55,$55
        db      $40,$69,$55,$55,$45,$55,$45,$55,$15,$55,$56,$40,$79,$55,$55,$45
        db      $55,$45,$55,$15,$55,$55,$00,$1A,$55,$55,$85,$55,$45,$55,$25,$A5
        db      $59,$00,$06,$55,$6A,$45,$55,$45,$55,$16,$55,$54,$00,$01,$55,$5A
        db      $05,$59,$85,$95,$2A,$95,$90,$00,$00,$15,$56,$85,$A5,$41,$69,$29
        db      $55,$40,$01,$00,$01,$55,$85,$55,$41,$55,$25,$55,$00,$05,$00,$00
        db      $15,$05,$55,$01,$55,$05,$54,$01,$50,$00,$05,$55,$05,$55,$01,$55
        db      $05,$41,$54,$00,$00,$04,$40,$55,$55,$01,$55,$51,$54,$00,$00,$00
        db      $01,$11,$45,$54,$01,$95,$54,$55,$00,$00,$00,$00,$01,$14,$64,$00
        db      $51,$44,$44,$00,$00,$00,$00,$00,$51,$50,$00,$14,$50,$00,$00,$00
PPQ14_SHARED_PRESENT_THREAD:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_RETURN

        db      $00,$00,$90,$AB,$FF,$BF,$FF
        db      $00,$00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90
        db      $55,$00,$BF,$FF,$00,$00,$00,$D0,$61,$DA,$61,$E4,$61,$0B,$06,$03
        db      $08,$04,$00,$0B,$0B,$06,$1E,$77,$68,$69,$63,$68,$20,$64,$6F,$67
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69
        db      $6D,$61,$67,$65,$3F,$17,$77,$68,$69,$63,$68,$20,$64,$6F,$67,$20
        db      $69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$3F,$06,$00,$81
        db      $0B,$54,$5A,$08,$00,$60,$06,$54,$5A,$05,$00,$60,$06,$54,$5A,$05
        db      $00,$60,$00,$37,$62,$FD,$61,$1C,$62

DOG_MIRROR_MATCH_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF74
        dw      XT_LITbyte
        db      $14
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $624C
        dw      XT_at
        dw      XT_LIT
        dw      $61EE
        dw      XT_LIT
        dw      $61F4
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      DOG_MIRROR_MATCH_SETUP_THREAD_3
        dw      XT_LITbyte
        db      $1E
        dw      XT_LIT
        dw      $FFEC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6234
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $4B
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $5A54
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DOG_MIRROR_MATCH_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $624C
        dw      XT_at
        dw      XT_LIT
        dw      $61FD
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DOG_MIRROR_MATCH_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
DOG_MIRROR_MATCH_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $6234
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $4B
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $5A54
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6DD
        dw      XT_BZERO
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $57BC
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_LIT
        dw      $FFDB
        dw      XT_LIT
        dw      $FFEC
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6234
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $F6DD
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $CF,$09,$01
        db      $34,$62,$B4,$1C,$12,$01,$4B,$DF,$1B,$E9,$19,$F3,$1D,$09,$01,$5C
        db      $5C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$09,$01,$DB,$FF,$09,$01,$EC
        db      $FF,$54,$1D,$0C,$1E,$4D,$5A,$12,$01,$14,$DF,$1B,$2C,$1A,$09,$01
        db      $39,$5E,$B4,$1C,$34,$1E,$50,$8C,$FD,$00

DOG_MIRROR_MATCH_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_LIT
        dw      $6304
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RETURN

DOG_MIRROR_MATCH_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6304
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RETURN

DOG_MIRROR_MATCH_ACTIONS:
        db      $04    ; action count
        dw      DOG_MIRROR_MATCH_SETUP_ACTION    ; setup action
        dw      DOG_MIRROR_MATCH_CORRECT_ACTION    ; correct answer
        dw      DOG_MIRROR_MATCH_SECOND_ACTION    ; second answer
        dw      DOG_MIRROR_MATCH_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 2, 4.
DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ14_DOG_MIRROR_MATCH_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 5 bytes/row = 20 pixels, 48 rows; 240 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_01:
        db      $0A,$18,$05,$30    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00
        db      $00,$00,$03,$00,$33
        db      $00,$00,$03,$00,$0C
        db      $00,$30,$33,$00,$03
        db      $00,$0C,$0C,$03,$0C
        db      $00,$03,$CC,$30,$CC
        db      $00,$00,$3F,$30,$3C
        db      $00,$00,$00,$C0,$00
        db      $00,$00,$00,$C3,$0C
        db      $00,$00,$01,$50,$CD
        db      $05,$00,$00,$54,$31
        db      $05,$40,$00,$04,$05
        db      $00,$50,$00,$05,$54
        db      $00,$50,$01,$54,$50
        db      $00,$50,$05,$55,$50
        db      $00,$50,$05,$55,$50
        db      $04,$51,$00,$05,$50
        db      $14,$51,$40,$05,$40
        db      $00,$50,$50,$15,$40
        db      $00,$54,$51,$55,$00
        db      $00,$14,$15,$55,$00
        db      $00,$15,$15,$54,$00
        db      $00,$05,$55,$50,$00
        db      $00,$05,$55,$50,$00
        db      $00,$05,$55,$40,$00
        db      $00,$05,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$00,$55,$50,$00
        db      $00,$00,$55,$50,$00
        db      $00,$00,$55,$54,$00
        db      $00,$00,$15,$54,$00
        db      $00,$00,$15,$55,$50
        db      $00,$00,$15,$15,$40
        db      $00,$00,$14,$15,$00
        db      $00,$00,$14,$15,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$15,$01,$40
        db      $00,$00,$05,$01,$40
        db      $00,$00,$05,$01,$40
        db      $00,$00,$05,$05,$40
        db      $00,$00,$14,$05,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$50,$14,$00
        db      $00,$00,$00,$00,$00
        db      $0A,$20,$07,$2B,$00,$00,$00,$03,$30,$00,$00,$00,$00,$0C
        db      $00,$C0,$00,$00,$00,$C0,$0C,$0C,$C0,$00,$00,$00,$F0,$CC,$03,$C0
        db      $00,$00,$00,$0C,$F0,$30,$C0,$00,$00,$00,$03,$30,$30,$C0,$00,$00
        db      $00,$03,$30,$3C,$C0,$00,$00,$00,$00,$FF,$C3,$00,$00,$00,$00,$00
        db      $03,$03,$00,$00,$00,$00,$00,$15,$33,$10,$00,$00,$00,$00,$05,$0F
        db      $10,$00,$00,$00,$00,$00,$43,$50,$00,$00,$00,$00,$00,$55,$40,$00
        db      $00,$00,$00,$15,$45,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00
        db      $00,$55,$55,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00
        db      $54,$00,$00,$00,$00,$00,$01,$54,$00,$00,$00,$00,$00,$05,$54,$00
        db      $00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$55,$54,$00,$00,$00
        db      $01,$54,$55,$55,$00,$00,$00,$05,$55,$05,$55,$00,$00,$00,$14,$05
        db      $55,$55,$40,$00,$00,$50,$51,$55,$55,$40,$00,$00,$10,$50,$55,$55
        db      $50,$00,$00,$01,$40,$05,$55,$54,$00,$00,$00,$00,$00,$15,$55,$00
        db      $00,$00,$00,$00,$05,$55,$50,$00,$00,$00,$00,$01,$55,$55,$40,$00
        db      $00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$55,$54,$00,$00,$00,$00
        db      $00,$50,$54,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$54
        db      $15,$00,$00,$00,$00,$00,$14,$05,$00,$00,$00,$00,$00,$14,$05,$00
        db      $00,$00,$00,$00,$14,$15,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00
        db      $00,$00,$50,$14,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$01
        db      $40,$50,$00,$0D,$23,$08,$26,$00,$00,$03,$30,$00,$00,$00,$00,$00
        db      $0C,$00,$C0,$00,$00,$00,$00,$C0,$0C,$0C,$C0,$00,$00,$00,$00,$F0
        db      $CC,$03,$C0,$00,$00,$00,$00,$0C,$F0,$30,$F0,$00,$00,$00,$00,$03
        db      $30,$30,$C0,$00,$00,$00,$00,$03,$30,$3C,$C0,$00,$00,$00,$00,$00
        db      $FF,$C3,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00,$00,$00,$00,$00
        db      $15,$33,$10,$00,$00,$00,$00,$00,$05,$0F,$10,$00,$00,$00,$00,$00
        db      $00,$43,$50,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00
        db      $15,$45,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00
        db      $55,$55,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$00,$00,$01,$54,$00,$00,$00,$00,$00,$00
        db      $05,$54,$00,$00,$00,$00,$00,$00,$05,$54,$00,$00,$00,$00,$00,$00
        db      $15,$55,$00,$00,$00,$01,$50,$00,$15,$55,$55,$55,$55,$55,$40,$00
        db      $15,$55,$55,$55,$55,$54,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00
        db      $05,$55,$55,$55,$55,$55,$00,$00,$05,$55,$55,$55,$55,$55,$00,$00
        db      $14,$55,$55,$55,$55,$54,$00,$00,$54,$55,$55,$54,$15,$54,$00,$01
        db      $51,$50,$00,$00,$05,$15,$00,$01,$41,$40,$00,$00,$05,$05,$40,$00
        db      $45,$00,$00,$00,$01,$41,$50,$00,$15,$00,$00,$00,$01,$40,$50,$00
        db      $14,$50,$00,$00,$05,$00,$50,$00,$51,$50,$00,$00,$14,$01,$40,$00
        db      $50,$00,$00,$00,$50,$01,$40,$00,$50,$00,$00,$00,$50,$01,$40,$01
        db      $40,$00,$00,$01,$40,$05,$00,$14,$19,$08,$26,$00,$00,$03,$30,$00
        db      $00,$00,$00,$00,$0C,$00,$C0,$00,$00,$00,$00,$C0,$0C,$0C,$C0,$00
        db      $00,$00,$00,$F0,$CC,$03,$C0,$00,$00,$00,$00,$0C,$F0,$30,$F0,$00
        db      $00,$00,$00,$03,$30,$30,$C0,$00,$00,$00,$00,$03,$30,$3C,$C0,$00
        db      $00,$00,$00,$00,$FF,$C3,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00
        db      $00,$00,$00,$00,$15,$33,$10,$00,$00,$00,$00,$00,$05,$0F,$10,$00
        db      $00,$00,$00,$00,$00,$43,$50,$00,$00,$00,$00,$00,$00,$55,$40,$00
        db      $00,$00,$00,$00,$15,$45,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00
        db      $00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$01,$54,$00,$00
        db      $00,$00,$00,$00,$05,$54,$00,$00,$00,$01,$50,$00,$05,$54,$00,$00
        db      $05,$55,$40,$00,$15,$55,$00,$01,$55,$54,$00,$00,$15,$55,$55,$55
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$40,$00,$15,$55,$55,$00
        db      $05,$45,$50,$00,$55,$50,$00,$00,$00,$50,$50,$01,$51,$40,$00,$00
        db      $00,$14,$50,$01,$45,$00,$00,$00,$00,$14,$50,$05,$14,$00,$00,$00
        db      $00,$14,$50,$05,$14,$00,$00,$00,$00,$11,$40,$05,$14,$00,$00,$00
        db      $00,$51,$40,$14,$50,$00,$00,$00,$01,$45,$00,$14,$50,$00,$00,$00
        db      $05,$00,$00,$51,$40,$00,$00,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 8 bytes/row = 32 pixels, 38 rows; 304 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_02:
        db      $19,$0F,$08,$26    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$30,$00,$00,$00,$00
        db      $00,$0C,$00,$C0,$00,$00,$00,$00
        db      $C0,$0C,$0C,$C0,$00,$00,$00,$00
        db      $F0,$CC,$03,$C0,$00,$00,$00,$00
        db      $0C,$F0,$30,$F0,$00,$00,$00,$00
        db      $03,$30,$30,$C0,$00,$00,$00,$00
        db      $03,$30,$3C,$C0,$00,$00,$00,$00
        db      $00,$FF,$C3,$00,$00,$00,$00,$00
        db      $00,$03,$03,$00,$00,$00,$00,$00
        db      $00,$15,$33,$10,$00,$00,$00,$00
        db      $00,$05,$0F,$10,$00,$00,$00,$00
        db      $00,$00,$43,$50,$00,$00,$00,$00
        db      $00,$00,$55,$40,$00,$00,$00,$00
        db      $00,$15,$45,$00,$00,$00,$00,$00
        db      $00,$55,$55,$00,$00,$00,$00,$00
        db      $00,$55,$55,$00,$00,$00,$00,$00
        db      $00,$00,$54,$00,$00,$00,$00,$00
        db      $00,$00,$54,$00,$00,$00,$00,$00
        db      $00,$01,$54,$00,$00,$00,$00,$00
        db      $00,$05,$54,$00,$00,$00,$00,$00
        db      $00,$05,$54,$00,$00,$00,$00,$00
        db      $00,$15,$55,$00,$00,$00,$01,$50
        db      $00,$15,$55,$55,$55,$55,$55,$40
        db      $00,$15,$55,$55,$55,$55,$54,$00
        db      $00,$15,$55,$55,$55,$55,$55,$00
        db      $00,$05,$55,$55,$55,$55,$55,$00
        db      $00,$05,$55,$55,$55,$55,$55,$00
        db      $00,$14,$55,$55,$55,$55,$54,$00
        db      $00,$54,$55,$55,$54,$14,$54,$00
        db      $01,$51,$50,$00,$00,$14,$15,$00
        db      $01,$41,$40,$00,$00,$15,$05,$40
        db      $00,$45,$00,$00,$00,$05,$01,$40
        db      $00,$15,$00,$00,$00,$05,$01,$40
        db      $00,$14,$50,$00,$00,$05,$05,$40
        db      $00,$51,$50,$00,$00,$14,$05,$00
        db      $00,$50,$00,$00,$00,$14,$05,$00
        db      $00,$50,$00,$00,$00,$14,$05,$00
        db      $01,$40,$00,$00,$00,$50,$14,$00
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 38 rows; 342 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_03:
        db      $1F,$0F,$09,$26    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$30,$00,$00,$00,$00,$00,$00
        db      $00,$00,$30,$00,$00,$00,$00,$00,$00
        db      $00,$03,$F3,$00,$00,$00,$00,$00,$00
        db      $30,$00,$3C,$00,$00,$00,$00,$00,$00
        db      $0C,$00,$0C,$00,$00,$00,$00,$00,$00
        db      $0F,$00,$CC,$00,$00,$00,$00,$00,$00
        db      $C0,$F0,$3C,$C0,$00,$00,$00,$00,$00
        db      $3C,$0C,$C3,$00,$00,$00,$00,$00,$00
        db      $0F,$FF,$30,$C0,$00,$00,$00,$00,$00
        db      $FC,$00,$5F,$C1,$50,$00,$00,$00,$00
        db      $00,$00,$15,$75,$40,$00,$00,$00,$00
        db      $00,$00,$01,$55,$00,$00,$00,$00,$00
        db      $00,$00,$05,$55,$00,$00,$00,$00,$00
        db      $00,$00,$04,$55,$00,$00,$00,$00,$00
        db      $00,$00,$15,$55,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$00,$00,$00,$00,$00
        db      $00,$00,$55,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$40,$00,$00,$00,$04
        db      $00,$00,$01,$55,$50,$00,$00,$00,$14
        db      $00,$00,$01,$55,$55,$55,$55,$55,$50
        db      $00,$00,$01,$55,$55,$55,$55,$55,$40
        db      $00,$00,$01,$55,$55,$55,$55,$55,$50
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50
        db      $00,$00,$01,$45,$55,$55,$55,$55,$40
        db      $00,$00,$05,$45,$55,$55,$41,$45,$40
        db      $00,$00,$15,$15,$00,$00,$01,$41,$50
        db      $00,$00,$14,$14,$00,$00,$01,$50,$54
        db      $00,$00,$04,$50,$00,$00,$00,$50,$14
        db      $00,$00,$01,$50,$00,$00,$00,$50,$14
        db      $00,$00,$01,$45,$00,$00,$00,$50,$54
        db      $00,$00,$05,$15,$00,$00,$01,$40,$50
        db      $00,$00,$05,$00,$00,$00,$01,$40,$50
        db      $00,$00,$05,$00,$00,$00,$01,$40,$50
        db      $00,$00,$14,$00,$00,$00,$05,$01,$40
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 5 bytes/row = 20 pixels, 47 rows; 235 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_04:
        db      $0A,$18,$05,$2F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$30,$00,$00
        db      $00,$00,$30,$00,$00
        db      $00,$03,$F3,$00,$00
        db      $30,$00,$3C,$00,$00
        db      $0C,$00,$0C,$00,$00
        db      $0F,$00,$CC,$00,$00
        db      $C0,$F0,$3C,$C0,$00
        db      $3C,$0C,$C3,$00,$00
        db      $0F,$FF,$30,$C0,$00
        db      $FC,$00,$5F,$C1,$50
        db      $00,$00,$15,$75,$40
        db      $05,$00,$01,$55,$00
        db      $05,$40,$05,$55,$00
        db      $00,$50,$04,$55,$00
        db      $00,$50,$15,$55,$00
        db      $00,$50,$55,$55,$00
        db      $00,$50,$55,$15,$00
        db      $04,$50,$00,$15,$00
        db      $14,$50,$00,$15,$00
        db      $00,$51,$40,$55,$00
        db      $00,$54,$51,$55,$00
        db      $00,$14,$15,$54,$00
        db      $00,$15,$15,$54,$00
        db      $00,$05,$55,$50,$00
        db      $00,$05,$55,$50,$00
        db      $00,$05,$55,$40,$00
        db      $00,$05,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$01,$55,$40,$00
        db      $00,$00,$55,$50,$00
        db      $00,$00,$55,$50,$00
        db      $00,$00,$55,$54,$00
        db      $00,$00,$15,$54,$00
        db      $00,$00,$15,$55,$00
        db      $00,$00,$15,$15,$40
        db      $00,$00,$14,$15,$50
        db      $00,$00,$14,$15,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$15,$01,$40
        db      $00,$00,$05,$01,$40
        db      $00,$00,$05,$01,$40
        db      $00,$00,$05,$05,$40
        db      $00,$00,$14,$05,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$14,$05,$00
        db      $00,$00,$50,$14,$00
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 7 bytes/row = 28 pixels, 43 rows; 301 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_05:
        db      $0C,$23,$07,$2B    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$08,$00,$00,$00
        db      $00,$00,$00,$28,$00,$00,$00
        db      $00,$00,$00,$3A,$00,$00,$00
        db      $00,$00,$00,$E8,$80,$00,$00
        db      $00,$00,$02,$88,$00,$00,$00
        db      $00,$00,$08,$0A,$00,$00,$00
        db      $00,$00,$00,$80,$80,$00,$00
        db      $00,$00,$02,$28,$00,$00,$00
        db      $00,$00,$0E,$A8,$B0,$00,$00
        db      $00,$00,$A0,$28,$8C,$00,$00
        db      $00,$00,$02,$20,$A2,$00,$00
        db      $00,$00,$20,$A2,$20,$00,$00
        db      $00,$03,$EA,$22,$8A,$00,$00
        db      $00,$03,$88,$2A,$28,$C0,$00
        db      $00,$2C,$20,$A2,$82,$B0,$00
        db      $00,$02,$28,$2A,$88,$A0,$00
        db      $00,$28,$22,$00,$08,$20,$00
        db      $00,$80,$BA,$2A,$88,$00,$00
        db      $00,$82,$A2,$20,$82,$C0,$00
        db      $00,$0F,$82,$82,$8A,$F8,$00
        db      $00,$38,$2A,$A2,$2A,$8B,$00
        db      $00,$20,$AA,$08,$AF,$82,$80
        db      $02,$02,$BC,$20,$8B,$F0,$00
        db      $00,$2E,$F2,$02,$A0,$A0,$00
        db      $03,$EA,$B8,$88,$28,$0A,$00
        db      $0E,$0A,$A2,$A0,$8A,$F0,$00
        db      $28,$3A,$08,$88,$2A,$B0,$00
        db      $00,$EA,$28,$8B,$E8,$2C,$00
        db      $02,$20,$AE,$AA,$A3,$C8,$80
        db      $08,$0A,$F2,$88,$02,$80,$00
        db      $20,$FA,$A0,$8A,$A0,$B0,$00
        db      $03,$A0,$AA,$80,$A8,$2C,$00
        db      $0A,$00,$22,$A8,$28,$0F,$80
        db      $02,$28,$08,$A0,$23,$82,$00
        db      $80,$20,$AA,$8A,$82,$C0,$80
        db      $02,$02,$20,$AA,$80,$B8,$00
        db      $0A,$08,$00,$A2,$A0,$80,$00
        db      $28,$0A,$00,$A0,$20,$28,$80
        db      $00,$00,$02,$A0,$00,$00,$A0
        db      $00,$00,$0A,$A0,$00,$00,$00
        db      $00,$00,$02,$A8,$00,$00,$00
        db      $00,$00,$0A,$02,$00,$00,$00
        db      $00,$00,$20,$00,$00,$00,$00
        db      $80,$40,$60,$30,$FF,$80,$28
        db      $40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30
        db      $40,$30

DEER_MIRROR_MATCH_CORRECT_THREAD_1:
        rst     $08
        dw      XT_LIT
        dw      $F2F8
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_THREAD_2:
        rst     $08
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC5
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC7
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC9
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_THREAD_3:
        rst     $08
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CCB
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_PAIR_00_0F_TRIO_80
DEER_MIRROR_MATCH_CORRECT_LOOP_1_R_1:
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
DEER_MIRROR_MATCH_CORRECT_LOOP_1_R_2:
        dw      XT_SOUND_PAIR_00_0F
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F2F8
        dw      XT_Bat
        dw      XT_1plusBbang
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_2
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_1_C
        dw      XT_SOUND_PAIR_00_F0
DEER_MIRROR_MATCH_CORRECT_LOOP_1_C:
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_1
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_1_R_2
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_3
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_1_R_1
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_THREAD_4:
        rst     $08
        dw      XT_LIT
        dw      $F2F6
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_THREAD_5:
        rst     $08
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC5
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC7
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CC9
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN
DEER_MIRROR_MATCH_CORRECT_THREAD_6:
        rst     $08
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $6CCB
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $F2F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_PAIR_00_0F_TRIO_80
DEER_MIRROR_MATCH_CORRECT_LOOP_2_R_1:
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
DEER_MIRROR_MATCH_CORRECT_LOOP_2_R_2:
        dw      XT_SOUND_PAIR_00_0F
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_5
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F2F6
        dw      XT_Bat
        dw      XT_1plusBbang
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_5
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_2_C
        dw      XT_SOUND_PAIR_00_F0
DEER_MIRROR_MATCH_CORRECT_LOOP_2_C:
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_2_R_2
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_6
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_2_R_1
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_THREAD_7:
        rst     $08
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_2
        dw      DEER_MIRROR_MATCH_CORRECT_LOOP_1
        dw      XT_RETURN
DEER_MIRROR_MATCH_SETUP_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_REG4_88_PAIR_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REG4_A0_PAIR_0F
        dw      XT_LITbyte
        db      $16
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DEER_MIRROR_MATCH_SETUP_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG4_88_PAIR_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REG4_A0_PAIR_0F
        dw      XT_LITbyte
        db      $16
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

DEER_MIRROR_MATCH_SETUP_THREAD_3:
        rst     $08
        dw      DEER_MIRROR_MATCH_SETUP_THREAD_1
        dw      DEER_MIRROR_MATCH_SETUP_THREAD_2
        dw      XT_RETURN

        db      $00,$00,$90,$8A
        db      $00,$FA,$FF,$00,$06,$00,$00,$8B,$E4,$FF,$08,$00,$40,$FC,$08,$01
        db      $00,$00,$80,$E8,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$71,$F0,$FF
        db      $FA,$FF,$60,$FC,$A0,$FE,$00,$00,$73,$F4,$FF,$FC,$FF,$50,$FC,$C8
        db      $FE,$00,$00,$80,$F0,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$88,$E7
        db      $FF,$05,$00,$30,$FC,$C0,$00,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$00
        db      $00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90,$50
        db      $00,$BA,$FF,$00,$00,$00,$94,$6F,$9E,$6F,$A8,$6F,$0D,$03,$00,$00
        db      $08,$00,$0E,$0D,$00,$1F,$77,$68,$69,$63,$68,$20,$64,$65,$65,$72
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69
        db      $6D,$61,$67,$65,$3F,$1A,$77,$68,$69,$63,$68,$20,$64,$65,$65,$72
        db      $20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F
        db      $05,$00,$81,$05,$8A,$63,$05,$7E,$64,$03,$AF,$65,$03,$E3,$66,$05
        db      $17,$68,$00,$FF,$6F,$02,$00,$81,$05,$4B,$69,$05,$17,$68,$00,$14
        db      $70,$02,$00,$81,$05,$A5,$6A,$05,$8A,$63,$00,$20,$70,$17,$68,$8A
        db      $63,$17,$68,$8A,$63,$4B,$69,$A5,$6A,$17,$68,$8A,$63,$17,$68,$8A
        db      $63,$4B,$69,$A5,$6A,$11,$70,$1D,$70,$11,$70,$1D,$70,$C1,$6F,$C1
        db      $6F,$E1,$6F,$E1,$6F

DEER_MIRROR_MATCH_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF74
        dw      XT_LITbyte
        db      $14
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7049
        dw      XT_at
        dw      XT_LIT
        dw      $6FB2
        dw      XT_LIT
        dw      $6FB8
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $008C
        dw      XT_LIT
        dw      $FFF0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6B94
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6FFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $6F48
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      DEER_MIRROR_MATCH_SETUP_THREAD_3
        dw      XT_LITbyte
        db      $02
        dw      XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7029
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DEER_MIRROR_MATCH_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD2
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7049
        dw      XT_at
        dw      XT_LIT
        dw      $6FC1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      DEER_MIRROR_MATCH_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
DEER_MIRROR_MATCH_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $6FFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7029
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      DEER_MIRROR_MATCH_CORRECT_THREAD_7
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $03
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $FFDB
        dw      XT_LIT
        dw      $FFFD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6FFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $50
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $7041
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $5C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DEER_MIRROR_MATCH_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD2
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_LIT
        dw      $6FFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7031
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFDB
        dw      XT_LIT
        dw      $FFFD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7031
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DEER_MIRROR_MATCH_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD2
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6FFC
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $5A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7039
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFDB
        dw      XT_LIT
        dw      $FFFD
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      PPQ14_SHARED_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $7039
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

DEER_MIRROR_MATCH_ACTIONS:
        db      $04    ; action count
        dw      DEER_MIRROR_MATCH_SETUP_ACTION    ; setup action
        dw      DEER_MIRROR_MATCH_CORRECT_ACTION    ; correct answer
        dw      DEER_MIRROR_MATCH_SECOND_ACTION    ; second answer
        dw      DEER_MIRROR_MATCH_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
DEER_MIRROR_MATCH_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ14_DEER_MIRROR_MATCH_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
DEER_MIRROR_MATCH_V2_3_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ14_DEER_MIRROR_MATCH_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $02    ; initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT    ; entry 0
        dw      DEER_MIRROR_MATCH_V0_1_T0_INIT    ; entry 1

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT    ; entry 0
        dw      DEER_MIRROR_MATCH_V2_3_T1_INIT    ; entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T2_6_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_ANALOGY_VFIXED_T3_7_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT    ; entry 1

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01    ; initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT    ; entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_ANALOGY_VFIXED_T5_INIT    ; entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01    ; initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T2_6_INIT    ; entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02    ; initializer count
        dw      VISUAL_ANALOGY_VFIXED_T3_7_INIT    ; entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT    ; entry 1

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
        db      $80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00
        db      $BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF
        db      $80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$AA
        db      $AA,$AA,$AA,$AA,$AA,$80,$0C,$0C,$07,$19,$AA,$AA,$AA,$AA,$AA,$AA
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80
        db      $00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80
        db      $80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00
        db      $80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80
        db      $00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$FB,$0B,$02,$17,$FC,$FC,$FC
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC
; Complete byte-identical image record: PPQ5:$733C (NUMBER_PROGRESSION_IMG_05).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_733C:
        db      $FA,$0A,$02,$15    ; X reference, Y reference, source-byte width, height
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0
REPLICATED_IMAGE_733C_END:
        db      $03,$0B,$04,$17,$00,$00,$FC
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$FC,$FC,$00
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC,$FC,$00
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$FC
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC
; Complete byte-identical image record: PPQ5:$73CA (NUMBER_PROGRESSION_IMG_06).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_73CA:
        db      $02,$0A,$04,$15    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$C0,$C0
REPLICATED_IMAGE_73CA_END:
; Complete byte-identical image record: PPQ5:$7422 (NUMBER_PROGRESSION_IMG_07).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7422:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00
        db      $80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00
        db      $BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF
        db      $80,$80,$00,$80,$00,$BF,$FF,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80
        db      $00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF
        db      $FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80
        db      $00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF
        db      $80,$00,$80,$00,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF,$80,$00
        db      $80,$00,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF,$80,$00,$80,$00
        db      $80,$BF,$FF,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80
REPLICATED_IMAGE_7422_END:
        db      $0C,$0C,$07,$19,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF
        db      $BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF
        db      $BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF
        db      $80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
; Complete byte-identical image record: PPQ5:$7594 (NUMBER_PROGRESSION_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7588:
        db      $0E,$00,$08,$01    ; X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70
REPLICATED_IMAGE_7588_END:
; Complete byte-identical image record: PPQ5:$7594 (NUMBER_PROGRESSION_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7594:
        db      $0E,$00,$08,$01    ; X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70
REPLICATED_IMAGE_7594_END:
        db      $7E
        db      $00,$5E,$00,$5E,$00,$7E,$00,$66,$00,$BD,$00,$BD,$00,$66,$00,$3E
        db      $00,$2E,$00,$2E,$00,$3E,$00,$CF,$2A,$01,$09,$01,$6D,$FD,$EF,$2B
        db      $09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$3F,$05,$12,$01,$00,$09
        db      $01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80,$00,$09,$01
        db      $80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01,$0F,$2E,$2B
        db      $09,$01,$F6,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09,$01,$F6,$F2
        db      $53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F6,$F2,$53,$01,$1A,$01
        db      $B0,$75,$53,$01,$71,$2B,$09,$01,$F5,$F2,$53,$01,$30,$01,$CF,$01
        db      $EA,$03,$2D,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09,$01,$F5,$F2
        db      $53,$01,$12,$01,$03,$CF,$01,$EA,$03,$45,$76,$12,$01,$00,$09,$01
        db      $FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F6,$F2,$36,$01,$49
        db      $05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$E9,$75,$09,$01,$F6,$F2
        db      $3F,$05,$09,$01,$F5,$F2,$36,$01,$49,$05,$53,$01,$12,$01,$03,$1C
        db      $02,$EA,$03,$E9,$75,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$3D,$FD
        db      $EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F4,$F2,$3F,$05,$12,$01
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$09,$01
        db      $FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80,$00,$09,$01,$80
        db      $00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01,$0F,$2E,$2B,$09
        db      $01,$F3,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09,$01,$F3,$F2,$53
        db      $01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F3,$F2,$53,$01,$1A,$01,$B0
        db      $75,$53,$01,$71,$2B,$09,$01,$F4,$F2,$53,$01,$30,$01,$CF,$01,$EA
        db      $03,$FC,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09,$01,$F4,$F2,$53
        db      $01,$12,$01,$03,$CF,$01,$EA,$03,$14,$77,$12,$01,$00,$09,$01,$FF
        db      $00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F3,$F2,$36,$01,$49,$05
        db      $53,$01,$12,$01,$07,$1C,$02,$EA,$03,$B8,$76,$09,$01,$F3,$F2,$3F
        db      $05,$09,$01,$F4,$F2,$36,$01,$49,$05,$53,$01,$12,$01,$03,$1C,$02
        db      $EA,$03,$B8,$76,$8C,$2B,$FD,$00,$CF,$B8,$75,$7A,$76,$FD,$00,$00
        db      $00,$90,$B0,$FF,$0A,$00,$40,$02,$00,$00,$00,$C8,$00,$00,$00,$B0
        db      $04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00,$50,$FB,$00,$00
        db      $00,$90,$B0,$FF,$E2,$FF,$00,$04,$00,$00,$00,$28,$00,$00,$00,$B0
        db      $04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00,$50,$FB,$00,$00
        db      $00,$A0,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$C0,$00,$00,$28,$00
        db      $00,$00,$B0,$04,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$40,$02,$00,$00
        db      $00,$C8,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$00,$00,$00,$28,$00
        db      $00,$00,$B0,$04,$00,$50,$77,$70,$77,$A6,$77,$22,$77,$68,$61,$74
        db      $20,$69,$73,$20,$6E,$65,$78,$74,$20,$69,$6E,$20,$74,$68,$69,$73
        db      $20,$70,$72,$6F,$67,$72,$65,$73,$73,$69,$6F,$6E,$3F,$20,$CF,$99
        db      $15,$09,$01,$A6,$FF,$12,$01,$17,$09,$01,$CC,$77,$09,$01,$C6,$77
        db      $12,$01,$08,$32,$1B,$25,$01,$1A,$43,$4C,$01,$37,$8C,$12,$01,$0A
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$8B,$6F,$F2,$2C,$12,$01,$41,$09
        db      $01,$E2,$FF,$54,$1D,$09,$01,$3E,$70,$F2,$2C,$09,$01,$78,$00,$09
        db      $01,$C9,$FF,$54,$1D,$09,$01,$94,$75,$F2,$2C,$02,$23,$F7,$15,$50
        db      $8C,$FD,$00,$03,$00,$81,$12,$8B,$6F,$0F,$3E,$70,$23,$22,$74,$00
        db      $47,$78,$CF,$99,$15,$4F,$8B,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C
        db      $09,$01,$22,$74,$F2,$2C,$02,$23,$F7,$15,$09,$01,$22,$74,$B4,$1C
        db      $E7,$15,$F3,$1D,$37,$23,$09,$01,$CF,$43,$BB,$22,$F7,$15,$A8,$1E
        db      $09,$01,$E8,$F6,$3A,$05,$09,$01,$E7,$F6,$3A,$05,$E0,$1D,$12,$01
        db      $0A,$09,$01,$E2,$FF,$54,$1D,$09,$01,$8B,$6F,$F2,$2C,$12,$01,$41
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$3E,$70,$F2,$2C,$09,$01,$78,$00
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$22,$74,$F2,$2C,$09,$01,$C9,$FF
        db      $3C,$1D,$09,$01,$94,$75,$F2,$2C,$12,$01,$41,$09,$01,$E2,$FF,$54
        db      $1D,$21,$1F,$12,$01,$40,$5C,$1E,$09,$01,$44,$78,$B4,$1C,$14,$1F
        db      $12,$01,$3C,$DF,$1B,$E9,$19,$93,$2C,$50,$8C,$FD,$00,$03,$00,$81
        db      $07,$57,$72,$07,$0A,$73,$07,$3C,$73,$00,$F1,$78,$CF,$99,$15,$7B
        db      $8B,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C,$09,$01,$F1,$70,$F2,$2C
        db      $02,$23,$F7,$15,$F3,$1D,$37,$23,$12,$01,$32,$DF,$1B,$2C,$1A,$E0
        db      $1D,$09,$01,$EE,$78,$B4,$1C,$6C,$86,$12,$01,$14,$DF,$1B,$E9,$19
        db      $09,$01,$3C,$73,$F2,$2C,$12,$01,$0A,$DF,$1B,$E9,$19,$50,$8C,$FD
        db      $00,$03,$00,$81,$07,$57,$72,$07,$6A,$73,$07,$CA,$73,$00,$45,$79
        db      $CF,$99,$15,$12,$8C,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C,$09,$01
        db      $A4,$71,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$12,$01,$32,$DF
        db      $1B,$2C,$1A,$E0,$1D,$09,$01,$42,$79,$B4,$1C,$6C,$86,$12,$01,$14
        db      $DF,$1B,$E9,$19,$09,$01,$CA,$73,$F2,$2C,$12,$01,$0A,$DF,$1B,$2C
        db      $1A,$50,$8C,$FD,$00,$04,$EF,$77,$53,$78,$FD,$78,$51,$79,$CF,$09
        db      $01,$96,$79,$FD,$00
; Complete byte-identical image record: PPQ5:$79A6 (IMAGE_MIRROR_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_79A6:
        db      $1A,$11,$0D,$23    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$02,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$AA
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$01
        db      $55,$40,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$05,$55,$50,$00
        db      $00,$02,$AA,$00,$00,$00,$00,$00,$00,$14,$00,$14,$00,$00,$0A,$A8
        db      $00,$00,$00,$00,$00,$00,$50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00
        db      $00,$00,$00,$50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$40,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05
        db      $56,$8A,$A8,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$14,$00,$15,$5A,$2A,$A2
        db      $AA,$AA,$AA,$AA,$AA,$AA,$00,$05,$55,$55,$58,$82,$8A,$AA,$AA,$AA
        db      $AA,$AA,$80,$00,$01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00
        db      $00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$05,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$14,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00
        db      $05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$05,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$14,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$50,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00
REPLICATED_IMAGE_79A6_END:
        db      $1A,$07,$0E,$13,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $01,$40,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$54,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$55,$6A,$AA,$AA,$AA
        db      $AA,$AA,$AA,$A8,$00,$00,$01,$40,$01,$55,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$AA,$A0,$00,$00,$55,$55,$56,$A8,$2A,$AA,$AA,$AA,$AA,$AA,$AA
        db      $AA,$00,$00,$15,$54,$01,$A8,$28,$00,$00,$00,$00,$00,$00,$00,$00
        db      $05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$15,$55
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00
        db      $54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$05,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $90,$B0,$FF,$03,$00,$80,$03,$00,$00,$FE,$7D,$00,$06,$00,$78,$05
        db      $40,$00,$0A,$00,$69,$D4,$FF,$E4,$FF,$98,$F9,$F0,$FB,$00,$00,$12
        db      $3B,$00,$E5,$FF,$38,$08,$20,$FC,$00,$00,$00,$90,$CE,$FF,$DB,$FF
        db      $C0,$03,$00,$00,$F6,$54,$00,$15,$00,$48,$05,$50,$01,$0A,$00,$67
        db      $D9,$FF,$E5,$FF,$30,$FC,$50,$FD,$00,$00,$03,$3F,$00,$FC,$FF,$70
        db      $05,$9C,$FF,$00,$00,$00,$90,$B0,$FF,$B3,$FF,$80,$03,$00,$00,$FF
        db      $7E,$00,$01,$00,$78,$05,$20,$00,$0A,$00,$96,$D4,$FF,$1B,$00,$84
        db      $FB,$B0,$02,$00,$00,$FE,$38,$00,$02,$00,$04,$06,$4C,$00,$00,$7F
        db      $7C,$AA,$7C,$D5,$7C,$02,$00,$81,$06,$A6,$79,$04,$71,$7B,$00,$09
        db      $7D,$0F,$07,$00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69,$63,$68
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69
        db      $6D,$61,$67,$65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74
        db      $68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F,$1B,$7D,$36,$7D,$1B
        db      $7D,$36,$7D,$00,$40,$40,$00,$CF,$99,$15,$09,$01,$B0,$FF,$12,$01
        db      $17,$F7,$2C,$25,$01,$4C,$7D,$4C,$01,$09,$01,$00,$7D,$09,$01,$12
        db      $7D,$37,$8C,$F7,$2C,$1A,$01,$54,$7D,$53,$01,$03,$1F,$A8,$1E,$12
        db      $01,$5C,$09,$01,$F3,$FF,$54,$1D,$09,$01,$06,$7D,$B4,$1C,$12,$01
        db      $02,$2F,$1F,$12,$01,$28,$DF,$1B,$E9,$19,$02,$23,$F7,$15,$50,$8C
        db      $FD,$00,$CF,$99,$15,$4F,$8B,$09,$01,$C9,$FF,$12,$01,$05,$61,$8C
        db      $F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$BE,$7D,$CF,$1E,$09,$01,$A6
        db      $79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$E0,$1D,$12,$01,$14
        db      $DF,$1B,$2C,$1A,$09,$01,$06,$7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9
        db      $19,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$CF,$99,$15,$7B
        db      $8B,$09,$01,$C9,$FF,$12,$01,$05,$61,$8C,$F7,$2C,$30,$01,$1C,$02
        db      $EA,$03,$0B,$7E,$E9,$1E,$E2,$03,$0D,$7E,$C2,$1E,$09,$01,$A6,$79
        db      $F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54
        db      $1D,$0C,$1E,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$09,$01,$C9,$FF
        db      $12,$01,$05,$61,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$47,$7E
        db      $E9,$1E,$E2,$03,$49,$7E,$C2,$1E,$09,$01,$A6,$79,$F2,$2C,$02,$23
        db      $F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12
        db      $01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$04,$58,$7D,$A3,$7D,$ED
        db      $7D,$28,$7E,$CF,$12,$01,$04,$32,$1B,$2B,$8B,$09,$01,$6B,$7E,$FD
        db      $00,$02,$A0,$6E,$74,$7E,$02,$B9,$6E,$9F,$79,$03,$D7,$6E,$6C,$54
        db      $74,$7E,$03,$F5,$6E,$7E,$54,$2B,$68,$03,$13,$6F,$95,$54,$9F,$79
        db      $02,$31,$6F,$2B,$68,$02,$4F,$6F,$2B,$68,$02,$6D,$6F,$2B,$68,$82
        db      $7E,$87,$7E,$8C,$7E,$93,$7E,$9A,$7E,$A1,$7E,$A6,$7E,$AB,$7E,$FF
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
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
