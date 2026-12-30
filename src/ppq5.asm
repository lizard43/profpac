; Professor Pac-Man question ROM PPQ5
; CPU address $4000-$7FFF when selected through port $F3
; Visual analogy, operation sequence, number transformation/progression and image mirror.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ5_VISUAL_ANALOGY_ACTIONS                  equ     $5463
PPQ5_OPERATION_SEQUENCE_ACTIONS              equ     $6822
PPQ5_NUMBER_TRANSFORM_ACTIONS                equ     $6E97
PPQ5_NUMBER_PROGRESSION_ACTIONS              equ     $7996
PPQ5_IMAGE_MIRROR_ACTIONS                    equ     $7E6B


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
OPERATION_SEQUENCE_CORRECT_THREAD_1:
        rst     $08
        dw      XT_LITbyte
        db      $0C
        dw      XT_LIT
        dw      $8276
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_THREAD_2:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_THREAD_3:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_STATE_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LIT
        dw      $F2FF
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $20
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $60
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $28
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LIT
        dw      $0081
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $34
        dw      XT_LIT
        dw      $00D4
        dw      XT_LIT
        dw      $006A
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $60
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $4F
        dw      XT_LITbyte
        db      $34
        dw      XT_LITbyte
        db      $27
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $14
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $59
        dw      XT_LITbyte
        db      $3B
        dw      XT_LITbyte
        db      $2C
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_3
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $009F
        dw      XT_LITbyte
        db      $4F
        dw      XT_LITbyte
        db      $34
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_3
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_STATE_2:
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
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $20
        dw      XT_LITbyte
        db      $20
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_2
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $60
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $28
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LIT
        dw      $0081
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $34
        dw      XT_LIT
        dw      $00D4
        dw      XT_LIT
        dw      $006A
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $0B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LITbyte
        db      $60
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $4F
        dw      XT_LITbyte
        db      $34
        dw      XT_LITbyte
        db      $27
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $09
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $59
        dw      XT_LITbyte
        db      $3B
        dw      XT_LITbyte
        db      $2C
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_3
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $009F
        dw      XT_LITbyte
        db      $4F
        dw      XT_LITbyte
        db      $34
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_3
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FF
        dw      XT_BONE
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_THREAD_4:
        rst     $08
        dw      OPERATION_SEQUENCE_CORRECT_STATE_1
        dw      OPERATION_SEQUENCE_CORRECT_STATE_2
        dw      XT_RETURN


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
        dw      PRESENTATION_RELOCATED_REPEAT_ADDR
        dw      XT_SBbang
PRESENTATION_PATTERN_RESTART:
        dw      XT_LIT
        dw      PRESENTATION_RELOCATED_INDEX_ADDR
        dw      XT_BZERO
        dw      PRESENTATION_SOUND_BOTH_CHANNELS
PRESENTATION_PATTERN_NEXT:
        dw      XT_LIT
        dw      PRESENTATION_RELOCATED_INDEX_ADDR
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
        dw      PRESENTATION_RELOCATED_INDEX_ADDR
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $08
        dw      XT_gt
        dw      XT_0BRANCH
        dw      PRESENTATION_PATTERN_NEXT
        dw      XT_LIT
        dw      PRESENTATION_RELOCATED_REPEAT_ADDR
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
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_01:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_02:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_03:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_04:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_05:
        db      $11,$11,$09,$23    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 26 rows; 234 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_06:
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
        db      $00,$00,$90,$6E,$00,$0F,$00,$00,$01,$00,$00,$68,$9C,$FF
        db      $C4,$FF,$20,$FB,$C0,$FC,$00,$00,$00,$90,$6E,$00,$E2,$FF,$00,$01
        db      $00,$00,$78,$9C,$FF,$F1,$FF,$44,$FA,$DC,$FE,$00,$00,$00,$90,$6E
        db      $00,$B5,$FF,$C0,$01,$00,$00,$8A,$9C,$FF,$1E,$00,$54,$FA,$68,$01
        db      $00,$49,$4D,$49,$4D,$CB,$4A,$88,$4E,$49,$4D,$CB,$4A,$88,$4E,$88
        db      $4E,$CB,$4A,$88,$4E,$0A,$4C,$0A,$4C,$0A,$4C,$0A,$4C,$49,$4D,$CB
        db      $4A,$88,$4E,$49,$4D,$CB,$4A,$CB,$4A,$49,$4D,$CB,$4A,$CB,$4A,$88
        db      $4E,$0A,$4C,$CB,$4A,$49,$4D,$CB,$4A,$0A,$4C,$49,$4D,$88,$4E,$C7
        db      $4F,$49,$4D,$88,$4E,$88,$4E,$88,$4E,$C0,$00,$00,$C0,$C0,$00,$00
        db      $00,$40,$00,$C0,$00,$00,$C0,$00,$00,$C0,$00,$C0,$C0,$40,$C0,$C0
        db      $00,$00,$00,$80,$80,$00,$C0,$C0,$00,$C0,$40,$C0,$C0,$C0,$42,$FF
        db      $42,$AE,$42,$08,$43,$ED,$42,$C9,$42,$F4,$51,$09,$52,$1E,$52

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

        db      $01
        db      $20,$06,$69,$73,$20,$74,$6F,$20,$03,$61,$73,$20

VISUAL_ANALOGY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $52D1
        dw      XT_LIT
        dw      $52AB
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $529F
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LIT
        dw      $FF88
        dw      XT_LITbyte
        db      $05
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $527B
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5233
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $52D3
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FFA1
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      VISUAL_ANALOGY_SETUP_THREAD_2
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5281
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FFDB
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $523F
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $52DA
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      $FF88
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      VISUAL_ANALOGY_SETUP_THREAD_2
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $5287
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FFAF
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $524B
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $52D3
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
        dw      $5106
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
        dw      $FFD0
        dw      XT_LITbyte
        db      $07
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $528D
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5257
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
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
        dw      $FFD0
        dw      XT_LITbyte
        db      $07
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5293
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $5263
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $06
        dw      XT_LIT
        dw      $FFD5
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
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
        dw      $FFD0
        dw      XT_LITbyte
        db      $07
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_BARRAY
        dw      $5299
        dw      XT_at
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_ARRAY
        dw      $526F
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $09
        dw      XT_LIT
        dw      $FFD3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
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

; Rooted by tier slot 2.
VISUAL_ANALOGY_V0_1_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
VISUAL_ANALOGY_V2_3_T3_INIT:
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
        dw      PPQ5_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
