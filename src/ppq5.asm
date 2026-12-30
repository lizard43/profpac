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
        dw      QUESTION_ROOT_DIRECTORY                                         ; $4000 root-directory pointer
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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_01:
        db      $11,$11,$09,$23                                                 ; $4ACB X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4ACF row 00: 33333333333333333333333333333333333.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4AD8 row 01: 3.................................3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4AE1 row 02: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4AEA row 03: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4AF3 row 04: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC                             ; $4AFC row 05: 3.3.1..........1.3.111111111111.3.3.
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC                             ; $4B05 row 06: 3.3.1.11111111.1.3.111111111111.3.3.
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC                             ; $4B0E row 07: 3.3.1.1......1.1.3.111111111111.3.3.
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC                             ; $4B17 row 08: 3.3.1.1.1111.1.1.3.111111111111.3.3.
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC                             ; $4B20 row 09: 3.3.1.1.1..1.1.1.3.111111111111.3.3.
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC                             ; $4B29 row 10: 3.3.1.1.1..1.1.1.3.111111111111.3.3.
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC                             ; $4B32 row 11: 3.3.1.1.1111.1.1.3.111111111111.3.3.
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC                             ; $4B3B row 12: 3.3.1.1......1.1.3.111111111111.3.3.
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC                             ; $4B44 row 13: 3.3.1.11111111.1.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC                             ; $4B4D row 14: 3.3.1..........1.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B56 row 15: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4B5F row 16: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4B68 row 17: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4B71 row 18: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B7A row 19: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B83 row 20: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B8C row 21: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B95 row 22: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4B9E row 23: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BA7 row 24: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BB0 row 25: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BB9 row 26: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BC2 row 27: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BCB row 28: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BD4 row 29: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4BDD row 30: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4BE6 row 31: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4BEF row 32: 3.3333333333333333333333333333333.3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4BF8 row 33: 3.................................3.
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4C01 row 34: 33333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_02:
        db      $11,$11,$09,$23                                                 ; $4C0A X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4C0E row 00: 33333333333333333333333333333333333.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4C17 row 01: 3.................................3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4C20 row 02: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4C29 row 03: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4C32 row 04: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $4C3B row 05: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $4C44 row 06: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $4C4D row 07: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $4C56 row 08: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $4C5F row 09: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $4C68 row 10: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $4C71 row 11: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $4C7A row 12: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $4C83 row 13: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $4C8C row 14: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4C95 row 15: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4C9E row 16: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4CA7 row 17: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4CB0 row 18: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4CB9 row 19: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC                             ; $4CC2 row 20: 3.3.1..........1.3.111111111111.3.3.
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC                             ; $4CCB row 21: 3.3.1.11111111.1.3.111111111111.3.3.
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC                             ; $4CD4 row 22: 3.3.1.1......1.1.3.111111111111.3.3.
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC                             ; $4CDD row 23: 3.3.1.1.1111.1.1.3.111111111111.3.3.
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC                             ; $4CE6 row 24: 3.3.1.1.1..1.1.1.3.111111111111.3.3.
        db      $CC,$44,$41,$11,$31,$55,$55,$54,$CC                             ; $4CEF row 25: 3.3.1.1.1..1.1.1.3.111111111111.3.3.
        db      $CC,$44,$55,$11,$31,$55,$55,$54,$CC                             ; $4CF8 row 26: 3.3.1.1.1111.1.1.3.111111111111.3.3.
        db      $CC,$44,$00,$11,$31,$55,$55,$54,$CC                             ; $4D01 row 27: 3.3.1.1......1.1.3.111111111111.3.3.
        db      $CC,$45,$55,$51,$31,$55,$55,$54,$CC                             ; $4D0A row 28: 3.3.1.11111111.1.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$55,$55,$54,$CC                             ; $4D13 row 29: 3.3.1..........1.3.111111111111.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4D1C row 30: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4D25 row 31: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4D2E row 32: 3.3333333333333333333333333333333.3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4D37 row 33: 3.................................3.
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4D40 row 34: 33333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_03:
        db      $11,$11,$09,$23                                                 ; $4D49 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4D4D row 00: 33333333333333333333333333333333333.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4D56 row 01: 3.................................3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4D5F row 02: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4D68 row 03: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC                             ; $4D71 row 04: 3.3..............3.111111111111.3.3.
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC                             ; $4D7A row 05: 3.3..............3.1..........1.3.3.
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC                             ; $4D83 row 06: 3.3..............3.1.11111111.1.3.3.
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC                             ; $4D8C row 07: 3.3..............3.1.1......1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC                             ; $4D95 row 08: 3.3..............3.1.1.1111.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC                             ; $4D9E row 09: 3.3..............3.1.1.1..1.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC                             ; $4DA7 row 10: 3.3..............3.1.1.1..1.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC                             ; $4DB0 row 11: 3.3..............3.1.1.1111.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC                             ; $4DB9 row 12: 3.3..............3.1.1......1.1.3.3.
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC                             ; $4DC2 row 13: 3.3..............3.1.11111111.1.3.3.
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC                             ; $4DCB row 14: 3.3..............3.1..........1.3.3.
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC                             ; $4DD4 row 15: 3.3..............3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4DDD row 16: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4DE6 row 17: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4DEF row 18: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4DF8 row 19: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $4E01 row 20: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $4E0A row 21: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $4E13 row 22: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $4E1C row 23: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $4E25 row 24: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $4E2E row 25: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $4E37 row 26: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $4E40 row 27: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $4E49 row 28: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $4E52 row 29: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4E5B row 30: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4E64 row 31: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4E6D row 32: 3.3333333333333333333333333333333.3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4E76 row 33: 3.................................3.
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4E7F row 34: 33333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_04:
        db      $11,$11,$09,$23                                                 ; $4E88 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4E8C row 00: 33333333333333333333333333333333333.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4E95 row 01: 3.................................3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4E9E row 02: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EA7 row 03: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EB0 row 04: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EB9 row 05: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EC2 row 06: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4ECB row 07: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4ED4 row 08: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EDD row 09: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EE6 row 10: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EEF row 11: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4EF8 row 12: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4F01 row 13: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4F0A row 14: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4F13 row 15: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4F1C row 16: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4F25 row 17: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4F2E row 18: 3.3..............3..............3.3.
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC                             ; $4F37 row 19: 3.3..............3.111111111111.3.3.
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC                             ; $4F40 row 20: 3.3..............3.1..........1.3.3.
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC                             ; $4F49 row 21: 3.3..............3.1.11111111.1.3.3.
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC                             ; $4F52 row 22: 3.3..............3.1.1......1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC                             ; $4F5B row 23: 3.3..............3.1.1.1111.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC                             ; $4F64 row 24: 3.3..............3.1.1.1..1.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$04,$44,$CC                             ; $4F6D row 25: 3.3..............3.1.1.1..1.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$11,$54,$44,$CC                             ; $4F76 row 26: 3.3..............3.1.1.1111.1.1.3.3.
        db      $CC,$00,$00,$00,$31,$10,$00,$44,$CC                             ; $4F7F row 27: 3.3..............3.1.1......1.1.3.3.
        db      $CC,$00,$00,$00,$31,$15,$55,$44,$CC                             ; $4F88 row 28: 3.3..............3.1.11111111.1.3.3.
        db      $CC,$00,$00,$00,$31,$00,$00,$04,$CC                             ; $4F91 row 29: 3.3..............3.1..........1.3.3.
        db      $CC,$00,$00,$00,$31,$55,$55,$54,$CC                             ; $4F9A row 30: 3.3..............3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4FA3 row 31: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4FAC row 32: 3.3333333333333333333333333333333.3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4FB5 row 33: 3.................................3.
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4FBE row 34: 33333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 35 rows; 315 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_05:
        db      $11,$11,$09,$23                                                 ; $4FC7 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $4FCB row 00: 33333333333333333333333333333333333.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $4FD4 row 01: 3.................................3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $4FDD row 02: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $4FE6 row 03: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $4FEF row 04: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $4FF8 row 05: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $5001 row 06: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $500A row 07: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $5013 row 08: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $501C row 09: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $5025 row 10: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $502E row 11: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $5037 row 12: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $5040 row 13: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $5049 row 14: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $5052 row 15: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $505B row 16: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $5064 row 17: 3.3333333333333333333333333333333.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $506D row 18: 3.3..............3..............3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $5076 row 19: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $507F row 20: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $5088 row 21: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $5091 row 22: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $509A row 23: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $50A3 row 24: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$41,$11,$31,$11,$04,$44,$CC                             ; $50AC row 25: 3.3.1.1.1..1.1.1.3.1.1.1..1.1.1.3.3.
        db      $CC,$44,$55,$11,$31,$11,$54,$44,$CC                             ; $50B5 row 26: 3.3.1.1.1111.1.1.3.1.1.1111.1.1.3.3.
        db      $CC,$44,$00,$11,$31,$10,$00,$44,$CC                             ; $50BE row 27: 3.3.1.1......1.1.3.1.1......1.1.3.3.
        db      $CC,$45,$55,$51,$31,$15,$55,$44,$CC                             ; $50C7 row 28: 3.3.1.11111111.1.3.1.11111111.1.3.3.
        db      $CC,$40,$00,$01,$31,$00,$00,$04,$CC                             ; $50D0 row 29: 3.3.1..........1.3.1..........1.3.3.
        db      $CC,$55,$55,$55,$31,$55,$55,$54,$CC                             ; $50D9 row 30: 3.3.111111111111.3.111111111111.3.3.
        db      $CC,$00,$00,$00,$30,$00,$00,$00,$CC                             ; $50E2 row 31: 3.3..............3..............3.3.
        db      $CF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$CC                             ; $50EB row 32: 3.3333333333333333333333333333333.3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$0C                             ; $50F4 row 33: 3.................................3.
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $50FD row 34: 33333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; VISUAL_ANALOGY native 2-bpp image
; 9 bytes/row = 36 pixels, 26 rows; 234 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
VISUAL_ANALOGY_IMG_06:
        db      $11,$08,$09,$1A                                                 ; $5106 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00                             ; $510A row 00: ..............22222.................
        db      $00,$00,$00,$2A,$AA,$00,$00,$00,$00                             ; $5113 row 01: .............2222222................
        db      $00,$00,$00,$A0,$02,$80,$00,$00,$00                             ; $511C row 02: ............22.....22...............
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00                             ; $5125 row 03: ...........22.......22..............
        db      $00,$00,$02,$80,$00,$A0,$00,$00,$00                             ; $512E row 04: ...........22.......22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $5137 row 05: ....................22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $5140 row 06: ....................22..............
        db      $00,$00,$00,$00,$00,$A0,$00,$00,$00                             ; $5149 row 07: ....................22..............
        db      $00,$00,$00,$00,$02,$80,$00,$00,$00                             ; $5152 row 08: ...................22...............
        db      $00,$00,$00,$00,$0A,$00,$00,$00,$00                             ; $515B row 09: ..................22................
        db      $00,$00,$00,$00,$28,$00,$00,$00,$00                             ; $5164 row 10: .................22.................
        db      $00,$00,$00,$00,$A0,$00,$00,$00,$00                             ; $516D row 11: ................22..................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5176 row 12: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $517F row 13: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5188 row 14: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $5191 row 15: ...............22...................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $519A row 16: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51A3 row 17: ....................................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $51AC row 18: ...............22...................
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00                             ; $51B5 row 19: ...............22...................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51BE row 20: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51C7 row 21: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51D0 row 22: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51D9 row 23: ....................................
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00                             ; $51E2 row 24: ....................................
        db      $AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A8                             ; $51EB row 25: 22222222222222222222222222222222222.
        db      $00,$00,$90,$6E,$00,$0F,$00,$00,$01,$00,$00,$68,$9C,$FF         ; $51F4 preserved bytes
        db      $C4,$FF,$20,$FB,$C0,$FC,$00,$00,$00,$90,$6E,$00,$E2,$FF,$00,$01 ; $5202
        db      $00,$00,$78,$9C,$FF,$F1,$FF,$44,$FA,$DC,$FE,$00,$00,$00,$90,$6E ; $5212
        db      $00,$B5,$FF,$C0,$01,$00,$00,$8A,$9C,$FF,$1E,$00,$54,$FA,$68,$01 ; $5222
        db      $00,$49,$4D,$49,$4D,$CB,$4A,$88,$4E,$49,$4D,$CB,$4A,$88,$4E,$88 ; $5232
        db      $4E,$CB,$4A,$88,$4E,$0A,$4C,$0A,$4C,$0A,$4C,$0A,$4C,$49,$4D,$CB ; $5242
        db      $4A,$88,$4E,$49,$4D,$CB,$4A,$CB,$4A,$49,$4D,$CB,$4A,$CB,$4A,$88 ; $5252
        db      $4E,$0A,$4C,$CB,$4A,$49,$4D,$CB,$4A,$0A,$4C,$49,$4D,$88,$4E,$C7 ; $5262
        db      $4F,$49,$4D,$88,$4E,$88,$4E,$88,$4E,$C0,$00,$00,$C0,$C0,$00,$00 ; $5272
        db      $00,$40,$00,$C0,$00,$00,$C0,$00,$00,$C0,$00,$C0,$C0,$40,$C0,$C0 ; $5282
        db      $00,$00,$00,$80,$80,$00,$C0,$C0,$00,$C0,$40,$C0,$C0,$C0,$42,$FF ; $5292
        db      $42,$AE,$42,$08,$43,$ED,$42,$C9,$42,$F4,$51,$09,$52,$1E,$52     ; $52A2 preserved bytes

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

        db      $01                                                             ; $52D1 preserved bytes
        db      $20,$06,$69,$73,$20,$74,$6F,$20,$03,$61,$73,$20                 ; $52D2 preserved bytes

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
        db      $04                                                             ; $5463 action count
        dw      VISUAL_ANALOGY_SETUP_ACTION                                     ; $5464 setup action
        dw      VISUAL_ANALOGY_CORRECT_ACTION                                   ; $5466 correct answer
        dw      VISUAL_ANALOGY_SECOND_ACTION                                    ; $5468 second answer
        dw      VISUAL_ANALOGY_REMAINING_ACTION                                 ; $546A remaining answer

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
        db      $0A,$10,$06,$21,$1A,$20,$30,$15,$55                             ; $54AC
        db      $55,$55,$55,$00,$45,$55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40 ; $54B5
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $54C5
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $54D5
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $54E5
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $54F5
        db      $05,$40,$54,$00,$00,$00,$05,$40,$50,$00,$00,$00,$01,$40,$00,$00 ; $5505
        db      $00,$00,$00,$00,$50,$00,$00,$00,$01,$40,$54,$00,$00,$00,$05,$40 ; $5515
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5525
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5535
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5545
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5555
        db      $05,$40,$51,$55,$55,$55,$51,$40,$45,$55,$55,$55,$54,$40,$15,$55 ; $5565
        db      $55,$55,$55,$00,$F8,$0F,$01,$1F,$1A,$20,$30,$04,$14,$54,$54,$54 ; $5575
        db      $54,$54,$54,$54,$54,$54,$54,$54,$54,$14,$00,$14,$54,$54,$54,$54 ; $5585
        db      $54,$54,$54,$54,$54,$54,$54,$54,$14,$04,$0A,$10,$06,$21,$1A,$20 ; $5595
        db      $30,$15,$55,$55,$55,$55,$00,$05,$55,$55,$55,$54,$40,$01,$55,$55 ; $55A5
        db      $55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00 ; $55B5
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05 ; $55C5
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00 ; $55D5
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00 ; $55E5
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01,$55,$55,$55,$51 ; $55F5
        db      $40,$05,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00 ; $5605
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54 ; $5615
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00 ; $5625
        db      $00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00 ; $5635
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54 ; $5645
        db      $00,$00,$00,$00,$00,$51,$55,$55,$55,$50,$00,$45,$55,$55,$55,$54 ; $5655
        db      $00,$15,$55,$55,$55,$55,$00,$09,$10,$05,$21,$1A,$20,$30,$55,$55 ; $5665
        db      $55,$55,$54,$15,$55,$55,$55,$51,$05,$55,$55,$55,$45,$00,$00,$00 ; $5675
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00 ; $5685
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15 ; $5695
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00 ; $56A5
        db      $00,$00,$00,$15,$00,$00,$00,$00,$15,$05,$55,$55,$55,$45,$15,$55 ; $56B5
        db      $55,$55,$50,$05,$55,$55,$55,$45,$00,$00,$00,$00,$15,$00,$00,$00 ; $56C5
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00 ; $56D5
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15 ; $56E5
        db      $00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00 ; $56F5
        db      $00,$00,$00,$15,$05,$55,$55,$55,$45,$15,$55,$55,$55,$51,$55,$55 ; $5705
        db      $55,$55,$54,$0A,$0F,$06,$1F,$1A,$20,$30,$40,$00,$00,$00,$00,$40 ; $5715
        db      $50,$00,$00,$00,$01,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5725
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5735
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5745
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5755
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55 ; $5765
        db      $55,$55,$51,$40,$05,$55,$55,$55,$54,$00,$01,$55,$55,$55,$51,$40 ; $5775
        db      $00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00 ; $5785
        db      $05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00 ; $5795
        db      $00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40 ; $57A5
        db      $00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00 ; $57B5
        db      $05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$01,$40,$00,$00 ; $57C5
        db      $00,$00,$00,$40,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55 ; $57D5
        db      $00,$45,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00 ; $57E5
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54 ; $57F5
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00 ; $5805
        db      $00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00 ; $5815
        db      $00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54 ; $5825
        db      $00,$00,$00,$00,$00,$51,$55,$55,$55,$50,$00,$05,$55,$55,$55,$54 ; $5835
        db      $00,$01,$55,$55,$55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00 ; $5845
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00 ; $5855
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05 ; $5865
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00 ; $5875
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01 ; $5885
        db      $55,$55,$55,$51,$40,$05,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55 ; $5895
        db      $00,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55,$00,$45,$55 ; $58A5
        db      $55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00,$00,$00,$00,$00 ; $58B5
        db      $54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00 ; $58C5
        db      $00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00 ; $58D5
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00 ; $58E5
        db      $54,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$54,$00,$00,$00 ; $58F5
        db      $00,$00,$51,$55,$55,$55,$50,$00,$05,$55,$55,$55,$54,$00,$51,$55 ; $5905
        db      $55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5915
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5925
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5935
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5945
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55,$55,$55 ; $5955
        db      $51,$40,$45,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55,$00,$09,$10 ; $5965
        db      $05,$20,$1A,$20,$30,$55,$55,$55,$55,$54,$15,$55,$55,$55,$51,$05 ; $5975
        db      $55,$55,$55,$45,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00 ; $5985
        db      $00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00 ; $5995
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00 ; $59A5
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15 ; $59B5
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00 ; $59C5
        db      $00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00 ; $59D5
        db      $00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00 ; $59E5
        db      $00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00 ; $59F5
        db      $15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$15,$00,$00,$00,$00,$05 ; $5A05
        db      $00,$00,$00,$00,$01,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55 ; $5A15
        db      $55,$00,$45,$55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40,$54,$00 ; $5A25
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5A35
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5A45
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5A55
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5A65
        db      $54,$00,$00,$00,$05,$40,$51,$55,$55,$55,$51,$40,$05,$55,$55,$55 ; $5A75
        db      $54,$00,$51,$55,$55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5A85
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5A95
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5AA5
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5AB5
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5AC5
        db      $51,$55,$55,$55,$51,$40,$45,$55,$55,$55,$54,$40,$15,$55,$55,$55 ; $5AD5
        db      $55,$00,$0A,$10,$06,$21,$1A,$20,$30,$15,$55,$55,$55,$55,$00,$45 ; $5AE5
        db      $55,$55,$55,$54,$40,$51,$55,$55,$55,$51,$40,$54,$00,$00,$00,$05 ; $5AF5
        db      $40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00 ; $5B05
        db      $00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54 ; $5B15
        db      $00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05 ; $5B25
        db      $40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00 ; $5B35
        db      $00,$05,$40,$51,$55,$55,$55,$51,$40,$05,$55,$55,$55,$54,$00,$01 ; $5B45
        db      $55,$55,$55,$51,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05 ; $5B55
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00 ; $5B65
        db      $00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00 ; $5B75
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05 ; $5B85
        db      $40,$00,$00,$00,$00,$05,$40,$00,$00,$00,$00,$05,$40,$01,$55,$55 ; $5B95
        db      $55,$51,$40,$05,$55,$55,$55,$54,$40,$15,$55,$55,$55,$55,$00,$09 ; $5BA5
        db      $10,$05,$21,$1A,$20,$30,$55,$55,$55,$55,$54,$15,$55,$55,$55,$50 ; $5BB5
        db      $05,$55,$55,$55,$40,$00,$00,$00,$00,$00,$00,$00,$54,$00,$00,$00 ; $5BC5
        db      $00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00 ; $5BD5
        db      $54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54 ; $5BE5
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00 ; $5BF5
        db      $00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00 ; $5C05
        db      $00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00 ; $5C15
        db      $00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00 ; $5C25
        db      $54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54 ; $5C35
        db      $00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00,$00,$00,$00,$54,$00 ; $5C45
        db      $00,$00,$00,$54,$00,$00,$00,$00,$10,$00,$00,$0A,$10,$06,$20,$1A ; $5C55
        db      $20,$30,$15,$55,$55,$55,$55,$00,$45,$55,$55,$55,$54,$40,$51,$55 ; $5C65
        db      $55,$55,$51,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5C75
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00 ; $5C85
        db      $05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00 ; $5C95
        db      $00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40 ; $5CA5
        db      $54,$00,$00,$00,$05,$40,$54,$00,$00,$00,$05,$40,$51,$55,$55,$55 ; $5CB5
        db      $51,$40,$05,$55,$55,$55,$54,$00,$51,$55,$55,$55,$50,$00,$54,$00 ; $5CC5
        db      $00,$00,$00,$00,$54,$54,$00,$00,$00,$00,$54,$55,$00,$00,$00,$00 ; $5CD5
        db      $54,$15,$40,$00,$00,$00,$54,$05,$50,$00,$00,$00,$54,$01,$54,$00 ; $5CE5
        db      $00,$00,$54,$00,$55,$00,$00,$00,$54,$00,$15,$40,$00,$00,$54,$00 ; $5CF5
        db      $05,$50,$00,$00,$54,$00,$01,$54,$00,$00,$54,$00,$00,$55,$00,$00 ; $5D05
        db      $54,$00,$00,$15,$40,$00,$50,$00,$00,$05,$50,$00,$40,$00,$00,$01 ; $5D15
        db      $54,$00,$CF,$12,$01,$0A,$F2,$2A,$12,$01,$2E,$12,$01,$5E,$12,$01 ; $5D25
        db      $2E,$71,$2B,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$FD,$00,$CF,$09 ; $5D35
        db      $01,$80,$00,$12,$01,$40,$12,$01,$60,$71,$2B,$12,$01,$30,$F2,$2A ; $5D45
        db      $30,$01,$12,$01,$02,$12,$01,$03,$09,$01,$FC,$FF,$2A,$01,$09,$01 ; $5D55
        db      $FF,$00,$09,$01,$F9,$FF,$BB,$2B,$FD,$00,$CF,$09,$01,$FC,$F2,$36 ; $5D65
        db      $01,$49,$05,$53,$01,$FD,$00,$CF,$09,$01,$FB,$F2,$36,$01,$49,$05 ; $5D75
        db      $53,$01,$FD,$00,$CF,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$FD,$00 ; $5D85
        db      $CF,$2A,$01,$09,$01,$6D,$FD,$EF,$2B,$12,$01,$00,$12,$01,$00,$2E ; $5D95
        db      $2B,$12,$01,$03,$A8,$2B,$12,$01,$0A,$F2,$2A,$12,$01,$2E,$12,$01 ; $5DA5
        db      $5E,$12,$01,$2E,$71,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00 ; $5DB5
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8 ; $5DC5
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D ; $5DD5
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02 ; $5DE5
        db      $A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E ; $5DF5
        db      $2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$04,$A8,$2B,$12,$01,$00 ; $5E05
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8 ; $5E15
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D ; $5E25
        db      $12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02 ; $5E35
        db      $A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E ; $5E45
        db      $2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00 ; $5E55
        db      $12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8 ; $5E65
        db      $2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$06,$A8,$2B,$8C,$2B ; $5E75
        db      $FD,$00,$CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$0A,$F2,$2A ; $5E85
        db      $12,$01,$2E,$12,$01,$5E,$12,$01,$2E,$71,$2B,$89,$5D,$12,$01,$03 ; $5E95
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89 ; $5EA5
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01 ; $5EB5
        db      $02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00 ; $5EC5
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01 ; $5ED5
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$04 ; $5EE5
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89 ; $5EF5
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01 ; $5F05
        db      $02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00 ; $5F15
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03,$A8,$2B,$12,$01 ; $5F25
        db      $00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89,$5D,$12,$01,$03 ; $5F35
        db      $A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$89 ; $5F45
        db      $5D,$12,$01,$03,$A8,$2B,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01 ; $5F55
        db      $06,$A8,$2B,$8C,$2B,$FD,$00,$CF,$95,$5D,$87,$5E,$FD,$00,$CF,$2A ; $5F65
        db      $01,$09,$01,$6D,$FD,$EF,$2B,$09,$01,$FC,$F2,$3F,$05,$27,$5D,$12 ; $5F75
        db      $01,$03,$A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$6F,$5D,$12,$01,$0A ; $5F85
        db      $1C,$02,$EA,$03,$82,$5F,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$3D ; $5F95
        db      $FD,$EF,$2B,$09,$01,$FB,$F2,$3F,$05,$12,$01,$00,$12,$01,$00,$2E ; $5FA5
        db      $2B,$12,$01,$03,$A8,$2B,$27,$5D,$12,$01,$03,$A8,$2B,$EA,$3F,$12 ; $5FB5
        db      $01,$02,$A8,$2B,$7C,$5D,$12,$01,$0A,$1C,$02,$EA,$03,$BB,$5F,$8C ; $5FC5
        db      $2B,$FD,$00,$CF,$73,$5F,$9F,$5F,$FD,$00,$0F,$0E,$04,$0F,$1A,$20 ; $5FD5
        db      $30,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50 ; $5FE5
        db      $00,$00,$05,$50,$00,$00,$05,$50,$00,$55,$55,$55,$55,$55,$55,$55 ; $5FF5
        db      $55,$55,$55,$55,$55,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50 ; $6005
        db      $00,$00,$05,$50,$00,$00,$05,$50,$00,$00,$05,$50,$00             ; $6015 preserved bytes
