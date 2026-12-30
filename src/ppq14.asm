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

        db      $80 ; $4831
        db      $40,$60,$40,$FF,$80,$28,$30,$28,$30,$28,$30,$28,$30,$28,$30,$28 ; $4832
        db      $30,$28,$30,$28,$30                                             ; $4842 preserved bytes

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_01:
        db      $10,$12,$09,$23                                                 ; $49BC X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49C0 row 00: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49C9 row 01: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49D2 row 02: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49DB row 03: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49E4 row 04: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49ED row 05: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49F6 row 06: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $49FF row 07: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A08 row 08: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A11 row 09: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A1A row 10: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A23 row 11: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A2C row 12: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A35 row 13: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A3E row 14: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A47 row 15: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A50 row 16: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A59 row 17: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A62 row 18: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A6B row 19: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A74 row 20: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A7D row 21: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A86 row 22: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A8F row 23: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4A98 row 24: ..............333...................
        db      $00,$0A,$A0,$0F,$C0,$00,$00,$00,$00                             ; $4AA1 row 25: ......2222....333...................
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00                             ; $4AAA row 26: .....222222...333...................
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00                             ; $4AB3 row 27: .....222222...333...................
        db      $00,$2A,$A8,$0F,$C0,$00,$00,$00,$00                             ; $4ABC row 28: .....222222...333...................
        db      $00,$0A,$A0,$0F,$C0,$00,$00,$00,$00                             ; $4AC5 row 29: ......2222....333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4ACE row 30: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4AD7 row 31: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4AE0 row 32: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4AE9 row 33: ..............333...................
        db      $00,$00,$00,$0F,$C0,$00,$00,$00,$00                             ; $4AF2 row 34: ..............333...................