VISUAL_ANALOGY_V4_5_T4_INIT:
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
        dw      PPQ5_VISUAL_ANALOGY_ACTIONS
        dw      XT_RETURN
        db      $0A,$10,$06,$21,$1A,$20,$30,$15,$55
        db      $55,$55,$55,$00,$45,$55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$50,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$00,$50,$00,$00,$00,$01,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$51,$55,$55,$55,$51,$40,$45,$55,$55,$55,$54,$40,$15,$55
        db      $55,$55,$55,$00,$F8,$0F,$01,$1F,$1A,$20,$30,$04,$14,$54,$54,$54
        db      $54,$54,$54,$54,$54,$54,$54,$54,$54,$14,$00,$14,$54,$54,$54,$54
        db      $54,$54,$54,$54,$54,$54,$54,$54,$14,$04,$0A,$10,$06,$21,$1A,$20
        db      $30,$15,$55,$55,$55,$55,$00,$05,$55,$55,$55,$54,$40,$01,$55,$55
        db      $55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01,$55,$55,$55,$51
        db      $40,$05,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$00,$51,$55,$55,$55,$50,$00,$45,$55,$55,$55,$54
        db      $00,$15,$55,$55,$55,$55,$00,$09,$10,$05,$21,$1A,$20,$30,$55,$55
        db      $55,$55,$54,$15,$55,$55,$55,$51,$05,$55,$55,$55,$45,$00,$00,$00
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$15,$05,$55,$55,$55,$45,$15,$55
        db      $55,$55,$50,$05,$55,$55,$55,$45,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00
        db      $00,$00,$00,$15,$05,$55,$55,$55,$45,$15,$55,$55,$55,$51,$55,$55
        db      $55,$55,$54,$0A,$0F,$06,$1F,$1A,$20,$30,$40,$00,$00,$00,$00,$40
        db      $50,$00,$00,$00,$01,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55
        db      $55,$55,$51,$40,$05,$55,$55,$55,$54,$00,$01,$55,$55,$55,$51,$40
        db      $00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00
        db      $05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00
        db      $00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40
        db      $00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00
        db      $05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$00,$40,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55
        db      $00,$45,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$00,$51,$55,$55,$55,$50,$00,$05,$55,$55,$55,$54
        db      $00,$01,$55,$55,$55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01
        db      $55,$55,$55,$51,$40,$05,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55
        db      $00,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55,$00,$45,$55
        db      $55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00,$00,$00,$00
        db      $54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00
        db      $54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$51,$55,$55,$55,$50,$00,$05,$55,$55,$55,$54,$00,$51,$55
        db      $55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55,$55,$55
        db      $51,$40,$45,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55,$00,$09,$10
        db      $05,$20,$1A,$20,$30,$55,$55,$55,$55,$54,$15,$55,$55,$55,$51,$05
        db      $55,$55,$55,$45,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$05
        db      $00,$00,$00,$00,$01,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55
        db      $55,$00,$45,$55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$51,$55,$55,$55,$51,$40,$05,$55,$55,$55
        db      $54,$00,$51,$55,$55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $51,$55,$55,$55,$51,$40,$45,$55,$55,$55,$54,$40,$15,$55,$55,$55
        db      $55,$00,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55,$00,$45
        db      $55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40,$54,$00,$00,$00,$05
        db      $40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00
        db      $00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54
        db      $00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05
        db      $40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00
        db      $00,$05,$40,$51,$55,$55,$55,$51,$40,$05,$55,$55,$55,$54,$00,$01
        db      $55,$55,$55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01,$55,$55
        db      $55,$51,$40,$05,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55,$00,$09
        db      $10,$05,$21,$1A,$20,$30,$55,$55,$55,$55,$54,$15,$55,$55,$55,$50
        db      $05,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00
        db      $54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00
        db      $00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00
        db      $54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$10,$00,$00,$0A,$10,$06,$20,$1A
        db      $20,$30,$15,$55,$55,$55,$55,$00,$45,$55,$55,$55,$54,$40,$51,$55
        db      $55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55,$55,$55
        db      $51,$40,$05,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00
        db      $00,$00,$00,$00,$54,$54,$00,$00,$00,$00,$54,$55,$00,$00,$00,$00
        db      $54,$15,$40,$00,$00,$00,$54,$05,$50,$00,$00,$00,$54,$01,$54,$00
        db      $00,$00,$54,$00,$55,$00,$00,$00,$54,$00,$15,$40,$00,$00,$54,$00
        db      $05,$50,$00,$00,$54,$00,$01,$54,$00,$00,$54,$00,$00,$55,$00,$00
        db      $54,$00,$00,$15,$40,$00,$50,$00,$00,$05,$50,$00,$40,$00,$00,$01
        db      $54,$00,$CF,$12,$01,$0A,$F2,$2A,$12,$01,$2E,$12,$01,$5E,$12,$01
        db      $2E,$71,$2B,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$FD,$00,$CF,$09
        db      $01,$80,$00,$12,$01,$40,$12,$01,$60,$71,$2B,$12,$01,$30,$F2,$2A
        db      $30,$01,$12,$01,$02,$12,$01,$03,$09,$01,$FC,$FF,$2A,$01,$09,$01
        db      $FF,$00,$09,$01,$F9,$FF,$BB,$2B,$FD,$00,$CF,$09,$01,$FC,$F2,$36
        db      $01,$49,$05,$53,$01,$FD,$00,$CF,$09,$01,$FB,$F2,$36,$01,$49,$05
        db      $53,$01,$FD,$00,$CF,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$FD,$00
        db      $CF,$2A,$01,$09,$01,$6D,$FD,$EF,$2B,$12,$01,$00,$12,$01,$00,$2E
        db      $2B,$12,$01,$03,$A8,$2B,$12,$01,$0A,$F2,$2A,$12,$01,$2E,$12,$01
        db      $5E,$12,$01,$2E,$71,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02
        db      $A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E
        db      $2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$04,$A8,$2B,$12,$01,$00
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02
        db      $A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E
        db      $2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$06,$A8,$2B,$8C,$2B
        db      $FD,$00,$CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$0A,$F2,$2A
        db      $12,$01,$2E,$12,$01,$5E,$12,$01,$2E,$71,$2B,$89,$5D,$12,$01,$03
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01
        db      $02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$04
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01
        db      $02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01
        db      $06,$A8,$2B,$8C,$2B,$FD,$00,$CF,$95,$5D,$87,$5E,$FD,$00,$CF,$2A
        db      $01,$09,$01,$6D,$FD,$EF,$2B,$09,$01,$FC,$F2,$3F,$05,$27,$5D,$12
        db      $01,$03,$A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$6F,$5D,$12,$01,$0A
        db      $1C,$02,$EA,$03,$82,$5F,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$3D
        db      $FD,$EF,$2B,$09,$01,$FB,$F2,$3F,$05,$12,$01,$00,$12,$01,$00,$2E
        db      $2B,$12,$01,$03,$A8,$2B,$27,$5D,$12,$01,$03,$A8,$2B,$EA,$3F,$12
        db      $01,$02,$A8,$2B,$7C,$5D,$12,$01,$0A,$1C,$02,$EA,$03,$BB,$5F,$8C
        db      $2B,$FD,$00,$CF,$73,$5F,$9F,$5F,$FD,$00,$0F,$0E,$04,$0F,$1A,$20
        db      $30,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50
        db      $00,$00,$05,$50,$00,$00,$05,$50,$00,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50
        db      $00,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50,$00
