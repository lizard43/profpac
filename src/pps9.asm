; Professor Pac-Man program ROM PPS9
; Fixed CPU address $C000-$DFFF
; Fixed game presentation, task control, credit handling and ROM checksum tables.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $C000

        db      $00,$40,$CB,$DE,$CE,$DE,$D5,$DE,$D8,$DE,$DE,$DE,$DB,$DE,$08,$D4 ; $C000
        db      $01,$D4,$0B,$D4,$10,$D4,$13,$D4,$00,$00,$1A,$D4,$F9,$D0,$1F,$D4 ; $C010
        db      $40,$81,$40,$81,$D0,$80,$40,$81,$04,$0F,$AF,$EC,$BF,$F4,$BF,$20 ; $C020
        db      $C0,$30                                                         ; $C030
TERSE_COLON_C032:
        rst     $08
        dw      XT_LIT
        dw      $FFC4
        dw      XT_LIT
        dw      $FFE3
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $AD0E
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $AE1D
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $AF2C
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $B047
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_STATUS_DISPLAY_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     XT_LIT
        dw     $BEAE
        dw     XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR1
        dw     XT_LIT
        dw     $C028
        dw     XT_BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR2
ROUND_STATUS_DISPLAY_TASK_BR1:
        dw     XT_LIT
        dw     $C004
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $8344
ROUND_STATUS_DISPLAY_TASK_BR2:
        dw     XT_DUP
        dw     XT_SOUND_UPDATE_STATE_F6E2
        dw     XT_SOUND_UPDATE_STATE_F6E0
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw     $BFDB
        dw     $BFC9
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LIT
        dw     $FFA1
        dw     XT_LITbyte
        db     $03
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A70F
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FFD1
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $A6E0
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LITbyte
        db     $60
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $A6A1
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $0091
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $A4EA
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FFE9
        dw     XT_LITbyte
        db     $33
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A7E2
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $AA29
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $AC70
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $ACCF
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     $C032
        dw     XT_LITbyte
        db     $4B
        dw     XT_LITbyte
        db     $04
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A30A
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $FFF5
        dw     XT_LITbyte
        db     $4B
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A017
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LITbyte
        db     $44
        dw     XT_LITbyte
        db     $1B
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A1A4
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_0BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR4
        dw     XT_LITbyte
        db     $04
        dw     XT_LIT
        dw     $FFBF
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $9F96
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $A000
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR3
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_0
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
ROUND_STATUS_DISPLAY_TASK_BR3:
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_SET_OBJ_FLAG7_CLEAR_FLAG6
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LITbyte
        db     $44
        dw     XT_LITbyte
        db     $1B
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $A1A4
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
ROUND_STATUS_DISPLAY_TASK_BR4:
        dw     XT_LIT
        dw     $BF3E
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $F6DD
        dw     XT_DUP
        dw     XT_BZERO
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_less
        dw     XT_0BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR5
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LIT
        dw     $BFC2
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     $C032
        dw     XT_BRANCH
        dw     ROUND_STATUS_DISPLAY_TASK_BR6
ROUND_STATUS_DISPLAY_TASK_BR5:
        dw     XT_LITbyte
        db     $1E
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
ROUND_STATUS_DISPLAY_TASK_BR6:
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
        db     $07,$63,$6F                  ; $C1B9 original data
        db      $72,$72,$65,$63,$74,$07,$61,$6E,$73,$77,$65,$72,$73,$08,$20,$73 ; $C1BC
        db      $6F,$20,$66,$61,$72,$20,$1A,$20,$20,$20,$20,$20,$77,$65,$6C,$6C ; $C1CC
        db      $20,$64,$6F,$6E,$65,$20,$70,$75,$70,$69,$6C,$20,$6F,$6E,$65,$20 ; $C1DC
        db      $21,$1B,$20,$77,$68,$6F,$6F,$70,$2D,$64,$65,$65,$20,$64,$6F,$6F ; $C1EC
        db      $20,$70,$75,$70,$69,$6C,$20,$74,$77,$6F,$20,$21,$20,$0D,$6C,$61 ; $C1FC
        db      $73,$74,$20,$71,$75,$65,$73,$74,$69,$6F,$6E,$0C,$73,$63,$6F,$72 ; $C20C
        db      $65,$20,$20,$2E,$20,$2E,$20,$2E,$16,$62,$6F,$6E,$75,$73,$20,$20 ; $C21C
        db      $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$78,$20,$20,$32,$19 ; $C22C
        db      $67,$65,$74,$20,$72,$65,$61,$64,$79,$20,$74,$6F,$20,$74,$72,$79 ; $C23C
        db      $20,$61,$67,$61,$69,$6E,$20,$21,$20,$10,$20,$20,$20,$20,$20,$20 ; $C24C
        db     $20,$20,$73,$6F,$72,$72,$79,$20,$21,$21 ; $C25C original data
; Recovered reachable question-round TERSE word.
ROUND_TERSE_C266:
        rst    $08
        dw     XT_LIT
        dw     $F6FD
        dw     XT_DUP
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_SWAP
        dw     XT_0
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $02
        dw     $216D
        dw     XT_LITbyte
        db     $02
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_C28C:
        rst    $08
        dw     XT_LIT
        dw     $F6FD
        dw     XT_DUP
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_ROT
        dw     XT_ROT
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $06
        dw     $216D
        dw     XT_LITbyte
        db     $06
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
RESPONSE_FEEDBACK_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LITbyte
        db     $0F
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LITbyte
        db     $0D
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $0064
        dw     XT_LITbyte
        db     $2D
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C1B9
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LITbyte
        db     $15
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $C1C9
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LITbyte
        db     $62
        dw     XT_LITbyte
        db     $21
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C1C1
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_LITbyte
        db     $02
        dw     XT_equal
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR1
        dw     XT_LIT
        dw     $FF6D
        dw     XT_LITbyte
        db     $2D
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C1B9
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LITbyte
        db     $15
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $C1C9
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $FF6B
        dw     XT_LITbyte
        db     $21
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C1C1
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
RESPONSE_FEEDBACK_TASK_BR1:
        dw     XT_LITbyte
        db     $0E
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $0073
        dw     XT_LITbyte
        db     $02
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $E145
        dw     XT_Bat
        dw     ROUND_TERSE_C266
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_LITbyte
        db     $02
        dw     XT_equal
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR2
        dw     XT_LIT
        dw     $FF7A
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $E143
        dw     XT_Bat
        dw     ROUND_TERSE_C266
RESPONSE_FEEDBACK_TASK_BR2:
        dw     XT_LITbyte
        db     $0F
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFB0
        dw     XT_LITbyte
        db     $38
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR5
        dw     XT_FETCH_BYTE_F727
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR3
        dw     XT_LIT
        dw     $C1D2
        dw     XT_BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR4
RESPONSE_FEEDBACK_TASK_BR3:
        dw     XT_LIT
        dw     $C1ED
RESPONSE_FEEDBACK_TASK_BR4:
        dw     XT_BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR6
RESPONSE_FEEDBACK_TASK_BR5:
        dw     XT_LIT
        dw     $C255
RESPONSE_FEEDBACK_TASK_BR6:
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR8
        dw     XT_LITbyte
        db     $09
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFB6
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C209
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $FFE3
        dw     XT_LITbyte
        db     $03
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C217
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR7
        dw     XT_LITbyte
        db     $0E
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
RESPONSE_FEEDBACK_TASK_BR7:
        dw     XT_LITbyte
        db     $2A
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     QUESTION_INPUT_STATE_ADDR
        dw     XT_at
        dw     XT_0
        dw     ROUND_TERSE_C28C
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     RESPONSE_FEEDBACK_TASK_BR8
        dw     XT_LIT
        dw     $FFE2
        dw     XT_LIT
        dw     $FFEF
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C224
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LITbyte
        db     $0E
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LITbyte
        db     $2C
        dw     XT_LIT
        dw     $FFDB
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     QUESTION_INPUT_STATE_ADDR
        dw     XT_at
        dw     XT_2splat
        dw     XT_0
        dw     ROUND_TERSE_C28C
RESPONSE_FEEDBACK_TASK_BR8:
        dw     XT_LITbyte
        db     $40
        dw     XT_LITbyte
        db     $0F
        dw     XT_OR
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FF7B
        dw     XT_LIT
        dw     $FFBA
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C23B
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_0
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
RESPONSE_FEEDBACK_ACTIONS:
        db      $01 ; $C42D action count
        dw      $C2B0 ; $C42E action task
        db      $00,$0A,$04,$14,$1A,$2C,$30,$99,$99,$99,$96,$55 ; $C430 remaining data
        db      $66,$66,$65,$66,$55,$59,$99,$59,$99,$95,$66,$95,$56,$66,$59,$56 ; $C43C
        db      $65,$59,$95,$65,$59,$95,$66,$59,$95,$66,$55,$95,$56,$55,$99,$55 ; $C44C
        db      $65,$59,$56,$56,$55,$95,$65,$65,$59,$56,$59,$55,$95,$65,$55,$55 ; $C45C
        db      $56,$55,$96,$55,$55,$59,$55,$55,$55,$55,$65,$55,$55,$55,$55,$55 ; $C46C
        db     $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$59 ; $C47C original data
; Recovered reachable question-round TERSE word.
QUESTION_ROUND_OPEN_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     $F5EF
        dw     XT_Bat
        dw     $34A8
        dw     XT_NOT
        dw     XT_AND
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR1
        dw     XT_LIT
        dw     $C016
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR2
QUESTION_ROUND_OPEN_TASK_BR1:
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     $36D5
QUESTION_ROUND_OPEN_TASK_BR2:
        dw     $34A8
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR3
        dw     XT_LIT
        dw     $BEAB
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
QUESTION_ROUND_OPEN_TASK_BR3:
        dw     $33BC
        dw     XT_LIT
        dw     $F6E7
        dw     XT_DUP
        dw     XT_BONE
        dw     XT_BONE
        dw     $22AB
        dw     $BDA9
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LITbyte
        db     $60
        dw     XT_LITbyte
        db     $63
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES
        dw     XT_LIT
        dw     $37A7
        dw     XT_LIT
        dw     $38AE
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_LITbyte
        db     $02
        dw     XT_equal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR4
        dw     XT_LIT
        dw     $FFA0
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES
        dw     XT_LIT
        dw     $3937
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
QUESTION_ROUND_OPEN_TASK_BR4:
        dw     XT_0
        dw     XT_LITbyte
        db     $63
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $3C7C
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $39C0
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $0A
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFFB
        dw     XT_LITbyte
        db     $3B
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $E147
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR6
        dw     XT_DUP
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_LITbyte
        db     $62
        dw     XT_gt
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR5
        dw     XT_BONE
        dw     XT_BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR6
QUESTION_ROUND_OPEN_TASK_BR5:
        dw     XT_1plusBbang
QUESTION_ROUND_OPEN_TASK_BR6:
        dw     XT_Bat
        dw     ROUND_TERSE_C266
        dw     XT_LITbyte
        db     $0F
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $49
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $E1E2
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     ROUND_TERSE_C28C
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_LITbyte
        db     $02
        dw     XT_equal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_OPEN_TASK_BR7
        dw     XT_LIT
        dw     $FF89
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $E1DE
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     ROUND_TERSE_C28C
        dw     XT_LIT
        dw     $F727
        dw     XT_BZERO
        dw     $359F