; -----------------------------------------------------------------------------
; VISUAL_PROGRESSION native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_PROGRESSION_IMG_02:
        db      $11,$11,$09,$23                                                 ; $4AFB X reference, Y reference, source-byte width, height
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4AFF row 00: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B08 row 01: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B11 row 02: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B1A row 03: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B23 row 04: ...........222..222..222............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B2C row 05: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B35 row 06: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B3E row 07: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B47 row 08: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B50 row 09: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B59 row 10: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B62 row 11: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B6B row 12: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4B74 row 13: ...........2....2....2..............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B7D row 14: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B86 row 15: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B8F row 16: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4B98 row 17: ...........222..222..222............
        db      $00,$00,$02,$A0,$A8,$2A,$00,$00,$00                             ; $4BA1 row 18: ...........222..222..222............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BAA row 19: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BB3 row 20: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BBC row 21: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BC5 row 22: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BCE row 23: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BD7 row 24: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BE0 row 25: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BE9 row 26: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BF2 row 27: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4BFB row 28: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C04 row 29: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C0D row 30: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C16 row 31: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C1F row 32: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C28 row 33: ...........2....2....2..............
        db      $00,$00,$02,$00,$80,$20,$00,$00,$00                             ; $4C31 row 34: ...........2....2....2..............
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_01:
        db      $11,$11,$09,$24                                                 ; $4C3A X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55                             ; $4C3E row 00: 111111111111111111111111111111111111
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1                             ; $4C47 row 01: 1222222222222222222222222222222222.1
        db      $68,$AA,$A2,$AA,$A2,$AA,$A2,$AA,$A9                             ; $4C50 row 02: 122.222222.2222222.2222222.222222221
        db      $62,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$21                             ; $4C59 row 03: 12.22222222222222222222222222222.2.1
        db      $6A,$AA,$AA,$AA,$8F,$FF,$FF,$FC,$A9                             ; $4C62 row 04: 12222222222222222.3333333333333.2221
        db      $6A,$AA,$AA,$AA,$2F,$FF,$FF,$F3,$A9                             ; $4C6B row 05: 1222222222222222.2333333333333.32221
        db      $6A,$AA,$AA,$A8,$AF,$F3,$FF,$CF,$A9                             ; $4C74 row 06: 122222222222222.223333.333333.332221
        db      $6A,$AA,$AA,$A2,$AF,$FF,$FF,$3F,$A9                             ; $4C7D row 07: 12222222222222.2223333333333.3332221
        db      $6A,$AA,$AA,$8A,$AF,$FF,$FC,$F3,$A9                             ; $4C86 row 08: 1222222222222.2222333333333.33.32221
        db      $6A,$AA,$AA,$2A,$2F,$FF,$F3,$FF,$A9                             ; $4C8F row 09: 122222222222.222.233333333.333332221
        db      $62,$AA,$A8,$AA,$AF,$FF,$CF,$FF,$A1                             ; $4C98 row 10: 12.22222222.2222223333333.33333322.1
        db      $6A,$AA,$22,$AA,$AF,$FF,$3F,$FF,$A9                             ; $4CA1 row 11: 12222222.2.2222222333333.33333332221
        db      $6A,$AA,$8A,$AA,$AF,$FC,$FF,$FF,$A9                             ; $4CAA row 12: 122222222.2222222233333.333333332221
        db      $6A,$AA,$2A,$AA,$AF,$F3,$FF,$FF,$A9                             ; $4CB3 row 13: 12222222.2222222223333.3333333332221
        db      $6A,$A8,$AA,$AA,$AF,$CF,$FF,$FF,$A9                             ; $4CBC row 14: 1222222.2222222222333.33333333332221
        db      $6A,$A2,$AA,$AA,$AF,$3F,$FF,$FF,$A9                             ; $4CC5 row 15: 122222.2222222222233.333333333332221
        db      $6A,$8A,$AA,$A2,$AC,$FF,$FC,$FF,$A9                             ; $4CCE row 16: 12222.22222222.2223.3333333.33332221
        db      $6A,$2A,$AA,$AA,$A3,$FF,$FF,$FF,$A9                             ; $4CD7 row 17: 1222.2222222222222.33333333333332221
        db      $62,$FF,$FF,$FF,$CA,$AA,$AA,$A8,$A1                             ; $4CE0 row 18: 12.23333333333333.2222222222222.22.1
        db      $6A,$FF,$FF,$FF,$3A,$AA,$AA,$A2,$A9                             ; $4CE9 row 19: 1222333333333333.3222222222222.22221
        db      $6A,$FF,$FF,$CC,$FA,$AA,$2A,$8A,$A9                             ; $4CF2 row 20: 1222333333333.3.33222222.2222.222221
        db      $6A,$FF,$FF,$F3,$FA,$AA,$AA,$2A,$A9                             ; $4CFB row 21: 12223333333333.3332222222222.2222221
        db      $6A,$FF,$F3,$CF,$FA,$AA,$A8,$AA,$A9                             ; $4D04 row 22: 1222333333.33.3333222222222.22222221
        db      $6A,$F3,$FF,$3F,$FA,$AA,$A2,$AA,$A9                             ; $4D0D row 23: 122233.33333.3333322222222.222222221
        db      $6A,$FF,$FC,$FF,$FA,$A2,$8A,$AA,$A9                             ; $4D16 row 24: 12223333333.3333332222.22.2222222221
        db      $6A,$FF,$F3,$FF,$FA,$AA,$2A,$A2,$A9                             ; $4D1F row 25: 1222333333.3333333222222.22222.22221
        db      $62,$FF,$CF,$FF,$3A,$A8,$AA,$AA,$A1                             ; $4D28 row 26: 12.233333.333333.322222.2222222222.1
        db      $6A,$FF,$3F,$FF,$FA,$A2,$AA,$AA,$A9                             ; $4D31 row 27: 12223333.3333333332222.2222222222221
        db      $6A,$FC,$FF,$FF,$FA,$8A,$AA,$AA,$A9                             ; $4D3A row 28: 1222333.3333333333222.22222222222221
        db      $6A,$F3,$FF,$FF,$FA,$2A,$AA,$AA,$A9                             ; $4D43 row 29: 122233.3333333333322.222222222222221
        db      $6A,$CF,$CF,$FF,$F8,$A8,$AA,$AA,$A9                             ; $4D4C row 30: 12223.333.333333332.222.222222222221
        db      $6A,$3F,$FF,$FF,$F2,$AA,$AA,$AA,$A9                             ; $4D55 row 31: 1222.3333333333333.22222222222222221
        db      $68,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9                             ; $4D5E row 32: 122.22222222222222222222222222222221
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1                             ; $4D67 row 33: 1222222222222222222222222222222222.1
        db      $48,$AA,$A2,$AA,$A2,$AA,$A2,$AA,$89                             ; $4D70 row 34: 1.2.222222.2222222.2222222.222222.21
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55                             ; $4D79 row 35: 111111111111111111111111111111111111
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 36 rows; 324 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_02:
        db      $11,$11,$09,$24                                                 ; $4D82 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55                             ; $4D86 row 00: 111111111111111111111111111111111111
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A1                             ; $4D8F row 01: 1222222222222222222222222222222222.1
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9                             ; $4D98 row 02: 122222222222222222222222222222222221
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$29                             ; $4DA1 row 03: 12222222222222222222222222222222.221
        db      $6A,$AA,$AA,$AA,$8F,$FF,$FF,$FC,$A9                             ; $4DAA row 04: 12222222222222222.3333333333333.2221
        db      $6A,$AA,$AA,$AA,$2F,$FF,$FF,$F3,$A9                             ; $4DB3 row 05: 1222222222222222.2333333333333.32221
        db      $6A,$AA,$AA,$A8,$AF,$FF,$FF,$CF,$A9                             ; $4DBC row 06: 122222222222222.2233333333333.332221
        db      $6A,$AA,$AA,$A2,$AF,$FF,$FF,$3F,$A9                             ; $4DC5 row 07: 12222222222222.2223333333333.3332221
        db      $6A,$AA,$AA,$8A,$AF,$FF,$FC,$FF,$A9                             ; $4DCE row 08: 1222222222222.2222333333333.33332221
        db      $6A,$AA,$AA,$2A,$AF,$FF,$F3,$FF,$A9                             ; $4DD7 row 09: 122222222222.2222233333333.333332221
        db      $6A,$AA,$A8,$AA,$AF,$FF,$CF,$FF,$A9                             ; $4DE0 row 10: 12222222222.2222223333333.3333332221
        db      $6A,$AA,$A2,$AA,$AF,$FF,$3F,$FF,$A9                             ; $4DE9 row 11: 1222222222.2222222333333.33333332221
        db      $6A,$AA,$8A,$AA,$AF,$FC,$FF,$FF,$A9                             ; $4DF2 row 12: 122222222.2222222233333.333333332221
        db      $6A,$AA,$2A,$AA,$AF,$F3,$FF,$FF,$A9                             ; $4DFB row 13: 12222222.2222222223333.3333333332221
        db      $6A,$A8,$AA,$AA,$AF,$CF,$FF,$FF,$A9                             ; $4E04 row 14: 1222222.2222222222333.33333333332221
        db      $6A,$A2,$AA,$AA,$AF,$3F,$FF,$FF,$A9                             ; $4E0D row 15: 122222.2222222222233.333333333332221
        db      $6A,$8A,$AA,$AA,$AC,$FF,$FF,$FF,$A9                             ; $4E16 row 16: 12222.2222222222223.3333333333332221
        db      $6A,$2A,$AA,$AA,$A3,$FF,$FF,$FF,$A9                             ; $4E1F row 17: 1222.2222222222222.33333333333332221
        db      $6A,$FF,$FF,$FF,$CA,$AA,$AA,$A8,$A9                             ; $4E28 row 18: 12223333333333333.2222222222222.2221
        db      $6A,$FF,$FF,$FF,$3A,$AA,$AA,$A2,$A9                             ; $4E31 row 19: 1222333333333333.3222222222222.22221
        db      $6A,$FF,$FF,$FC,$FA,$AA,$AA,$8A,$A9                             ; $4E3A row 20: 122233333333333.3322222222222.222221
        db      $6A,$FF,$FF,$F3,$FA,$AA,$AA,$2A,$A9                             ; $4E43 row 21: 12223333333333.3332222222222.2222221
        db      $6A,$FF,$FF,$CF,$FA,$AA,$A8,$AA,$A9                             ; $4E4C row 22: 1222333333333.3333222222222.22222221
        db      $6A,$FF,$FF,$3F,$FA,$AA,$A2,$AA,$A9                             ; $4E55 row 23: 122233333333.3333322222222.222222221
        db      $6A,$FF,$FC,$FF,$FA,$AA,$8A,$AA,$A9                             ; $4E5E row 24: 12223333333.3333332222222.2222222221
        db      $6A,$FF,$F3,$FF,$FA,$AA,$2A,$AA,$A9                             ; $4E67 row 25: 1222333333.3333333222222.22222222221
        db      $6A,$FF,$CF,$FF,$FA,$A8,$AA,$AA,$A9                             ; $4E70 row 26: 122233333.3333333322222.222222222221
        db      $6A,$FF,$3F,$FF,$FA,$A2,$AA,$AA,$A9                             ; $4E79 row 27: 12223333.3333333332222.2222222222221
        db      $6A,$FC,$FF,$FF,$FA,$8A,$AA,$AA,$A9                             ; $4E82 row 28: 1222333.3333333333222.22222222222221
        db      $6A,$F3,$FF,$FF,$FA,$2A,$AA,$AA,$A9                             ; $4E8B row 29: 122233.3333333333322.222222222222221
        db      $6A,$CF,$FF,$FF,$F8,$AA,$AA,$AA,$A9                             ; $4E94 row 30: 12223.3333333333332.2222222222222221
        db      $6A,$3F,$FF,$FF,$F2,$AA,$AA,$AA,$A9                             ; $4E9D row 31: 1222.3333333333333.22222222222222221
        db      $68,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9                             ; $4EA6 row 32: 122.22222222222222222222222222222221
        db      $6A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9                             ; $4EAF row 33: 122222222222222222222222222222222221
        db      $4A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A9                             ; $4EB8 row 34: 1.2222222222222222222222222222222221
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55                             ; $4EC1 row 35: 111111111111111111111111111111111111
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 10 bytes/row = 40 pixels, 37 rows; 370 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_03:
        db      $12,$12,$0A,$25                                                 ; $4ECA X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40                         ; $4ECE row 00: 1111111111111111111111111111111111111...
        db      $77,$FF,$F7,$FF,$FF,$DF,$FF,$FF,$7F,$40                         ; $4ED8 row 01: 1313333333133333333331333333333313331...
        db      $50,$00,$00,$00,$00,$00,$00,$00,$23,$40                         ; $4EE2 row 02: 11...............................2.31...
        db      $70,$00,$00,$00,$00,$00,$00,$00,$83,$40                         ; $4EEC row 03: 13..............................2..31...
        db      $70,$00,$00,$00,$25,$55,$55,$56,$21,$40                         ; $4EF6 row 04: 13...............211111111111112.2.11...
        db      $70,$00,$00,$00,$8C,$00,$00,$0C,$83,$40                         ; $4F00 row 05: 13..............2.3...........3.2..31...
        db      $70,$00,$00,$02,$24,$00,$00,$33,$43,$40                         ; $4F0A row 06: 13.............2.21..........3.31..31...
        db      $70,$00,$00,$08,$84,$00,$00,$CC,$43,$40                         ; $4F14 row 07: 13............2.2.1.........3.3.1..31...
        db      $70,$00,$00,$22,$04,$00,$03,$30,$43,$40                         ; $4F1E row 08: 13...........2.2..1........3.3..1..31...
        db      $70,$00,$00,$A8,$04,$00,$0C,$C0,$43,$40                         ; $4F28 row 09: 13..........222...1.......3.3...1..31...
        db      $70,$00,$02,$20,$04,$00,$33,$00,$43,$40                         ; $4F32 row 10: 13.........2.2....1......3.3....1..31...
        db      $50,$00,$08,$80,$04,$00,$CC,$00,$41,$40                         ; $4F3C row 11: 11........2.2.....1.....3.3.....1..11...
        db      $70,$00,$22,$00,$04,$03,$30,$00,$43,$40                         ; $4F46 row 12: 13.......2.2......1....3.3......1..31...
        db      $70,$00,$88,$00,$04,$0F,$C0,$00,$43,$40                         ; $4F50 row 13: 13......2.2.......1...333.......1..31...
        db      $70,$02,$20,$00,$04,$33,$00,$00,$43,$40                         ; $4F5A row 14: 13.....2.2........1..3.3........1..31...
        db      $70,$08,$80,$00,$04,$CC,$00,$00,$43,$40                         ; $4F64 row 15: 13....2.2.........1.3.3.........1..31...
        db      $70,$22,$00,$00,$07,$30,$00,$00,$43,$40                         ; $4F6E row 16: 13...2.2..........13.3..........1..31...
        db      $70,$88,$00,$00,$08,$C0,$00,$00,$43,$40                         ; $4F78 row 17: 13..2.2...........2.3...........1..31...
        db      $70,$75,$55,$55,$62,$55,$55,$57,$43,$40                         ; $4F82 row 18: 13..13111111111112.21111111111131..31...
        db      $72,$40,$00,$00,$C8,$00,$00,$08,$81,$40                         ; $4F8C row 19: 13.21...........3.2...........2.2..11...
        db      $70,$40,$00,$03,$34,$00,$00,$22,$03,$40                         ; $4F96 row 20: 13..1..........3.31..........2.2...31...
        db      $50,$40,$00,$0C,$C4,$00,$00,$88,$03,$40                         ; $4FA0 row 21: 11..1.........3.3.1.........2.2....31...
        db      $70,$40,$00,$33,$04,$00,$02,$20,$03,$40                         ; $4FAA row 22: 13..1........3.3..1........2.2.....31...
        db      $70,$40,$00,$CC,$04,$00,$08,$80,$03,$40                         ; $4FB4 row 23: 13..1.......3.3...1.......2.2......31...
        db      $70,$40,$03,$30,$04,$00,$22,$00,$03,$40                         ; $4FBE row 24: 13..1......3.3....1......2.2.......31...
        db      $70,$40,$0C,$C0,$04,$00,$88,$00,$03,$40                         ; $4FC8 row 25: 13..1.....3.3.....1.....2.2........31...
        db      $70,$40,$33,$00,$04,$02,$20,$00,$03,$40                         ; $4FD2 row 26: 13..1....3.3......1....2.2.........31...
        db      $70,$40,$CC,$00,$04,$08,$80,$00,$01,$40                         ; $4FDC row 27: 13..1...3.3.......1...2.2..........11...
        db      $70,$43,$30,$00,$04,$22,$00,$00,$03,$40                         ; $4FE6 row 28: 13..1..3.3........1..2.2...........31...
        db      $70,$4C,$C0,$00,$04,$88,$00,$00,$03,$40                         ; $4FF0 row 29: 13..1.3.3.........1.2.2............31...
        db      $70,$73,$00,$00,$06,$20,$00,$00,$03,$40                         ; $4FFA row 30: 13..13.3..........12.2.............31...
        db      $70,$8C,$00,$00,$08,$80,$00,$00,$03,$40                         ; $5004 row 31: 13..2.3...........2.2..............31...
        db      $52,$25,$55,$55,$56,$00,$00,$00,$03,$40                         ; $500E row 32: 11.2.211111111111112...............31...
        db      $78,$80,$00,$00,$00,$00,$00,$00,$03,$40                         ; $5018 row 33: 132.2..............................31...
        db      $70,$00,$00,$00,$00,$00,$00,$00,$01,$40                         ; $5022 row 34: 13.................................11...
        db      $7F,$7F,$FD,$FF,$FD,$FF,$FD,$FF,$F7,$40                         ; $502C row 35: 1333133333313333333133333331333333131...
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40                         ; $5036 row 36: 1111111111111111111111111111111111111...
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 10 bytes/row = 40 pixels, 37 rows; 370 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_04:
        db      $12,$12,$0A,$25                                                 ; $5040 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40                         ; $5044 row 00: 1111111111111111111111111111111111111...
        db      $77,$FF,$F7,$FF,$FF,$DF,$FF,$FF,$7F,$40                         ; $504E row 01: 1313333333133333333331333333333313331...
        db      $50,$00,$00,$00,$00,$00,$00,$00,$23,$40                         ; $5058 row 02: 11...............................2.31...
        db      $70,$80,$02,$00,$02,$00,$02,$00,$83,$40                         ; $5062 row 03: 13..2......2.......2.......2....2..31...
        db      $72,$00,$00,$00,$25,$55,$55,$56,$21,$40                         ; $506C row 04: 13.2.............211111111111112.2.11...
        db      $70,$00,$00,$00,$8C,$00,$00,$0C,$83,$40                         ; $5076 row 05: 13..............2.3...........3.2..31...
        db      $70,$00,$00,$02,$24,$00,$00,$33,$43,$40                         ; $5080 row 06: 13.............2.21..........3.31..31...
        db      $70,$00,$00,$08,$84,$03,$00,$CC,$43,$40                         ; $508A row 07: 13............2.2.1....3....3.3.1..31...
        db      $70,$00,$00,$22,$04,$00,$03,$30,$43,$40                         ; $5094 row 08: 13...........2.2..1........3.3..1..31...
        db      $70,$00,$00,$A8,$04,$00,$0C,$C3,$43,$40                         ; $509E row 09: 13..........222...1.......3.3..31..31...
        db      $70,$00,$02,$20,$24,$00,$33,$00,$43,$40                         ; $50A8 row 10: 13.........2.2...21......3.3....1..31...
        db      $52,$00,$08,$80,$04,$00,$CC,$00,$41,$40                         ; $50B2 row 11: 11.2......2.2.....1.....3.3.....1..11...
        db      $70,$00,$02,$00,$04,$03,$30,$00,$43,$40                         ; $50BC row 12: 13.........2......1....3.3......1..31...
        db      $70,$00,$88,$00,$04,$0F,$C0,$00,$43,$40                         ; $50C6 row 13: 13......2.2.......1...333.......1..31...
        db      $70,$02,$20,$00,$04,$33,$00,$00,$43,$40                         ; $50D0 row 14: 13.....2.2........1..3.3........1..31...
        db      $70,$08,$80,$00,$04,$CC,$00,$00,$43,$40                         ; $50DA row 15: 13....2.2.........1.3.3.........1..31...
        db      $70,$22,$00,$00,$07,$30,$00,$00,$43,$40                         ; $50E4 row 16: 13...2.2..........13.3..........1..31...
        db      $70,$88,$00,$02,$08,$C0,$00,$C0,$43,$40                         ; $50EE row 17: 13..2.2........2..2.3.......3...1..31...
        db      $70,$75,$55,$55,$62,$55,$55,$57,$43,$40                         ; $50F8 row 18: 13..13111111111112.21111111111131..31...
        db      $72,$40,$00,$00,$C8,$00,$00,$08,$81,$40                         ; $5102 row 19: 13.21...........3.2...........2.2..11...
        db      $70,$40,$00,$03,$34,$00,$00,$22,$03,$40                         ; $510C row 20: 13..1..........3.31..........2.2...31...
        db      $50,$40,$00,$00,$C4,$00,$20,$88,$03,$40                         ; $5116 row 21: 11..1...........3.1......2..2.2....31...
        db      $70,$40,$00,$33,$04,$00,$02,$20,$03,$40                         ; $5120 row 22: 13..1........3.3..1........2.2.....31...
        db      $70,$40,$03,$CC,$04,$00,$08,$80,$03,$40                         ; $512A row 23: 13..1......33.3...1.......2.2......31...
        db      $70,$43,$03,$30,$04,$00,$22,$00,$03,$40                         ; $5134 row 24: 13..1..3...3.3....1......2.2.......31...
        db      $70,$40,$0C,$C0,$04,$02,$88,$00,$03,$40                         ; $513E row 25: 13..1.....3.3.....1....22.2........31...
        db      $70,$40,$33,$00,$04,$02,$20,$02,$03,$40                         ; $5148 row 26: 13..1....3.3......1....2.2.....2...31...
        db      $72,$40,$CC,$00,$34,$08,$80,$00,$01,$40                         ; $5152 row 27: 13.21...3.3......31...2.2..........11...
        db      $70,$43,$30,$00,$04,$22,$00,$00,$03,$40                         ; $515C row 28: 13..1..3.3........1..2.2...........31...
        db      $70,$4C,$C0,$00,$04,$88,$00,$00,$03,$40                         ; $5166 row 29: 13..1.3.3.........1.2.2............31...
        db      $70,$73,$00,$00,$06,$20,$00,$00,$03,$40                         ; $5170 row 30: 13..13.3..........12.2.............31...
        db      $70,$8C,$0C,$00,$0C,$80,$80,$00,$03,$40                         ; $517A row 31: 13..2.3...3.......3.2...2..........31...
        db      $52,$25,$55,$55,$56,$00,$00,$00,$03,$40                         ; $5184 row 32: 11.2.211111111111112...............31...
        db      $78,$80,$00,$00,$00,$00,$00,$00,$03,$40                         ; $518E row 33: 132.2..............................31...
        db      $70,$00,$00,$00,$00,$00,$00,$00,$01,$40                         ; $5198 row 34: 13.................................11...
        db      $7F,$7F,$FD,$FF,$FD,$FF,$FD,$FF,$F7,$40                         ; $51A2 row 35: 1333133333313333333133333331333333131...
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$40                         ; $51AC row 36: 1111111111111111111111111111111111111...
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 26 rows; 234 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_05:
        db      $11,$08,$09,$1A                                                 ; $51B6 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00                             ; $51BA row 00: ..............22222.................
        db      $00,$00,$00,$2A,$AA,$00,$00,$00,$00                             ; $51C3 row 01: .............2222222................
        db      $00,$00,$00,$A0,$02,$80,$00,$00,$00                             ; $51CC row 02: ............22.....22...............
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00                             ; $51D5 row 03: ...........22.......22..............
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00                             ; $51DE row 04: ...........22.......22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $51E7 row 05: ....................22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $51F0 row 06: ....................22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $51F9 row 07: ....................22..............
        db      $00,$00,$00,$00,$02,$80,$00,$00,$00                             ; $5202 row 08: ...................22...............
        db      $00,$00,$00,$00,$0A,$00,$00,$00,$00                             ; $520B row 09: ..................22................
        db      $00,$00,$00,$00,$28,$00,$00,$00,$00                             ; $5214 row 10: .................22.................
        db      $00,$00,$00,$00,$A0,$00,$00,$00,$00                             ; $521D row 11: ................22..................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5226 row 12: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $522F row 13: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5238 row 14: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5241 row 15: ...............22...................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $524A row 16: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5253 row 17: ....................................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $525C row 18: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5265 row 19: ...............22...................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $526E row 20: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5277 row 21: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5280 row 22: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5289 row 23: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $5292 row 24: ....................................
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $529B row 25: 22222222222222222222222222222222222.
        db      $04,$00,$89,$00,$14,$BC,$49,$80,$14,$BC,$49,$C0,$14,$BC         ; $52A4 preserved bytes
        db      $49,$40,$14,$BC,$49,$00,$00,$A7,$52,$04,$00,$89,$00,$14,$FB,$4A ; $52B2
        db      $80,$14,$FB,$4A,$C0,$14,$FB,$4A,$40,$14,$FB,$4A,$00,$00,$BE,$52 ; $52C2
        db      $BC,$49,$BC,$49,$BC,$49,$BC,$49,$FB,$4A,$FB,$4A,$FB,$4A,$FB,$4A ; $52D2
        db      $00,$80,$C0,$40,$00,$80,$C0,$40,$A4,$52,$BB,$52,$D2,$52,$DA,$52 ; $52E2
        db      $E2,$52,$E6,$52,$BC,$49,$FB,$4A,$00,$00,$BC,$49,$FB,$4A,$40,$40 ; $52F2
        db      $BC,$49,$FB,$4A,$80,$80,$00,$00,$90,$B0,$FF,$BA,$FF,$C0,$03,$00 ; $5302
        db      $00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$A0,$00,$00 ; $5312
        db      $00,$B0,$04,$00,$00,$00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04 ; $5322
        db      $00,$00,$00,$90,$00,$00,$BA,$FF,$C0,$03,$00,$00,$C0,$00,$00,$23 ; $5332
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$50,$00,$00,$00,$B0,$04,$00,$00 ; $5342
        db      $00,$00,$C0,$00,$00,$23,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$50 ; $5352
        db      $00,$BA,$FF,$C0,$01,$00,$00,$C0,$00,$00,$46,$00,$00,$00,$B0,$04 ; $5362
        db      $00                                                             ; $5372 preserved bytes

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

        db      $08,$53,$33,$53,$5E,$53,$18                                     ; $53DB preserved bytes
        db      $63,$6F,$6E,$74,$69,$6E,$75,$65,$20,$74,$68,$65,$20,$70,$72,$6F ; $53E2
        db      $67,$72,$65,$73,$73,$69,$6F,$6E                                 ; $53F2 preserved bytes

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
        db      $04                                                             ; $5505 action count
        dw      VISUAL_PROGRESSION_SETUP_ACTION                                 ; $5506 setup action
        dw      VISUAL_PROGRESSION_CORRECT_ACTION                               ; $5508 correct answer
        dw      VISUAL_PROGRESSION_SECOND_ACTION                                ; $550A second answer
        dw      VISUAL_PROGRESSION_REMAINING_ACTION                             ; $550C remaining answer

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
        db      $00,$00,$90                                                     ; $5528
        db      $6E,$00,$0F,$00,$00,$01,$00,$00,$68,$9C,$FF,$C4,$FF,$20,$FB,$C0 ; $552B
        db      $FC,$00,$00,$00,$90,$6E,$00,$E2,$FF,$00,$01,$00,$00,$78,$9C,$FF ; $553B
        db      $F1,$FF,$44,$FA,$DC,$FE,$00,$00,$00,$90,$6E,$00,$B5,$FF,$C0,$01 ; $554B
        db      $00,$00,$8A,$9C,$FF,$1E,$00,$54,$FA,$68,$01,$00,$40,$50,$40,$50 ; $555B
        db      $CA,$4E,$3A,$4C,$3A,$4C,$CA,$4E,$00,$00,$00,$00,$00,$00,$82,$4D ; $556B
        db      $82,$4D,$82,$4D,$CA,$4E,$3A,$4C,$82,$4D,$00,$00,$40,$40,$40,$40 ; $557B
        db      $28,$55,$3D,$55,$52,$55                                         ; $558B preserved bytes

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

        db      $01,$20,$06,$69,$73,$20,$74,$6F,$20,$03                         ; $55B1 preserved bytes
        db      $61,$73,$20                                                     ; $55BB preserved bytes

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
        db      $04                                                             ; $5751 action count
        dw      VISUAL_ANALOGY_SETUP_ACTION                                     ; $5752 setup action
        dw      VISUAL_ANALOGY_CORRECT_ACTION                                   ; $5754 correct answer
        dw      VISUAL_ANALOGY_SECOND_ACTION                                    ; $5756 second answer
        dw      VISUAL_ANALOGY_REMAINING_ACTION                                 ; $5758 remaining answer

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
        db      $3E,$3E,$00                                                     ; $5774
        db      $2E,$2E,$00,$3E,$3E,$00,$4A,$4A,$00,$5E,$5E,$5E,$5E,$5E,$00,$37 ; $5777
        db      $00,$3E,$00,$4A,$00,$3E,$3E,$3E,$00,$54,$54,$54,$54,$00,$00,$00 ; $5787
        db      $BD,$BD,$BD,$BD,$BD,$00,$7E,$7E,$00,$BD,$BD,$BD,$BD,$BD,$00,$70 ; $5797
        db      $00,$7E,$00,$96,$00,$7E,$7E,$7E,$00,$A8,$A8,$A8,$A8,$74,$57,$84 ; $57A7
        db      $57,$94,$57,$A4,$57,$02,$0F,$FF,$B4,$57,$B4,$57,$B8,$57,$30     ; $57B7 preserved bytes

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

        db      $CF,$30,$01,$09,$01,$6D,$FD,$EF,$2B,$12                         ; $590D preserved bytes
        db      $01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$48,$F2,$2A,$09,$01,$88 ; $5917
        db      $00,$12,$01,$50,$09,$01,$64,$00,$71,$2B,$12,$01,$03,$A8,$2B,$12 ; $5927
        db      $01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01 ; $5937
        db      $FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B ; $5947
        db      $12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01 ; $5957
        db      $03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12 ; $5967
        db      $01,$60,$F2,$2A,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09 ; $5977
        db      $A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$06,$A8,$2B,$12,$01 ; $5987
        db      $0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09,$A8,$2B,$8C,$2B,$FD,$00 ; $5997
        db      $CF,$30,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$00,$36,$01,$2E,$2B ; $59A7
        db      $12,$01,$04,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01 ; $59B7
        db      $48,$F2,$2A,$09,$01,$88,$00,$12,$01,$50,$09,$01,$64,$00,$71,$2B ; $59C7
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8 ; $59D7
        db      $2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12 ; $59E7
        db      $01,$00,$36,$01,$2E,$2B,$12,$01,$02,$A8,$2B,$12,$01,$0A,$09,$01 ; $59F7
        db      $FF,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B ; $5A07
        db      $12,$01,$02,$A8,$2B,$12,$01,$60,$F2,$2A,$12,$01,$0A,$09,$01,$FF ; $5A17
        db      $00,$2E,$2B,$12,$01,$09,$A8,$2B,$12,$01,$00,$36,$01,$2E,$2B,$12 ; $5A27
        db      $01,$06,$A8,$2B,$12,$01,$0A,$09,$01,$FF,$00,$2E,$2B,$12,$01,$09 ; $5A37
        db      $A8,$2B,$8C,$2B,$FD,$00,$CF,$0D,$59,$A7,$59,$FD,$00             ; $5A47 preserved bytes