; -----------------------------------------------------------------------------
; OPERATION_SEQUENCE native 2-bpp image
; 4 bytes/row = 16 pixels, 3 rows; 12 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
OPERATION_SEQUENCE_IMG_01:
        db      $0F,$08,$04,$03    ; X reference, Y reference, source-byte width, height
        db      $1A,$20,$30,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55,$55
        db      $55,$55,$55
        db      $0F,$0E,$04,$0F,$1A,$20,$30,$00,$01,$40,$00,$00,$05,$50,$00,$00
        db      $05,$50,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$40,$00,$00,$05,$50,$00,$00,$05,$50,$00,$00
        db      $01,$40,$00,$10,$0C,$05,$0D,$1A,$20,$30,$55,$00,$00,$15,$40,$15
        db      $40,$00,$55,$00,$05,$50,$01,$54,$00,$01,$54,$05,$50,$00,$00,$55
        db      $15,$40,$00,$00,$15,$55,$00,$00,$00,$05,$54,$00,$00,$00,$15,$55
        db      $00,$00,$00,$55,$15,$40,$00,$01,$54,$05,$50,$00,$05,$50,$01,$54
        db      $00,$15,$40,$00,$55,$00,$55,$00,$00,$15,$40

OPERATION_SEQUENCE_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $4E
        dw      XT_LIT
        dw      $009F
        dw      XT_LITbyte
        db      $4E
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $0088
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

OPERATION_SEQUENCE_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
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
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $0088
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_LITbyte
        db      $40
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_04
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