QUESTION_ROUND_OPEN_TASK_BR7:
        dw     XT_LIT
        dw     $F727
        dw     XT_BONE
        dw     $359F
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Direct 2-bpp object image; four-byte geometry, 4 source bytes per row, 16 rows; descriptor operand $C70C.
PROGRAM_IMAGE_C5A6:
        db      $0F,$00,$04,$10,$19,$2F                                              ; $C5A6
        db      $30,$00,$00,$00,$10,$00,$00,$00,$64,$00,$00,$01,$A9,$00,$00,$06      ; $C5AC
        db      $A4,$00,$00,$1A,$90,$00,$00,$6A,$40,$40,$01,$A9,$00,$50,$06,$A4      ; $C5BC
        db      $00,$64,$1A,$90,$00,$69,$6A,$40,$00,$6A,$A9,$00,$00,$6A,$A4,$00      ; $C5CC
        db      $00,$6A,$A4,$00,$00,$6A,$A9,$00,$00,$6A,$AA,$40,$00,$55              ; $C5DC
PROGRAM_IMAGE_C5A6_END:
        db      $55,$50                                                              ; $C5EA
        db     $00                          ; $C5EC original data
; Recovered reachable question-round TERSE word.
ROUND_TERSE_C5ED:
        rst    $08
        dw     XT_LIT
        dw     $FDA9
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_SWAP
        dw     XT_BONE
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_DRAW_CURRENT_GLYPH_STRING
        dw     XT_LIT
        dw     $FDA9
        dw     XT_SBbang
        dw     XT_RETURN
TERSE_COLON_C606:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_ROUND_TERSE_C5ED
        dw      XT_RETURN
        db      $07,$61,$6E,$73,$77,$65,$72,$20,$0E,$71,$75,$65,$73,$74,$69,$6F ; $C60D
        db      $6E,$73,$20,$77,$69,$74,$68,$07,$62,$75,$74,$74,$6F,$6E,$73,$11 ; $C61D
        db      $66,$61,$73,$74,$65,$72,$20,$72,$65,$73,$70,$6F,$6E,$73,$65,$73 ; $C62D
        db      $20,$15,$72,$65,$63,$65,$69,$76,$65,$20,$68,$69,$67,$68,$65,$72 ; $C63D
        db      $20,$73,$63,$6F,$72,$65,$73,$0D,$77,$72,$6F,$6E,$67,$20,$61,$6E ; $C64D
        db      $73,$77,$65,$72,$20,$0F,$73,$75,$62,$74,$72,$61,$63,$74,$73,$20 ; $C65D
        db      $66,$72,$75,$69,$74,$0E,$63,$6F,$72,$72,$65,$63,$74,$20,$62,$6F ; $C66D
        db      $6E,$75,$73,$20,$11,$61,$6E,$73,$77,$65,$72,$20,$61,$64,$64,$73 ; $C67D
        db     $20,$66,$72,$75,$69,$74      ; $C68D original data
; Recovered reachable question-round TERSE word.
RESPONSE_TIMER_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFB8
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C60D
        dw     $C606
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C615
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $FFE8
        dw     XT_0
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C624
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_1
        dw     XT_gt
        dw     XT_0BRANCH
        dw     RESPONSE_TIMER_TASK_BR1
        dw     XT_LIT
        dw     $FF7E
        dw     XT_LIT
        dw     $FFF1
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $31AA
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FFA1
        dw     XT_LIT
        dw     $FFFB
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $322F
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FFC4
        dw     XT_LIT
        dw     $FFF1
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $329A
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FFAA
        dw     XT_LIT
        dw     $FFBA
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C5A6
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $FF8F
        dw     XT_LIT
        dw     $FFCE
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $3937
        dw     XT_APPLY_AND_DRAW_OBJECT
RESPONSE_TIMER_TASK_BR1:
        dw     XT_LITbyte
        db     $25
        dw     XT_LIT
        dw     $FFF1
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $31AA
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LITbyte
        db     $49
        dw     XT_LIT
        dw     $FFFB
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $322F
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $006B
        dw     XT_LIT
        dw     $FFF1
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $329A
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $56
        dw     XT_LIT
        dw     $FFBA
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C5A6
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw     XT_LITbyte
        db     $3A
        dw     XT_LIT
        dw     $FFCE
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $38AE
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LIT
        dw     $00E6
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_TERSE_DISABLE_INTERRUPTS
        dw     XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw     $0C32
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FF8D
        dw     XT_LIT
        dw     $FFE2
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C62C
        dw     $C606
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C63E
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $00AF
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $FF8D
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $C62C
        dw     $C606
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C63E
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $FF9D
        dw     XT_LIT
        dw     $FFF6
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C672
        dw     $C606
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C681
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_LIT
        dw     $FFEC
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LIT
        dw     $F5ED
        dw     XT_BZERO
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS
RESPONSE_TIMER_TASK_BR2:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $F5ED
        dw     XT_Bat
        dw     XT_ARRAY
        dw     $3188
        dw     XT_at
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $FF96
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $F5ED
        dw     XT_Bat
        dw     XT_1plus
        dw     XT_0
        dw     XT_DO
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_1
        dw     XT_LITbyte
        db     $19
        dw     XT_plus
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LOOP
        dw     XT_LITbyte
        db     $1E
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F5ED
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $07
        dw     XT_equal
        dw     XT_0BRANCH
        dw     RESPONSE_TIMER_TASK_BR2
        dw     XT_LITbyte
        db     $3C
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FF9D
        dw     XT_LIT
        dw     $FFF6
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C672
        dw     $C606
        dw     XT_LIT
        dw     $C681
        dw     $C606
        dw     XT_LIT
        dw     $FF9D
        dw     XT_LIT
        dw     $FFD3
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C654
        dw     $C606
        dw     XT_LIT
        dw     $C662
        dw     XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LITbyte
        db     $45
        dw     XT_LIT
        dw     $FFEC
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $06
        dw     XT_LIT
        dw     $F5ED
        dw     XT_SBbang
        dw     XT_LIT
        dw     $2FCB
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_RESCHEDULE_CURRENT_OBJECT
RESPONSE_TIMER_TASK_BR3:
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_1
        dw     XT_LITbyte
        db     $19
        dw     XT_minussign
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F5ED
        dw     XT_DUP
        dw     XT_1minusBbang
        dw     XT_Bat
        dw     XT_LIT
        dw     $00FF
        dw     XT_equal
        dw     XT_0BRANCH
        dw     RESPONSE_TIMER_TASK_BR3
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
RESPONSE_CONTROL_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LIT
        dw     $F5EE
        dw     XT_BZERO
RESPONSE_CONTROL_TASK_BR1:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $11
        dw     XT_INP
        dw     XT_COM
        dw     XT_LIT
        dw     $0077
        dw     XT_AND
        dw     XT_0gt
        dw     XT_LIT
        dw     $F5EE
        dw     XT_Bat
        dw     XT_OR
        dw     XT_0BRANCH
        dw     RESPONSE_CONTROL_TASK_BR1
        dw     XT_LIT
        dw     $F5EE
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     RESPONSE_CONTROL_TASK_BR2
        dw     $34B1
        dw     $34C3
        dw     XT_LIT
        dw     $F5EF
        dw     XT_BZERO
        dw     XT_LIT
        dw     $FCB9
        dw     XT_DUP
        dw     $2290
        dw     XT_LIT
        dw     $C01C
        dw     XT_at
        dw     XT_EXECUTE
        dw     $2784
        dw     XT_BRANCH
        dw     RESPONSE_CONTROL_TASK_BR3
RESPONSE_CONTROL_TASK_BR2:
        dw     XT_CLEAR_TASK_ACTIVE_BIT
RESPONSE_CONTROL_TASK_BR3:
        dw     XT_RETURN
; Extended descriptor prefix; flag bit 7 set; operand $C9FA. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_C90A:
        db      $10,$00,$81                                                          ; $C90A
PROGRAM_DESCRIPTOR_HEADER_C90A_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_C90A:
        db      $07                     ; $C90D frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C90E frame image pointer
        db      $07                     ; $C910 frame duration
        dw      PPS4_FRAME_BC4A_ADDR                ; $C911 frame image pointer
        db      $07                     ; $C913 frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C914 frame image pointer
        db      $07                     ; $C916 frame duration
        dw      PPS4_FRAME_BC4A_ADDR                ; $C917 frame image pointer
        db      $07                     ; $C919 frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C91A frame image pointer
        db      $07                     ; $C91C frame duration
        dw      PPS4_FRAME_BC4A_ADDR                ; $C91D frame image pointer
        db      $07                     ; $C91F frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C920 frame image pointer
        db      $07                     ; $C922 frame duration
        dw      PPS4_FRAME_BC1B_ADDR                ; $C923 frame image pointer
        db      $07                     ; $C925 frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C926 frame image pointer
        db      $07                     ; $C928 frame duration
        dw      PPS4_FRAME_BC1B_ADDR                ; $C929 frame image pointer
        db      $07                     ; $C92B frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C92C frame image pointer
        db      $07                     ; $C92E frame duration
        dw      PPS4_FRAME_BC1B_ADDR                ; $C92F frame image pointer
        db      $07                     ; $C931 frame duration
        dw      PPS4_FRAME_BC4A_ADDR                ; $C932 frame image pointer
        db      $07                     ; $C934 frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C935 frame image pointer
        db      $07                     ; $C937 frame duration
        dw      PPS4_FRAME_BC4A_ADDR                ; $C938 frame image pointer
        db      $0F                     ; $C93A frame duration
        dw      PPS4_FRAME_BBFC_ADDR                ; $C93B frame image pointer
        db      $00                     ; $C93D zero-duration redirect
        dw      PROGRAM_FRAME_LIST_C90A             ; $C93E restart frame list
PROGRAM_FRAME_LIST_C90A_END:
; Extended descriptor prefix; flag bit 7 set; operand $CA1F. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_C940:
        db      $0C,$00,$81                                                          ; $C940
PROGRAM_DESCRIPTOR_HEADER_C940_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_C940:
        db      $04                     ; $C943 frame duration
        dw      PPS4_FRAME_B69A_ADDR                ; $C944 frame image pointer
        db      $04                     ; $C946 frame duration
        dw      PPS4_FRAME_B73D_ADDR                ; $C947 frame image pointer
        db      $04                     ; $C949 frame duration
        dw      PPS4_FRAME_B3D3_ADDR                ; $C94A frame image pointer
        db      $04                     ; $C94C frame duration
        dw      PPS4_FRAME_B497_ADDR                ; $C94D frame image pointer
        db      $04                     ; $C94F frame duration
        dw      PPS4_FRAME_B520_ADDR                ; $C950 frame image pointer
        db      $04                     ; $C952 frame duration
        dw      PPS4_FRAME_B5DD_ADDR                ; $C953 frame image pointer
        db      $04                     ; $C955 frame duration
        dw      PPS4_FRAME_B69A_ADDR                ; $C956 frame image pointer
        db      $04                     ; $C958 frame duration
        dw      PPS4_FRAME_B73D_ADDR                ; $C959 frame image pointer
        db      $04                     ; $C95B frame duration
        dw      PPS4_FRAME_B3D3_ADDR                ; $C95C frame image pointer
        db      $04                     ; $C95E frame duration
        dw      PPS4_FRAME_B497_ADDR                ; $C95F frame image pointer
        db      $04                     ; $C961 frame duration
        dw      PPS4_FRAME_B520_ADDR                ; $C962 frame image pointer
        db      $04                     ; $C964 frame duration
        dw      PPS4_FRAME_B5DD_ADDR                ; $C965 frame image pointer
        db      $00                     ; $C967 zero-duration redirect
        dw      PROGRAM_FRAME_LIST_C940             ; $C968 restart frame list