; -----------------------------------------------------------------------------
; DOG_MIRROR_MATCH native 2-bpp image
; 12 bytes/row = 48 pixels, 43 rows; 516 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DOG_MIRROR_MATCH_IMG_01:
        db      $15,$14,$0C,$2B                                                 ; $5A54 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$15,$01,$50,$00,$00,$00,$00,$00                 ; $5A58 row 00: .................111...111......................
        db      $00,$00,$00,$01,$55,$45,$55,$00,$00,$00,$00,$00                 ; $5A64 row 01: ...............111111.111111....................
        db      $00,$00,$00,$05,$55,$55,$55,$40,$00,$00,$00,$00                 ; $5A70 row 02: ..............111111111111111...................
        db      $00,$00,$00,$05,$01,$55,$01,$40,$00,$00,$00,$00                 ; $5A7C row 03: ..............11...11111...11...................
        db      $00,$00,$00,$14,$FC,$54,$FC,$50,$00,$00,$00,$00                 ; $5A88 row 04: .............11.333.111.333.11..................
        db      $00,$00,$00,$17,$FF,$13,$FF,$54,$00,$00,$00,$00                 ; $5A94 row 05: .............1133333.1.33333111.................
        db      $00,$00,$00,$5F,$C3,$DF,$0F,$D4,$00,$00,$00,$00                 ; $5AA0 row 06: ............11333..33133..33311.................
        db      $00,$00,$00,$5F,$00,$DC,$03,$D5,$00,$00,$00,$00                 ; $5AAC row 07: ............1133....313....33111................
        db      $00,$00,$01,$5F,$00,$DC,$03,$D5,$40,$00,$00,$00                 ; $5AB8 row 08: ...........11133....313....331111...............
        db      $00,$00,$05,$47,$00,$54,$03,$45,$40,$00,$00,$00                 ; $5AC4 row 09: ..........111.13....111....31.111...............
        db      $00,$00,$05,$45,$55,$01,$55,$45,$50,$00,$00,$00                 ; $5AD0 row 10: ..........111.111111...111111.1111..............
        db      $00,$00,$25,$41,$54,$00,$55,$05,$50,$00,$00,$00                 ; $5ADC row 11: .........2111..1111.....1111..1111..............
        db      $00,$00,$15,$41,$56,$02,$55,$05,$54,$00,$00,$00                 ; $5AE8 row 12: .........1111..11112...21111..11111.............
        db      $00,$00,$55,$45,$55,$55,$55,$45,$54,$00,$00,$00                 ; $5AF4 row 13: ........11111.111111111111111.11111.............
        db      $00,$00,$65,$46,$65,$45,$66,$45,$55,$00,$00,$00                 ; $5B00 row 14: ........12111.1212111.1112121.111111............
        db      $00,$01,$E5,$45,$99,$45,$99,$45,$55,$00,$00,$00                 ; $5B0C row 15: .......132111.1121211.1121211.111111............
        db      $00,$01,$95,$41,$55,$21,$55,$05,$55,$40,$00,$00                 ; $5B18 row 16: .......121111..11111.2.11111..1111111...........
        db      $00,$05,$55,$40,$54,$A8,$54,$05,$59,$60,$00,$00                 ; $5B24 row 17: ......1111111...111.222.111...11112112..........
        db      $00,$07,$55,$41,$01,$A9,$01,$01,$55,$50,$00,$00                 ; $5B30 row 18: ......1311111..1...12221...1...1111111..........
        db      $00,$06,$55,$41,$40,$54,$15,$01,$99,$50,$00,$00                 ; $5B3C row 19: ......1211111..11...111..111...1212111..........
        db      $00,$05,$56,$45,$54,$01,$55,$01,$95,$54,$00,$00                 ; $5B48 row 20: ......1111121.11111....11111...12111111.........
        db      $00,$05,$56,$45,$55,$55,$55,$00,$69,$54,$00,$00                 ; $5B54 row 21: ......1111121.11111111111111....1221111.........
        db      $00,$01,$59,$05,$55,$55,$55,$00,$79,$54,$00,$00                 ; $5B60 row 22: .......11121..11111111111111....1321111.........
        db      $00,$01,$55,$05,$55,$55,$55,$00,$16,$94,$00,$00                 ; $5B6C row 23: .......11111..11111111111111.....112211.........
        db      $05,$54,$54,$05,$A5,$55,$65,$00,$01,$50,$00,$00                 ; $5B78 row 24: ..11111.111...11221111111211.......111..........
        db      $15,$55,$00,$05,$46,$55,$95,$00,$50,$00,$00,$00                 ; $5B84 row 25: .1111111......111.1211112111....11..............
        db      $59,$55,$55,$05,$51,$98,$55,$05,$55,$55,$00,$00                 ; $5B90 row 26: 112111111111..1111.1212.1111..1111111111........
        db      $75,$55,$55,$45,$54,$01,$55,$15,$55,$55,$40,$00                 ; $5B9C row 27: 1311111111111.11111....11111.111111111111.......
        db      $65,$55,$55,$45,$55,$85,$55,$15,$55,$55,$40,$00                 ; $5BA8 row 28: 1211111111111.1111112.111111.111111111111.......
        db      $55,$55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$00                 ; $5BB4 row 29: 1111111111111.1111111.111111.111111111111.......
        db      $69,$55,$55,$45,$55,$45,$55,$15,$55,$56,$40,$00                 ; $5BC0 row 30: 1221111111111.1111111.111111.111111111121.......
        db      $79,$55,$55,$45,$55,$45,$55,$15,$55,$55,$00,$00                 ; $5BCC row 31: 1321111111111.1111111.111111.11111111111........
        db      $1A,$55,$55,$85,$55,$45,$55,$25,$A5,$59,$00,$00                 ; $5BD8 row 32: .122111111112.1111111.111111.21122111121........
        db      $06,$55,$6A,$45,$55,$45,$55,$16,$55,$54,$00,$00                 ; $5BE4 row 33: ..12111112221.1111111.111111.1121111111.........
        db      $01,$55,$5A,$05,$59,$85,$95,$2A,$95,$90,$00,$00                 ; $5BF0 row 34: ...111111122..1111212.112111.222211121..........
        db      $00,$15,$56,$85,$A5,$41,$69,$29,$55,$40,$00,$00                 ; $5BFC row 35: .....11111122.1122111..11221.22111111...........
        db      $00,$01,$55,$85,$55,$41,$55,$25,$55,$00,$00,$00                 ; $5C08 row 36: .......111112.1111111..11111.2111111............
        db      $00,$00,$15,$05,$55,$01,$55,$05,$54,$00,$00,$00                 ; $5C14 row 37: .........111..111111...11111..11111.............
        db      $00,$05,$55,$05,$55,$01,$55,$05,$40,$00,$00,$00                 ; $5C20 row 38: ......111111..111111...11111..111...............
        db      $00,$04,$40,$55,$55,$01,$55,$51,$54,$00,$01,$40                 ; $5C2C row 39: ......1.1...11111111...1111111.1111........11...
        db      $00,$01,$11,$45,$54,$01,$95,$54,$55,$15,$54,$00                 ; $5C38 row 40: .......1.1.11.11111....12111111.1111.111111.....
        db      $00,$00,$01,$14,$64,$00,$51,$44,$44,$00,$00,$00                 ; $5C44 row 41: ...........1.11.121.....11.11.1.1.1.............
        db      $00,$00,$00,$51,$50,$00,$14,$50,$00,$00,$00,$00                 ; $5C50 row 42: ............11.111.......11.11..................
        db      $17,$14,$0B,$2B,$00,$00,$00,$00,$01,$50,$15                     ; $5C5C preserved bytes
        db      $00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$55,$50,$00,$00,$00,$00 ; $5C67
        db      $00,$00,$00,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$50,$15 ; $5C77
        db      $50,$14,$00,$00,$00,$00,$00,$00,$01,$4F,$C5,$4F,$C5,$00,$00,$00 ; $5C87
        db      $00,$00,$00,$01,$7F,$F1,$3F,$F5,$40,$00,$00,$00,$00,$00,$05,$FC ; $5C97
        db      $3D,$F0,$FD,$40,$00,$00,$00,$00,$00,$05,$F0,$0D,$C0,$3D,$50,$00 ; $5CA7
        db      $00,$00,$00,$00,$15,$F0,$0D,$C0,$3D,$54,$00,$00,$00,$00,$00,$54 ; $5CB7
        db      $70,$05,$40,$34,$54,$00,$00,$00,$00,$00,$54,$55,$50,$15,$54,$55 ; $5CC7
        db      $00,$00,$00,$00,$02,$54,$15,$40,$05,$50,$55,$00,$00,$00,$00,$01 ; $5CD7
        db      $54,$15,$60,$25,$50,$55,$40,$00,$00,$00,$05,$54,$55,$55,$55,$54 ; $5CE7
        db      $55,$40,$00,$00,$00,$06,$54,$66,$54,$56,$64,$55,$50,$00,$00,$00 ; $5CF7
        db      $1E,$54,$59,$94,$59,$94,$55,$50,$00,$00,$00,$19,$54,$15,$52,$15 ; $5D07
        db      $50,$55,$54,$00,$00,$00,$55,$54,$05,$4A,$85,$40,$55,$96,$00,$00 ; $5D17
        db      $00,$75,$54,$10,$1A,$90,$10,$15,$55,$00,$00,$00,$65,$54,$14,$05 ; $5D27
        db      $41,$50,$19,$95,$00,$00,$00,$55,$64,$55,$40,$15,$50,$19,$55,$40 ; $5D37
        db      $00,$00,$55,$64,$55,$55,$55,$50,$06,$95,$40,$00,$00,$15,$90,$55 ; $5D47
        db      $55,$55,$50,$07,$95,$40,$00,$00,$15,$50,$55,$55,$55,$50,$01,$69 ; $5D57
        db      $40,$00,$55,$45,$40,$5A,$55,$56,$50,$00,$15,$00,$01,$55,$50,$00 ; $5D67
        db      $54,$65,$59,$50,$05,$00,$00,$05,$95,$55,$50,$55,$19,$85,$50,$55 ; $5D77
        db      $55,$50,$07,$55,$55,$54,$55,$40,$15,$51,$55,$55,$54,$06,$55,$55 ; $5D87
        db      $54,$55,$58,$55,$51,$55,$55,$54,$05,$55,$55,$54,$55,$54,$55,$51 ; $5D97
        db      $55,$55,$54,$06,$95,$55,$54,$55,$54,$55,$51,$55,$55,$64,$07,$95 ; $5DA7
        db      $55,$54,$55,$54,$55,$51,$55,$55,$50,$01,$A5,$55,$58,$55,$54,$55 ; $5DB7
        db      $52,$5A,$55,$90,$00,$65,$56,$A4,$55,$54,$55,$51,$65,$55,$40,$00 ; $5DC7
        db      $15,$55,$A0,$55,$98,$59,$52,$A9,$59,$00,$00,$01,$55,$68,$5A,$54 ; $5DD7
        db      $16,$92,$95,$54,$00,$00,$00,$15,$58,$55,$54,$15,$52,$55,$50,$00 ; $5DE7
        db      $40,$00,$01,$50,$55,$50,$15,$50,$55,$40,$00,$15,$00,$55,$50,$55 ; $5DF7
        db      $50,$15,$50,$54,$00,$00,$00,$54,$44,$05,$55,$50,$15,$55,$15,$40 ; $5E07
        db      $00,$00,$00,$11,$14,$55,$40,$19,$55,$45,$50,$00,$00,$00,$00,$11 ; $5E17
        db      $46,$40,$05,$14,$44,$40,$00,$00,$00,$00,$05,$15,$00,$01,$45,$00 ; $5E27
        db      $00,$00,$15,$12,$0B,$29,$00,$00,$00,$00,$54,$00,$54,$00,$00,$00 ; $5E37
        db      $00,$00,$00,$00,$05,$55,$05,$55,$00,$00,$00,$00,$00,$00,$00,$05 ; $5E47
        db      $55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$15,$55,$55,$55,$50,$00 ; $5E57
        db      $00,$00,$00,$00,$00,$55,$51,$55,$15,$50,$00,$00,$00,$00,$00,$00 ; $5E67
        db      $55,$54,$54,$55,$54,$00,$00,$00,$00,$00,$01,$55,$41,$11,$05,$54 ; $5E77
        db      $00,$00,$00,$00,$00,$05,$43,$00,$44,$03,$05,$00,$00,$00,$00,$00 ; $5E87
        db      $15,$57,$00,$44,$03,$55,$00,$00,$00,$00,$00,$55,$45,$41,$DD,$05 ; $5E97
        db      $45,$40,$00,$00,$00,$01,$55,$41,$55,$01,$55,$05,$50,$00,$00,$00 ; $5EA7
        db      $07,$55,$41,$54,$00,$55,$05,$54,$00,$00,$00,$19,$55,$05,$56,$02 ; $5EB7
        db      $55,$45,$55,$00,$00,$01,$75,$54,$05,$95,$55,$65,$45,$55,$50,$00 ; $5EC7
        db      $1E,$55,$90,$06,$59,$66,$59,$41,$55,$54,$00,$19,$56,$50,$05,$95 ; $5ED7
        db      $A9,$65,$01,$65,$55,$00,$15,$69,$40,$01,$54,$A8,$54,$00,$79,$55 ; $5EE7
        db      $40,$05,$54,$00,$00,$01,$55,$01,$00,$17,$55,$40,$00,$00,$00,$01 ; $5EF7
        db      $54,$00,$55,$00,$05,$A5,$40,$00,$00,$00,$05,$55,$55,$55,$00,$00 ; $5F07
        db      $55,$00,$00,$00,$00,$05,$55,$55,$55,$00,$00,$00,$00,$00,$55,$40 ; $5F17
        db      $05,$55,$55,$55,$00,$00,$00,$00,$05,$55,$54,$05,$A5,$55,$65,$00 ; $5F27
        db      $15,$40,$00,$15,$55,$55,$05,$46,$55,$95,$01,$55,$54,$00,$59,$55 ; $5F37
        db      $55,$45,$51,$98,$55,$05,$55,$55,$00,$75,$55,$55,$45,$54,$01,$55 ; $5F47
        db      $15,$55,$55,$40,$65,$55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$55 ; $5F57
        db      $55,$55,$45,$55,$45,$55,$15,$55,$55,$40,$69,$55,$55,$45,$55,$45 ; $5F67
        db      $55,$15,$55,$56,$40,$79,$55,$55,$45,$55,$45,$55,$15,$55,$55,$00 ; $5F77
        db      $1A,$55,$55,$85,$55,$45,$55,$25,$A5,$59,$00,$06,$55,$6A,$45,$55 ; $5F87
        db      $45,$55,$16,$55,$54,$00,$01,$55,$5A,$05,$59,$85,$95,$2A,$95,$90 ; $5F97
        db      $00,$00,$15,$56,$85,$A5,$41,$69,$29,$55,$40,$00,$00,$01,$55,$85 ; $5FA7
        db      $55,$41,$55,$25,$55,$00,$00,$00,$00,$15,$05,$55,$01,$55,$05,$54 ; $5FB7
        db      $00,$00,$00,$05,$55,$05,$55,$01,$55,$05,$40,$00,$00,$00,$04,$40 ; $5FC7
        db      $55,$55,$01,$55,$51,$54,$00,$00,$00,$01,$11,$45,$54,$01,$95,$54 ; $5FD7
        db      $55,$00,$00,$00,$00,$01,$14,$64,$00,$51,$44,$44,$00,$00,$00,$00 ; $5FE7
        db      $00,$51,$50,$00,$14,$50,$00,$00,$00,$15,$12,$0B,$29,$00,$00,$00 ; $5FF7
        db      $00,$54,$00,$54,$00,$00,$00,$00,$00,$00,$00,$05,$55,$05,$55,$00 ; $6007
        db      $00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$40,$00,$00,$00,$00,$00 ; $6017
        db      $00,$15,$55,$55,$55,$50,$00,$00,$00,$00,$00,$00,$55,$01,$55,$01 ; $6027
        db      $50,$00,$00,$00,$00,$00,$00,$54,$FC,$54,$FC,$54,$00,$00,$00,$00 ; $6037
        db      $00,$01,$57,$C3,$13,$0F,$54,$00,$00,$00,$00,$00,$05,$43,$00,$CC ; $6047
        db      $03,$05,$00,$00,$00,$00,$00,$15,$57,$00,$CC,$03,$55,$00,$00,$00 ; $6057
        db      $00,$00,$55,$45,$41,$DD,$05,$45,$40,$00,$00,$00,$01,$55,$41,$55 ; $6067
        db      $01,$55,$05,$50,$00,$00,$00,$07,$55,$41,$54,$00,$55,$05,$54,$00 ; $6077
        db      $00,$00,$19,$55,$05,$56,$02,$55,$45,$55,$00,$00,$01,$75,$54,$05 ; $6087
        db      $95,$55,$65,$45,$55,$50,$00,$1E,$55,$90,$06,$59,$66,$59,$41,$55 ; $6097
        db      $54,$00,$19,$56,$50,$05,$95,$A9,$65,$01,$65,$55,$00,$15,$69,$40 ; $60A7
        db      $01,$54,$A8,$54,$00,$79,$55,$40,$05,$54,$00,$00,$01,$55,$01,$00 ; $60B7
        db      $17,$55,$40,$00,$00,$00,$01,$54,$00,$55,$00,$05,$A5,$40,$00,$00 ; $60C7
        db      $00,$05,$55,$55,$55,$00,$00,$55,$00,$00,$00,$00,$05,$55,$55,$55 ; $60D7
        db      $00,$00,$00,$00,$00,$55,$40,$05,$55,$55,$55,$00,$00,$00,$00,$05 ; $60E7
        db      $55,$54,$05,$A5,$55,$65,$00,$15,$40,$00,$15,$55,$55,$05,$46,$55 ; $60F7
        db      $95,$01,$55,$54,$00,$59,$55,$55,$45,$51,$98,$55,$05,$55,$55,$00 ; $6107
        db      $75,$55,$55,$45,$54,$01,$55,$15,$55,$55,$40,$65,$55,$55,$45,$55 ; $6117
        db      $45,$55,$15,$55,$55,$40,$55,$55,$55,$45,$55,$45,$55,$15,$55,$55 ; $6127
        db      $40,$69,$55,$55,$45,$55,$45,$55,$15,$55,$56,$40,$79,$55,$55,$45 ; $6137
        db      $55,$45,$55,$15,$55,$55,$00,$1A,$55,$55,$85,$55,$45,$55,$25,$A5 ; $6147
        db      $59,$00,$06,$55,$6A,$45,$55,$45,$55,$16,$55,$54,$00,$01,$55,$5A ; $6157
        db      $05,$59,$85,$95,$2A,$95,$90,$00,$00,$15,$56,$85,$A5,$41,$69,$29 ; $6167
        db      $55,$40,$01,$00,$01,$55,$85,$55,$41,$55,$25,$55,$00,$05,$00,$00 ; $6177
        db      $15,$05,$55,$01,$55,$05,$54,$01,$50,$00,$05,$55,$05,$55,$01,$55 ; $6187
        db      $05,$41,$54,$00,$00,$04,$40,$55,$55,$01,$55,$51,$54,$00,$00,$00 ; $6197
        db      $01,$11,$45,$54,$01,$95,$54,$55,$00,$00,$00,$00,$01,$14,$64,$00 ; $61A7
        db      $51,$44,$44,$00,$00,$00,$00,$00,$51,$50,$00,$14,$50,$00,$00,$00 ; $61B7