OPERATION_SEQUENCE_DIST_THREAD_3:
        rst     $08
        dw      OPERATION_SEQUENCE_DIST_THREAD_2
        dw      OPERATION_SEQUENCE_DIST_THREAD_1
        dw      XT_RETURN
        db      $20,$20,$0E,$3F,$00,$00,$00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
        db      $FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
        db      $FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$F0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$03,$C0,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$03,$FF,$FF,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0F,$FF,$FF,$C0,$00,$00,$FF,$00,$00,$00,$00,$00
        db      $00,$00,$0F,$FF,$FF,$C0,$00,$03,$FF,$0F,$00,$00,$00,$00,$00,$00
        db      $3F,$FF,$FF,$C0,$CF,$0F,$FF,$CF,$FC,$00,$00,$00,$00,$00,$FF,$FF
        db      $FF,$C3,$FF,$CF,$FF,$CF,$FF,$F0,$00,$00,$00,$00,$FF,$FF,$FF,$C3
        db      $FF,$C3,$FF,$CF,$FF,$FC,$00,$00,$00,$03,$FF,$FF,$FF,$C3,$FF,$F3
        db      $FF,$CF,$FF,$FF,$00,$00,$00,$03,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$3F
        db      $FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$3F,$F0,$FF
        db      $FC,$00,$00,$0F,$FF,$FF,$FF,$01,$FF,$F4,$FF,$3F,$0F,$FF,$FF,$00
        db      $00,$0F,$FF,$F0,$00,$FF,$FF,$F0,$FF,$3F,$3F,$FF,$FD,$C0,$00,$3F
        db      $FF,$FF,$F3,$FC,$FF,$FC,$FF,$0C,$3F,$FF,$FF,$C0,$00,$3F,$FF,$FF
        db      $FC,$FF,$3F,$F0,$7C,$00,$FF,$FF,$FF,$C0,$00,$FF,$FF,$FF,$FF,$3F
        db      $CF,$00,$00,$00,$FF,$FF,$F7,$C0,$00,$FF,$FF,$FF,$FF,$0F,$F0,$3F
        db      $FF,$FF,$FF,$FF,$FF,$C0,$03,$FF,$FF,$FF,$FF,$CF,$C0,$C0,$0F,$FF
        db      $FF,$FF,$FF,$C0,$0F,$FF,$FF,$FF,$FF,$F3,$C0,$EA,$A3,$FF,$F7,$FF
        db      $FF,$00,$3F,$FF,$FF,$FF,$FF,$F3,$C0,$EA,$A3,$FF,$F5,$FF,$F0,$3C
        db      $FC,$FF,$FF,$FF,$FF,$FC,$F0,$EA,$A3,$FF,$FD,$FF,$C0,$FF,$FC,$FF
        db      $FF,$FF,$FF,$FF,$F0,$EA,$A3,$FF,$F7,$FC,$03,$FF,$FC,$FF,$FF,$FF
        db      $FF,$FF,$F0,$EA,$8F,$FF,$FF,$00,$3D,$FF,$FC,$FF,$FF,$FF,$FF,$FF
        db      $C0,$3F,$FF,$FF,$F0,$0F,$FF,$FF,$FC,$3F,$FF,$FF,$FF,$FF,$CC,$00
        db      $00,$00,$03,$FF,$FF,$7F,$FC,$3F,$FF,$FF,$FF,$FF,$C3,$03,$FF,$FF
        db      $FF,$FF,$7F,$7F,$FF,$0F,$FF,$FF,$FF,$FF,$0C,$A8,$0F,$FF,$FF,$FF
        db      $FF,$7C,$FF,$C3,$FF,$FF,$FF,$FF,$0F,$AA,$8F,$FF,$FF,$FF,$FF,$70
        db      $FF,$00,$FF,$FF,$FF,$F0,$0E,$AA,$8F,$D7,$FF,$FF,$FD,$C0,$FC,$33
        db      $FF,$FF,$FF,$0D,$0F,$AA,$8F,$D7,$FF,$FF,$FD,$00,$FF,$FF,$FF,$FF
        db      $C3,$07,$43,$E8,$3F,$F7,$FF,$FF,$F0,$00,$FF,$FF,$FF,$C3,$1D,$FC
        db      $00,$0F,$FF,$F7,$FF,$F0,$03,$00,$FF,$CF,$FF,$FF,$FD,$3C,$FF,$F0
        db      $00,$00,$00,$00,$FF,$00,$FF,$F3,$FF,$FF,$FF,$F3,$00,$0F,$FF,$FF
        db      $FF,$FF,$FF,$00,$F0,$F3,$FF,$FF,$FF,$C3,$AA,$A3,$FF,$FF,$FF,$FF
        db      $FF,$00,$FF,$C3,$FF,$FF,$FF,$F3,$AA,$A8,$FF,$FF,$FF,$F7,$FC,$00
        db      $FF,$F3,$FF,$FF,$FF,$F3,$AA,$A8,$FF,$FF,$FF,$F7,$FC,$00,$FF,$F3
        db      $FF,$FF,$FF,$F3,$AA,$83,$FD,$7F,$FF,$F7,$F0,$00,$FF,$F3,$FF,$FF
        db      $FF,$F0,$FF,$FF,$FD,$FF,$FF,$F3,$C0,$00,$3F,$F3,$FF,$FF,$FF,$FC
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0F,$FC,$FF,$FF,$FF,$FF,$C3,$FF
        db      $FF,$FF,$FF,$FF,$00,$00,$0F,$FC,$3F,$FF,$FF,$FF,$CC,$03,$F5,$CF
        db      $FF,$DF,$C0,$00,$0F,$FF,$3F,$FF,$FF,$FF,$0E,$A8,$FD,$FF,$FF,$DF
        db      $C0,$00,$03,$F0,$0F,$FF,$FF,$FF,$CE,$A8,$F7,$FF,$FF,$7F,$00,$00
        db      $00,$FD,$C3,$FF,$FF,$FF,$CE,$A3,$F7,$7F,$FF,$5C,$00,$00,$00,$FD
        db      $F0,$FF,$FF,$FF,$F3,$FF,$FF,$7F,$FF,$C0,$00,$00,$00,$3F,$C0,$3F
        db      $FF,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$FF
        db      $FF,$CF,$FF,$03,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$FF,$FF,$C3
        db      $FF,$CC,$00,$00,$00,$00,$0D,$00,$00,$0F,$0F,$0D,$0D,$06,$06,$00
        db      $00,$01,$01,$10,$20,$30,$00,$00,$00,$00,$0D,$06,$06,$0F,$03,$07
        db      $00,$0F,$00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08
        db      $00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D
        db      $00,$0F,$07,$00,$0F,$0F,$0F,$00,$00,$90,$88,$FF,$AB,$FF,$00,$00
        db      $00,$00,$00,$90,$EC,$FF,$AB,$FF,$00,$00,$00,$00,$00,$90,$50,$00
        db      $AB,$FF,$00,$00,$00,$EC,$64,$F6,$64,$00,$65,$D9,$57,$B4,$64,$B4
        db      $64,$1A,$5A,$B4,$64,$B4,$64,$79,$55,$6C,$56,$B4,$64,$18,$57,$9F
        db      $55,$B4,$64,$18,$57,$1A,$5A,$B4,$64,$A6,$58,$A6,$58,$B4,$64,$79
        db      $55,$AC,$54,$1A,$5A,$79,$55,$1A,$5A,$B4,$64,$10,$65,$16,$65,$1C
        db      $65,$22,$65,$28,$65,$2E,$65,$34,$65,$3A,$65,$01,$20,$25,$66,$72
        db      $6F,$6D,$20,$6C,$65,$66,$74,$20,$74,$6F,$20,$72,$69,$67,$68,$74
        db      $20,$77,$68,$69,$63,$68,$20,$73,$65,$71,$75,$65,$6E,$63,$65,$20
        db      $6F,$66,$20,$2D,$6F,$70,$65,$72,$61,$74,$69,$6F,$6E,$73,$20,$77
        db      $6F,$75,$6C,$64,$20,$61,$72,$72,$69,$76,$65,$20,$61,$74,$20,$74
        db      $68,$65,$20,$67,$69,$76,$65,$6E,$20,$72,$65,$73,$75,$6C,$74,$20
        db      $3F,$DF,$5F,$22,$60,$78,$60,$35,$60,$DF,$5F,$22,$60,$35,$60,$DF
        db      $5F,$35,$60,$DF,$5F,$35,$60,$DF,$5F,$DF,$5F,$35,$60,$DF,$5F,$78
        db      $60,$78,$60,$DF,$5F,$DF,$5F,$DF,$5F,$78,$60,$22,$60,$DF,$5F,$DF
        db      $5F,$78,$60,$78,$60,$22,$60,$78,$60,$AE,$65,$B4,$65,$BA,$65,$C0
        db      $65,$C6,$65,$CC,$65,$D2,$65,$D8,$65,$D8,$65,$AE,$65,$C6,$65,$BA
        db      $65,$CC,$65,$C6,$65,$AE,$65,$D2,$65,$C6,$65,$D8,$65,$D2,$65,$B4
        db      $65,$D8,$65,$C0,$65,$BA,$65,$C6,$65,$CF,$93,$2C,$12,$01,$14,$09
        db      $01,$C4,$FF,$54,$1D,$09,$01,$35,$61,$B4,$1C,$09,$01,$E8,$03,$6B
        db      $1D,$12,$01,$04,$09,$01,$EA,$F6,$32,$05,$12,$01,$02,$40,$1F,$09
        db      $01,$E8,$03,$6B,$1D,$2A,$01,$71,$1C,$51,$1C,$E9,$19,$09,$01,$18
        db      $FC,$6B,$1D,$09,$01,$E7,$FF,$71,$1C,$51,$1C,$E9,$19,$09,$01,$EA
        db      $F6,$36,$01,$44,$05,$53,$01,$DE,$01,$EA,$03,$34,$66,$37,$23,$FD
        db      $00