PROGRAM_FRAME_LIST_C940_END:
; Extended descriptor prefix; flag bit 7 set; operand $CA9B. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_C96A:
        db      $05,$00,$81                                                          ; $C96A
PROGRAM_DESCRIPTOR_HEADER_C96A_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_C96A:
        db      $07                     ; $C96D frame duration
        dw      PPS4_FRAME_B3D3_ADDR                ; $C96E frame image pointer
        db      $0C                     ; $C970 frame duration
        dw      PPS4_FRAME_B7C6_ADDR                ; $C971 frame image pointer
        db      $0E                     ; $C973 frame duration
        dw      PPS4_FRAME_B869_ADDR                ; $C974 frame image pointer
        db      $0C                     ; $C976 frame duration
        dw      PPS4_FRAME_B8ED_ADDR                ; $C977 frame image pointer
        db      $46                     ; $C979 frame duration
        dw      PPS4_FRAME_B97B_ADDR                ; $C97A frame image pointer
        db      $00                     ; $C97C zero-duration redirect
        dw      PROGRAM_FRAME_LIST_C96A             ; $C97D restart frame list
PROGRAM_FRAME_LIST_C96A_END:
        db      $00,$00,$90,$7A,$FF,$4E,$00,$40,$07,$00,$00,$40,$00,$00              ; $C97F
        db      $F0,$FF,$00,$00,$18,$FC,$00,$00,$C0,$00,$00,$07,$00,$00,$00,$E8 ; $C98D
        db      $03,$00,$00,$40,$00,$00,$F9,$FF,$00,$00,$18,$FC,$00,$00,$C0,$00 ; $C99D
        db      $00,$05,$00,$00,$00,$E8,$03,$00,$00,$40,$00,$00,$FB,$FF,$00,$00 ; $C9AD
        db      $18,$FC,$00,$00,$C0,$00,$00,$02,$00,$00,$00,$E8,$03,$00,$00,$40 ; $C9BD
        db     $00,$00,$FE,$FF,$00,$00,$18,$FC,$00 ; $C9CD original data
; Recovered reachable question-round TERSE word.
RESPONSE_DISPLAY_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     $36D5
        dw     XT_LIT
        dw     $F6DD
        dw     XT_BZERO
        dw     $82E9
        dw     XT_LIT
        dw     $0089
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $BCAA
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C90A
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_LIT
        dw     $F6DD
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     $8302
        dw     XT_LIT
        dw     $BCAA
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_UPDATE_OBJECT_POSITION_DRAW
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $0089
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $C940
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $FF7C
        dw     XT_SET_CURRENT_OBJECT_AXIS_A
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_CLEAR_OBJ_WORDS_23_25_27_29
RESPONSE_DISPLAY_TASK_BR1:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_SET_OBJ_DELAY_FROM_FEA0
        dw     XT_LIT
        dw     $FED4
        dw     XT_STORE_CONVERTED_OBJ_WORD_23
        dw     XT_LITbyte
        db     $09
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_SET_OBJECT_FLAGS_0F_10_BIT3
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT2
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     RESPONSE_DISPLAY_TASK_BR2
        dw     XT_LITbyte
        db     $03
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $09
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_SET_OBJECT_FLAGS_0F_10_BIT3
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
RESPONSE_DISPLAY_TASK_BR2:
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT2
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     RESPONSE_DISPLAY_TASK_BR3
        dw     XT_LITbyte
        db     $03
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_0
        dw     XT_BRANCH
        dw     RESPONSE_DISPLAY_TASK_BR4
RESPONSE_DISPLAY_TASK_BR3:
        dw     XT_1
RESPONSE_DISPLAY_TASK_BR4:
        dw     XT_0BRANCH
        dw     RESPONSE_DISPLAY_TASK_BR1
        dw     XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_LIT
        dw     $BCAA
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $C90A
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_LIT
        dw     $0109
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_LIT
        dw     $BCAA
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_UPDATE_OBJECT_POSITION_DRAW
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $C96A
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $F5EE
        dw     XT_BONE
        dw     XT_LIT
        dw     $FF7B
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $5F
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_LIT
        dw     $BAAF
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $C97F
        dw     XT_CONFIGURE_OBJECT_RENDER
        dw     XT_LIT
        dw     $BBC1
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     $36C8
        dw     XT_SWAP_TASK_THREAD_IP
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_LIT
        dw     $3732
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $0D
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FF67
        dw     XT_LITbyte
        db     $3A
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $1E
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LIT
        dw     $FF7B
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $BA2A
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     $BAF2
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $0A
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
QUESTION_BANK_WINDOW_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     $F5F4
        dw     XT_BZERO
        dw     $8798
        dw     XT_LITbyte
        db     $30
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     $F5F4
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     QUESTION_MODE_FLAGS_ADDR
        dw     XT_Bat
        dw     XT_LITbyte
        db     $06
        dw     XT_less
        dw     XT_0BRANCH
        dw     QUESTION_BANK_WINDOW_TASK_BR1
        dw     XT_LIT
        dw     $0080
        dw     XT_BRANCH
        dw     QUESTION_BANK_WINDOW_TASK_BR2
QUESTION_BANK_WINDOW_TASK_BR1:
        dw     XT_LITbyte
        db     $10
QUESTION_BANK_WINDOW_TASK_BR2:
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_0
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_OUTP
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
NATIVE_CB66:
        pop de                          ; $CB66
        pop hl                          ; $CB67
        ex (sp),hl                      ; $CB68
        ex de,hl                        ; $CB69
        call FIXED_NVRAM_STORE_WORD     ; $CB6A
        inc hl                          ; $CB6D
        inc hl                          ; $CB6E
        pop de                          ; $CB6F
        call FIXED_NVRAM_STORE_WORD     ; $CB70
        jp (iy)                         ; $CB73
; Recovered reachable question-round TERSE word.
ROUND_TERSE_CB75:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     QUESTION_SEQUENCE_COUNT_ADDR
        dw     XT_1plusBbang
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_FETCH_BYTE_F727
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR1
        dw     XT_LIT
        dw     $E145
        dw     XT_BRANCH
        dw     ROUND_TERSE_CB75_BR2
ROUND_TERSE_CB75_BR1:
        dw     XT_LIT
        dw     $E143
ROUND_TERSE_CB75_BR2:
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_LITbyte
        db     $62
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR3
        dw     XT_BZERO
        dw     XT_BRANCH
        dw     ROUND_TERSE_CB75_BR4
ROUND_TERSE_CB75_BR3:
        dw     XT_1plusBbang
ROUND_TERSE_CB75_BR4:
        dw     XT_LIT
        dw     $E144
        dw     XT_LIT
        dw     $E142
        dw     XT_FETCH_BYTE_F727
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR5
        dw     XT_LIT
        dw     $E141
        dw     XT_LIT
        dw     $F723
        dw     XT_LIT
        dw     $E1E2
        dw     XT_LITbyte
        db     $49
        dw     XT_BRANCH
        dw     ROUND_TERSE_CB75_BR6
ROUND_TERSE_CB75_BR5:
        dw     XT_SWAP
        dw     XT_LIT
        dw     $E140
        dw     XT_LIT
        dw     $F722
        dw     XT_LIT
        dw     $E1DE
        dw     XT_LIT
        dw     $FF89
ROUND_TERSE_CB75_BR6:
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $0B
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $8F31
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LIT
        dw     QUESTION_INPUT_STATE_ADDR
        dw     XT_at
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR7
        dw     XT_2splat
ROUND_TERSE_CB75_BR7:
        dw     XT_0
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     $20BC
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     $CB66
        dw     XT_LIT
        dw     $F6FD
        dw     XT_DUP
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_SWAP
        dw     XT_FETCH_TWO_ADJACENT_WORDS
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_LITbyte
        db     $06
        dw     $216D
        dw     XT_LITbyte
        db     $06
        dw     XT_OVER
        dw     XT_SBbang
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_LITbyte
        db     $0D
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR8
        dw     XT_1plusBbang
        dw     XT_1plusBbang
        dw     XT_BRANCH
        dw     ROUND_TERSE_CB75_BR9
ROUND_TERSE_CB75_BR8:
        dw     XT_2DROP
ROUND_TERSE_CB75_BR9:
        dw     XT_BZERO
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ROUND_TERSE_CB75_BR10
        dw     XT_BZERO
        dw     XT_BRANCH
        dw     ROUND_TERSE_CB75_BR11
ROUND_TERSE_CB75_BR10:
        dw     XT_1plusBbang
ROUND_TERSE_CB75_BR11:
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_1
        dw     $359F
        dw     XT_LITbyte
        db     $02
        dw     XT_plus
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LITbyte
        db     $56
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_LIT
        dw     $8F25
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LITbyte
        db     $02
        dw     XT_STORE_CURRENT_OBJECT_BYTE_0B
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $F6E8
        dw     XT_DUP
        dw     XT_BZERO
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     $1D19
        dw     XT_RENDER_CURRENT_OBJECT
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Animation frame with four-byte geometry, 2 source bytes per row, 12 rows; frame-list descriptor pps9:$CCEF.
PROGRAM_IMAGE_CC99:
        db      $05,$02,$02,$0C,$00,$00,$00,$00,$00,$00,$00,$00                      ; $CC99
        db      $00,$00,$80,$20,$E0,$E0,$FB,$E0,$7F,$C0,$7F,$C0,$3F,$80,$0E,$00      ; $CCA5
PROGRAM_IMAGE_CC99_END:
        db      $00,$00                                                              ; $CCB5
; Animation frame with four-byte geometry, 2 source bytes per row, 11 rows; frame-list descriptor pps9:$CCEF.
PROGRAM_IMAGE_CCB7:
        db      $05,$01,$02,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00              ; $CCB7
        db      $00,$00,$08,$00,$3E,$00,$FF,$80,$7F,$00,$1C,$00                      ; $CCC5
PROGRAM_IMAGE_CCB7_END:
        db      $00,$00                                                              ; $CCD1
; Animation frame with four-byte geometry, 2 source bytes per row, 12 rows; frame-list descriptor pps9:$CCEF.
PROGRAM_IMAGE_CCD3:
        db      $05,$01                                                              ; $CCD3
        db      $02,$0C,$04,$00,$04,$00,$20,$80,$00,$00,$00,$00,$C0,$60,$00,$00      ; $CCD5
        db      $00,$00,$20,$80,$04,$00,$04,$00,$00,$00                              ; $CCE5