; -----------------------------------------------------------------------------
; OPERATION_SEQUENCE native 2-bpp image
; 4 bytes/row = 16 pixels, 3 rows; 12 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
OPERATION_SEQUENCE_IMG_01:
        db      $0F,$08,$04,$03                                                 ; $6022 X reference, Y reference, source-byte width, height
        db      $1A,$20,$30,$55                                                 ; $6026 row 00: .122.2...3..1111
        db      $55,$55,$55,$55                                                 ; $602A row 01: 1111111111111111
        db      $55,$55,$55,$55                                                 ; $602E row 02: 1111111111111111
        db      $55,$55,$55                                                     ; $6032 preserved bytes
        db      $0F,$0E,$04,$0F,$1A,$20,$30,$00,$01,$40,$00,$00,$05,$50,$00,$00 ; $6035
        db      $05,$50,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$55 ; $6045
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$00,$00,$00,$00,$00 ; $6055
        db      $00,$00,$00,$00,$01,$40,$00,$00,$05,$50,$00,$00,$05,$50,$00,$00 ; $6065
        db      $01,$40,$00,$10,$0C,$05,$0D,$1A,$20,$30,$55,$00,$00,$15,$40,$15 ; $6075
        db      $40,$00,$55,$00,$05,$50,$01,$54,$00,$01,$54,$05,$50,$00,$00,$55 ; $6085
        db      $15,$40,$00,$00,$15,$55,$00,$00,$00,$05,$54,$00,$00,$00,$15,$55 ; $6095
        db      $00,$00,$00,$55,$15,$40,$00,$01,$54,$05,$50,$00,$05,$50,$01,$54 ; $60A5
        db      $00,$15,$40,$00,$55,$00,$55,$00,$00,$15,$40                     ; $60B5 preserved bytes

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
        db      $20,$20,$0E,$3F,$00,$00,$00,$3F,$F0,$00,$00,$00,$00,$00,$00,$00 ; $6135
        db      $00,$00,$00,$00,$00,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6145
        db      $00,$00,$00,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $6155
        db      $00,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF ; $6165
        db      $FF,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$C0 ; $6175
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00 ; $6185
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00 ; $6195
        db      $00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00 ; $61A5
        db      $00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00 ; $61B5
        db      $00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $61C5
        db      $00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF ; $61D5
        db      $FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$F0 ; $61E5
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$03,$C0,$00,$00 ; $61F5
        db      $00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$F0,$00,$00,$00,$00,$00 ; $6205
        db      $00,$00,$00,$00,$00,$00,$03,$FF,$FF,$40,$00,$00,$00,$00,$00,$00 ; $6215
        db      $00,$00,$00,$00,$0F,$FF,$FF,$C0,$00,$00,$FF,$00,$00,$00,$00,$00 ; $6225
        db      $00,$00,$0F,$FF,$FF,$C0,$00,$03,$FF,$0F,$00,$00,$00,$00,$00,$00 ; $6235
        db      $3F,$FF,$FF,$C0,$CF,$0F,$FF,$CF,$FC,$00,$00,$00,$00,$00,$FF,$FF ; $6245
        db      $FF,$C3,$FF,$CF,$FF,$CF,$FF,$F0,$00,$00,$00,$00,$FF,$FF,$FF,$C3 ; $6255
        db      $FF,$C3,$FF,$CF,$FF,$FC,$00,$00,$00,$03,$FF,$FF,$FF,$C3,$FF,$F3 ; $6265
        db      $FF,$CF,$FF,$FF,$00,$00,$00,$03,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$3F ; $6275
        db      $FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$3F,$F0,$FF ; $6285
        db      $FC,$00,$00,$0F,$FF,$FF,$FF,$01,$FF,$F4,$FF,$3F,$0F,$FF,$FF,$00 ; $6295
        db      $00,$0F,$FF,$F0,$00,$FF,$FF,$F0,$FF,$3F,$3F,$FF,$FD,$C0,$00,$3F ; $62A5
        db      $FF,$FF,$F3,$FC,$FF,$FC,$FF,$0C,$3F,$FF,$FF,$C0,$00,$3F,$FF,$FF ; $62B5
        db      $FC,$FF,$3F,$F0,$7C,$00,$FF,$FF,$FF,$C0,$00,$FF,$FF,$FF,$FF,$3F ; $62C5
        db      $CF,$00,$00,$00,$FF,$FF,$F7,$C0,$00,$FF,$FF,$FF,$FF,$0F,$F0,$3F ; $62D5
        db      $FF,$FF,$FF,$FF,$FF,$C0,$03,$FF,$FF,$FF,$FF,$CF,$C0,$C0,$0F,$FF ; $62E5
        db      $FF,$FF,$FF,$C0,$0F,$FF,$FF,$FF,$FF,$F3,$C0,$EA,$A3,$FF,$F7,$FF ; $62F5
        db      $FF,$00,$3F,$FF,$FF,$FF,$FF,$F3,$C0,$EA,$A3,$FF,$F5,$FF,$F0,$3C ; $6305
        db      $FC,$FF,$FF,$FF,$FF,$FC,$F0,$EA,$A3,$FF,$FD,$FF,$C0,$FF,$FC,$FF ; $6315
        db      $FF,$FF,$FF,$FF,$F0,$EA,$A3,$FF,$F7,$FC,$03,$FF,$FC,$FF,$FF,$FF ; $6325
        db      $FF,$FF,$F0,$EA,$8F,$FF,$FF,$00,$3D,$FF,$FC,$FF,$FF,$FF,$FF,$FF ; $6335
        db      $C0,$3F,$FF,$FF,$F0,$0F,$FF,$FF,$FC,$3F,$FF,$FF,$FF,$FF,$CC,$00 ; $6345
        db      $00,$00,$03,$FF,$FF,$7F,$FC,$3F,$FF,$FF,$FF,$FF,$C3,$03,$FF,$FF ; $6355
        db      $FF,$FF,$7F,$7F,$FF,$0F,$FF,$FF,$FF,$FF,$0C,$A8,$0F,$FF,$FF,$FF ; $6365
        db      $FF,$7C,$FF,$C3,$FF,$FF,$FF,$FF,$0F,$AA,$8F,$FF,$FF,$FF,$FF,$70 ; $6375
        db      $FF,$00,$FF,$FF,$FF,$F0,$0E,$AA,$8F,$D7,$FF,$FF,$FD,$C0,$FC,$33 ; $6385
        db      $FF,$FF,$FF,$0D,$0F,$AA,$8F,$D7,$FF,$FF,$FD,$00,$FF,$FF,$FF,$FF ; $6395
        db      $C3,$07,$43,$E8,$3F,$F7,$FF,$FF,$F0,$00,$FF,$FF,$FF,$C3,$1D,$FC ; $63A5
        db      $00,$0F,$FF,$F7,$FF,$F0,$03,$00,$FF,$CF,$FF,$FF,$FD,$3C,$FF,$F0 ; $63B5
        db      $00,$00,$00,$00,$FF,$00,$FF,$F3,$FF,$FF,$FF,$F3,$00,$0F,$FF,$FF ; $63C5
        db      $FF,$FF,$FF,$00,$F0,$F3,$FF,$FF,$FF,$C3,$AA,$A3,$FF,$FF,$FF,$FF ; $63D5
        db      $FF,$00,$FF,$C3,$FF,$FF,$FF,$F3,$AA,$A8,$FF,$FF,$FF,$F7,$FC,$00 ; $63E5
        db      $FF,$F3,$FF,$FF,$FF,$F3,$AA,$A8,$FF,$FF,$FF,$F7,$FC,$00,$FF,$F3 ; $63F5
        db      $FF,$FF,$FF,$F3,$AA,$83,$FD,$7F,$FF,$F7,$F0,$00,$FF,$F3,$FF,$FF ; $6405
        db      $FF,$F0,$FF,$FF,$FD,$FF,$FF,$F3,$C0,$00,$3F,$F3,$FF,$FF,$FF,$FC ; $6415
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0F,$FC,$FF,$FF,$FF,$FF,$C3,$FF ; $6425
        db      $FF,$FF,$FF,$FF,$00,$00,$0F,$FC,$3F,$FF,$FF,$FF,$CC,$03,$F5,$CF ; $6435
        db      $FF,$DF,$C0,$00,$0F,$FF,$3F,$FF,$FF,$FF,$0E,$A8,$FD,$FF,$FF,$DF ; $6445
        db      $C0,$00,$03,$F0,$0F,$FF,$FF,$FF,$CE,$A8,$F7,$FF,$FF,$7F,$00,$00 ; $6455
        db      $00,$FD,$C3,$FF,$FF,$FF,$CE,$A3,$F7,$7F,$FF,$5C,$00,$00,$00,$FD ; $6465
        db      $F0,$FF,$FF,$FF,$F3,$FF,$FF,$7F,$FF,$C0,$00,$00,$00,$3F,$C0,$3F ; $6475
        db      $FF,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$FF,$FF ; $6485
        db      $FF,$CF,$FF,$03,$00,$00,$00,$00,$00,$00,$00,$00,$3F,$FF,$FF,$C3 ; $6495
        db      $FF,$CC,$00,$00,$00,$00,$0D,$00,$00,$0F,$0F,$0D,$0D,$06,$06,$00 ; $64A5
        db      $00,$01,$01,$10,$20,$30,$00,$00,$00,$00,$0D,$06,$06,$0F,$03,$07 ; $64B5
        db      $00,$0F,$00,$04,$04,$04,$08,$08,$08,$00,$00,$00,$00,$0E,$07,$08 ; $64C5
        db      $00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A,$00,$00,$00,$0B,$0F,$0D ; $64D5
        db      $00,$0F,$07,$00,$0F,$0F,$0F,$00,$00,$90,$88,$FF,$AB,$FF,$00,$00 ; $64E5
        db      $00,$00,$00,$90,$EC,$FF,$AB,$FF,$00,$00,$00,$00,$00,$90,$50,$00 ; $64F5
        db      $AB,$FF,$00,$00,$00,$EC,$64,$F6,$64,$00,$65,$D9,$57,$B4,$64,$B4 ; $6505
        db      $64,$1A,$5A,$B4,$64,$B4,$64,$79,$55,$6C,$56,$B4,$64,$18,$57,$9F ; $6515
        db      $55,$B4,$64,$18,$57,$1A,$5A,$B4,$64,$A6,$58,$A6,$58,$B4,$64,$79 ; $6525
        db      $55,$AC,$54,$1A,$5A,$79,$55,$1A,$5A,$B4,$64,$10,$65,$16,$65,$1C ; $6535
        db      $65,$22,$65,$28,$65,$2E,$65,$34,$65,$3A,$65,$01,$20,$25,$66,$72 ; $6545
        db      $6F,$6D,$20,$6C,$65,$66,$74,$20,$74,$6F,$20,$72,$69,$67,$68,$74 ; $6555
        db      $20,$77,$68,$69,$63,$68,$20,$73,$65,$71,$75,$65,$6E,$63,$65,$20 ; $6565
        db      $6F,$66,$20,$2D,$6F,$70,$65,$72,$61,$74,$69,$6F,$6E,$73,$20,$77 ; $6575
        db      $6F,$75,$6C,$64,$20,$61,$72,$72,$69,$76,$65,$20,$61,$74,$20,$74 ; $6585
        db      $68,$65,$20,$67,$69,$76,$65,$6E,$20,$72,$65,$73,$75,$6C,$74,$20 ; $6595
        db      $3F,$DF,$5F,$22,$60,$78,$60,$35,$60,$DF,$5F,$22,$60,$35,$60,$DF ; $65A5
        db      $5F,$35,$60,$DF,$5F,$35,$60,$DF,$5F,$DF,$5F,$35,$60,$DF,$5F,$78 ; $65B5
        db      $60,$78,$60,$DF,$5F,$DF,$5F,$DF,$5F,$78,$60,$22,$60,$DF,$5F,$DF ; $65C5
        db      $5F,$78,$60,$78,$60,$22,$60,$78,$60,$AE,$65,$B4,$65,$BA,$65,$C0 ; $65D5
        db      $65,$C6,$65,$CC,$65,$D2,$65,$D8,$65,$D8,$65,$AE,$65,$C6,$65,$BA ; $65E5
        db      $65,$CC,$65,$C6,$65,$AE,$65,$D2,$65,$C6,$65,$D8,$65,$D2,$65,$B4 ; $65F5
        db      $65,$D8,$65,$C0,$65,$BA,$65,$C6,$65,$CF,$93,$2C,$12,$01,$14,$09 ; $6605
        db      $01,$C4,$FF,$54,$1D,$09,$01,$35,$61,$B4,$1C,$09,$01,$E8,$03,$6B ; $6615
        db      $1D,$12,$01,$04,$09,$01,$EA,$F6,$32,$05,$12,$01,$02,$40,$1F,$09 ; $6625
        db      $01,$E8,$03,$6B,$1D,$2A,$01,$71,$1C,$51,$1C,$E9,$19,$09,$01,$18 ; $6635
        db      $FC,$6B,$1D,$09,$01,$E7,$FF,$71,$1C,$51,$1C,$E9,$19,$09,$01,$EA ; $6645
        db      $F6,$36,$01,$44,$05,$53,$01,$DE,$01,$EA,$03,$34,$66,$37,$23,$FD ; $6655
        db      $00                                                             ; $6665 preserved bytes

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
        db      $04                                                             ; $6822 action count
        dw      OPERATION_SEQUENCE_SETUP_ACTION                                 ; $6823 setup action
        dw      OPERATION_SEQUENCE_CORRECT_ACTION                               ; $6825 correct answer
        dw      OPERATION_SEQUENCE_SECOND_ACTION                                ; $6827 second answer
        dw      OPERATION_SEQUENCE_REMAINING_ACTION                             ; $6829 remaining answer