OPERATION_SEQUENCE_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $64BC
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_0
        dw      XT_0
        dw      XT_LIT
        dw      $6550
        dw      XT_LIT
        dw      $650A
        dw      XT_LIT
        dw      $64AB
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $0B
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF88
        dw      XT_LIT
        dw      $FFE8
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6552
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FF74
        dw      XT_LIT
        dw      $FFDA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6578
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $58A6
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $FF79
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $F5FE
        dw      XT_SBbang
OPERATION_SEQUENCE_SETUP_ACTION_R:
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $32
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $F5FE
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      OPERATION_SEQUENCE_SETUP_ACTION_R
        dw      XT_LITbyte
        db      $36
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6022
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $4C
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6540
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $19
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_LIT
        dw      $00B4
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

OPERATION_SEQUENCE_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $27
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65DE
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $19
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      OPERATION_SEQUENCE_CORRECT_THREAD_4
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $660E
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $F2FF
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

OPERATION_SEQUENCE_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $27
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65EE
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $19
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      OPERATION_SEQUENCE_DIST_THREAD_3
        dw      XT_LIT
        dw      $660E
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

OPERATION_SEQUENCE_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $06
        dw      XT_LITbyte
        db      $27
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $65FE
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $19
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      OPERATION_SEQUENCE_DIST_THREAD_3
        dw      XT_LIT
        dw      $660E
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

OPERATION_SEQUENCE_ACTIONS:
        db      $04    ; action count
        dw      OPERATION_SEQUENCE_SETUP_ACTION    ; setup action
        dw      OPERATION_SEQUENCE_CORRECT_ACTION    ; correct answer
        dw      OPERATION_SEQUENCE_SECOND_ACTION    ; second answer
        dw      OPERATION_SEQUENCE_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 3, 5, 6, 7.
OPERATION_SEQUENCE_T3_5_6_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ5_OPERATION_SEQUENCE_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$01,$01,$00,$00,$00,$90,$28
        db      $00,$0A,$00,$00,$00,$00,$00,$00,$90,$28,$00,$DF,$FF,$00,$00,$00
        db      $00,$00,$90,$28,$00,$B4,$FF,$00,$00,$00,$37,$68,$41,$68,$4B,$68
        db      $01,$20,$13,$74,$68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72,$20,$74
        db      $75,$72,$6E,$65,$64,$20,$13,$20,$20,$20,$75,$70,$73,$69,$64,$65
        db      $20,$64,$6F,$77,$6E,$20,$69,$73,$20,$3F,$12,$20,$20,$20,$20,$74
        db      $68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72,$20,$69,$6E,$13,$20,$72
        db      $65,$76,$65,$72,$73,$65,$20,$6F,$72,$64,$65,$72,$20,$69,$73,$20
        db      $3F,$11,$20,$20,$20,$74,$68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72
        db      $20,$69,$73,$10,$20,$20,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20
        db      $61,$73,$20,$3F,$5D,$68,$85,$68,$AC,$68,$71,$68,$98,$68,$BE,$68
        db      $0B,$00,$81,$05,$AC,$54,$05,$79,$55,$05,$9F,$55,$05,$6C,$56,$05
        db      $18,$57,$05,$D9,$57,$05,$A6,$58,$05,$73,$59,$05,$1A,$5A,$05,$E7
        db      $5A,$05,$32,$68,$00,$DE,$68,$83,$FF,$9B,$FF,$B3,$FF,$CB,$FF,$E3
        db      $FF,$8A,$00,$72,$00,$5A,$00,$42,$00,$2A,$00,$2A,$00,$42,$00,$5A
        db      $00,$72,$00,$8A,$00,$2A,$00,$42,$00,$5C,$00,$76,$00,$8C,$00,$AC
        db      $54,$73,$59,$73,$59,$6C,$56,$18,$57,$73,$59,$73,$59,$6C,$56,$18
        db      $57,$D9,$57,$AC,$54,$6C,$56,$9F,$55,$9F,$55,$AC,$54,$6C,$56,$9F
        db      $55,$18,$57,$6C,$56,$D9,$57,$6C,$56,$A6,$58,$9F,$55,$E7,$5A,$9F
        db      $55,$73,$59,$A6,$58,$AC,$54,$A6,$58,$E7,$5A,$D9,$57,$E7,$5A,$73
        db      $59,$E7,$5A,$9F,$55,$E7,$5A,$E7,$5A,$6C,$56,$A6,$58,$A6,$58,$E7
        db      $5A,$A6,$58,$1A,$5A,$A6,$58,$A6,$58,$D9,$57,$9F,$55,$D9,$57,$9F
        db      $55,$18,$57,$9F,$55,$9F,$55,$E7,$5A,$D9,$57,$D9,$57,$9F,$55,$A6
        db      $58,$A6,$58,$E7,$5A,$D9,$57,$E7,$5A,$A6,$58,$A6,$58,$E7,$5A,$A6
        db      $58,$E7,$5A,$A6,$58,$A6,$58,$E7,$5A,$E7,$5A,$9F,$55,$D9,$57,$D9
        db      $57,$9F,$55,$D9,$57,$9F,$55,$D9,$57,$D9,$57,$9F,$55,$9F,$55,$A6
        db      $58,$60,$5C,$6C,$56,$A6,$58,$B4,$5B,$00,$00,$40,$40,$00,$2A,$69
        db      $34,$69,$3E,$69,$48,$69,$52,$69,$5C,$69,$66,$69,$70,$69,$7A,$69
        db      $84,$69,$8E,$69,$98,$69,$A2,$69,$AC,$69,$B6,$69,$C0,$69,$CF,$99
        db      $15,$A8,$1E,$09,$01,$DF,$FF,$3C,$1D,$12,$01,$04,$09,$01,$FA,$F2
        db      $32,$05,$6C,$5F,$14,$1F,$09,$01,$FA,$F2,$53,$01,$25,$01,$02,$69
        db      $4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$36,$DF,$1B,$E9
        db      $19,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$09,$01,$FA,$F2,$53,$01,$A6
        db      $01,$5A,$01,$4C,$01,$B4,$1C,$34,$1E,$09,$01,$FA,$F2,$36,$01,$44
        db      $05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03,$0D,$6A,$02,$23,$54
        db      $22,$FD,$00,$CF,$99,$15,$A8,$1E,$D8,$5F,$E7,$15,$34,$8B,$2A,$01
        db      $25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01
        db      $34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF,$99,$15,$A8,$1E
        db      $34,$8B,$30,$01,$25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68
        db      $B4,$1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF
        db      $99,$15,$A8,$1E,$34,$8B,$12,$01,$02,$25,$01,$0C,$69,$4C,$01,$24
        db      $1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23
        db      $54,$22,$FD,$00,$CF,$99,$15,$A8,$1E,$34,$8B,$12,$01,$03,$25,$01
        db      $0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$34,$DF
        db      $1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF,$99,$15,$A8,$1E,$34,$8B
        db      $12,$01,$04,$25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4
        db      $1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$01,$F9
        db      $69,$05,$5E,$6A,$86,$6A,$AA,$6A,$CF,$6A,$F4,$6A