PROGRAM_IMAGE_CCD3_END:
; Extended descriptor prefix; flag bit 7 set; operand $CE2F. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_CCEF:
        db      $04,$00,$81                                                          ; $CCEF
PROGRAM_DESCRIPTOR_HEADER_CCEF_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_CCEF:
        db      $05                     ; $CCF2 frame duration
        dw      PPS2_FRAME_3732_ADDR                ; $CCF3 frame image pointer
        db      $15                     ; $CCF5 frame duration
        dw      PROGRAM_IMAGE_CC99                  ; $CCF6 frame image pointer
        db      $15                     ; $CCF8 frame duration
        dw      PROGRAM_IMAGE_CCB7                  ; $CCF9 frame image pointer
        db      $20                     ; $CCFB frame duration
        dw      PROGRAM_IMAGE_CCD3                  ; $CCFC frame image pointer
        db      $00                     ; $CCFE zero-duration redirect
        dw      PROGRAM_FRAME_LIST_CCEF             ; $CCFF restart frame list
PROGRAM_FRAME_LIST_CCEF_END:
; Recovered reachable question-round TERSE word.
ANSWER_CURSOR_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_BZERO
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_SET_OBJ_DELAY_FROM_FEA0
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_LITbyte
        db     $0D
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR1
        dw     XT_LIT
        dw     $F72A
        dw     XT_at
        dw     XT_BRANCH
        dw     ANSWER_CURSOR_TASK_BR2
ANSWER_CURSOR_TASK_BR1:
        dw     XT_LIT
        dw     $FF67
ANSWER_CURSOR_TASK_BR2:
        dw     XT_LITbyte
        db     $3A
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $3798
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_LIT
        dw     $0095
        dw     XT_SET_CURRENT_OBJECT_AXIS_A
        dw     XT_LIT
        dw     $E148
        dw     XT_at
        dw     XT_STORE_CONVERTED_OBJ_WORD_23
        dw     XT_LIT
        dw     $F725
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR4
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR3
        dw     XT_LIT
        dw     $F5FF
        dw     XT_BONE
        dw     XT_LITbyte
        db     $20
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
ANSWER_CURSOR_TASK_BR3:
        dw     $851A
        dw     XT_SET_OBJECT_FLAGS_0F_10_BIT3
ANSWER_CURSOR_TASK_BR4:
        dw     XT_LIT
        dw     $F725
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_0
        dw     XT_STORE_CONVERTED_OBJ_WORD_23
        dw     XT_TEST_CURRENT_OBJ_FLAG11_BIT4
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR9
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $F72A
        dw     XT_bang
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR8
        dw     XT_LIT
        dw     $0132
        dw     XT_DUP
        dw     XT_DUP
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_1
        dw     XT_LIT
        dw     $009A
        dw     XT_plus
        dw     XT_minussign
        dw     XT_minussign
        dw     XT_minussign
        dw     XT_LITbyte
        db     $03
        dw     XT_star
        dw     XT_DUP
        dw     XT_LIT
        dw     $0384
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR5
        dw     XT_DROP
        dw     XT_LIT
        dw     $0384
ANSWER_CURSOR_TASK_BR5:
        dw     XT_LIT
        dw     QUESTION_INPUT_STATE_ADDR
        dw     XT_bang
        dw     XT_LIT
        dw     $E1F1
        dw     XT_Bat
        dw     XT_2splat
        dw     XT_LIT
        dw     $E148
        dw     XT_DUP
        dw     XT_at
        dw     XT_LIT
        dw     $0220
        dw     XT_less
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR6
        dw     XT_plusbang
        dw     XT_BRANCH
        dw     ANSWER_CURSOR_TASK_BR7
ANSWER_CURSOR_TASK_BR6:
        dw     XT_2DROP
ANSWER_CURSOR_TASK_BR7:
        dw     $22AB
        dw     ROUND_TERSE_CB75
ANSWER_CURSOR_TASK_BR8:
        dw     XT_BRANCH
        dw     ANSWER_CURSOR_TASK_BR12
ANSWER_CURSOR_TASK_BR9:
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     $E1DD
        dw     XT_Bat
        dw     XT_less
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR11
        dw     XT_LIT
        dw     $F727
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ANSWER_CURSOR_TASK_BR10
        dw     XT_BONE
        dw     XT_BRANCH
        dw     ANSWER_CURSOR_TASK_BR11
ANSWER_CURSOR_TASK_BR10:
        dw     XT_BZERO
ANSWER_CURSOR_TASK_BR11:
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_LIT
        dw     $CCEF
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     $866C
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $48
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw     XT_DRAW_CURRENT_OBJECT
        dw     $9149
ANSWER_CURSOR_TASK_BR12:
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
TERSE_COLON_CE48:
        rst     $08
        dw      XT_LIT
        dw      $E13D
        dw      XT_FETCH_BYTE_F727
        dw      XT_0BRANCH
        dw      LCE5F
        dw      XT_LIT
        dw      $E141
        dw      XT_LIT
        dw      $E144
        dw      XT_BRANCH
        dw      LCE67
LCE5F:
        dw      XT_LIT
        dw      $E140
        dw      XT_LIT
        dw      $E142
LCE67:
        dw      XT_BZERO
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_0gt
        dw      XT_0BRANCH
        dw      LCE77
        dw      XT_DUP
        dw      XT_1minusBbang
LCE77:
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      LCE91
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_SWAP
        dw      XT_1minusBbang
        dw      XT_LIT
        dw      QUESTION_SET_COMPLETE_ADDR
        dw      XT_BONE
        dw      XT_BRANCH
        dw      LCE93
LCE91:
        dw      XT_Bat
LCE93:
        dw      $359F                ; $CE93 execution token $359F
        dw      XT_LITbyte
        db      $02
        dw      XT_equal
        dw      XT_0BRANCH
        dw      LCEBD
        dw      XT_LIT
        dw      $E146
        dw      XT_LIT
        dw      $F727
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      LCEB9
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $02
        dw      XT_Bbang
        dw      XT_BRANCH
        dw      LCEBD
LCEB9:
        dw      XT_BONE
        dw      XT_BONE
LCEBD:
        dw      XT_RETURN
READ_SELECTED_QUESTION_BANK_STATE:
        rst     $08
        dw      XT_LIT
        dw      CURRENT_QUESTION_BANK_ADDR
        dw      XT_Bat
        dw      XT_RETURN
; Select a populated PPQ EPROM: random index below the bound at $DF1D,
; OR with selector base $80, store selector and OUT to $F3.
; Reject banks whose root-directory word is $FFFF; retry without
; consuming a question-initializer candidate.
SELECT_RANDOM_POPULATED_QUESTION_BANK:
        rst     $08
LCEC9:
        dw      XT_LIT
        dw      $DF1D
        dw      XT_Bat
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $0080
        dw      XT_plus
        dw      XT_LIT
        dw      CURRENT_QUESTION_BANK_ADDR
        dw      XT_SBbang
        dw      READ_SELECTED_QUESTION_BANK_STATE
        dw      XT_LIT
        dw      $00F3
        dw      XT_OUTP
        dw      XT_LIT
        dw      $C000
        dw      XT_at
        dw      XT_at
        dw      XT_LIT
        dw      $FFFF
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      LCEC9
        dw      XT_RETURN
TERSE_COLON_CEF9:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_SEQUENCE_COUNT_ADDR
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_CF02:
        rst     $08
        dw      TERSE_COLON_CEF9
        dw      XT_LITbyte
        db      $06
        dw      XT_slash
        dw      XT_2splat
        dw      XT_LIT
        dw      BONUS_QUESTION_FLAG_ADDR
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      LCF1B
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
LCF1B:
        dw      XT_DUP
        dw      XT_LITbyte
        db      $0E
        dw      XT_gt
        dw      XT_0BRANCH
        dw      LCF2B
        dw      XT_DROP
        dw      XT_LITbyte
        db      $0E
LCF2B:
        dw      XT_LIT
        dw      QUESTION_BUCKET_OFFSET_ADDR
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_CF33:
        rst     $08
        dw      XT_LIT
        dw      $C000
        dw      XT_at
        dw      XT_at
        dw      XT_LIT
        dw      QUESTION_BUCKET_OFFSET_ADDR
        dw      XT_Bat
        dw      XT_plus
        dw      XT_at
        dw      XT_RETURN
TERSE_COLON_CF48:
        rst     $08
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_RANDOM_BELOW
        dw      XT_2splat
        dw      XT_plus
        dw      XT_1plus
        dw      XT_at
        dw      XT_RETURN
TERSE_COLON_CF59:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_0
        dw      XT_DO
        dw      XT_DUP
        dw      XT_I
        dw      XT_ARRAY
        dw      $F730
        dw      XT_at
        dw      XT_equal
        dw      XT_0BRANCH
        dw      LCF77
        dw      XT_DROP
        dw      XT_0
        dw      XT_LEAVE
LCF77:
        dw      XT_LOOP
        dw      XT_RETURN
TERSE_COLON_CF7B:
        rst     $08
        dw      XT_LIT
        dw      $F751
        dw      XT_DUP
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_LITbyte
        db      $0E
        dw      XT_gt
        dw      XT_0BRANCH
        dw      LCF95
        dw      XT_BZERO
        dw      XT_BRANCH
        dw      LCF97
LCF95:
        dw      XT_1plusBbang
LCF97:
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $F730
        dw      XT_bang
        dw      XT_RETURN
TERSE_COLON_CFA1:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      QUESTION_FULL_HISTORY_SCAN_COUNT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F750
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      LCFC8
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      QUESTION_REPEAT_ESCAPE_COUNT_ADDR
        dw      XT_SBbang
        dw      XT_BRANCH
        dw      LCFE0
LCFC8:
        dw      XT_DUP
        dw      XT_LIT
        dw      QUESTION_HISTORY_INDEX_ADDR
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $F730
        dw      XT_at
        dw      XT_equal
        dw      XT_0BRANCH
        dw      LCFE0
        dw      XT_DROP
        dw      XT_0
LCFE0:
        dw      XT_RETURN
; Overlapping TERSE control flow: final 0BRANCH operand spans
; $D01F (low byte $F7) and $D020 (colon opcode $CF). Preserve
; the $D020 RST $08 entry as shared high operand byte.
ROUND_TERSE_CFE2:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      QUESTION_FULL_HISTORY_SCAN_COUNT_ADDR
        dw      XT_SBbang
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      QUESTION_REPEAT_ESCAPE_COUNT_ADDR
        dw      XT_SBbang
        dw      $CF02
ROUND_TERSE_CFE2_BR1:
        dw      $CEC8
        dw      $CF33
        dw      XT_QUESTION_MINUS_DUP
        dw      XT_0BRANCH
        dw      ROUND_TERSE_CFE2_BR4
        dw      $CF48
        dw      XT_EXECUTE
        dw      XT_LIT
        dw      $F752
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      ROUND_TERSE_CFE2_BR2
        dw      $CF59
        dw      XT_BRANCH
        dw      ROUND_TERSE_CFE2_BR3