PPQ14_SHARED_PRESENT_THREAD:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_RETURN

        db      $00,$00,$90,$AB,$FF,$BF,$FF                                     ; $61D0 preserved bytes
        db      $00,$00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90 ; $61D7
        db      $55,$00,$BF,$FF,$00,$00,$00,$D0,$61,$DA,$61,$E4,$61,$0B,$06,$03 ; $61E7
        db      $08,$04,$00,$0B,$0B,$06,$1E,$77,$68,$69,$63,$68,$20,$64,$6F,$67 ; $61F7
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69 ; $6207
        db      $6D,$61,$67,$65,$3F,$17,$77,$68,$69,$63,$68,$20,$64,$6F,$67,$20 ; $6217
        db      $69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$3F,$06,$00,$81 ; $6227
        db      $0B,$54,$5A,$08,$00,$60,$06,$54,$5A,$05,$00,$60,$06,$54,$5A,$05 ; $6237
        db      $00,$60,$00,$37,$62,$FD,$61,$1C,$62                             ; $6247 preserved bytes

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

        db      $CF,$09,$01                                                     ; $6304 preserved bytes
        db      $34,$62,$B4,$1C,$12,$01,$4B,$DF,$1B,$E9,$19,$F3,$1D,$09,$01,$5C ; $6307
        db      $5C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$09,$01,$DB,$FF,$09,$01,$EC ; $6317
        db      $FF,$54,$1D,$0C,$1E,$4D,$5A,$12,$01,$14,$DF,$1B,$2C,$1A,$09,$01 ; $6327
        db      $39,$5E,$B4,$1C,$34,$1E,$50,$8C,$FD,$00                         ; $6337 preserved bytes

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
        db      $04                                                             ; $6373 action count
        dw      DOG_MIRROR_MATCH_SETUP_ACTION                                   ; $6374 setup action
        dw      DOG_MIRROR_MATCH_CORRECT_ACTION                                 ; $6376 correct answer
        dw      DOG_MIRROR_MATCH_SECOND_ACTION                                  ; $6378 second answer
        dw      DOG_MIRROR_MATCH_REMAINING_ACTION                               ; $637A remaining answer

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_01:
        db      $0A,$18,$05,$30                                                 ; $638A X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00                                             ; $638E row 00: ....................
        db      $00,$00,$00,$00,$00                                             ; $6393 row 01: ....................
        db      $00,$00,$03,$00,$33                                             ; $6398 row 02: ...........3.....3.3
        db      $00,$00,$03,$00,$0C                                             ; $639D row 03: ...........3......3.
        db      $00,$30,$33,$00,$03                                             ; $63A2 row 04: .....3...3.3.......3
        db      $00,$0C,$0C,$03,$0C                                             ; $63A7 row 05: ......3...3....3..3.
        db      $00,$03,$CC,$30,$CC                                             ; $63AC row 06: .......33.3..3..3.3.
        db      $00,$00,$3F,$30,$3C                                             ; $63B1 row 07: .........333.3...33.
        db      $00,$00,$00,$C0,$00                                             ; $63B6 row 08: ............3.......
        db      $00,$00,$00,$C3,$0C                                             ; $63BB row 09: ............3..3..3.
        db      $00,$00,$01,$50,$CD                                             ; $63C0 row 10: ...........111..3.31
        db      $05,$00,$00,$54,$31                                             ; $63C5 row 11: ..11........111..3.1
        db      $05,$40,$00,$04,$05                                             ; $63CA row 12: ..111.........1...11
        db      $00,$50,$00,$05,$54                                             ; $63CF row 13: ....11........11111.
        db      $00,$50,$01,$54,$50                                             ; $63D4 row 14: ....11.....1111.11..
        db      $00,$50,$05,$55,$50                                             ; $63D9 row 15: ....11....11111111..
        db      $00,$50,$05,$55,$50                                             ; $63DE row 16: ....11....11111111..
        db      $04,$51,$00,$05,$50                                             ; $63E3 row 17: ..1.11.1......1111..
        db      $14,$51,$40,$05,$40                                             ; $63E8 row 18: .11.11.11.....111...
        db      $00,$50,$50,$15,$40                                             ; $63ED row 19: ....11..11...1111...
        db      $00,$54,$51,$55,$00                                             ; $63F2 row 20: ....111.11.11111....
        db      $00,$14,$15,$55,$00                                             ; $63F7 row 21: .....11..1111111....
        db      $00,$15,$15,$54,$00                                             ; $63FC row 22: .....111.111111.....
        db      $00,$05,$55,$50,$00                                             ; $6401 row 23: ......11111111......
        db      $00,$05,$55,$50,$00                                             ; $6406 row 24: ......11111111......
        db      $00,$05,$55,$40,$00                                             ; $640B row 25: ......1111111.......
        db      $00,$05,$55,$40,$00                                             ; $6410 row 26: ......1111111.......
        db      $00,$01,$55,$40,$00                                             ; $6415 row 27: .......111111.......
        db      $00,$01,$55,$40,$00                                             ; $641A row 28: .......111111.......
        db      $00,$01,$55,$40,$00                                             ; $641F row 29: .......111111.......
        db      $00,$00,$55,$50,$00                                             ; $6424 row 30: ........111111......
        db      $00,$00,$55,$50,$00                                             ; $6429 row 31: ........111111......
        db      $00,$00,$55,$54,$00                                             ; $642E row 32: ........1111111.....
        db      $00,$00,$15,$54,$00                                             ; $6433 row 33: .........111111.....
        db      $00,$00,$15,$55,$50                                             ; $6438 row 34: .........111111111..
        db      $00,$00,$15,$15,$40                                             ; $643D row 35: .........111.1111...
        db      $00,$00,$14,$15,$00                                             ; $6442 row 36: .........11..111....
        db      $00,$00,$14,$15,$00                                             ; $6447 row 37: .........11..111....
        db      $00,$00,$14,$05,$00                                             ; $644C row 38: .........11...11....
        db      $00,$00,$15,$01,$40                                             ; $6451 row 39: .........111...11...
        db      $00,$00,$05,$01,$40                                             ; $6456 row 40: ..........11...11...
        db      $00,$00,$05,$01,$40                                             ; $645B row 41: ..........11...11...
        db      $00,$00,$05,$05,$40                                             ; $6460 row 42: ..........11..111...
        db      $00,$00,$14,$05,$00                                             ; $6465 row 43: .........11...11....
        db      $00,$00,$14,$05,$00                                             ; $646A row 44: .........11...11....
        db      $00,$00,$14,$05,$00                                             ; $646F row 45: .........11...11....
        db      $00,$00,$50,$14,$00                                             ; $6474 row 46: ........11...11.....
        db      $00,$00,$00,$00,$00                                             ; $6479 row 47: ....................
        db      $0A,$20,$07,$2B,$00,$00,$00,$03,$30,$00,$00,$00,$00,$0C         ; $647E preserved bytes
        db      $00,$C0,$00,$00,$00,$C0,$0C,$0C,$C0,$00,$00,$00,$F0,$CC,$03,$C0 ; $648C
        db      $00,$00,$00,$0C,$F0,$30,$C0,$00,$00,$00,$03,$30,$30,$C0,$00,$00 ; $649C
        db      $00,$03,$30,$3C,$C0,$00,$00,$00,$00,$FF,$C3,$00,$00,$00,$00,$00 ; $64AC
        db      $03,$03,$00,$00,$00,$00,$00,$15,$33,$10,$00,$00,$00,$00,$05,$0F ; $64BC
        db      $10,$00,$00,$00,$00,$00,$43,$50,$00,$00,$00,$00,$00,$55,$40,$00 ; $64CC
        db      $00,$00,$00,$15,$45,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00 ; $64DC
        db      $00,$55,$55,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00 ; $64EC
        db      $54,$00,$00,$00,$00,$00,$01,$54,$00,$00,$00,$00,$00,$05,$54,$00 ; $64FC
        db      $00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$55,$54,$00,$00,$00 ; $650C
        db      $01,$54,$55,$55,$00,$00,$00,$05,$55,$05,$55,$00,$00,$00,$14,$05 ; $651C
        db      $55,$55,$40,$00,$00,$50,$51,$55,$55,$40,$00,$00,$10,$50,$55,$55 ; $652C
        db      $50,$00,$00,$01,$40,$05,$55,$54,$00,$00,$00,$00,$00,$15,$55,$00 ; $653C
        db      $00,$00,$00,$00,$05,$55,$50,$00,$00,$00,$00,$01,$55,$55,$40,$00 ; $654C
        db      $00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$55,$54,$00,$00,$00,$00 ; $655C
        db      $00,$50,$54,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$54 ; $656C
        db      $15,$00,$00,$00,$00,$00,$14,$05,$00,$00,$00,$00,$00,$14,$05,$00 ; $657C
        db      $00,$00,$00,$00,$14,$15,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00 ; $658C
        db      $00,$00,$50,$14,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00,$00,$01 ; $659C
        db      $40,$50,$00,$0D,$23,$08,$26,$00,$00,$03,$30,$00,$00,$00,$00,$00 ; $65AC
        db      $0C,$00,$C0,$00,$00,$00,$00,$C0,$0C,$0C,$C0,$00,$00,$00,$00,$F0 ; $65BC
        db      $CC,$03,$C0,$00,$00,$00,$00,$0C,$F0,$30,$F0,$00,$00,$00,$00,$03 ; $65CC
        db      $30,$30,$C0,$00,$00,$00,$00,$03,$30,$3C,$C0,$00,$00,$00,$00,$00 ; $65DC
        db      $FF,$C3,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00,$00,$00,$00,$00 ; $65EC
        db      $15,$33,$10,$00,$00,$00,$00,$00,$05,$0F,$10,$00,$00,$00,$00,$00 ; $65FC
        db      $00,$43,$50,$00,$00,$00,$00,$00,$00,$55,$40,$00,$00,$00,$00,$00 ; $660C
        db      $15,$45,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00 ; $661C
        db      $55,$55,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00 ; $662C
        db      $00,$54,$00,$00,$00,$00,$00,$00,$01,$54,$00,$00,$00,$00,$00,$00 ; $663C
        db      $05,$54,$00,$00,$00,$00,$00,$00,$05,$54,$00,$00,$00,$00,$00,$00 ; $664C
        db      $15,$55,$00,$00,$00,$01,$50,$00,$15,$55,$55,$55,$55,$55,$40,$00 ; $665C
        db      $15,$55,$55,$55,$55,$54,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00 ; $666C
        db      $05,$55,$55,$55,$55,$55,$00,$00,$05,$55,$55,$55,$55,$55,$00,$00 ; $667C
        db      $14,$55,$55,$55,$55,$54,$00,$00,$54,$55,$55,$54,$15,$54,$00,$01 ; $668C
        db      $51,$50,$00,$00,$05,$15,$00,$01,$41,$40,$00,$00,$05,$05,$40,$00 ; $669C
        db      $45,$00,$00,$00,$01,$41,$50,$00,$15,$00,$00,$00,$01,$40,$50,$00 ; $66AC
        db      $14,$50,$00,$00,$05,$00,$50,$00,$51,$50,$00,$00,$14,$01,$40,$00 ; $66BC
        db      $50,$00,$00,$00,$50,$01,$40,$00,$50,$00,$00,$00,$50,$01,$40,$01 ; $66CC
        db      $40,$00,$00,$01,$40,$05,$00,$14,$19,$08,$26,$00,$00,$03,$30,$00 ; $66DC
        db      $00,$00,$00,$00,$0C,$00,$C0,$00,$00,$00,$00,$C0,$0C,$0C,$C0,$00 ; $66EC
        db      $00,$00,$00,$F0,$CC,$03,$C0,$00,$00,$00,$00,$0C,$F0,$30,$F0,$00 ; $66FC
        db      $00,$00,$00,$03,$30,$30,$C0,$00,$00,$00,$00,$03,$30,$3C,$C0,$00 ; $670C
        db      $00,$00,$00,$00,$FF,$C3,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00 ; $671C
        db      $00,$00,$00,$00,$15,$33,$10,$00,$00,$00,$00,$00,$05,$0F,$10,$00 ; $672C
        db      $00,$00,$00,$00,$00,$43,$50,$00,$00,$00,$00,$00,$00,$55,$40,$00 ; $673C
        db      $00,$00,$00,$00,$15,$45,$00,$00,$00,$00,$00,$00,$55,$55,$00,$00 ; $674C
        db      $00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00 ; $675C
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$01,$54,$00,$00 ; $676C
        db      $00,$00,$00,$00,$05,$54,$00,$00,$00,$01,$50,$00,$05,$54,$00,$00 ; $677C
        db      $05,$55,$40,$00,$15,$55,$00,$01,$55,$54,$00,$00,$15,$55,$55,$55 ; $678C
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55 ; $679C
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$00,$00,$15,$55,$55,$55 ; $67AC
        db      $55,$55,$00,$00,$15,$55,$55,$55,$55,$55,$40,$00,$15,$55,$55,$00 ; $67BC
        db      $05,$45,$50,$00,$55,$50,$00,$00,$00,$50,$50,$01,$51,$40,$00,$00 ; $67CC
        db      $00,$14,$50,$01,$45,$00,$00,$00,$00,$14,$50,$05,$14,$00,$00,$00 ; $67DC
        db      $00,$14,$50,$05,$14,$00,$00,$00,$00,$11,$40,$05,$14,$00,$00,$00 ; $67EC
        db      $00,$51,$40,$14,$50,$00,$00,$00,$01,$45,$00,$14,$50,$00,$00,$00 ; $67FC
        db      $05,$00,$00,$51,$40,$00,$00,$00,$00,$00,$00                     ; $680C preserved bytes
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 8 bytes/row = 32 pixels, 38 rows; 304 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_02:
        db      $19,$0F,$08,$26                                                 ; $6817 X reference, Y reference, source-byte width, height
        db      $00,$00,$03,$30,$00,$00,$00,$00                                 ; $681B row 00: ...........3.3..................
        db      $00,$0C,$00,$C0,$00,$00,$00,$00                                 ; $6823 row 01: ......3.....3...................
        db      $C0,$0C,$0C,$C0,$00,$00,$00,$00                                 ; $682B row 02: 3.....3...3.3...................
        db      $F0,$CC,$03,$C0,$00,$00,$00,$00                                 ; $6833 row 03: 33..3.3....33...................
        db      $0C,$F0,$30,$F0,$00,$00,$00,$00                                 ; $683B row 04: ..3.33...3..33..................
        db      $03,$30,$30,$C0,$00,$00,$00,$00                                 ; $6843 row 05: ...3.3...3..3...................
        db      $03,$30,$3C,$C0,$00,$00,$00,$00                                 ; $684B row 06: ...3.3...33.3...................
        db      $00,$FF,$C3,$00,$00,$00,$00,$00                                 ; $6853 row 07: ....33333..3....................
        db      $00,$03,$03,$00,$00,$00,$00,$00                                 ; $685B row 08: .......3...3....................
        db      $00,$15,$33,$10,$00,$00,$00,$00                                 ; $6863 row 09: .....111.3.3.1..................
        db      $00,$05,$0F,$10,$00,$00,$00,$00                                 ; $686B row 10: ......11..33.1..................
        db      $00,$00,$43,$50,$00,$00,$00,$00                                 ; $6873 row 11: ........1..311..................
        db      $00,$00,$55,$40,$00,$00,$00,$00                                 ; $687B row 12: ........11111...................
        db      $00,$15,$45,$00,$00,$00,$00,$00                                 ; $6883 row 13: .....1111.11....................
        db      $00,$55,$55,$00,$00,$00,$00,$00                                 ; $688B row 14: ....11111111....................
        db      $00,$55,$55,$00,$00,$00,$00,$00                                 ; $6893 row 15: ....11111111....................
        db      $00,$00,$54,$00,$00,$00,$00,$00                                 ; $689B row 16: ........111.....................
        db      $00,$00,$54,$00,$00,$00,$00,$00                                 ; $68A3 row 17: ........111.....................
        db      $00,$01,$54,$00,$00,$00,$00,$00                                 ; $68AB row 18: .......1111.....................
        db      $00,$05,$54,$00,$00,$00,$00,$00                                 ; $68B3 row 19: ......11111.....................
        db      $00,$05,$54,$00,$00,$00,$00,$00                                 ; $68BB row 20: ......11111.....................
        db      $00,$15,$55,$00,$00,$00,$01,$50                                 ; $68C3 row 21: .....1111111...............111..
        db      $00,$15,$55,$55,$55,$55,$55,$40                                 ; $68CB row 22: .....111111111111111111111111...
        db      $00,$15,$55,$55,$55,$55,$54,$00                                 ; $68D3 row 23: .....1111111111111111111111.....
        db      $00,$15,$55,$55,$55,$55,$55,$00                                 ; $68DB row 24: .....11111111111111111111111....
        db      $00,$05,$55,$55,$55,$55,$55,$00                                 ; $68E3 row 25: ......1111111111111111111111....
        db      $00,$05,$55,$55,$55,$55,$55,$00                                 ; $68EB row 26: ......1111111111111111111111....
        db      $00,$14,$55,$55,$55,$55,$54,$00                                 ; $68F3 row 27: .....11.1111111111111111111.....
        db      $00,$54,$55,$55,$54,$14,$54,$00                                 ; $68FB row 28: ....111.11111111111..11.111.....
        db      $01,$51,$50,$00,$00,$14,$15,$00                                 ; $6903 row 29: ...111.111...........11..111....
        db      $01,$41,$40,$00,$00,$15,$05,$40                                 ; $690B row 30: ...11..11............111..111...
        db      $00,$45,$00,$00,$00,$05,$01,$40                                 ; $6913 row 31: ....1.11..............11...11...
        db      $00,$15,$00,$00,$00,$05,$01,$40                                 ; $691B row 32: .....111..............11...11...
        db      $00,$14,$50,$00,$00,$05,$05,$40                                 ; $6923 row 33: .....11.11............11..111...
        db      $00,$51,$50,$00,$00,$14,$05,$00                                 ; $692B row 34: ....11.111...........11...11....
        db      $00,$50,$00,$00,$00,$14,$05,$00                                 ; $6933 row 35: ....11...............11...11....
        db      $00,$50,$00,$00,$00,$14,$05,$00                                 ; $693B row 36: ....11...............11...11....
        db      $01,$40,$00,$00,$00,$50,$14,$00                                 ; $6943 row 37: ...11...............11...11.....
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 38 rows; 342 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_03:
        db      $1F,$0F,$09,$26                                                 ; $694B X reference, Y reference, source-byte width, height
        db      $00,$00,$30,$00,$00,$00,$00,$00,$00                             ; $694F row 00: .........3..........................
        db      $00,$00,$30,$00,$00,$00,$00,$00,$00                             ; $6958 row 01: .........3..........................
        db      $00,$03,$F3,$00,$00,$00,$00,$00,$00                             ; $6961 row 02: .......333.3........................
        db      $30,$00,$3C,$00,$00,$00,$00,$00,$00                             ; $696A row 03: .3.......33.........................
        db      $0C,$00,$0C,$00,$00,$00,$00,$00,$00                             ; $6973 row 04: ..3.......3.........................
        db      $0F,$00,$CC,$00,$00,$00,$00,$00,$00                             ; $697C row 05: ..33....3.3.........................
        db      $C0,$F0,$3C,$C0,$00,$00,$00,$00,$00                             ; $6985 row 06: 3...33...33.3.......................
        db      $3C,$0C,$C3,$00,$00,$00,$00,$00,$00                             ; $698E row 07: .33...3.3..3........................
        db      $0F,$FF,$30,$C0,$00,$00,$00,$00,$00                             ; $6997 row 08: ..333333.3..3.......................
        db      $FC,$00,$5F,$C1,$50,$00,$00,$00,$00                             ; $69A0 row 09: 333.....11333..111..................
        db      $00,$00,$15,$75,$40,$00,$00,$00,$00                             ; $69A9 row 10: .........11113111...................
        db      $00,$00,$01,$55,$00,$00,$00,$00,$00                             ; $69B2 row 11: ...........11111....................
        db      $00,$00,$05,$55,$00,$00,$00,$00,$00                             ; $69BB row 12: ..........111111....................
        db      $00,$00,$04,$55,$00,$00,$00,$00,$00                             ; $69C4 row 13: ..........1.1111....................
        db      $00,$00,$15,$55,$00,$00,$00,$00,$00                             ; $69CD row 14: .........1111111....................
        db      $00,$00,$55,$55,$00,$00,$00,$00,$00                             ; $69D6 row 15: ........11111111....................
        db      $00,$00,$55,$15,$00,$00,$00,$00,$00                             ; $69DF row 16: ........1111.111....................
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00                             ; $69E8 row 17: .............111....................
        db      $00,$00,$00,$15,$00,$00,$00,$00,$00                             ; $69F1 row 18: .............111....................
        db      $00,$00,$00,$55,$00,$00,$00,$00,$00                             ; $69FA row 19: ............1111....................
        db      $00,$00,$00,$55,$40,$00,$00,$00,$04                             ; $6A03 row 20: ............11111.................1.
        db      $00,$00,$01,$55,$50,$00,$00,$00,$14                             ; $6A0C row 21: ...........1111111...............11.
        db      $00,$00,$01,$55,$55,$55,$55,$55,$50                             ; $6A15 row 22: ...........11111111111111111111111..
        db      $00,$00,$01,$55,$55,$55,$55,$55,$40                             ; $6A1E row 23: ...........1111111111111111111111...
        db      $00,$00,$01,$55,$55,$55,$55,$55,$50                             ; $6A27 row 24: ...........11111111111111111111111..
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50                             ; $6A30 row 25: ............1111111111111111111111..
        db      $00,$00,$00,$55,$55,$55,$55,$55,$50                             ; $6A39 row 26: ............1111111111111111111111..
        db      $00,$00,$01,$45,$55,$55,$55,$55,$40                             ; $6A42 row 27: ...........11.1111111111111111111...
        db      $00,$00,$05,$45,$55,$55,$41,$45,$40                             ; $6A4B row 28: ..........111.11111111111..11.111...
        db      $00,$00,$15,$15,$00,$00,$01,$41,$50                             ; $6A54 row 29: .........111.111...........11..111..
        db      $00,$00,$14,$14,$00,$00,$01,$50,$54                             ; $6A5D row 30: .........11..11............111..111.
        db      $00,$00,$04,$50,$00,$00,$00,$50,$14                             ; $6A66 row 31: ..........1.11..............11...11.
        db      $00,$00,$01,$50,$00,$00,$00,$50,$14                             ; $6A6F row 32: ...........111..............11...11.
        db      $00,$00,$01,$45,$00,$00,$00,$50,$54                             ; $6A78 row 33: ...........11.11............11..111.
        db      $00,$00,$05,$15,$00,$00,$01,$40,$50                             ; $6A81 row 34: ..........11.111...........11...11..
        db      $00,$00,$05,$00,$00,$00,$01,$40,$50                             ; $6A8A row 35: ..........11...............11...11..
        db      $00,$00,$05,$00,$00,$00,$01,$40,$50                             ; $6A93 row 36: ..........11...............11...11..
        db      $00,$00,$14,$00,$00,$00,$05,$01,$40                             ; $6A9C row 37: .........11...............11...11...
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 5 bytes/row = 20 pixels, 47 rows; 235 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_04:
        db      $0A,$18,$05,$2F                                                 ; $6AA5 X reference, Y reference, source-byte width, height
        db      $00,$00,$30,$00,$00                                             ; $6AA9 row 00: .........3..........
        db      $00,$00,$30,$00,$00                                             ; $6AAE row 01: .........3..........
        db      $00,$03,$F3,$00,$00                                             ; $6AB3 row 02: .......333.3........
        db      $30,$00,$3C,$00,$00                                             ; $6AB8 row 03: .3.......33.........
        db      $0C,$00,$0C,$00,$00                                             ; $6ABD row 04: ..3.......3.........
        db      $0F,$00,$CC,$00,$00                                             ; $6AC2 row 05: ..33....3.3.........
        db      $C0,$F0,$3C,$C0,$00                                             ; $6AC7 row 06: 3...33...33.3.......
        db      $3C,$0C,$C3,$00,$00                                             ; $6ACC row 07: .33...3.3..3........
        db      $0F,$FF,$30,$C0,$00                                             ; $6AD1 row 08: ..333333.3..3.......
        db      $FC,$00,$5F,$C1,$50                                             ; $6AD6 row 09: 333.....11333..111..
        db      $00,$00,$15,$75,$40                                             ; $6ADB row 10: .........11113111...
        db      $05,$00,$01,$55,$00                                             ; $6AE0 row 11: ..11.......11111....
        db      $05,$40,$05,$55,$00                                             ; $6AE5 row 12: ..111.....111111....
        db      $00,$50,$04,$55,$00                                             ; $6AEA row 13: ....11....1.1111....
        db      $00,$50,$15,$55,$00                                             ; $6AEF row 14: ....11...1111111....
        db      $00,$50,$55,$55,$00                                             ; $6AF4 row 15: ....11..11111111....
        db      $00,$50,$55,$15,$00                                             ; $6AF9 row 16: ....11..1111.111....
        db      $04,$50,$00,$15,$00                                             ; $6AFE row 17: ..1.11.......111....
        db      $14,$50,$00,$15,$00                                             ; $6B03 row 18: .11.11.......111....
        db      $00,$51,$40,$55,$00                                             ; $6B08 row 19: ....11.11...1111....
        db      $00,$54,$51,$55,$00                                             ; $6B0D row 20: ....111.11.11111....
        db      $00,$14,$15,$54,$00                                             ; $6B12 row 21: .....11..111111.....
        db      $00,$15,$15,$54,$00                                             ; $6B17 row 22: .....111.111111.....
        db      $00,$05,$55,$50,$00                                             ; $6B1C row 23: ......11111111......
        db      $00,$05,$55,$50,$00                                             ; $6B21 row 24: ......11111111......
        db      $00,$05,$55,$40,$00                                             ; $6B26 row 25: ......1111111.......
        db      $00,$05,$55,$40,$00                                             ; $6B2B row 26: ......1111111.......
        db      $00,$01,$55,$40,$00                                             ; $6B30 row 27: .......111111.......
        db      $00,$01,$55,$40,$00                                             ; $6B35 row 28: .......111111.......
        db      $00,$01,$55,$40,$00                                             ; $6B3A row 29: .......111111.......
        db      $00,$00,$55,$50,$00                                             ; $6B3F row 30: ........111111......
        db      $00,$00,$55,$50,$00                                             ; $6B44 row 31: ........111111......
        db      $00,$00,$55,$54,$00                                             ; $6B49 row 32: ........1111111.....
        db      $00,$00,$15,$54,$00                                             ; $6B4E row 33: .........111111.....
        db      $00,$00,$15,$55,$00                                             ; $6B53 row 34: .........1111111....
        db      $00,$00,$15,$15,$40                                             ; $6B58 row 35: .........111.1111...
        db      $00,$00,$14,$15,$50                                             ; $6B5D row 36: .........11..11111..
        db      $00,$00,$14,$15,$00                                             ; $6B62 row 37: .........11..111....
        db      $00,$00,$14,$05,$00                                             ; $6B67 row 38: .........11...11....
        db      $00,$00,$15,$01,$40                                             ; $6B6C row 39: .........111...11...
        db      $00,$00,$05,$01,$40                                             ; $6B71 row 40: ..........11...11...
        db      $00,$00,$05,$01,$40                                             ; $6B76 row 41: ..........11...11...
        db      $00,$00,$05,$05,$40                                             ; $6B7B row 42: ..........11..111...
        db      $00,$00,$14,$05,$00                                             ; $6B80 row 43: .........11...11....
        db      $00,$00,$14,$05,$00                                             ; $6B85 row 44: .........11...11....
        db      $00,$00,$14,$05,$00                                             ; $6B8A row 45: .........11...11....
        db      $00,$00,$50,$14,$00                                             ; $6B8F row 46: ........11...11.....