NUMBER_TRANSFORM_SETUP_THREAD:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $03
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF70
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFBF
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $FFF8
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFBF
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFFE
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FFFF
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $FFFF
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_LIT
        dw      $FF70
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FF6F
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FF6F
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFBF
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FF6E
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFBD
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $FFFA
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFBD
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FFFB
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFFB
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_1
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_1
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_LIT
        dw      $FF6E
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LIT
        dw      $FF6D
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FF6D
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_LIT
        dw      $FFBD
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

        db      $0A,$00
        db      $DF,$FF,$B4,$FF,$CF,$09,$01,$1C,$6B,$BB,$22,$F7,$15,$12,$01,$05
        db      $2A,$01,$6F,$02,$A8,$1E,$B8,$02,$25,$01,$20,$69,$4C,$01,$24,$1D
        db      $B8,$02,$1A,$01,$D4,$69,$53,$01,$03,$1F,$B8,$02,$25,$01,$CA,$69
        db      $4C,$01,$F2,$2C,$8A,$02,$37,$23,$FD,$00,$CF,$E9,$1E,$12,$01,$04
        db      $09,$01,$F2,$F5,$32,$05,$09,$01,$F2,$F5,$53,$01,$25,$01,$0C,$69
        db      $4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$09,$01,$F2,$F5
        db      $53,$01,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$09,$01,$F2,$F5,$36,$01
        db      $44,$05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03,$21,$6C,$FD,$00
        db      $CF,$12,$01,$04,$09,$01,$F2,$F5,$32,$05,$09,$01,$F2,$F5,$53,$01
        db      $25,$01,$0C,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01
        db      $09,$01,$F2,$F5,$53,$01,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$09,$01
        db      $F2,$F5,$36,$01,$44,$05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03
        db      $65,$6C,$FD,$00,$CF,$12,$01,$04,$09,$01,$F8,$F2,$32,$05,$09,$01
        db      $F8,$F2,$53,$01,$25,$01,$16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01
        db      $D9,$69,$4C,$01,$09,$01,$F8,$F2,$53,$01,$A6,$01,$5A,$01,$4C,$01
        db      $F2,$2C,$09,$01,$F8,$F2,$36,$01,$44,$05,$53,$01,$09,$01,$FF,$00
        db      $CF,$01,$EA,$03,$A9,$6C,$FD,$00,$CF,$E9,$1E,$12,$01,$05,$2A,$01
        db      $6F,$02,$B8,$02,$25,$01,$16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01
        db      $D9,$69,$4C,$01,$B8,$02,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$8A,$02
        db      $FD,$00,$CF,$C2,$1E,$12,$01,$05,$2A,$01,$6F,$02,$B8,$02,$25,$01
        db      $16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$B8,$02
        db      $A6,$01,$5A,$01,$4C,$01,$F2,$2C,$8A,$02,$FD,$00,$15,$6C,$5B,$6C
        db      $9F,$6C,$E3,$6C,$15,$6C,$5B,$6C,$0D,$6D,$9F,$6C,$15,$6C

NUMBER_TRANSFORM_PRESENT_THREAD:
        rst     $08
        dw      XT_LIT
        dw      $F2F7
        dw      XT_Bat
        dw      XT_RETURN

NUMBER_TRANSFORM_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF74
        dw      XT_LITbyte
        db      $0C
        dw      XT_LIT
        dw      $685B
        dw      XT_LIT
        dw      $6855
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $FF72
        dw      XT_LITbyte
        db      $0C
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $68CF
        dw      XT_at
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LIT
        dw      $FF72
        dw      XT_LIT
        dw      $FFAA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $68D5
        dw      XT_at
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      NUMBER_TRANSFORM_SETUP_THREAD
        dw      XT_LIT
        dw      $6B19
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LITbyte
        db      $1E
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

NUMBER_TRANSFORM_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFDA
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $6D37
        dw      XT_at
        dw      XT_EXECUTE
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $165F
        dw      XT_LITbyte
        db      $1D
        dw      XT_LIT
        dw      $007F
        dw      XT_LITbyte
        db      $00
        dw      XT_SCREEN_INTERCEPT_DRAW_ACTION
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
NUMBER_TRANSFORM_CORRECT_ACTION_R:
        dw      XT_LIT
        dw      $F2F9
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $6BD9
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $6BDF
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_gt
        dw      XT_0BRANCH
        dw      NUMBER_TRANSFORM_CORRECT_ACTION_R
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

NUMBER_TRANSFORM_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFDA
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $6D3D
        dw      XT_at
        dw      XT_EXECUTE
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $6D3D
        dw      XT_at
        dw      XT_EXECUTE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
NUMBER_TRANSFORM_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFDA
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $6D43
        dw      XT_at
        dw      XT_EXECUTE
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      NUMBER_TRANSFORM_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $6D43
        dw      XT_at
        dw      XT_EXECUTE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

NUMBER_TRANSFORM_ACTIONS:
        db      $04    ; action count
        dw      NUMBER_TRANSFORM_SETUP_ACTION    ; setup action
        dw      NUMBER_TRANSFORM_CORRECT_ACTION    ; correct answer
        dw      NUMBER_TRANSFORM_SECOND_ACTION    ; second answer
        dw      NUMBER_TRANSFORM_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