ROUND_TERSE_CFE2_BR2:
        dw      $CFA1
ROUND_TERSE_CFE2_BR3:
        dw      XT_QUESTION_MINUS_DUP
ROUND_TERSE_CFE2_BR4:
        dw      XT_0BRANCH
        db      $F7                                ; $D01F branch operand low; high byte at D020
TERSE_COLON_D020:
        rst     $08
        dw      XT_DUP
        dw      TERSE_COLON_CF7B
        dw      XT_RETURN
TERSE_COLON_D027:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $F000
        dw      XT_LIT
        dw      $0300
        dw      $21A2                ; $D032 execution token $21A2
        dw      XT_RETURN
TERSE_COLON_D036:
        rst     $08
        dw      XT_0
        dw      XT_0
        dw      XT_2DUP
        dw      XT_LIT
        dw      $E1E2
        dw      NATIVE_CB66
        dw      XT_LIT
        dw      $E1DE
        dw      NATIVE_CB66
        dw      XT_LIT
        dw      $FEF9
        dw      XT_ZERO
        dw      XT_LIT
        dw      $FEF8
        dw      XT_BZERO
        dw      XT_LIT
        dw      $E1F2
        dw      XT_Bat
        dw      XT_1minus
        dw      XT_LITbyte
        db      $10
        dw      XT_star
        dw      XT_LITbyte
        db      $60
        dw      XT_plus
        dw      XT_LIT
        dw      $E148
        dw      XT_bang
        dw      XT_LIT
        dw      QUESTION_SEQUENCE_COUNT_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      $E1EE
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LIT
        dw      $E141
        dw      XT_SBbang
        dw      XT_LIT
        dw      $E140
        dw      XT_SBbang
        dw      XT_LIT
        dw      $E145
        dw      XT_BZERO
        dw      XT_LIT
        dw      $E143
        dw      XT_BZERO
        dw      XT_LIT
        dw      BONUS_QUESTION_FLAG_ADDR
        dw      XT_BZERO
        dw      XT_LIT
        dw      $FD83
        dw      XT_BONE
        dw      XT_RETURN
NATIVE_D0A1:
        call FIXED_ACCOUNT_TIME_IN_90_UNIT_BUCKETS; $D0A1
        jp (iy)                         ; $D0A4
NATIVE_D0A6:
        call FIXED_ACCOUNT_TIME_IN_180_UNIT_BUCKETS; $D0A6
        jp (iy)                         ; $D0A9
NATIVE_D0AB:
        call FIXED_ACCOUNT_ONE_OR_TWO_PLAYER_SCORES; $D0AB
        jp (iy)                         ; $D0AE
TERSE_COLON_D0B0:
        rst     $08
        dw      XT_LIT
        dw      $E1DD
        dw      XT_Bat
        dw      XT_1minus
        dw      XT_0BRANCH
        dw      LD0C3
        dw      NATIVE_D0A6
        dw      XT_BRANCH
        dw      LD0C5
LD0C3:
        dw      NATIVE_D0A1
LD0C5:
        dw      NATIVE_D0AB
        dw      XT_RETURN
; Map configuration 0 ($F3 = $00): question presentation vocabulary.
SELECT_SUPER_GAME_CONFIGURATION_0:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      $00F3
        dw      XT_OUTP
        dw      XT_RETURN
; Map configuration 1 ($F3 = $20): game executive and service code.
SELECT_SUPER_GAME_CONFIGURATION_1:
        rst     $08
        dw      XT_LITbyte
        db      $20
        dw      XT_LIT
        dw      $00F3
        dw      XT_OUTP
        dw      XT_RETURN
NATIVE_D0E0:
        call FIXED_RESET_BOOKKEEPING_CONTROL_BYTES; $D0E0
        jp (iy)                         ; $D0E3
TERSE_COLON_D0E5:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $F6F4
        dw      XT_ZERO
        dw      XT_LOOP
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
QUESTION_ROUND_CONTROLLER:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SELECT_SUPER_GAME_CONFIGURATION_0
        dw     XT_LIT
        dw     QUESTION_MODE_FLAGS_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR1
        dw     $D036
QUESTION_ROUND_CONTROLLER_BR1:
        dw     $D027
        dw     XT_0
        dw     XT_LIT
        dw     $00C3
        dw     XT_OUTP
        dw     XT_LIT
        dw     $2D95
        dw     XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw     $927F
        dw     $D0E5
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     QUESTION_INPUT_ARMED_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     QUESTION_INPUT_STATE_ADDR
        dw     XT_ZERO
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR2
        dw     XT_LIT
        dw     $C010
        dw     XT_BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR4
QUESTION_ROUND_CONTROLLER_BR2:
        dw     $34A8
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR3
        dw     XT_LIT
        dw     $C00E
        dw     XT_BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR4
QUESTION_ROUND_CONTROLLER_BR3:
        dw     XT_LIT
        dw     $C012
QUESTION_ROUND_CONTROLLER_BR4:
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_SELECT_NONREPEATING_QUESTION
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     $928D
        dw     XT_LIT
        dw     QUESTION_CURSOR_STATE_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     QUESTION_INPUT_ARMED_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     $C01A
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $C01E
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     QUESTION_SET_COMPLETE_ADDR
        dw     XT_BZERO
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_OR
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR6
        dw     $CE48
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_AND
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR5
        dw     $22AB
        dw     $9207
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     $C01A
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_LIT
        dw     $C01E
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     $22AB
        dw     $BDA9
QUESTION_ROUND_CONTROLLER_BR5:
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_Bat
        dw     XT_AND
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_equal
        dw     XT_AND
        dw     XT_OR
        dw     XT_zeroequal
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_AND
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR6
        dw     $CE48
QUESTION_ROUND_CONTROLLER_BR6:
        dw     XT_LIT
        dw     $F5FF
        dw     XT_BONE
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_OR
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR7
        dw     XT_LITbyte
        db     $3C
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR8
QUESTION_ROUND_CONTROLLER_BR7:
        dw     XT_LIT
        dw     $F71E
        dw     XT_BONE
        dw     $22AB
        dw     $9207
QUESTION_ROUND_CONTROLLER_BR8:
        dw     XT_LITbyte
        db     $3C
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     $3564
        dw     XT_LIT
        dw     $F6FA
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     $3509
        dw     XT_LIT
        dw     $F6FA
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $32
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F6E8
        dw     XT_BONE
        dw     XT_LIT
        dw     $F6E7
        dw     XT_BONE
        dw     XT_LITbyte
        db     $14
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     $927F
        dw     XT_LIT
        dw     QUESTION_SET_COMPLETE_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR10
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR9
        dw     $D0B0
QUESTION_ROUND_CONTROLLER_BR9:
        dw     XT_LIT
        dw     $C00C
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     $C014
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
QUESTION_ROUND_CONTROLLER_BR10:
        dw     XT_LIT
        dw     $C42D
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_YIELD_ACTION_TASK
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     PLAYER_2_ROUND_COUNT_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     $E1F3
        dw     XT_Bat
        dw     $CEF9
        dw     XT_LITbyte
        db     $1D
        dw     XT_gt
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR11
        dw     XT_2plus
QUESTION_ROUND_CONTROLLER_BR11:
        dw     XT_equal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR12
        dw     XT_LIT
        dw     QUESTION_ROUND_MODE_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     PLAYER_2_ROUND_COUNT_ADDR
        dw     XT_BZERO
        dw     XT_BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR14
QUESTION_ROUND_CONTROLLER_BR12:
        dw     XT_LIT
        dw     PLAYER_1_ROUND_COUNT_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     $E1F3
        dw     XT_Bat
        dw     $CEF9
        dw     XT_LITbyte
        db     $1D
        dw     XT_gt
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR13
        dw     XT_2plus
QUESTION_ROUND_CONTROLLER_BR13:
        dw     XT_equal
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR14
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     QUESTION_ROUND_MODE_ADDR
        dw     XT_SBbang
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_BONE
        dw     XT_LIT
        dw     PLAYER_1_ROUND_COUNT_ADDR
        dw     XT_BZERO
QUESTION_ROUND_CONTROLLER_BR14:
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_gt
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_AND
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR15
        dw     XT_LITbyte
        db     $03
        dw     XT_LIT
        dw     QUESTION_ROUND_MODE_ADDR
        dw     XT_SBbang
QUESTION_ROUND_CONTROLLER_BR15:
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_less
        dw     XT_0BRANCH
        dw     QUESTION_ROUND_CONTROLLER_BR1
        dw     $D0E0
        dw     $34B1
        dw     $34C3
        dw     XT_SELECT_SUPER_GAME_CONFIGURATION_1
        dw     XT_LIT
        dw     $E1EF
        dw     XT_Bat
        dw     XT_LIT
        dw     $FD83
        dw     XT_SBbang
        dw     XT_LIT
        dw     $C002
        dw     XT_at
        dw     XT_START_COUNTED_ACTION_LIST
        dw     $2784
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
QUESTION_SCENE_OPEN_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LITbyte
        db     $05
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_LITbyte
        db     $02
        dw     XT_SET_TASK_BYTE_0C
        dw     XT_LITbyte
        db     $2C
        dw     XT_LIT
        dw     $FFF0
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_RESET_OBJECT_DRAW_STATE
        dw     XT_LIT
        dw     $C430
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $4D
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFE6
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_FETCH_BYTE_F727
        dw     XT_0BRANCH
        dw     QUESTION_SCENE_OPEN_TASK_BR1
        dw     XT_LIT
        dw     $90DA
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_BRANCH
        dw     QUESTION_SCENE_OPEN_TASK_BR2
QUESTION_SCENE_OPEN_TASK_BR1:
        dw     XT_LIT
        dw     $90DC
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
QUESTION_SCENE_OPEN_TASK_BR2:
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LITbyte
        db     $10
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     $841E
QUESTION_SCENE_OPEN_TASK_BR3:
        dw     XT_LIT
        dw     $FDCE
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_1
        dw     XT_minussign
        dw     XT_LITbyte
        db     $0F
        dw     XT_AND
        dw     XT_Bbang
        dw     XT_LIT
        dw     $FDAF
        dw     XT_BONE
        dw     XT_LITbyte
        db     $02
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F6DD
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     QUESTION_SCENE_OPEN_TASK_BR3
        dw     XT_LIT
        dw     $2D95
        dw     XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_0
        dw     XT_LIT
        dw     $00BF
        dw     XT_OUTP
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
BONUS_QUESTION_OPEN_ACTIONS:
        db      $03 ; $D401 action count
        dw      $D36F ; $D402 action task
        dw      $C487 ; $D404 action task
        dw      $909F ; $D406 action task
STANDARD_QUESTION_OPEN_ACTIONS:
        db      $01 ; $D408 action count
        dw      $C487 ; $D409 action task
BANKED_QUESTION_OPEN_ACTIONS:
        db      $02 ; $D40B action count
        dw      $CB1A ; $D40C action task
        dw      $C487 ; $D40E action task
ROUND_STATUS_ACTIONS:
        db      $01 ; $D410 action count
        dw      $C05C ; $D411 action task