; -----------------------------------------------------------------------------
; DEER_MIRROR_MATCH native 2-bpp image
; 7 bytes/row = 28 pixels, 43 rows; 301 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
DEER_MIRROR_MATCH_IMG_05:
        db      $0C,$23,$07,$2B                                                 ; $6B94 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$08,$00,$00,$00                                     ; $6B98 row 00: ..............2.............
        db      $00,$00,$00,$28,$00,$00,$00                                     ; $6B9F row 01: .............22.............
        db      $00,$00,$00,$3A,$00,$00,$00                                     ; $6BA6 row 02: .............322............
        db      $00,$00,$00,$E8,$80,$00,$00                                     ; $6BAD row 03: ............322.2...........
        db      $00,$00,$02,$88,$00,$00,$00                                     ; $6BB4 row 04: ...........22.2.............
        db      $00,$00,$08,$0A,$00,$00,$00                                     ; $6BBB row 05: ..........2...22............
        db      $00,$00,$00,$80,$80,$00,$00                                     ; $6BC2 row 06: ............2...2...........
        db      $00,$00,$02,$28,$00,$00,$00                                     ; $6BC9 row 07: ...........2.22.............
        db      $00,$00,$0E,$A8,$B0,$00,$00                                     ; $6BD0 row 08: ..........32222.23..........
        db      $00,$00,$A0,$28,$8C,$00,$00                                     ; $6BD7 row 09: ........22...22.2.3.........
        db      $00,$00,$02,$20,$A2,$00,$00                                     ; $6BDE row 10: ...........2.2..22.2........
        db      $00,$00,$20,$A2,$20,$00,$00                                     ; $6BE5 row 11: .........2..22.2.2..........
        db      $00,$03,$EA,$22,$8A,$00,$00                                     ; $6BEC row 12: .......33222.2.22.22........
        db      $00,$03,$88,$2A,$28,$C0,$00                                     ; $6BF3 row 13: .......32.2..222.22.3.......
        db      $00,$2C,$20,$A2,$82,$B0,$00                                     ; $6BFA row 14: .....23..2..22.22..223......
        db      $00,$02,$28,$2A,$88,$A0,$00                                     ; $6C01 row 15: .......2.22..2222.2.22......
        db      $00,$28,$22,$00,$08,$20,$00                                     ; $6C08 row 16: .....22..2.2......2..2......
        db      $00,$80,$BA,$2A,$88,$00,$00                                     ; $6C0F row 17: ....2...2322.2222.2.........
        db      $00,$82,$A2,$20,$82,$C0,$00                                     ; $6C16 row 18: ....2..222.2.2..2..23.......
        db      $00,$0F,$82,$82,$8A,$F8,$00                                     ; $6C1D row 19: ......332..22..22.22332.....
        db      $00,$38,$2A,$A2,$2A,$8B,$00                                     ; $6C24 row 20: .....32..22222.2.2222.23....
        db      $00,$20,$AA,$08,$AF,$82,$80                                     ; $6C2B row 21: .....2..2222..2.22332..22...
        db      $02,$02,$BC,$20,$8B,$F0,$00                                     ; $6C32 row 22: ...2...2233..2..2.2333......
        db      $00,$2E,$F2,$02,$A0,$A0,$00                                     ; $6C39 row 23: .....23233.2...222..22......
        db      $03,$EA,$B8,$88,$28,$0A,$00                                     ; $6C40 row 24: ...33222232.2.2..22...22....
        db      $0E,$0A,$A2,$A0,$8A,$F0,$00                                     ; $6C47 row 25: ..32..2222.222..2.2233......
        db      $28,$3A,$08,$88,$2A,$B0,$00                                     ; $6C4E row 26: .22..322..2.2.2..22223......
        db      $00,$EA,$28,$8B,$E8,$2C,$00                                     ; $6C55 row 27: ....3222.22.2.23322..23.....
        db      $02,$20,$AE,$AA,$A3,$C8,$80                                     ; $6C5C row 28: ...2.2..2232222222.33.2.2...
        db      $08,$0A,$F2,$88,$02,$80,$00                                     ; $6C63 row 29: ..2...2233.22.2....22.......
        db      $20,$FA,$A0,$8A,$A0,$B0,$00                                     ; $6C6A row 30: .2..332222..2.2222..23......
        db      $03,$A0,$AA,$80,$A8,$2C,$00                                     ; $6C71 row 31: ...322..22222...222..23.....
        db      $0A,$00,$22,$A8,$28,$0F,$80                                     ; $6C78 row 32: ..22.....2.2222..22...332...
        db      $02,$28,$08,$A0,$23,$82,$00                                     ; $6C7F row 33: ...2.22...2.22...2.32..2....
        db      $80,$20,$AA,$8A,$82,$C0,$80                                     ; $6C86 row 34: 2....2..22222.222..23...2...
        db      $02,$02,$20,$AA,$80,$B8,$00                                     ; $6C8D row 35: ...2...2.2..22222...232.....
        db      $0A,$08,$00,$A2,$A0,$80,$00                                     ; $6C94 row 36: ..22..2.....22.222..2.......
        db      $28,$0A,$00,$A0,$20,$28,$80                                     ; $6C9B row 37: .22...22....22...2...22.2...
        db      $00,$00,$02,$A0,$00,$00,$A0                                     ; $6CA2 row 38: ...........222..........22..
        db      $00,$00,$0A,$A0,$00,$00,$00                                     ; $6CA9 row 39: ..........2222..............
        db      $00,$00,$02,$A8,$00,$00,$00                                     ; $6CB0 row 40: ...........2222.............
        db      $00,$00,$0A,$02,$00,$00,$00                                     ; $6CB7 row 41: ..........22...2............
        db      $00,$00,$20,$00,$00,$00,$00                                     ; $6CBE row 42: .........2..................
        db      $80,$40,$60,$30,$FF,$80,$28                                     ; $6CC5 preserved bytes
        db      $40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30 ; $6CCC
        db      $40,$30                                                         ; $6CDC preserved bytes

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

        db      $00,$00,$90,$8A                                                 ; $6F48 preserved bytes
        db      $00,$FA,$FF,$00,$06,$00,$00,$8B,$E4,$FF,$08,$00,$40,$FC,$08,$01 ; $6F4C
        db      $00,$00,$80,$E8,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$71,$F0,$FF ; $6F5C
        db      $FA,$FF,$60,$FC,$A0,$FE,$00,$00,$73,$F4,$FF,$FC,$FF,$50,$FC,$C8 ; $6F6C
        db      $FE,$00,$00,$80,$F0,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$88,$E7 ; $6F7C
        db      $FF,$05,$00,$30,$FC,$C0,$00,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$00 ; $6F8C
        db      $00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90,$50 ; $6F9C
        db      $00,$BA,$FF,$00,$00,$00,$94,$6F,$9E,$6F,$A8,$6F,$0D,$03,$00,$00 ; $6FAC
        db      $08,$00,$0E,$0D,$00,$1F,$77,$68,$69,$63,$68,$20,$64,$65,$65,$72 ; $6FBC
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69 ; $6FCC
        db      $6D,$61,$67,$65,$3F,$1A,$77,$68,$69,$63,$68,$20,$64,$65,$65,$72 ; $6FDC
        db      $20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F ; $6FEC
        db      $05,$00,$81,$05,$8A,$63,$05,$7E,$64,$03,$AF,$65,$03,$E3,$66,$05 ; $6FFC
        db      $17,$68,$00,$FF,$6F,$02,$00,$81,$05,$4B,$69,$05,$17,$68,$00,$14 ; $700C
        db      $70,$02,$00,$81,$05,$A5,$6A,$05,$8A,$63,$00,$20,$70,$17,$68,$8A ; $701C
        db      $63,$17,$68,$8A,$63,$4B,$69,$A5,$6A,$17,$68,$8A,$63,$17,$68,$8A ; $702C
        db      $63,$4B,$69,$A5,$6A,$11,$70,$1D,$70,$11,$70,$1D,$70,$C1,$6F,$C1 ; $703C
        db      $6F,$E1,$6F,$E1,$6F                                             ; $704C preserved bytes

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
        db      $04                                                             ; $71C5 action count
        dw      DEER_MIRROR_MATCH_SETUP_ACTION                                  ; $71C6 setup action
        dw      DEER_MIRROR_MATCH_CORRECT_ACTION                                ; $71C8 correct answer
        dw      DEER_MIRROR_MATCH_SECOND_ACTION                                 ; $71CA second answer
        dw      DEER_MIRROR_MATCH_REMAINING_ACTION                              ; $71CC remaining answer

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
        db      $02                                                             ; $71EF initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT                               ; $71F0 entry 0
        dw      DEER_MIRROR_MATCH_V0_1_T0_INIT                                  ; $71F2 entry 1

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02                                                             ; $71F4 initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT                           ; $71F5 entry 0
        dw      DEER_MIRROR_MATCH_V2_3_T1_INIT                                  ; $71F7 entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02                                                             ; $71F9 initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT                               ; $71FA entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T2_6_INIT                             ; $71FC entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $02                                                             ; $71FE initializer count
        dw      VISUAL_ANALOGY_VFIXED_T3_7_INIT                                 ; $71FF entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT                           ; $7201 entry 1

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $01                                                             ; $7203 initializer count
        dw      DOG_MIRROR_MATCH_V0_1_T0_2_4_INIT                               ; $7204 entry 0

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $01                                                             ; $7206 initializer count
        dw      VISUAL_ANALOGY_VFIXED_T5_INIT                                   ; $7207 entry 0

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01                                                             ; $7209 initializer count
        dw      VISUAL_PROGRESSION_VFIXED_T2_6_INIT                             ; $720A entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02                                                             ; $720C initializer count
        dw      VISUAL_ANALOGY_VFIXED_T3_7_INIT                                 ; $720D entry 0
        dw      VISUAL_PROGRESSION_VFIXED_T1_3_7_INIT                           ; $720F entry 1

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7211 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7213 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7215 tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7217 tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7219 tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $721B tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $721D tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $721F tier 7
        db      $80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00 ; $7221
        db      $BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF ; $7231
        db      $80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$AA ; $7241
        db      $AA,$AA,$AA,$AA,$AA,$80,$0C,$0C,$07,$19,$AA,$AA,$AA,$AA,$AA,$AA ; $7251
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $7261
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $7271
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80 ; $7281
        db      $00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80 ; $7291
        db      $80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00 ; $72A1
        db      $80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00 ; $72B1
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA ; $72C1
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $72D1
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $72E1
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80 ; $72F1
        db      $00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$FB,$0B,$02,$17,$FC,$FC,$FC ; $7301
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC ; $7311
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC ; $7321
        db      $FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC                     ; $7331