NUMBER_TRANSFORM_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
NUMBER_TRANSFORM_V2_3_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
NUMBER_TRANSFORM_V4_5_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
NUMBER_TRANSFORM_V6_7_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $06
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
NUMBER_TRANSFORM_V8_9_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
NUMBER_TRANSFORM_V10_11_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
NUMBER_TRANSFORM_V12_13_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0C
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
NUMBER_TRANSFORM_V4_13_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F7
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ5_NUMBER_TRANSFORM_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_04:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $0C,$0C,$07,$19,$AA,$AA
        db      $AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80
        db      $80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$AA,$AA
        db      $AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$FB,$0B,$02
        db      $17,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00
        db      $00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00
        db      $00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 2 bytes/row = 8 pixels, 21 rows; 42 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_05:
        db      $FA,$0A,$02,$15    ; X reference, Y reference, source-byte width, height
        db      $C0,$C0
        db      $00,$00
        db      $00,$00
        db      $00,$00
        db      $C0,$C0
        db      $00,$00
        db      $00,$00
        db      $00,$00
        db      $C0,$C0
        db      $00,$00
        db      $00,$00
        db      $00,$00
        db      $C0,$C0
        db      $00,$00
        db      $00,$00
        db      $00,$00
        db      $C0,$C0
        db      $00,$00
        db      $00,$00
        db      $00,$00
        db      $C0,$C0
        db      $03,$0B,$04
        db      $17,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 4 bytes/row = 16 pixels, 21 rows; 84 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_06:
        db      $02,$0A,$04,$15    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$C0,$C0
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$C0,$C0
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $C0,$C0,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $C0,$C0,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$C0,$C0
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$00,$00
        db      $00,$00,$C0,$C0
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_07:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $80,$00,$80,$00,$BF,$FF,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $80,$00,$BF,$FF,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $BF,$FF,$80,$00,$80,$00,$80
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80
        db      $0C,$0C,$07,$19,$AA,$AA,$AA,$AA
        db      $AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$BF,$FF,$BF
        db      $FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80
        db      $BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF
        db      $BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$AA,$AA,$AA,$AA
        db      $AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80
        db      $00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$0E,$00,$08,$01,$77
        db      $77,$77,$77,$77,$77,$77,$70
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 1 rows; 8 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_08:
        db      $0E,$00,$08,$01    ; X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70
        db      $7E,$00,$5E,$00,$5E,$00,$7E,$00,$66,$00,$BD,$00,$BD
        db      $00,$66,$00,$3E,$00,$2E,$00,$2E,$00,$3E,$00,$CF,$2A,$01,$09,$01
        db      $6D,$FD,$EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$3F,$05
        db      $12,$01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01
        db      $80,$00,$09,$01,$80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12
        db      $01,$0F,$2E,$2B,$09,$01,$F6,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01
        db      $09,$01,$F6,$F2,$53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F6,$F2
        db      $53,$01,$1A,$01,$B0,$75,$53,$01,$71,$2B,$09,$01,$F5,$F2,$53,$01
        db      $30,$01,$CF,$01,$EA,$03,$2D,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B
        db      $09,$01,$F5,$F2,$53,$01,$12,$01,$03,$CF,$01,$EA,$03,$45,$76,$12
        db      $01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F6
        db      $F2,$36,$01,$49,$05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$E9,$75
        db      $09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$36,$01,$49,$05,$53,$01
        db      $12,$01,$03,$1C,$02,$EA,$03,$E9,$75,$8C,$2B,$FD,$00,$CF,$2A,$01
        db      $09,$01,$3D,$FD,$EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F4,$F2
        db      $3F,$05,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12
        db      $01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80
        db      $00,$09,$01,$80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01
        db      $0F,$2E,$2B,$09,$01,$F3,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09
        db      $01,$F3,$F2,$53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F3,$F2,$53
        db      $01,$1A,$01,$B0,$75,$53,$01,$71,$2B,$09,$01,$F4,$F2,$53,$01,$30
        db      $01,$CF,$01,$EA,$03,$FC,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09
        db      $01,$F4,$F2,$53,$01,$12,$01,$03,$CF,$01,$EA,$03,$14,$77,$12,$01
        db      $00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F3,$F2
        db      $36,$01,$49,$05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$B8,$76,$09
        db      $01,$F3,$F2,$3F,$05,$09,$01,$F4,$F2,$36,$01,$49,$05,$53,$01,$12
        db      $01,$03,$1C,$02,$EA,$03,$B8,$76,$8C,$2B,$FD,$00,$CF,$B8,$75,$7A
        db      $76,$FD,$00,$00,$00,$90,$B0,$FF,$0A,$00,$40,$02,$00,$00,$00,$C8
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00
        db      $50,$FB,$00,$00,$00,$90,$B0,$FF,$E2,$FF,$00,$04,$00,$00,$00,$28
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00
        db      $50,$FB,$00,$00,$00,$A0,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$C0
        db      $00,$00,$28,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$B0,$FF,$BA,$FF
        db      $40,$02,$00,$00,$00,$C8,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$00
        db      $00,$00,$28,$00,$00,$00,$B0,$04,$00,$50,$77,$70,$77,$A6,$77,$22
        db      $77,$68,$61,$74,$20,$69,$73,$20,$6E,$65,$78,$74,$20,$69,$6E,$20
        db      $74,$68,$69,$73,$20,$70,$72,$6F,$67,$72,$65,$73,$73,$69,$6F,$6E
        db      $3F,$20

NUMBER_PROGRESSION_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $17
        dw      XT_LIT
        dw      $77CC
        dw      XT_LIT
        dw      $77C6
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_ARRAY
        dw      $431A
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6F8B
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $41
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $703E
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      PORT_PATTERN_SOURCE_LO
        dw      XT_LIT
        dw      $FFC9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $7594
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $03,$00,$81,$12,$8B,$6F,$0F,$3E,$70
        db      $23,$22,$74,$00,$47,$78

NUMBER_PROGRESSION_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $7422
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $7422
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6F8B
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $41
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $703E
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      PORT_PATTERN_SOURCE_LO
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $7422
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $7594
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $41
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $7844
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $03,$00,$81,$07,$57,$72,$07,$0A,$73,$07,$3C,$73,$00,$F1,$78
NUMBER_PROGRESSION_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $70F1
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $78EE
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LIT
        dw      $733C
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $03,$00,$81,$07,$57,$72,$07,$6A,$73,$07,$CA
        db      $73,$00,$45,$79

NUMBER_PROGRESSION_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $71A4
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $7942
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LIT
        dw      $73CA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

NUMBER_PROGRESSION_ACTIONS:
        db      $04    ; action count
        dw      NUMBER_PROGRESSION_SETUP_ACTION    ; setup action
        dw      NUMBER_PROGRESSION_CORRECT_ACTION    ; correct answer
        dw      NUMBER_PROGRESSION_SECOND_ACTION    ; second answer
        dw      NUMBER_PROGRESSION_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 1, 4.