RESPONSE_INPUT_ACTIONS:
        db      $03 ; $D413 action count
        dw      $C8B2 ; $D414 action task
        dw      $C9D6 ; $D416 action task
        dw      $C693 ; $D418 action task
ANSWER_SELECTION_ACTIONS:
        db      $02 ; $D41A action count
        dw      $93E6 ; $D41B action task
        dw      $91AF ; $D41D action task
ANSWER_CURSOR_ACTIONS:
        db      $01 ; $D41F action count
        dw      $CD01 ; $D420 action task
        db      $91,$01,$01,$CD ; $D422 remaining data
; Reachable TERSE entry in shared/overlapping game-thread bytes.
GAME_TERSE_D426:
        rst     $08
        db      $99,$15 ; $D427 retained byte data
        db     $E7,$15,$09,$01,$EC,$E1,$53  ; $D429 original data
; Recovered reachable question-round TERSE word.
COIN_CREDIT_CONTROL_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LITbyte
        db     $02
        dw     XT_SET_TASK_BYTE_0C
COIN_CREDIT_CONTROL_TASK_BR1:
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_QUESTION_MINUS_DUP
        dw     XT_0BRANCH
        dw     COIN_CREDIT_CONTROL_TASK_BR4
        dw     XT_1
        dw     XT_gt
        dw     XT_0BRANCH
        dw     COIN_CREDIT_CONTROL_TASK_BR2
        dw     XT_LIT
        dw     $0C14
        dw     XT_BRANCH
        dw     COIN_CREDIT_CONTROL_TASK_BR3
COIN_CREDIT_CONTROL_TASK_BR2:
        dw     XT_LIT
        dw     $0414
COIN_CREDIT_CONTROL_TASK_BR3:
        dw     XT_READ_PORT_AND_DISCARD
COIN_CREDIT_CONTROL_TASK_BR4:
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     COIN_CREDIT_CONTROL_TASK_BR5
        dw     XT_LIT
        dw     $0C14
        dw     XT_READ_PORT_AND_DISCARD
COIN_CREDIT_CONTROL_TASK_BR5:
        dw     XT_LITbyte
        db     $15
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $14
        dw     XT_READ_PORT_AND_DISCARD
        dw     XT_LITbyte
        db     $15
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_0
        dw     XT_0BRANCH
        dw     COIN_CREDIT_CONTROL_TASK_BR1
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ATTRACT_SOUND_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJ_DELAY_FROM_FEA0
        dw     XT_WAIT_FOR_CHILD_ACTIONS
ATTRACT_SOUND_TASK_BR1:
        dw     XT_LIT
        dw     $1415
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $3615
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $7715
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $05
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $6315
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $4115
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LITbyte
        db     $15
        dw     XT_READ_PORT_SET_TASK_VECTOR_0B
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $0100
        dw     XT_RANDOM_BELOW
        dw     XT_LITbyte
        db     $10
        dw     XT_plus
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_0
        dw     XT_0BRANCH
        dw     ATTRACT_SOUND_TASK_BR1
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
START_GAME_CONTROL_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LIT
        dw     $F754
        dw     XT_BZERO
START_GAME_CONTROL_TASK_BR1:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_OR
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR12
START_GAME_CONTROL_TASK_BR2:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $10
        dw     XT_INP
        dw     XT_COM
        dw     XT_SWAP_LOW_BYTE_NIBBLES
        dw     XT_LITbyte
        db     $03
        dw     XT_AND
        dw     XT_DUP
        dw     XT_LITbyte
        db     $02
        dw     XT_gt
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR3
        dw     XT_DROP
        dw     XT_0
START_GAME_CONTROL_TASK_BR3:
        dw     XT_QUESTION_MINUS_DUP
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR2
        dw     XT_LIT
        dw     FREE_PLAY_FLAG_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR4
        dw     XT_DUP
        dw     XT_LIT
        dw     CREDIT_COUNT_ADDR
        dw     XT_SBbang
START_GAME_CONTROL_TASK_BR4:
        dw     XT_LIT
        dw     $E1EC
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_DUP
        dw     XT_1
        dw     XT_gt
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR7
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_minussign
        dw     XT_Bbang
        dw     XT_DUP
        dw     XT_1
        dw     XT_equal
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR5
        dw     XT_1
        dw     XT_BRANCH
        dw     START_GAME_CONTROL_TASK_BR6
START_GAME_CONTROL_TASK_BR5:
        dw     XT_LITbyte
        db     $03
START_GAME_CONTROL_TASK_BR6:
        dw     XT_1
        dw     XT_BRANCH
        dw     START_GAME_CONTROL_TASK_BR9
START_GAME_CONTROL_TASK_BR7:
        dw     XT_LITbyte
        db     $03
        dw     XT_PICK
        dw     XT_DUP
        dw     XT_1
        dw     XT_equal
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR8
        dw     XT_minussign
        dw     XT_Bbang
        dw     XT_1
        dw     XT_1
        dw     XT_BRANCH
        dw     START_GAME_CONTROL_TASK_BR9
START_GAME_CONTROL_TASK_BR8:
        dw     XT_2DROP
        dw     XT_2DROP
        dw     XT_0
START_GAME_CONTROL_TASK_BR9:
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR10
        dw     XT_LIT
        dw     QUESTION_ROUND_MODE_ADDR
        dw     XT_SBbang
        dw     XT_DUP
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_SBbang
        dw     XT_LIT
        dw     $E1DD
        dw     XT_SBbang
        dw     XT_0
        dw     XT_0
        dw     XT_2DUP
        dw     XT_LIT
        dw     $E1E2
        dw     $20AE
        dw     XT_LIT
        dw     $E1DE
        dw     $20AE
        dw     XT_LIT
        dw     QUESTION_MODE_FLAGS_ADDR
        dw     XT_BZERO
        dw     XT_LIT
        dw     $E1FF
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F723
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F722
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $14
        dw     XT_READ_PORT_AND_DISCARD
        dw     XT_LITbyte
        db     $15
        dw     XT_READ_PORT_AND_DISCARD
        dw     XT_1
        dw     XT_BRANCH
        dw     START_GAME_CONTROL_TASK_BR11
START_GAME_CONTROL_TASK_BR10:
        dw     XT_0
START_GAME_CONTROL_TASK_BR11:
        dw     XT_BRANCH
        dw     START_GAME_CONTROL_TASK_BR13
START_GAME_CONTROL_TASK_BR12:
        dw     XT_0
START_GAME_CONTROL_TASK_BR13:
        dw     XT_0BRANCH
        dw     START_GAME_CONTROL_TASK_BR1
        dw     $2789
        dw     XT_LIT
        dw     $F5EF
        dw     XT_BONE
        dw     XT_LIT
        dw     $E1FD
        dw     XT_BZERO
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     $34B1
        dw     $34C3
        dw     XT_LIT
        dw     $FCB9
        dw     XT_DUP
        dw     $2290
        dw     XT_LIT
        dw     $C01C
        dw     XT_at
        dw     XT_EXECUTE
        dw     $2784
        dw     XT_RETURN
TERSE_COLON_D612:
        rst     $08
        dw      XT_LIT
        dw      $F6C8
        dw      XT_1plus
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_D61D:
        rst     $08
        dw      XT_LIT
        dw      $E1DD
        dw      XT_Bat
        dw      XT_1minus
        dw      XT_RETURN
TERSE_COLON_D628:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_RETURN
        db      $15,$66,$69,$6E,$64,$20,$69,$6E,$69,$74,$69,$61,$6C,$20,$66,$6F ; $D631
        db      $72,$77,$61,$72,$64,$73,$16,$66,$69,$6E,$64,$20,$69,$6E,$69,$74 ; $D641
        db      $69,$61,$6C,$20,$62,$61,$63,$6B,$77,$61,$72,$64,$73,$0D,$65,$6E ; $D651
        db      $74,$65,$72,$20,$69,$6E,$69,$74,$69,$61,$6C                     ; $D661
DRAW_INITIALS_ENTRY_INSTRUCTIONS:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $31AA
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFF6
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $322F
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFCE
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $329A
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $1E
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $D631
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $D65E
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_LIT
        dw      $FFBA
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $D647
        dw      XT_SET_OBJ_WORD_1D_INIT_DRAW
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D6C1:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D6CA:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_GET_CURRENT_TASK
        dw     XT_LIT
        dw     $F6D8
        dw     XT_bang
ROUND_TERSE_D6CA_BR1:
        dw     XT_LITbyte
        db     $3C
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_1
        dw     XT_LIT
        dw     $F6CA
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ROUND_TERSE_D6CA_BR2
        dw     XT_LIT
        dw     $F6CA
        dw     XT_1minusBbang
        dw     XT_NOT
ROUND_TERSE_D6CA_BR2:
        dw     XT_0BRANCH
        dw     ROUND_TERSE_D6CA_BR1
        dw     XT_LITbyte
        db     $03
        dw     XT_LIT
        dw     $F6CB
        dw     XT_SBbang
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D703:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     $2A30
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F6D8
        dw     XT_at
        dw     ROUND_TERSE_D6C1
        dw     XT_LITbyte
        db     $03
        dw     XT_LIT
        dw     $F6CB
        dw     XT_SBbang
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
ROUND_RESULT_ANIMATION_ACTIONS:
        db      $02 ; $D725 action count
        dw      $D6CA ; $D726 action task
        dw      $D703 ; $D728 action task
TERSE_COLON_D72A:
        rst     $08
        dw      XT_DUP
        dw      XT_0BRANCH
        dw      LD733
        dw      XT_1minus
LD733:
        dw      XT_LITbyte
        db      $03
        dw      XT_star
        dw      XT_LIT
        dw      $E178
        dw      XT_plus
        dw      XT_RETURN
TERSE_COLON_D740:
        rst     $08
        dw      TERSE_COLON_D72A
        dw      XT_LIT
        dw      $F6CB
        dw      XT_1plus
        dw      XT_SWAP
        dw      XT_LITbyte
        db      $03
        dw      XT_MOVE
        dw      XT_RETURN
TERSE_COLON_D752:
        rst     $08
        dw      TERSE_COLON_D72A
        dw      XT_LIT
        dw      $F6CB
        dw      XT_1plus
        dw      XT_LITbyte
        db      $03
        dw      XT_MOVE
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $F6CB
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_D76B:
        rst     $08
        dw      XT_DUP
        dw      XT_0BRANCH
        dw      LD774
        dw      XT_1minus
LD774:
        dw      XT_LITbyte
        db      $04
        dw      XT_star
        dw      XT_LIT
        dw      $E150
        dw      XT_plus
        dw      XT_RETURN
TERSE_COLON_D781:
        rst     $08
        dw      TERSE_COLON_D76B
        dw      XT_DUP
        dw      XT_2plus
        dw      XT_at
        dw      XT_SWAP
        dw      XT_at
        dw      XT_RETURN
TERSE_COLON_D790:
        rst     $08
        dw      TERSE_COLON_D76B
        dw      XT_DUP
        dw      XT_ROT
        dw      XT_SWAP
        dw      XT_bang
        dw      XT_2plus
        dw      XT_bang
        dw      XT_RETURN