; Complete byte-identical image record: PPQ5:$733C (NUMBER_PROGRESSION_IMG_05).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_733C:
        db      $FA,$0A,$02,$15                                                 ; $733C X reference, Y reference, source-byte width, height
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00 ; $7340
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00 ; $7350
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$C0,$C0                         ; $7360
REPLICATED_IMAGE_733C_END:
        db      $03,$0B,$04,$17,$00,$00,$FC                                     ; $736A
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC ; $7371
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$FC,$FC,$00 ; $7381
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC,$FC,$00 ; $7391
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$FC ; $73A1
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$00,$FC ; $73B1
        db      $FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC                             ; $73C1
; Complete byte-identical image record: PPQ5:$73CA (NUMBER_PROGRESSION_IMG_06).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_73CA:
        db      $02,$0A,$04,$15                                                 ; $73CA X reference, Y reference, source-byte width, height
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $73CE
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $73DE
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $73EE
        db      $C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $73FE
        db      $00,$00,$C0,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $740E
        db      $00,$00,$C0,$C0                                                 ; $741E
REPLICATED_IMAGE_73CA_END:
; Complete byte-identical image record: PPQ5:$7422 (NUMBER_PROGRESSION_IMG_07).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7422:
        db      $0C,$0C,$07,$19                                                 ; $7422 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00 ; $7426
        db      $80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00 ; $7436
        db      $BF,$FF,$80,$80,$00,$80,$00,$BF,$FF,$80,$80,$00,$80,$00,$BF,$FF ; $7446
        db      $80,$80,$00,$80,$00,$BF,$FF,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80 ; $7456
        db      $00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF ; $7466
        db      $FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80 ; $7476
        db      $00,$80,$80,$00,$BF,$FF,$80,$00,$80,$80,$00,$BF,$FF,$80,$00,$80 ; $7486
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF ; $7496
        db      $80,$00,$80,$00,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF,$80,$00 ; $74A6
        db      $80,$00,$80,$BF,$FF,$80,$00,$80,$00,$80,$BF,$FF,$80,$00,$80,$00 ; $74B6
        db      $80,$BF,$FF,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80     ; $74C6