; Rooted by tier slots 3, 5, 6, 7.
OPERATION_SEQUENCE_T3_5_6_7_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ5_OPERATION_SEQUENCE_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$01,$01,$00,$00,$00,$90,$28                             ; $6832
        db      $00,$0A,$00,$00,$00,$00,$00,$00,$90,$28,$00,$DF,$FF,$00,$00,$00 ; $683B
        db      $00,$00,$90,$28,$00,$B4,$FF,$00,$00,$00,$37,$68,$41,$68,$4B,$68 ; $684B
        db      $01,$20,$13,$74,$68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72,$20,$74 ; $685B
        db      $75,$72,$6E,$65,$64,$20,$13,$20,$20,$20,$75,$70,$73,$69,$64,$65 ; $686B
        db      $20,$64,$6F,$77,$6E,$20,$69,$73,$20,$3F,$12,$20,$20,$20,$20,$74 ; $687B
        db      $68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72,$20,$69,$6E,$13,$20,$72 ; $688B
        db      $65,$76,$65,$72,$73,$65,$20,$6F,$72,$64,$65,$72,$20,$69,$73,$20 ; $689B
        db      $3F,$11,$20,$20,$20,$74,$68,$69,$73,$20,$6E,$75,$6D,$62,$65,$72 ; $68AB
        db      $20,$69,$73,$10,$20,$20,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20 ; $68BB
        db      $61,$73,$20,$3F,$5D,$68,$85,$68,$AC,$68,$71,$68,$98,$68,$BE,$68 ; $68CB
        db      $0B,$00,$81,$05,$AC,$54,$05,$79,$55,$05,$9F,$55,$05,$6C,$56,$05 ; $68DB
        db      $18,$57,$05,$D9,$57,$05,$A6,$58,$05,$73,$59,$05,$1A,$5A,$05,$E7 ; $68EB
        db      $5A,$05,$32,$68,$00,$DE,$68,$83,$FF,$9B,$FF,$B3,$FF,$CB,$FF,$E3 ; $68FB
        db      $FF,$8A,$00,$72,$00,$5A,$00,$42,$00,$2A,$00,$2A,$00,$42,$00,$5A ; $690B
        db      $00,$72,$00,$8A,$00,$2A,$00,$42,$00,$5C,$00,$76,$00,$8C,$00,$AC ; $691B
        db      $54,$73,$59,$73,$59,$6C,$56,$18,$57,$73,$59,$73,$59,$6C,$56,$18 ; $692B
        db      $57,$D9,$57,$AC,$54,$6C,$56,$9F,$55,$9F,$55,$AC,$54,$6C,$56,$9F ; $693B
        db      $55,$18,$57,$6C,$56,$D9,$57,$6C,$56,$A6,$58,$9F,$55,$E7,$5A,$9F ; $694B
        db      $55,$73,$59,$A6,$58,$AC,$54,$A6,$58,$E7,$5A,$D9,$57,$E7,$5A,$73 ; $695B
        db      $59,$E7,$5A,$9F,$55,$E7,$5A,$E7,$5A,$6C,$56,$A6,$58,$A6,$58,$E7 ; $696B
        db      $5A,$A6,$58,$1A,$5A,$A6,$58,$A6,$58,$D9,$57,$9F,$55,$D9,$57,$9F ; $697B
        db      $55,$18,$57,$9F,$55,$9F,$55,$E7,$5A,$D9,$57,$D9,$57,$9F,$55,$A6 ; $698B
        db      $58,$A6,$58,$E7,$5A,$D9,$57,$E7,$5A,$A6,$58,$A6,$58,$E7,$5A,$A6 ; $699B
        db      $58,$E7,$5A,$A6,$58,$A6,$58,$E7,$5A,$E7,$5A,$9F,$55,$D9,$57,$D9 ; $69AB
        db      $57,$9F,$55,$D9,$57,$9F,$55,$D9,$57,$D9,$57,$9F,$55,$9F,$55,$A6 ; $69BB
        db      $58,$60,$5C,$6C,$56,$A6,$58,$B4,$5B,$00,$00,$40,$40,$00,$2A,$69 ; $69CB
        db      $34,$69,$3E,$69,$48,$69,$52,$69,$5C,$69,$66,$69,$70,$69,$7A,$69 ; $69DB
        db      $84,$69,$8E,$69,$98,$69,$A2,$69,$AC,$69,$B6,$69,$C0,$69,$CF,$99 ; $69EB
        db      $15,$A8,$1E,$09,$01,$DF,$FF,$3C,$1D,$12,$01,$04,$09,$01,$FA,$F2 ; $69FB
        db      $32,$05,$6C,$5F,$14,$1F,$09,$01,$FA,$F2,$53,$01,$25,$01,$02,$69 ; $6A0B
        db      $4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$36,$DF,$1B,$E9 ; $6A1B
        db      $19,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$09,$01,$FA,$F2,$53,$01,$A6 ; $6A2B
        db      $01,$5A,$01,$4C,$01,$B4,$1C,$34,$1E,$09,$01,$FA,$F2,$36,$01,$44 ; $6A3B
        db      $05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03,$0D,$6A,$02,$23,$54 ; $6A4B
        db      $22,$FD,$00,$CF,$99,$15,$A8,$1E,$D8,$5F,$E7,$15,$34,$8B,$2A,$01 ; $6A5B
        db      $25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01 ; $6A6B
        db      $34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF,$99,$15,$A8,$1E ; $6A7B
        db      $34,$8B,$30,$01,$25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68 ; $6A8B
        db      $B4,$1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF ; $6A9B
        db      $99,$15,$A8,$1E,$34,$8B,$12,$01,$02,$25,$01,$0C,$69,$4C,$01,$24 ; $6AAB
        db      $1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23 ; $6ABB
        db      $54,$22,$FD,$00,$CF,$99,$15,$A8,$1E,$34,$8B,$12,$01,$03,$25,$01 ; $6ACB
        db      $0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4,$1C,$12,$01,$34,$DF ; $6ADB
        db      $1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$CF,$99,$15,$A8,$1E,$34,$8B ; $6AEB
        db      $12,$01,$04,$25,$01,$0C,$69,$4C,$01,$24,$1D,$09,$01,$DB,$68,$B4 ; $6AFB
        db      $1C,$12,$01,$34,$DF,$1B,$E9,$19,$02,$23,$54,$22,$FD,$00,$01,$F9 ; $6B0B
        db      $69,$05,$5E,$6A,$86,$6A,$AA,$6A,$CF,$6A,$F4,$6A                 ; $6B1B preserved bytes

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

        db      $0A,$00                                                         ; $6BD9 preserved bytes
        db      $DF,$FF,$B4,$FF,$CF,$09,$01,$1C,$6B,$BB,$22,$F7,$15,$12,$01,$05 ; $6BDB
        db      $2A,$01,$6F,$02,$A8,$1E,$B8,$02,$25,$01,$20,$69,$4C,$01,$24,$1D ; $6BEB
        db      $B8,$02,$1A,$01,$D4,$69,$53,$01,$03,$1F,$B8,$02,$25,$01,$CA,$69 ; $6BFB
        db      $4C,$01,$F2,$2C,$8A,$02,$37,$23,$FD,$00,$CF,$E9,$1E,$12,$01,$04 ; $6C0B
        db      $09,$01,$F2,$F5,$32,$05,$09,$01,$F2,$F5,$53,$01,$25,$01,$0C,$69 ; $6C1B
        db      $4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$09,$01,$F2,$F5 ; $6C2B
        db      $53,$01,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$09,$01,$F2,$F5,$36,$01 ; $6C3B
        db      $44,$05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03,$21,$6C,$FD,$00 ; $6C4B
        db      $CF,$12,$01,$04,$09,$01,$F2,$F5,$32,$05,$09,$01,$F2,$F5,$53,$01 ; $6C5B
        db      $25,$01,$0C,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01 ; $6C6B
        db      $09,$01,$F2,$F5,$53,$01,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$09,$01 ; $6C7B
        db      $F2,$F5,$36,$01,$44,$05,$53,$01,$09,$01,$FF,$00,$CF,$01,$EA,$03 ; $6C8B
        db      $65,$6C,$FD,$00,$CF,$12,$01,$04,$09,$01,$F8,$F2,$32,$05,$09,$01 ; $6C9B
        db      $F8,$F2,$53,$01,$25,$01,$16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01 ; $6CAB
        db      $D9,$69,$4C,$01,$09,$01,$F8,$F2,$53,$01,$A6,$01,$5A,$01,$4C,$01 ; $6CBB
        db      $F2,$2C,$09,$01,$F8,$F2,$36,$01,$44,$05,$53,$01,$09,$01,$FF,$00 ; $6CCB
        db      $CF,$01,$EA,$03,$A9,$6C,$FD,$00,$CF,$E9,$1E,$12,$01,$05,$2A,$01 ; $6CDB
        db      $6F,$02,$B8,$02,$25,$01,$16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01 ; $6CEB
        db      $D9,$69,$4C,$01,$B8,$02,$A6,$01,$5A,$01,$4C,$01,$F2,$2C,$8A,$02 ; $6CFB
        db      $FD,$00,$CF,$C2,$1E,$12,$01,$05,$2A,$01,$6F,$02,$B8,$02,$25,$01 ; $6D0B
        db      $16,$69,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$D9,$69,$4C,$01,$B8,$02 ; $6D1B
        db      $A6,$01,$5A,$01,$4C,$01,$F2,$2C,$8A,$02,$FD,$00,$15,$6C,$5B,$6C ; $6D2B
        db      $9F,$6C,$E3,$6C,$15,$6C,$5B,$6C,$0D,$6D,$9F,$6C,$15,$6C         ; $6D3B preserved bytes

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
        db      $04                                                             ; $6E97 action count
        dw      NUMBER_TRANSFORM_SETUP_ACTION                                   ; $6E98 setup action
        dw      NUMBER_TRANSFORM_CORRECT_ACTION                                 ; $6E9A correct answer
        dw      NUMBER_TRANSFORM_SECOND_ACTION                                  ; $6E9C second answer
        dw      NUMBER_TRANSFORM_REMAINING_ACTION                               ; $6E9E remaining answer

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_01:
        db      $0C,$0C,$07,$19                                                 ; $6F8B X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $6F8F row 00: 2222222222222222222222222...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6F96 row 01: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6F9D row 02: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6FA4 row 03: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6FAB row 04: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6FB2 row 05: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6FB9 row 06: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $6FC0 row 07: 233333332.......2.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $6FC7 row 08: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FCE row 09: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FD5 row 10: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FDC row 11: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FE3 row 12: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FEA row 13: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FF1 row 14: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $6FF8 row 15: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $6FFF row 16: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7006 row 17: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $700D row 18: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7014 row 19: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $701B row 20: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7022 row 21: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7029 row 22: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7030 row 23: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7037 row 24: 2222222222222222222222222...
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_02:
        db      $0C,$0C,$07,$19                                                 ; $703E X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7042 row 00: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7049 row 01: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7050 row 02: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7057 row 03: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $705E row 04: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7065 row 05: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $706C row 06: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7073 row 07: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $707A row 08: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7081 row 09: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7088 row 10: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $708F row 11: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7096 row 12: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $709D row 13: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70A4 row 14: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70AB row 15: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $70B2 row 16: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70B9 row 17: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70C0 row 18: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70C7 row 19: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70CE row 20: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70D5 row 21: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70DC row 22: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $70E3 row 23: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $70EA row 24: 2222222222222222222222222...
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_03:
        db      $0C,$0C,$07,$19                                                 ; $70F1 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $70F5 row 00: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $70FC row 01: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7103 row 02: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $710A row 03: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7111 row 04: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7118 row 05: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $711F row 06: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7126 row 07: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $712D row 08: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7134 row 09: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $713B row 10: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7142 row 11: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7149 row 12: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7150 row 13: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7157 row 14: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $715E row 15: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7165 row 16: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $716C row 17: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7173 row 18: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $717A row 19: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7181 row 20: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7188 row 21: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $718F row 22: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7196 row 23: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $719D row 24: 2222222222222222222222222...
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_04:
        db      $0C,$0C,$07,$19                                                 ; $71A4 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $71A8 row 00: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71AF row 01: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71B6 row 02: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71BD row 03: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71C4 row 04: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71CB row 05: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71D2 row 06: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $71D9 row 07: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $71E0 row 08: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $71E7 row 09: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $71EE row 10: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $71F5 row 11: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $71FC row 12: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7203 row 13: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $720A row 14: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7211 row 15: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7218 row 16: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $721F row 17: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7226 row 18: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $722D row 19: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7234 row 20: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $723B row 21: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7242 row 22: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7249 row 23: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7250 row 24: 2222222222222222222222222...
        db      $0C,$0C,$07,$19,$AA,$AA                                         ; $7257 preserved bytes
        db      $AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00 ; $725D
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00 ; $726D
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $727D
        db      $00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$80,$00,$80 ; $728D
        db      $00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80 ; $729D
        db      $00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80 ; $72AD
        db      $80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$AA,$AA ; $72BD
        db      $AA,$AA,$AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00 ; $72CD
        db      $80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00 ; $72DD
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $72ED
        db      $00,$80,$00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$FB,$0B,$02 ; $72FD
        db      $17,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00 ; $730D
        db      $00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC,$00 ; $731D
        db      $00,$FC,$FC,$FC,$FC,$FC,$FC,$00,$00,$FC,$FC,$FC,$FC,$FC,$FC     ; $732D preserved bytes
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 2 bytes/row = 8 pixels, 21 rows; 42 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_05:
        db      $FA,$0A,$02,$15                                                 ; $733C X reference, Y reference, source-byte width, height
        db      $C0,$C0                                                         ; $7340 row 00: 3...3...
        db      $00,$00                                                         ; $7342 row 01: ........
        db      $00,$00                                                         ; $7344 row 02: ........
        db      $00,$00                                                         ; $7346 row 03: ........
        db      $C0,$C0                                                         ; $7348 row 04: 3...3...
        db      $00,$00                                                         ; $734A row 05: ........
        db      $00,$00                                                         ; $734C row 06: ........
        db      $00,$00                                                         ; $734E row 07: ........
        db      $C0,$C0                                                         ; $7350 row 08: 3...3...
        db      $00,$00                                                         ; $7352 row 09: ........
        db      $00,$00                                                         ; $7354 row 10: ........
        db      $00,$00                                                         ; $7356 row 11: ........
        db      $C0,$C0                                                         ; $7358 row 12: 3...3...
        db      $00,$00                                                         ; $735A row 13: ........
        db      $00,$00                                                         ; $735C row 14: ........
        db      $00,$00                                                         ; $735E row 15: ........
        db      $C0,$C0                                                         ; $7360 row 16: 3...3...
        db      $00,$00                                                         ; $7362 row 17: ........
        db      $00,$00                                                         ; $7364 row 18: ........
        db      $00,$00                                                         ; $7366 row 19: ........
        db      $C0,$C0                                                         ; $7368 row 20: 3...3...
        db      $03,$0B,$04                                                     ; $736A preserved bytes
        db      $17,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00 ; $736D
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00 ; $737D
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00 ; $738D
        db      $00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00,$00,$00 ; $739D
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$00 ; $73AD
        db      $00,$00,$00,$FC,$FC,$00,$00,$FC,$FC,$00,$00,$FC,$FC             ; $73BD preserved bytes
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 4 bytes/row = 16 pixels, 21 rows; 84 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_06:
        db      $02,$0A,$04,$15                                                 ; $73CA X reference, Y reference, source-byte width, height
        db      $00,$00,$C0,$C0                                                 ; $73CE row 00: ........3...3...
        db      $00,$00,$00,$00                                                 ; $73D2 row 01: ................
        db      $00,$00,$00,$00                                                 ; $73D6 row 02: ................
        db      $00,$00,$00,$00                                                 ; $73DA row 03: ................
        db      $00,$00,$C0,$C0                                                 ; $73DE row 04: ........3...3...
        db      $00,$00,$00,$00                                                 ; $73E2 row 05: ................
        db      $00,$00,$00,$00                                                 ; $73E6 row 06: ................
        db      $00,$00,$00,$00                                                 ; $73EA row 07: ................
        db      $C0,$C0,$00,$00                                                 ; $73EE row 08: 3...3...........
        db      $00,$00,$00,$00                                                 ; $73F2 row 09: ................
        db      $00,$00,$00,$00                                                 ; $73F6 row 10: ................
        db      $00,$00,$00,$00                                                 ; $73FA row 11: ................
        db      $C0,$C0,$00,$00                                                 ; $73FE row 12: 3...3...........
        db      $00,$00,$00,$00                                                 ; $7402 row 13: ................
        db      $00,$00,$00,$00                                                 ; $7406 row 14: ................
        db      $00,$00,$00,$00                                                 ; $740A row 15: ................
        db      $00,$00,$C0,$C0                                                 ; $740E row 16: ........3...3...
        db      $00,$00,$00,$00                                                 ; $7412 row 17: ................
        db      $00,$00,$00,$00                                                 ; $7416 row 18: ................
        db      $00,$00,$00,$00                                                 ; $741A row 19: ................
        db      $00,$00,$C0,$C0                                                 ; $741E row 20: ........3...3...
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_07:
        db      $0C,$0C,$07,$19                                                 ; $7422 X reference, Y reference, source-byte width, height
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7426 row 00: 2222222222222222222222222...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $742D row 01: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7434 row 02: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $743B row 03: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7442 row 04: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7449 row 05: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7450 row 06: 2.......2.......233333332...
        db      $80,$00,$80,$00,$BF,$FF,$80                                     ; $7457 row 07: 2.......2.......233333332...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $745E row 08: 2222222222222222222222222...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7465 row 09: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $746C row 10: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7473 row 11: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $747A row 12: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7481 row 13: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $7488 row 14: 2.......233333332.......2...
        db      $80,$00,$BF,$FF,$80,$00,$80                                     ; $748F row 15: 2.......233333332.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $7496 row 16: 2222222222222222222222222...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $749D row 17: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74A4 row 18: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74AB row 19: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74B2 row 20: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74B9 row 21: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74C0 row 22: 233333332.......2.......2...
        db      $BF,$FF,$80,$00,$80,$00,$80                                     ; $74C7 row 23: 233333332.......2.......2...
        db      $AA,$AA,$AA,$AA,$AA,$AA,$80                                     ; $74CE row 24: 2222222222222222222222222...
        db      $0C,$0C,$07,$19,$AA,$AA,$AA,$AA                                 ; $74D5 preserved bytes
        db      $AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00 ; $74DD
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $74ED
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $74FD
        db      $00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$BF,$FF,$BF,$FF,$BF ; $750D
        db      $FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80 ; $751D
        db      $BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$BF,$FF ; $752D
        db      $BF,$FF,$BF,$FF,$80,$BF,$FF,$BF,$FF,$BF,$FF,$80,$AA,$AA,$AA,$AA ; $753D
        db      $AA,$AA,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00 ; $754D
        db      $80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80 ; $755D
        db      $00,$80,$00,$80,$00,$80,$80,$00,$80,$00,$80,$00,$80,$80,$00,$80 ; $756D
        db      $00,$80,$00,$80,$AA,$AA,$AA,$AA,$AA,$AA,$80,$0E,$00,$08,$01,$77 ; $757D
        db      $77,$77,$77,$77,$77,$77,$70                                     ; $758D preserved bytes