TERSE_COLON_D7A1:
        rst     $08
        dw      XT_LIT
        dw      PLAYER_ONE_SCORE_ADDR
        dw      XT_at
        dw      XT_LIT
        dw      $E1E2
        dw      XT_2plus
        dw      XT_at
        dw      XT_RETURN
TERSE_COLON_D7B2:
        rst     $08
        dw      XT_LIT
        dw      PLAYER_TWO_SCORE_ADDR
        dw      XT_at
        dw      XT_LIT
        dw      $E1DE
        dw      XT_2plus
        dw      XT_at
        dw      XT_RETURN
FETCH_BYTE_F6DA:
        rst     $08
        dw      XT_LIT
        dw      $F6DA
        dw      XT_Bat
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D7CC:
        rst    $08
        dw     XT_LIT
        dw     $F6CB
        dw     XT_LITbyte
        db     $06
        dw     $216D
        dw     XT_LITbyte
        db     $06
        dw     XT_LIT
        dw     $F6CB
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F6CB
        dw     XT_DUP
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_RETURN
TERSE_COLON_D7EB:
        rst     $08
        dw      XT_LIT
        dw      $F6D6
        dw      XT_Bat
        dw      FETCH_BYTE_F6DA
        dw      XT_equal
        dw      XT_LIT
        dw      $F6D5
        dw      XT_Bat
        dw      FETCH_BYTE_F6DA
        dw      XT_equal
        dw      XT_OR
        dw      XT_RETURN
TERSE_COLON_D804:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D80F:
        rst    $08
        dw     XT_LITbyte
        db     $0A
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $2E
        dw     XT_LITbyte
        db     $5E
        dw     XT_LITbyte
        db     $2E
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $0F
        dw     XT_LIT
        dw     $00F8
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_RETURN
TERSE_COLON_D82B:
        rst     $08
        dw      XT_LIT
        dw      $F6C2
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_D838:
        rst     $08
        dw      XT_LIT
        dw      $F6C1
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
TERSE_COLON_D845:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00F8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D851:
        rst    $08
        dw     XT_1
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F6C2
        dw     XT_BZERO
        dw     ROUND_TERSE_D80F
ROUND_TERSE_D851_BR1:
        dw     $D845
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     $D82B
        dw     XT_LITbyte
        db     $03
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_D851_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D885:
        rst    $08
        dw     XT_1
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F6C1
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     ROUND_TERSE_D80F
ROUND_TERSE_D885_BR1:
        dw     $D845
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     $D838
        dw     XT_LITbyte
        db     $03
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_D885_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_D8C6:
        rst     $08
        dw      XT_ROUND_TERSE_D851
        dw      XT_ROUND_TERSE_D885
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D8CD:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $48
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LIT
        dw     $0088
        dw     XT_LITbyte
        db     $50
        dw     XT_LIT
        dw     $0064
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $20
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $09
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $06
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $09
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_D96B:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $48
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LIT
        dw     $0088
        dw     XT_LITbyte
        db     $50
        dw     XT_LIT
        dw     $0064
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $20
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $09
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $06
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $09
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_DA16:
        rst     $08
        dw      XT_ROUND_TERSE_D8CD
        dw      XT_ROUND_TERSE_D96B
        dw      XT_RETURN
        db     $E1,$D1,$C3,$FB,$01          ; $DA1D original data
; Recovered reachable question-round TERSE word.
ROUND_TERSE_DA22:
        rst    $08
        dw     XT_ROT
        dw     XT_2DUP
        dw     XT_Uless
        dw     XT_0BRANCH
        dw     ROUND_TERSE_DA22_BR1
        dw     XT_2DROP
        dw     XT_2DROP
        dw     XT_1
        dw     XT_BRANCH
        dw     ROUND_TERSE_DA22_BR4
ROUND_TERSE_DA22_BR1:
        dw     $DA1D
        dw     XT_0BRANCH
        dw     ROUND_TERSE_DA22_BR2
        dw     XT_2DROP
        dw     XT_0
        dw     XT_BRANCH
        dw     ROUND_TERSE_DA22_BR4
ROUND_TERSE_DA22_BR2:
        dw     $DA1D
        dw     XT_0BRANCH
        dw     ROUND_TERSE_DA22_BR3
        dw     XT_1
        dw     XT_BRANCH
        dw     ROUND_TERSE_DA22_BR4
ROUND_TERSE_DA22_BR3:
        dw     XT_0
ROUND_TERSE_DA22_BR4:
        dw     XT_RETURN
INSERT_HIGH_SCORE_ENTRY:
        rst     $08
        dw      XT_0
        dw      XT_LITbyte
        db      $0A
        dw      XT_DO
        dw      XT_2DUP
        dw      XT_I
        dw      TERSE_COLON_D781
        dw      XT_ROUND_TERSE_DA22
        dw      XT_NOT
        dw      XT_I
        dw      XT_zeroequal
        dw      XT_OR
        dw      XT_0BRANCH
        dw      LDAC9
        dw      XT_I
        dw      XT_LITbyte
        db      $09
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      LDA9F
        dw      XT_I
        dw      XT_1plus
        dw      XT_LITbyte
        db      $09
        dw      XT_DO
        dw      XT_I
        dw      TERSE_COLON_D781
        dw      XT_I
        dw      XT_1plus
        dw      TERSE_COLON_D790
        dw      XT_I
        dw      TERSE_COLON_D752
        dw      XT_I
        dw      XT_1plus
        dw      TERSE_COLON_D740
        dw      XT_LIT
        dw      $FFFF
        dw      XT_plusLOOP
LDA9F:
        dw      XT_I
        dw      XT_1plus
        dw      XT_DUP
        dw      XT_LIT
        dw      $F6D7
        dw      XT_SBbang
        dw      TERSE_COLON_D72A
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_LITbyte
        db      $20
        dw      XT_OVER
        dw      XT_SBbang
        dw      XT_1plus
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_I
        dw      XT_1plus
        dw      TERSE_COLON_D790
        dw      XT_LEAVE
LDAC9:
        dw      XT_LIT
        dw      $FFFF
        dw      XT_plusLOOP
        dw      XT_DROP
        dw      XT_RETURN
TERSE_COLON_DAD3:
        rst     $08
        dw      XT_LITbyte
        db      $11
        dw      XT_INP
        dw      XT_LIT
        dw      $F6D6
        dw      XT_Bat
        dw      XT_LIT
        dw      $F6D7
        dw      XT_Bat
        dw      XT_equal
        dw      XT_0BRANCH
        dw      LDAED
        dw      XT_SWAP_LOW_BYTE_NIBBLES
LDAED:
        dw      XT_COM
        dw      XT_LITbyte
        db      $07
        dw      XT_AND
        dw      XT_RETURN
; Recovered reachable question-round TERSE word.
ROUND_TERSE_DAF6:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_XOR
        dw     XT_0BRANCH
        dw     ROUND_TERSE_DAF6_BR1
        dw     XT_LIT
        dw     $38AE
        dw     XT_BRANCH
        dw     ROUND_TERSE_DAF6_BR2
ROUND_TERSE_DAF6_BR1:
        dw     XT_LIT
        dw     $3937
ROUND_TERSE_DAF6_BR2:
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_RETURN
; Recovered reachable question-round TERSE word.
GAME_OVER_HIGH_SCORE_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_SET_OBJ_DELAY_FROM_FEA0
        dw     XT_1
        dw     XT_SET_TASK_BYTE_0C
        dw     XT_LIT
        dw     $F6D6
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F6D5
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F6C8
        dw     XT_BONE
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_XOR
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR1
        dw     $D7B2
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR2
GAME_OVER_HIGH_SCORE_TASK_BR1:
        dw     $D7A1
GAME_OVER_HIGH_SCORE_TASK_BR2:
        dw     XT_LITbyte
        db     $0A
        dw     $D781
        dw     ROUND_TERSE_DA22
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_OR
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR28
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR5
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_XOR
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR3
        dw     $D7A1
        dw     XT_INSERT_HIGH_SCORE_ENTRY
        dw     XT_LIT
        dw     $F6D7
        dw     XT_Bat
        dw     XT_LIT
        dw     $F6D6
        dw     XT_SBbang
        dw     XT_LIT
        dw     $7015
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR4
GAME_OVER_HIGH_SCORE_TASK_BR3:
        dw     $D7B2
        dw     XT_INSERT_HIGH_SCORE_ENTRY
        dw     XT_LIT
        dw     $F6D7
        dw     XT_Bat
        dw     XT_LIT
        dw     $F6D5
        dw     XT_SBbang
        dw     XT_LIT
        dw     $0715
GAME_OVER_HIGH_SCORE_TASK_BR4:
        dw     XT_READ_PORT_AND_DISCARD
GAME_OVER_HIGH_SCORE_TASK_BR5:
        dw     XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_SCREEN_INTERCEPT_ACTION
        dw     XT_CLEAR_RENDER_CONTROL_FDAA
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $FDA9
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F6DA
        dw     XT_BONE
        dw     XT_0
        dw     XT_LITbyte
        db     $62
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_DRAW_DESCRIPTOR_37A7_TWO_MODES
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR6
        dw     XT_LIT
        dw     $B961
        dw     XT_APPLY_AND_DRAW_OBJECT
        dw     XT_LITbyte
        db     $32
        dw     XT_LIT
        dw     $FFD8
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LIT
        dw     $92DB
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_SET_OBJECT_MODE_1
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR7
GAME_OVER_HIGH_SCORE_TASK_BR6:
        dw     ROUND_TERSE_DAF6
        dw     XT_DRAW_INITIALS_ENTRY_INSTRUCTIONS
GAME_OVER_HIGH_SCORE_TASK_BR7:
        dw     XT_LIT
        dw     $FFE9
        dw     XT_LITbyte
        db     $47
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_SET_CURRENT_OBJECT_MODE_1
        dw     XT_1
        dw     $D781
        dw     ROUND_TERSE_D7CC
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_1
        dw     $D752
        dw     XT_LIT
        dw     $FFF4
        dw     XT_LITbyte
        db     $35
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $0A
        dw     XT_STORE_CURRENT_OBJECT_BYTE_18
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LITbyte
        db     $1A
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $F6DA
        dw     XT_1plusBbang
        dw     XT_LIT
        dw     $F6CB
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
GAME_OVER_HIGH_SCORE_TASK_BR8:
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_DUP
        dw     XT_LITbyte
        db     $0B
        dw     XT_not_equal
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR11
        dw     XT_LIT
        dw     $FF74
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_0
        dw     XT_LIT
        dw     $F6CB
        dw     XT_LITbyte
        db     $02
        dw     $216D
        dw     XT_CLEAR_RENDER_CONTROL_FDAA
        dw     XT_LITbyte
        db     $05
        dw     $D7EB
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR9
        dw     XT_LITbyte
        db     $02