NUMBER_PROGRESSION_T1_4_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ5_NUMBER_PROGRESSION_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH native 2-bpp image
; 13 bytes/row = 52 pixels, 35 rows; 455 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_IMG_01:
        db      $1A,$11,$0D,$23    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$80,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$02,$AA,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00
        db      $01,$55,$40,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00
        db      $05,$55,$50,$00,$00,$02,$AA,$00,$00,$00,$00,$00,$00
        db      $14,$00,$14,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$40,$02,$AA,$00,$00,$00,$00,$00,$00,$00
        db      $50,$00,$05,$56,$8A,$A8,$AA,$AA,$AA,$AA,$AA,$AA,$A0
        db      $14,$00,$15,$5A,$2A,$A2,$AA,$AA,$AA,$AA,$AA,$AA,$00
        db      $05,$55,$55,$58,$82,$8A,$AA,$AA,$AA,$AA,$AA,$80,$00
        db      $01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00,$00
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$A0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$14,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$50,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$40,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$40,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$01,$50,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $1A,$07,$0E,$13,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$01,$40,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$54
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$55,$6A,$AA
        db      $AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$01,$40,$01,$55,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$AA,$A0,$00,$00,$55,$55,$56,$A8,$2A,$AA,$AA,$AA,$AA
        db      $AA,$AA,$AA,$00,$00,$15,$54,$01,$A8,$28,$00,$00,$00,$00,$00,$00
        db      $00,$00,$05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00
        db      $15,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00
        db      $00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00
        db      $14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$50,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$40,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$01,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$90,$B0,$FF,$03,$00,$80,$03,$00,$00,$FE,$7D,$00,$06,$00
        db      $78,$05,$40,$00,$0A,$00,$69,$D4,$FF,$E4,$FF,$98,$F9,$F0,$FB,$00
        db      $00,$12,$3B,$00,$E5,$FF,$38,$08,$20,$FC,$00,$00,$00,$90,$CE,$FF
        db      $DB,$FF,$C0,$03,$00,$00,$F6,$54,$00,$15,$00,$48,$05,$50,$01,$0A
        db      $00,$67,$D9,$FF,$E5,$FF,$30,$FC,$50,$FD,$00,$00,$03,$3F,$00,$FC
        db      $FF,$70,$05,$9C,$FF,$00,$00,$00,$90,$B0,$FF,$B3,$FF,$80,$03,$00
        db      $00,$FF,$7E,$00,$01,$00,$78,$05,$20,$00,$0A,$00,$96,$D4,$FF,$1B
        db      $00,$84,$FB,$B0,$02,$00,$00,$FE,$38,$00,$02,$00,$04,$06,$4C,$00
        db      $00,$7F,$7C,$AA,$7C,$D5,$7C,$02,$00,$81,$06,$A6,$79,$04,$71,$7B
        db      $00,$09,$7D,$0F,$07,$00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69
        db      $63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72
        db      $20,$69,$6D,$61,$67,$65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73
        db      $20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F,$1B,$7D,$36
        db      $7D,$1B,$7D,$36,$7D,$00,$40,$40,$00

IMAGE_MIRROR_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFB0
        dw      XT_LITbyte
        db      $17
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7D4C
        dw      XT_at
        dw      XT_LIT
        dw      $7D00
        dw      XT_LIT
        dw      $7D12
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7D54
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $5C
        dw      XT_LIT
        dw      $FFF3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $7D06
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $02
        dw      XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw      XT_LITbyte
        db      $28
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
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_less
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $79A6
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $7D06
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $28
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_SECOND_ACTION_C_1
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_BRANCH
        dw      IMAGE_MIRROR_SECOND_ACTION_C_2
IMAGE_MIRROR_SECOND_ACTION_C_1:
        dw      XT_SET_OBJ_FLAG7_CLEAR_FLAG6
IMAGE_MIRROR_SECOND_ACTION_C_2:
        dw      XT_LIT
        dw      $79A6
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $3C
        dw      XT_LIT
        dw      $FFD8
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFC9
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_less
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_REMAINING_ACTION_C_1
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_BRANCH
        dw      IMAGE_MIRROR_REMAINING_ACTION_C_2
IMAGE_MIRROR_REMAINING_ACTION_C_1:
        dw      XT_SET_OBJ_FLAG7_CLEAR_FLAG6
IMAGE_MIRROR_REMAINING_ACTION_C_2:
        dw      XT_LIT
        dw      $79A6
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $3C
        dw      XT_LIT
        dw      $FFD8
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_ACTIONS:
        db      $04    ; action count
        dw      IMAGE_MIRROR_SETUP_ACTION    ; setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION    ; correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION    ; second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 2.
IMAGE_MIRROR_V0_3_T0_2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ5_IMAGE_MIRROR_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $02    ; initializer count
        dw      NUMBER_TRANSFORM_V0_1_T0_INIT    ; entry 0
        dw      IMAGE_MIRROR_V0_3_T0_2_INIT    ; entry 1

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02    ; initializer count
        dw      NUMBER_TRANSFORM_V2_3_T1_INIT    ; entry 0
        dw      NUMBER_PROGRESSION_T1_4_INIT    ; entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $03    ; initializer count
        dw      NUMBER_TRANSFORM_V4_5_T2_INIT    ; entry 0
        dw      VISUAL_ANALOGY_V0_1_T2_INIT    ; entry 1
        dw      IMAGE_MIRROR_V0_3_T0_2_INIT    ; entry 2

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $03    ; initializer count
        dw      NUMBER_TRANSFORM_V6_7_T3_INIT    ; entry 0
        dw      VISUAL_ANALOGY_V2_3_T3_INIT    ; entry 1
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT    ; entry 2

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $03    ; initializer count
        dw      NUMBER_TRANSFORM_V8_9_T4_INIT    ; entry 0
        dw      VISUAL_ANALOGY_V4_5_T4_INIT    ; entry 1
        dw      NUMBER_PROGRESSION_T1_4_INIT    ; entry 2

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02    ; initializer count
        dw      NUMBER_TRANSFORM_V10_11_T5_INIT    ; entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT    ; entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02    ; initializer count
        dw      NUMBER_TRANSFORM_V12_13_T6_INIT    ; entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT    ; entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02    ; initializer count
        dw      NUMBER_TRANSFORM_V4_13_T7_INIT    ; entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT    ; entry 1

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