REPLICATED_IMAGE_7422_END:
        db      $0C,$0C,$07,$19,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80                 ; $74D5
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $74E1
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80 ; $74F1
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80 ; $7501
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF ; $7511
        db      $BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF ; $7521
        db      $BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF ; $7531
        db      $80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80 ; $7541
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $7551
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80 ; $7561
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80 ; $7571
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7581
; Complete byte-identical image record: PPQ5:$7594 (NUMBER_PROGRESSION_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7588:
        db      $0E,$00,$08,$01                                                 ; $7588 X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70                                 ; $758C
REPLICATED_IMAGE_7588_END:
; Complete byte-identical image record: PPQ5:$7594 (NUMBER_PROGRESSION_IMG_08).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_7594:
        db      $0E,$00,$08,$01                                                 ; $7594 X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70                                 ; $7598
REPLICATED_IMAGE_7594_END:
        db      $7E
        db      $00,$5E,$00,$5E,$00,$7E,$00,$66,$00,$BD,$00,$BD,$00,$66,$00,$3E ; $75A1
        db      $00,$2E,$00,$2E,$00,$3E,$00,$CF,$2A,$01,$09,$01,$6D,$FD,$EF,$2B ; $75B1
        db      $09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$3F,$05,$12,$01,$00,$09 ; $75C1
        db      $01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80,$00,$09,$01 ; $75D1
        db      $80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01,$0F,$2E,$2B ; $75E1
        db      $09,$01,$F6,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09,$01,$F6,$F2 ; $75F1
        db      $53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F6,$F2,$53,$01,$1A,$01 ; $7601
        db      $B0,$75,$53,$01,$71,$2B,$09,$01,$F5,$F2,$53,$01,$30,$01,$CF,$01 ; $7611
        db      $EA,$03,$2D,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09,$01,$F5,$F2 ; $7621
        db      $53,$01,$12,$01,$03,$CF,$01,$EA,$03,$45,$76,$12,$01,$00,$09,$01 ; $7631
        db      $FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F6,$F2,$36,$01,$49 ; $7641
        db      $05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$E9,$75,$09,$01,$F6,$F2 ; $7651
        db      $3F,$05,$09,$01,$F5,$F2,$36,$01,$49,$05,$53,$01,$12,$01,$03,$1C ; $7661
        db      $02,$EA,$03,$E9,$75,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$3D,$FD ; $7671
        db      $EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F4,$F2,$3F,$05,$12,$01 ; $7681
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12,$01,$00,$09,$01 ; $7691
        db      $FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80,$00,$09,$01,$80 ; $76A1
        db      $00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01,$0F,$2E,$2B,$09 ; $76B1
        db      $01,$F3,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09,$01,$F3,$F2,$53 ; $76C1
        db      $01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F3,$F2,$53,$01,$1A,$01,$B0 ; $76D1
        db      $75,$53,$01,$71,$2B,$09,$01,$F4,$F2,$53,$01,$30,$01,$CF,$01,$EA ; $76E1
        db      $03,$FC,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09,$01,$F4,$F2,$53 ; $76F1
        db      $01,$12,$01,$03,$CF,$01,$EA,$03,$14,$77,$12,$01,$00,$09,$01,$FF ; $7701
        db      $00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F3,$F2,$36,$01,$49,$05 ; $7711
        db      $53,$01,$12,$01,$07,$1C,$02,$EA,$03,$B8,$76,$09,$01,$F3,$F2,$3F ; $7721
        db      $05,$09,$01,$F4,$F2,$36,$01,$49,$05,$53,$01,$12,$01,$03,$1C,$02 ; $7731
        db      $EA,$03,$B8,$76,$8C,$2B,$FD,$00,$CF,$B8,$75,$7A,$76,$FD,$00,$00 ; $7741
        db      $00,$90,$B0,$FF,$0A,$00,$40,$02,$00,$00,$00,$C8,$00,$00,$00,$B0 ; $7751
        db      $04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00,$50,$FB,$00,$00 ; $7761
        db      $00,$90,$B0,$FF,$E2,$FF,$00,$04,$00,$00,$00,$28,$00,$00,$00,$B0 ; $7771
        db      $04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00,$50,$FB,$00,$00 ; $7781
        db      $00,$A0,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$C0,$00,$00,$28,$00 ; $7791
        db      $00,$00,$B0,$04,$00,$00,$00,$90,$B0,$FF,$BA,$FF,$40,$02,$00,$00 ; $77A1
        db      $00,$C8,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$00,$00,$00,$28,$00 ; $77B1
        db      $00,$00,$B0,$04,$00,$50,$77,$70,$77,$A6,$77,$22,$77,$68,$61,$74 ; $77C1
        db      $20,$69,$73,$20,$6E,$65,$78,$74,$20,$69,$6E,$20,$74,$68,$69,$73 ; $77D1
        db      $20,$70,$72,$6F,$67,$72,$65,$73,$73,$69,$6F,$6E,$3F,$20,$CF,$99 ; $77E1
        db      $15,$09,$01,$A6,$FF,$12,$01,$17,$09,$01,$CC,$77,$09,$01,$C6,$77 ; $77F1
        db      $12,$01,$08,$32,$1B,$25,$01,$1A,$43,$4C,$01,$37,$8C,$12,$01,$0A ; $7801
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$8B,$6F,$F2,$2C,$12,$01,$41,$09 ; $7811
        db      $01,$E2,$FF,$54,$1D,$09,$01,$3E,$70,$F2,$2C,$09,$01,$78,$00,$09 ; $7821
        db      $01,$C9,$FF,$54,$1D,$09,$01,$94,$75,$F2,$2C,$02,$23,$F7,$15,$50 ; $7831
        db      $8C,$FD,$00,$03,$00,$81,$12,$8B,$6F,$0F,$3E,$70,$23,$22,$74,$00 ; $7841
        db      $47,$78,$CF,$99,$15,$4F,$8B,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C ; $7851
        db      $09,$01,$22,$74,$F2,$2C,$02,$23,$F7,$15,$09,$01,$22,$74,$B4,$1C ; $7861
        db      $E7,$15,$F3,$1D,$37,$23,$09,$01,$CF,$43,$BB,$22,$F7,$15,$A8,$1E ; $7871
        db      $09,$01,$E8,$F6,$3A,$05,$09,$01,$E7,$F6,$3A,$05,$E0,$1D,$12,$01 ; $7881
        db      $0A,$09,$01,$E2,$FF,$54,$1D,$09,$01,$8B,$6F,$F2,$2C,$12,$01,$41 ; $7891
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$3E,$70,$F2,$2C,$09,$01,$78,$00 ; $78A1
        db      $09,$01,$E2,$FF,$54,$1D,$09,$01,$22,$74,$F2,$2C,$09,$01,$C9,$FF ; $78B1
        db      $3C,$1D,$09,$01,$94,$75,$F2,$2C,$12,$01,$41,$09,$01,$E2,$FF,$54 ; $78C1
        db      $1D,$21,$1F,$12,$01,$40,$5C,$1E,$09,$01,$44,$78,$B4,$1C,$14,$1F ; $78D1
        db      $12,$01,$3C,$DF,$1B,$E9,$19,$93,$2C,$50,$8C,$FD,$00,$03,$00,$81 ; $78E1
        db      $07,$57,$72,$07,$0A,$73,$07,$3C,$73,$00,$F1,$78,$CF,$99,$15,$7B ; $78F1
        db      $8B,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C,$09,$01,$F1,$70,$F2,$2C ; $7901
        db      $02,$23,$F7,$15,$F3,$1D,$37,$23,$12,$01,$32,$DF,$1B,$2C,$1A,$E0 ; $7911
        db      $1D,$09,$01,$EE,$78,$B4,$1C,$6C,$86,$12,$01,$14,$DF,$1B,$E9,$19 ; $7921
        db      $09,$01,$3C,$73,$F2,$2C,$12,$01,$0A,$DF,$1B,$E9,$19,$50,$8C,$FD ; $7931
        db      $00,$03,$00,$81,$07,$57,$72,$07,$6A,$73,$07,$CA,$73,$00,$45,$79 ; $7941
        db      $CF,$99,$15,$12,$8C,$09,$01,$D8,$FF,$12,$01,$0A,$61,$8C,$09,$01 ; $7951
        db      $A4,$71,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$12,$01,$32,$DF ; $7961
        db      $1B,$2C,$1A,$E0,$1D,$09,$01,$42,$79,$B4,$1C,$6C,$86,$12,$01,$14 ; $7971
        db      $DF,$1B,$E9,$19,$09,$01,$CA,$73,$F2,$2C,$12,$01,$0A,$DF,$1B,$2C ; $7981
        db      $1A,$50,$8C,$FD,$00,$04,$EF,$77,$53,$78,$FD,$78,$51,$79,$CF,$09 ; $7991
        db      $01,$96,$79,$FD,$00                                             ; $79A1
; Complete byte-identical image record: PPQ5:$79A6 (IMAGE_MIRROR_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_79A6:
        db      $1A,$11,$0D,$23                                                 ; $79A6 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00 ; $79AA
        db      $00,$00,$00,$00,$00,$00,$28,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $79BA
        db      $00,$00,$02,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A ; $79CA
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00 ; $79DA
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00,$00,$00 ; $79EA
        db      $00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $79FA
        db      $00,$00,$AA,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$AA ; $7A0A
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00 ; $7A1A
        db      $00,$00,$00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$01 ; $7A2A
        db      $55,$40,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$05,$55,$50,$00 ; $7A3A
        db      $00,$02,$AA,$00,$00,$00,$00,$00,$00,$14,$00,$14,$00,$00,$0A,$A8 ; $7A4A
        db      $00,$00,$00,$00,$00,$00,$50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00 ; $7A5A
        db      $00,$00,$00,$50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00 ; $7A6A
        db      $50,$00,$05,$40,$02,$AA,$00,$00,$00,$00,$00,$00,$00,$50,$00,$05 ; $7A7A
        db      $56,$8A,$A8,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$14,$00,$15,$5A,$2A,$A2 ; $7A8A
        db      $AA,$AA,$AA,$AA,$AA,$AA,$00,$05,$55,$55,$58,$82,$8A,$AA,$AA,$AA ; $7A9A
        db      $AA,$AA,$80,$00,$01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00 ; $7AAA
        db      $00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7ABA
        db      $00,$05,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$50 ; $7ACA
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$14,$00,$00,$00 ; $7ADA
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00 ; $7AEA
        db      $00,$00,$00,$00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7AFA
        db      $00,$14,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00 ; $7B0A
        db      $05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$05,$00,$00 ; $7B1A
        db      $00,$00,$00,$00,$00,$00,$00,$01,$40,$00,$14,$00,$00,$00,$00,$00 ; $7B2A
        db      $00,$00,$00,$00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B3A
        db      $00,$01,$50,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55 ; $7B4A
        db      $55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00 ; $7B5A
        db      $00,$00,$00,$00,$00,$00,$00                                     ; $7B6A
REPLICATED_IMAGE_79A6_END:
        db      $1A,$07,$0E,$13,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B71
        db      $00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B81
        db      $01,$40,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00 ; $7B91
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$50 ; $7BA1
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$54,$00,$00 ; $7BB1
        db      $00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$55,$6A,$AA,$AA,$AA ; $7BC1
        db      $AA,$AA,$AA,$A8,$00,$00,$01,$40,$01,$55,$AA,$AA,$AA,$AA,$AA,$AA ; $7BD1
        db      $AA,$AA,$A0,$00,$00,$55,$55,$56,$A8,$2A,$AA,$AA,$AA,$AA,$AA,$AA ; $7BE1
        db      $AA,$00,$00,$15,$54,$01,$A8,$28,$00,$00,$00,$00,$00,$00,$00,$00 ; $7BF1
        db      $05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$15,$55 ; $7C01
        db      $55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00 ; $7C11
        db      $54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00 ; $7C21
        db      $00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00,$00,$00 ; $7C31
        db      $00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$50,$00,$00,$00,$00,$00 ; $7C41
        db      $00,$00,$00,$00,$05,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00 ; $7C51
        db      $00,$00,$01,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C61
        db      $00,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C71
        db      $90,$B0,$FF,$03,$00,$80,$03,$00,$00,$FE,$7D,$00,$06,$00,$78,$05 ; $7C81
        db      $40,$00,$0A,$00,$69,$D4,$FF,$E4,$FF,$98,$F9,$F0,$FB,$00,$00,$12 ; $7C91
        db      $3B,$00,$E5,$FF,$38,$08,$20,$FC,$00,$00,$00,$90,$CE,$FF,$DB,$FF ; $7CA1
        db      $C0,$03,$00,$00,$F6,$54,$00,$15,$00,$48,$05,$50,$01,$0A,$00,$67 ; $7CB1
        db      $D9,$FF,$E5,$FF,$30,$FC,$50,$FD,$00,$00,$03,$3F,$00,$FC,$FF,$70 ; $7CC1
        db      $05,$9C,$FF,$00,$00,$00,$90,$B0,$FF,$B3,$FF,$80,$03,$00,$00,$FF ; $7CD1
        db      $7E,$00,$01,$00,$78,$05,$20,$00,$0A,$00,$96,$D4,$FF,$1B,$00,$84 ; $7CE1
        db      $FB,$B0,$02,$00,$00,$FE,$38,$00,$02,$00,$04,$06,$4C,$00,$00,$7F ; $7CF1
        db      $7C,$AA,$7C,$D5,$7C,$02,$00,$81,$06,$A6,$79,$04,$71,$7B,$00,$09 ; $7D01
        db      $7D,$0F,$07,$00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69,$63,$68 ; $7D11
        db      $20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72,$20,$69 ; $7D21
        db      $6D,$61,$67,$65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74 ; $7D31
        db      $68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F,$1B,$7D,$36,$7D,$1B ; $7D41
        db      $7D,$36,$7D,$00,$40,$40,$00,$CF,$99,$15,$09,$01,$B0,$FF,$12,$01 ; $7D51
        db      $17,$F7,$2C,$25,$01,$4C,$7D,$4C,$01,$09,$01,$00,$7D,$09,$01,$12 ; $7D61
        db      $7D,$37,$8C,$F7,$2C,$1A,$01,$54,$7D,$53,$01,$03,$1F,$A8,$1E,$12 ; $7D71
        db      $01,$5C,$09,$01,$F3,$FF,$54,$1D,$09,$01,$06,$7D,$B4,$1C,$12,$01 ; $7D81
        db      $02,$2F,$1F,$12,$01,$28,$DF,$1B,$E9,$19,$02,$23,$F7,$15,$50,$8C ; $7D91
        db      $FD,$00,$CF,$99,$15,$4F,$8B,$09,$01,$C9,$FF,$12,$01,$05,$61,$8C ; $7DA1
        db      $F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$BE,$7D,$CF,$1E,$09,$01,$A6 ; $7DB1
        db      $79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$E0,$1D,$12,$01,$14 ; $7DC1
        db      $DF,$1B,$2C,$1A,$09,$01,$06,$7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9 ; $7DD1
        db      $19,$12,$01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$CF,$99,$15,$7B ; $7DE1
        db      $8B,$09,$01,$C9,$FF,$12,$01,$05,$61,$8C,$F7,$2C,$30,$01,$1C,$02 ; $7DF1
        db      $EA,$03,$0B,$7E,$E9,$1E,$E2,$03,$0D,$7E,$C2,$1E,$09,$01,$A6,$79 ; $7E01
        db      $F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54 ; $7E11
        db      $1D,$0C,$1E,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$09,$01,$C9,$FF ; $7E21
        db      $12,$01,$05,$61,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA,$03,$47,$7E ; $7E31
        db      $E9,$1E,$E2,$03,$49,$7E,$C2,$1E,$09,$01,$A6,$79,$F2,$2C,$02,$23 ; $7E41
        db      $F7,$15,$F3,$1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12 ; $7E51
        db      $01,$0F,$DF,$1B,$2C,$1A,$50,$8C,$FD,$00,$04,$58,$7D,$A3,$7D,$ED ; $7E61
        db      $7D,$28,$7E,$CF,$12,$01,$04,$32,$1B,$2B,$8B,$09,$01,$6B,$7E,$FD ; $7E71
        db      $00,$02,$A0,$6E,$74,$7E,$02,$B9,$6E,$9F,$79,$03,$D7,$6E,$6C,$54 ; $7E81
        db      $74,$7E,$03,$F5,$6E,$7E,$54,$2B,$68,$03,$13,$6F,$95,$54,$9F,$79 ; $7E91
        db      $02,$31,$6F,$2B,$68,$02,$4F,$6F,$2B,$68,$02,$6D,$6F,$2B,$68,$82 ; $7EA1
        db      $7E,$87,$7E,$8C,$7E,$93,$7E,$9A,$7E,$A1,$7E,$A6,$7E,$AB,$7E,$FF ; $7EB1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F01
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F11
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F21
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F31
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F41
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F51
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F61
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F71
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F81
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F91
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE1
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF     ; $7FF1