; -----------------------------------------------------------------------------
; NUMBER_PROGRESSION native 2-bpp image
; 8 bytes/row = 32 pixels, 1 rows; 8 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
NUMBER_PROGRESSION_IMG_08:
        db      $0E,$00,$08,$01                                                 ; $7594 X reference, Y reference, source-byte width, height
        db      $77,$77,$77,$77,$77,$77,$77,$70                                 ; $7598 row 00: 131313131313131313131313131313..
        db      $7E,$00,$5E,$00,$5E,$00,$7E,$00,$66,$00,$BD,$00,$BD             ; $75A0 preserved bytes
        db      $00,$66,$00,$3E,$00,$2E,$00,$2E,$00,$3E,$00,$CF,$2A,$01,$09,$01 ; $75AD
        db      $6D,$FD,$EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$3F,$05 ; $75BD
        db      $12,$01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01 ; $75CD
        db      $80,$00,$09,$01,$80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12 ; $75DD
        db      $01,$0F,$2E,$2B,$09,$01,$F6,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01 ; $75ED
        db      $09,$01,$F6,$F2,$53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F6,$F2 ; $75FD
        db      $53,$01,$1A,$01,$B0,$75,$53,$01,$71,$2B,$09,$01,$F5,$F2,$53,$01 ; $760D
        db      $30,$01,$CF,$01,$EA,$03,$2D,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B ; $761D
        db      $09,$01,$F5,$F2,$53,$01,$12,$01,$03,$CF,$01,$EA,$03,$45,$76,$12 ; $762D
        db      $01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F6 ; $763D
        db      $F2,$36,$01,$49,$05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$E9,$75 ; $764D
        db      $09,$01,$F6,$F2,$3F,$05,$09,$01,$F5,$F2,$36,$01,$49,$05,$53,$01 ; $765D
        db      $12,$01,$03,$1C,$02,$EA,$03,$E9,$75,$8C,$2B,$FD,$00,$CF,$2A,$01 ; $766D
        db      $09,$01,$3D,$FD,$EF,$2B,$09,$01,$F6,$F2,$3F,$05,$09,$01,$F4,$F2 ; $767D
        db      $3F,$05,$12,$01,$00,$12,$01,$00,$2E,$2B,$12,$01,$03,$A8,$2B,$12 ; $768D
        db      $01,$00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$36,$F2,$2A,$09,$01,$80 ; $769D
        db      $00,$09,$01,$80,$00,$09,$01,$80,$00,$71,$2B,$12,$01,$00,$12,$01 ; $76AD
        db      $0F,$2E,$2B,$09,$01,$F3,$F2,$53,$01,$1A,$01,$A0,$75,$53,$01,$09 ; $76BD
        db      $01,$F3,$F2,$53,$01,$1A,$01,$A8,$75,$53,$01,$09,$01,$F3,$F2,$53 ; $76CD
        db      $01,$1A,$01,$B0,$75,$53,$01,$71,$2B,$09,$01,$F4,$F2,$53,$01,$30 ; $76DD
        db      $01,$CF,$01,$EA,$03,$FC,$76,$12,$01,$0F,$12,$01,$0F,$2E,$2B,$09 ; $76ED
        db      $01,$F4,$F2,$53,$01,$12,$01,$03,$CF,$01,$EA,$03,$14,$77,$12,$01 ; $76FD
        db      $00,$09,$01,$FF,$00,$2E,$2B,$12,$01,$05,$A8,$2B,$09,$01,$F3,$F2 ; $770D
        db      $36,$01,$49,$05,$53,$01,$12,$01,$07,$1C,$02,$EA,$03,$B8,$76,$09 ; $771D
        db      $01,$F3,$F2,$3F,$05,$09,$01,$F4,$F2,$36,$01,$49,$05,$53,$01,$12 ; $772D
        db      $01,$03,$1C,$02,$EA,$03,$B8,$76,$8C,$2B,$FD,$00,$CF,$B8,$75,$7A ; $773D
        db      $76,$FD,$00,$00,$00,$90,$B0,$FF,$0A,$00,$40,$02,$00,$00,$00,$C8 ; $774D
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00 ; $775D
        db      $50,$FB,$00,$00,$00,$90,$B0,$FF,$E2,$FF,$00,$04,$00,$00,$00,$28 ; $776D
        db      $00,$00,$00,$B0,$04,$00,$00,$00,$00,$40,$00,$00,$D8,$FF,$00,$00 ; $777D
        db      $50,$FB,$00,$00,$00,$A0,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$C0 ; $778D
        db      $00,$00,$28,$00,$00,$00,$B0,$04,$00,$00,$00,$90,$B0,$FF,$BA,$FF ; $779D
        db      $40,$02,$00,$00,$00,$C8,$00,$00,$00,$B0,$04,$00,$00,$00,$00,$00 ; $77AD
        db      $00,$00,$28,$00,$00,$00,$B0,$04,$00,$50,$77,$70,$77,$A6,$77,$22 ; $77BD
        db      $77,$68,$61,$74,$20,$69,$73,$20,$6E,$65,$78,$74,$20,$69,$6E,$20 ; $77CD
        db      $74,$68,$69,$73,$20,$70,$72,$6F,$67,$72,$65,$73,$73,$69,$6F,$6E ; $77DD
        db      $3F,$20                                                         ; $77ED preserved bytes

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

        db      $03,$00,$81,$12,$8B,$6F,$0F,$3E,$70                             ; $7844 preserved bytes
        db      $23,$22,$74,$00,$47,$78                                         ; $784D preserved bytes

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

        db      $03,$00,$81,$07,$57,$72,$07,$0A,$73,$07,$3C,$73,$00,$F1,$78     ; $78EE preserved bytes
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

        db      $03,$00,$81,$07,$57,$72,$07,$6A,$73,$07,$CA                     ; $7942 preserved bytes
        db      $73,$00,$45,$79                                                 ; $794D preserved bytes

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
        db      $04                                                             ; $7996 action count
        dw      NUMBER_PROGRESSION_SETUP_ACTION                                 ; $7997 setup action
        dw      NUMBER_PROGRESSION_CORRECT_ACTION                               ; $7999 correct answer
        dw      NUMBER_PROGRESSION_SECOND_ACTION                                ; $799B second answer
        dw      NUMBER_PROGRESSION_REMAINING_ACTION                             ; $799D remaining answer