GAME_OVER_HIGH_SCORE_TASK_BR9:
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $F6CB
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F6CB
        dw     XT_BLANK_LEADING_ASCII_ZEROES
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     $FF88
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_FETCH_BYTE_F6DA
        dw     $D752
        dw     XT_LITbyte
        db     $08
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LITbyte
        db     $04
        dw     XT_LIT
        dw     $FDA9
        dw     XT_SBbang
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $FDA9
        dw     XT_SBbang
        dw     XT_LIT
        dw     $FFBF
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_FETCH_BYTE_F6DA
        dw     $D781
        dw     ROUND_TERSE_D7CC
        dw     $1F72
        dw     XT_LITbyte
        db     $05
        dw     $D7EB
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR10
        dw     XT_LITbyte
        db     $02
GAME_OVER_HIGH_SCORE_TASK_BR10:
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     $F6DA
        dw     XT_1plusBbang
        dw     XT_GET_CURRENT_TASK
        dw     XT_GET_CURRENT_OBJECT_VALUE_2
        dw     XT_LITbyte
        db     $0E
        dw     XT_minussign
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR8
GAME_OVER_HIGH_SCORE_TASK_BR11:
        dw     XT_DROP
        dw     XT_CLEAR_RENDER_CONTROL_FDAA
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR27
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_XOR
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR12
        dw     XT_LIT
        dw     $F6D5
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR13
GAME_OVER_HIGH_SCORE_TASK_BR12:
        dw     XT_LIT
        dw     $F6D6
GAME_OVER_HIGH_SCORE_TASK_BR13:
        dw     XT_Bat
        dw     XT_DUP
        dw     XT_LIT
        dw     $F6D7
        dw     XT_SBbang
        dw     XT_LITbyte
        db     $1E
        dw     XT_LIT
        dw     $F6CA
        dw     XT_SBbang
        dw     XT_LIT
        dw     $D725
        dw     XT_START_COUNTED_ACTION_LIST
        dw     XT_DUP
        dw     XT_1
        dw     XT_equal
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR14
        dw     XT_DROP
        dw     XT_LITbyte
        db     $35
        dw     XT_LIT
        dw     $FFF4
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR15
GAME_OVER_HIGH_SCORE_TASK_BR14:
        dw     XT_LITbyte
        db     $36
        dw     XT_SWAP
        dw     XT_LITbyte
        db     $0E
        dw     XT_star
        dw     XT_minussign
        dw     XT_LIT
        dw     $FF88
GAME_OVER_HIGH_SCORE_TASK_BR15:
        dw     XT_LIT
        dw     $F6C4
        dw     XT_bang
        dw     XT_LIT
        dw     $F6C6
        dw     XT_bang
        dw     XT_LITbyte
        db     $61
        dw     XT_LIT
        dw     $F6DA
        dw     XT_SBbang
        dw     XT_LITbyte
        db     $0D
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_FETCH_BYTE_F6DA
        dw     $D612
        dw     XT_LIT
        dw     $F6C8
        dw     XT_LIT
        dw     $F6C4
        dw     XT_at
        dw     XT_LIT
        dw     $F6C6
        dw     XT_at
        dw     $D628
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_LIT
        dw     $F6CB
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $20
        dw     XT_LIT
        dw     $F6CB
        dw     XT_1plus
        dw     XT_LITbyte
        db     $03
        dw     $21A2
GAME_OVER_HIGH_SCORE_TASK_BR16:
        dw     $DAD3
        dw     XT_1
        dw     XT_OF
        dw     GAME_OVER_HIGH_SCORE_TASK_BR19
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_LIT
        dw     $007A
        dw     XT_less
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR17
        dw     XT_LIT
        dw     $F6DA
        dw     XT_1plusBbang
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR18
GAME_OVER_HIGH_SCORE_TASK_BR17:
        dw     XT_LITbyte
        db     $5D
        dw     XT_LIT
        dw     $F6DA
        dw     XT_SBbang
GAME_OVER_HIGH_SCORE_TASK_BR18:
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR25
GAME_OVER_HIGH_SCORE_TASK_BR19:
        dw     XT_LITbyte
        db     $04
        dw     XT_OF
        dw     GAME_OVER_HIGH_SCORE_TASK_BR22
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_LITbyte
        db     $5D
        dw     XT_gt
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR20
        dw     XT_LIT
        dw     $F6DA
        dw     XT_1minusBbang
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR21
GAME_OVER_HIGH_SCORE_TASK_BR20:
        dw     XT_LIT
        dw     $007A
        dw     XT_LIT
        dw     $F6DA
        dw     XT_SBbang
GAME_OVER_HIGH_SCORE_TASK_BR21:
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR25
GAME_OVER_HIGH_SCORE_TASK_BR22:
        dw     XT_LITbyte
        db     $02
        dw     XT_OF
        dw     GAME_OVER_HIGH_SCORE_TASK_BR24
        dw     $D8C6
        dw     XT_LITbyte
        db     $0A
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_LIT
        dw     $F6CB
        dw     XT_1plusBbang
        dw     XT_LIT
        dw     $F6CB
        dw     XT_DUP
        dw     XT_Bat
        dw     XT_plus
        dw     XT_SBbang
        dw     XT_LITbyte
        db     $14
        dw     XT_LIT
        dw     $F6CA
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F6CB
        dw     XT_Bat
        dw     XT_LITbyte
        db     $03
        dw     XT_less
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR23
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_LITbyte
        db     $61
        dw     XT_DUP
        dw     XT_LIT
        dw     $F6DA
        dw     XT_bang
        dw     $D612
        dw     $0980
        dw     XT_1minus
        dw     XT_Bat
        dw     XT_LITbyte
        db     $04
        dw     XT_plus
        dw     $D804
        dw     XT_UPDATE_OBJECT_GLYPH
GAME_OVER_HIGH_SCORE_TASK_BR23:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     $DAD3
        dw     XT_LITbyte
        db     $02
        dw     XT_not_equal
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR23
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR25
GAME_OVER_HIGH_SCORE_TASK_BR24:
        dw     XT_DROP
GAME_OVER_HIGH_SCORE_TASK_BR25:
        dw     XT_FETCH_BYTE_F6DA
        dw     XT_LIT
        dw     $F6C8
        dw     XT_1plus
        dw     XT_Bat
        dw     XT_not_equal
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR26
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $F6CA
        dw     XT_SBbang
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_FETCH_BYTE_F6DA
        dw     $D612
        dw     XT_UPDATE_OBJECT_GLYPH
GAME_OVER_HIGH_SCORE_TASK_BR26:
        dw     XT_LITbyte
        db     $0A
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F6CB
        dw     XT_Bat
        dw     XT_LITbyte
        db     $03
        dw     XT_gt_equal
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR16
        dw     XT_LIT
        dw     $F6D7
        dw     XT_Bat
        dw     $D740
GAME_OVER_HIGH_SCORE_TASK_BR27:
        dw     $DA16
GAME_OVER_HIGH_SCORE_TASK_BR28:
        dw     XT_LIT
        dw     $E1FF
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR29
        dw     $DA16
        dw     XT_LIT
        dw     $F756
        dw     XT_SET_OBJ_WORD_13_AND_FLAG1
        dw     XT_LIT
        dw     $00FA
        dw     XT_BRANCH
        dw     GAME_OVER_HIGH_SCORE_TASK_BR30
GAME_OVER_HIGH_SCORE_TASK_BR29:
        dw     XT_LITbyte
        db     $15
        dw     XT_READ_PORT_AND_DISCARD
        dw     XT_LITbyte
        db     $3C
GAME_OVER_HIGH_SCORE_TASK_BR30:
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
SERVICE_THREAD_WORD:
        rst     $08
SERVICE_THREAD:
        dw      XT_LITbyte
        db      $20
        dw      XT_LIT
        dw      $00F3
        dw      XT_OUTP
        dw      CFG1_SERVICE_APPLICATION_XT ; $DEC7 SERVICE_APPLICATION_WORD
        dw      XT_RETURN
MAIN_PROGRESSION_ACTIONS:
        db      $01 ; $DECB action count
        dw      $BCDB ; $DECC action task
MAIN_CONTROL_ACTIONS:
        db      $03 ; $DECE action count
        dw      $D4DF ; $DECF action task
        dw      $D489 ; $DED1 action task
        dw      $D430 ; $DED3 action task
ATTRACT_CHALLENGE_PROMPT_ACTIONS:
        db      $01 ; $DED5 action count
        dw      $B6C9 ; $DED6 action task
ATTRACT_DEMO_QUESTION_ACTIONS:
        db      $01 ; $DED8 action count
        dw      $B4FC ; $DED9 action task
GAME_OVER_ACTIONS:
        db      $01 ; $DEDB action count
        dw      $DB1B ; $DEDC action task
CREDIT_START_PROMPT_ACTIONS:
        db      $01 ; $DEDE action count
        dw      $B8B4 ; $DEDF action task
        db      $01,$CB,$F6,$53,$01,$12,$01,$03,$08,$02 ; $DEE1 remaining data
        db      $EA,$03,$0D,$DF,$93,$D8,$12,$01,$61,$36,$01,$09,$01,$DA,$F6,$61 ; $DEEB
        db      $05,$E2,$D6,$80,$09                                                  ; $DEFB
; 17 entries, configuration byte and little-endian checksum complement; consumer pps5:$499D.
PROGRAM_ROM_CHECKSUM_TABLE:
        db      $00,$00,$6E,$00,$92,$5A,$00,$E7,$CC,$00,$07                          ; $DF00
        db      $19,$20,$36,$BB,$20,$9A,$99,$20,$9E,$E8,$20,$13,$B4,$00,$2A,$D1      ; $DF0B
        db      $40,$FF,$1F,$40,$FF,$1F,$40,$FF,$1F,$40,$FF,$1F,$60,$FF,$1F,$60      ; $DF1B
        db      $FF,$1F,$60,$FF,$1F,$60,$FF,$1F                                      ; $DF2B
PROGRAM_ROM_CHECKSUM_TABLE_END:
        db      $01,$00,$0E,$00,$00                                                  ; $DF33
; 14 little-endian checksum complements; consumer pps5:$49B5.
QUESTION_ROM_CHECKSUM_TABLE:
        db      $3B,$43,$51                                                          ; $DF38
        db      $17,$CC,$80,$D5,$47,$7F,$69,$01,$F2,$55,$1A,$12,$8F,$EA,$52,$82      ; $DF3B
        db      $4D,$F3,$96,$6B,$72,$DA,$EE,$C1,$4F                                  ; $DF4B
QUESTION_ROM_CHECKSUM_TABLE_END:
        db      $00,$00,$00,$00,$00,$00,$00                                          ; $DF54
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $DF5B
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $DF6B
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$11,$50,$52 ; $DF7B
        db      $4F,$46,$45,$53,$53,$4F,$52,$20,$50,$41,$43,$2D,$4D,$41,$4E,$00 ; $DF8B
        db      $0D,$43,$4F,$50,$59,$52,$49,$47,$48,$54,$20,$44,$4E,$41,$13,$41 ; $DF9B
        db      $4C,$4C,$20,$52,$49,$47,$48,$54,$53,$20,$52,$45,$53,$45,$52,$56 ; $DFAB
        db      $45,$44,$00,$07,$18,$83,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $DFBB
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $DFCB
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $DFDB
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $DFEB
        db      $FF,$FF,$FF,$FF,$FF                                             ; $DFFB