; Rooted by tier slots 1, 4.
NUMBER_PROGRESSION_T1_4_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ5_NUMBER_PROGRESSION_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH native 2-bpp image
; 13 bytes/row = 52 pixels, 35 rows; 455 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_IMG_01:
        db      $1A,$11,$0D,$23                                                 ; $79A6 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00             ; $79AA row 00: .......................................2............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00,$00             ; $79B7 row 01: .....................................22.............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00             ; $79C4 row 02: ...................................222..............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0A,$80,$00,$00,$00             ; $79D1 row 03: ..................................222...............
        db      $00,$00,$00,$00,$00,$00,$00,$00,$AA,$00,$00,$00,$00             ; $79DE row 04: ................................2222................
        db      $00,$00,$00,$00,$00,$00,$00,$02,$A8,$00,$00,$00,$00             ; $79EB row 05: ...............................2222.................
        db      $00,$00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00             ; $79F8 row 06: .............................22222..................
        db      $00,$00,$00,$00,$00,$00,$00,$AA,$80,$00,$00,$00,$00             ; $7A05 row 07: ............................22222...................
        db      $00,$00,$00,$00,$00,$00,$02,$AA,$00,$00,$00,$00,$00             ; $7A12 row 08: ...........................22222....................
        db      $00,$00,$00,$00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00             ; $7A1F row 09: ..........................22222.....................
        db      $00,$00,$00,$00,$00,$00,$2A,$A0,$00,$00,$00,$00,$00             ; $7A2C row 10: .........................22222......................
        db      $01,$55,$40,$00,$00,$00,$AA,$80,$00,$00,$00,$00,$00             ; $7A39 row 11: ...111111...............22222.......................
        db      $05,$55,$50,$00,$00,$02,$AA,$00,$00,$00,$00,$00,$00             ; $7A46 row 12: ..11111111.............22222........................
        db      $14,$00,$14,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00             ; $7A53 row 13: .11......11...........22222.........................
        db      $50,$00,$05,$00,$00,$2A,$A0,$00,$00,$00,$00,$00,$00             ; $7A60 row 14: 11........11.........22222..........................
        db      $50,$00,$05,$00,$00,$AA,$80,$00,$00,$00,$00,$00,$00             ; $7A6D row 15: 11........11........22222...........................
        db      $50,$00,$05,$40,$02,$AA,$00,$00,$00,$00,$00,$00,$00             ; $7A7A row 16: 11........111......22222............................
        db      $50,$00,$05,$56,$8A,$A8,$AA,$AA,$AA,$AA,$AA,$AA,$A0             ; $7A87 row 17: 11........1111122.22222.22222222222222222222222222..
        db      $14,$00,$15,$5A,$2A,$A2,$AA,$AA,$AA,$AA,$AA,$AA,$00             ; $7A94 row 18: .11......1111122.22222.2222222222222222222222222....
        db      $05,$55,$55,$58,$82,$8A,$AA,$AA,$AA,$AA,$AA,$80,$00             ; $7AA1 row 19: ..1111111111112.2..22.22222222222222222222222.......
        db      $01,$55,$40,$02,$82,$2A,$AA,$AA,$AA,$AA,$80,$00,$00             ; $7AAE row 20: ...111111......22..2.22222222222222222222...........
        db      $00,$00,$00,$0A,$A8,$00,$00,$00,$00,$00,$00,$00,$00             ; $7ABB row 21: ..............22222.................................
        db      $00,$00,$00,$05,$A0,$00,$00,$00,$00,$00,$00,$00,$00             ; $7AC8 row 22: ..............1122..................................
        db      $00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$00,$00             ; $7AD5 row 23: .............11111..................................
        db      $00,$00,$00,$50,$14,$00,$00,$00,$00,$00,$00,$00,$00             ; $7AE2 row 24: ............11...11.................................
        db      $00,$00,$01,$40,$05,$00,$00,$00,$00,$00,$00,$00,$00             ; $7AEF row 25: ...........11.....11................................
        db      $00,$00,$05,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00             ; $7AFC row 26: ..........11......11................................
        db      $00,$00,$14,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B09 row 27: .........11.......11................................
        db      $00,$00,$50,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B16 row 28: ........11........11................................
        db      $00,$01,$40,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B23 row 29: .......11.........11................................
        db      $00,$01,$40,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B30 row 30: .......11........11.................................
        db      $00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B3D row 31: .......11.......11..................................
        db      $00,$01,$50,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B4A row 32: .......111.....11...................................
        db      $00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B57 row 33: ........11111111....................................
        db      $00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00             ; $7B64 row 34: .........111111.....................................
        db      $1A,$07,$0E,$13,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00         ; $7B71 preserved bytes
        db      $00,$00,$00,$00,$00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B7F
        db      $00,$00,$01,$40,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7B8F
        db      $05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00 ; $7B9F
        db      $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$54 ; $7BAF
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$55,$6A,$AA ; $7BBF
        db      $AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$01,$40,$01,$55,$AA,$AA,$AA,$AA ; $7BCF
        db      $AA,$AA,$AA,$AA,$A0,$00,$00,$55,$55,$56,$A8,$2A,$AA,$AA,$AA,$AA ; $7BDF
        db      $AA,$AA,$AA,$00,$00,$15,$54,$01,$A8,$28,$00,$00,$00,$00,$00,$00 ; $7BEF
        db      $00,$00,$05,$55,$55,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00 ; $7BFF
        db      $15,$55,$55,$55,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$54,$00 ; $7C0F
        db      $00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00 ; $7C1F
        db      $14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$00,$14,$00 ; $7C2F
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$50,$00,$00,$00 ; $7C3F
        db      $00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$40,$00,$00,$00,$00,$00 ; $7C4F
        db      $00,$00,$00,$00,$01,$55,$55,$55,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C5F
        db      $00,$00,$00,$15,$55,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $7C6F
        db      $00,$00,$90,$B0,$FF,$03,$00,$80,$03,$00,$00,$FE,$7D,$00,$06,$00 ; $7C7F
        db      $78,$05,$40,$00,$0A,$00,$69,$D4,$FF,$E4,$FF,$98,$F9,$F0,$FB,$00 ; $7C8F
        db      $00,$12,$3B,$00,$E5,$FF,$38,$08,$20,$FC,$00,$00,$00,$90,$CE,$FF ; $7C9F
        db      $DB,$FF,$C0,$03,$00,$00,$F6,$54,$00,$15,$00,$48,$05,$50,$01,$0A ; $7CAF
        db      $00,$67,$D9,$FF,$E5,$FF,$30,$FC,$50,$FD,$00,$00,$03,$3F,$00,$FC ; $7CBF
        db      $FF,$70,$05,$9C,$FF,$00,$00,$00,$90,$B0,$FF,$B3,$FF,$80,$03,$00 ; $7CCF
        db      $00,$FF,$7E,$00,$01,$00,$78,$05,$20,$00,$0A,$00,$96,$D4,$FF,$1B ; $7CDF
        db      $00,$84,$FB,$B0,$02,$00,$00,$FE,$38,$00,$02,$00,$04,$06,$4C,$00 ; $7CEF
        db      $00,$7F,$7C,$AA,$7C,$D5,$7C,$02,$00,$81,$06,$A6,$79,$04,$71,$7B ; $7CFF
        db      $00,$09,$7D,$0F,$07,$00,$08,$08,$08,$00,$00,$00,$1A,$77,$68,$69 ; $7D0F
        db      $63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F,$72 ; $7D1F
        db      $20,$69,$6D,$61,$67,$65,$3F,$15,$77,$68,$69,$63,$68,$20,$69,$73 ; $7D2F
        db      $20,$74,$68,$65,$20,$73,$61,$6D,$65,$20,$61,$73,$3F,$1B,$7D,$36 ; $7D3F
        db      $7D,$1B,$7D,$36,$7D,$00,$40,$40,$00                             ; $7D4F preserved bytes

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
        db      $04                                                             ; $7E6B action count
        dw      IMAGE_MIRROR_SETUP_ACTION                                       ; $7E6C setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION                                     ; $7E6E correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION                                      ; $7E70 second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION                                   ; $7E72 remaining answer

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
        db      $02                                                             ; $7E82 initializer count
        dw      NUMBER_TRANSFORM_V0_1_T0_INIT                                   ; $7E83 entry 0
        dw      IMAGE_MIRROR_V0_3_T0_2_INIT                                     ; $7E85 entry 1

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02                                                             ; $7E87 initializer count
        dw      NUMBER_TRANSFORM_V2_3_T1_INIT                                   ; $7E88 entry 0
        dw      NUMBER_PROGRESSION_T1_4_INIT                                    ; $7E8A entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $03                                                             ; $7E8C initializer count
        dw      NUMBER_TRANSFORM_V4_5_T2_INIT                                   ; $7E8D entry 0
        dw      VISUAL_ANALOGY_V0_1_T2_INIT                                     ; $7E8F entry 1
        dw      IMAGE_MIRROR_V0_3_T0_2_INIT                                     ; $7E91 entry 2

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $03                                                             ; $7E93 initializer count
        dw      NUMBER_TRANSFORM_V6_7_T3_INIT                                   ; $7E94 entry 0
        dw      VISUAL_ANALOGY_V2_3_T3_INIT                                     ; $7E96 entry 1
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT                                ; $7E98 entry 2

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $03                                                             ; $7E9A initializer count
        dw      NUMBER_TRANSFORM_V8_9_T4_INIT                                   ; $7E9B entry 0
        dw      VISUAL_ANALOGY_V4_5_T4_INIT                                     ; $7E9D entry 1
        dw      NUMBER_PROGRESSION_T1_4_INIT                                    ; $7E9F entry 2

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02                                                             ; $7EA1 initializer count
        dw      NUMBER_TRANSFORM_V10_11_T5_INIT                                 ; $7EA2 entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT                                ; $7EA4 entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02                                                             ; $7EA6 initializer count
        dw      NUMBER_TRANSFORM_V12_13_T6_INIT                                 ; $7EA7 entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT                                ; $7EA9 entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02                                                             ; $7EAB initializer count
        dw      NUMBER_TRANSFORM_V4_13_T7_INIT                                  ; $7EAC entry 0
        dw      OPERATION_SEQUENCE_T3_5_6_7_INIT                                ; $7EAE entry 1

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7EB0 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7EB2 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7EB4 tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7EB6 tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7EB8 tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $7EBA tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $7EBC tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $7EBE tier 7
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
