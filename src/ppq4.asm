; Professor Pac-Man question ROM PPQ4
; CPU address $4000-$7FFF when selected through port $F3
; Complete figure and left/right turns.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ4_COMPLETE_FIGURE_A_ACTIONS               equ     $4E34
PPQ4_COMPLETE_FIGURE_B_ACTIONS               equ     $5827
PPQ4_LEFT_RIGHT_TURNS_ACTIONS                equ     $73FC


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

; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$FA,$AB,$C0,$00,$00
        db      $00,$0F,$AA,$AA,$BC,$00,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$EA,$AA,$AA,$AA,$C0,$00
        db      $03,$AA,$AA,$AA,$AA,$B0,$00
        db      $0E,$AA,$AA,$AA,$AA,$AC,$00
        db      $0E,$AA,$AA,$AA,$AA,$AC,$00
        db      $3F,$FF,$FE,$95,$6A,$AB,$00
        db      $00,$00,$0E,$5F,$5A,$AB,$00
        db      $FF,$FF,$CE,$7F,$DA,$AA,$C0
        db      $EA,$AA,$CE,$7F,$DA,$AA,$C0
        db      $EA,$AA,$CE,$5F,$5A,$AA,$C0
        db      $EA,$AA,$CE,$95,$6A,$AA,$C0
        db      $EA,$AA,$CF,$FF,$FF,$FF,$C0
        db      $3A,$AA,$C0,$00,$00,$00,$00
        db      $3A,$AA,$FF,$FF,$FF,$FF,$00
        db      $0E,$AA,$A9,$56,$AA,$AC,$00
        db      $0E,$AA,$A5,$F5,$AA,$AC,$00
        db      $03,$AA,$A7,$FD,$AA,$B0,$00
        db      $00,$EA,$A7,$FD,$AA,$C0,$00
        db      $00,$3A,$A5,$F5,$AB,$00,$00
        db      $00,$0F,$A9,$56,$BC,$00,$00
        db      $00,$00,$FA,$AA,$C0,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
; Complete byte-identical image record: PPQ6:$642B (HAND_MEMORY_IMG_02).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_41EB:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FA,$AC,$C0,$00,$00,$00,$0F
        db      $AA,$AC,$FC,$00,$00,$00,$3A,$AA,$AC,$EB,$00,$00,$00,$EA,$AA,$AC
        db      $EA,$C0,$00,$03,$AA,$AA,$AC,$EA,$B0,$00,$0E,$AA,$AA,$AC,$EA,$AC
        db      $00,$0E,$AA,$AA,$AC,$EA,$AC,$00,$3A,$AA,$FF,$FC,$EA,$AB,$00,$3A
        db      $AA,$C0,$00,$EA,$AB,$00,$E9,$56,$CF,$FF,$EA,$AA,$C0,$E5,$F5,$CE
        db      $AA,$AA,$AA,$C0,$E7,$FD,$CE,$55,$AA,$AA,$C0,$E7,$FD,$CD,$7D,$6A
        db      $AA,$C0,$E5,$F5,$CD,$FF,$6A,$AA,$C0,$29,$56,$CD,$FF,$6A,$AB,$00
        db      $3A,$AA,$CD,$7D,$6A,$AB,$00,$0E,$AA,$CE,$55,$AA,$AC,$00,$0E,$AA
        db      $CE,$AA,$AA,$AC,$00,$03,$AA,$CE,$AA,$AA,$B0,$00,$00,$EA,$CE,$AA
        db      $AA,$C0,$00,$00,$3A,$CE,$AA,$AB,$00,$00,$00,$0F,$CE,$AA,$BC,$00
        db      $00,$00,$00,$CE,$AB,$C0,$00,$00,$00,$00,$0F,$FC,$00,$00,$00
REPLICATED_IMAGE_41EB_END:
        db      $0C,$0C,$07,$19
        db      $00,$00,$0F,$FC,$00,$00,$00,$00,$00,$EA,$AB,$C0,$00,$00,$00,$0F
        db      $A5,$5A,$BC,$00,$00,$00,$3A,$97,$D6,$AB,$00,$00,$00,$EA,$9F,$F6
        db      $AA,$C0,$00,$03,$AA,$9F,$F6,$AA,$B0,$00,$0E,$AA,$97,$D6,$AA,$AC
        db      $00,$0E,$AA,$A5,$5A,$AA,$AC,$00,$3F,$FF,$FF,$FF,$EA,$AB,$00,$00
        db      $00,$00,$00,$EA,$AB,$00,$FF,$FF,$FF,$FC,$EA,$AA,$C0,$EA,$AA,$55
        db      $AC,$EA,$AA,$C0,$EA,$A9,$7D,$6C,$EA,$AA,$C0,$EA,$A9,$FF,$6C,$EA
        db      $AA,$C0,$EA,$A9,$FF,$6C,$FF,$FF,$C0,$3A,$A9,$7D,$6C,$00,$00,$00
        db      $3A,$AA,$55,$AF,$FF,$FF,$00,$0E,$AA,$AA,$AA,$AA,$AC,$00,$0E,$AA
        db      $AA,$AA,$AA,$AC,$00,$03,$AA,$AA,$AA,$AA,$B0,$00,$00,$EA,$AA,$AA
        db      $AA,$C0,$00,$00,$3A,$AA,$AA,$AB,$00,$00,$00,$0F,$AA,$AA,$BC,$00
        db      $00,$00,$00,$FA,$AB,$C0,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$0C
        db      $0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FA,$AC,$C0,$00
        db      $00,$00,$0F,$AA,$AC,$FC,$00,$00,$00,$3A,$AA,$AC,$EB,$00,$00,$00
        db      $EA,$AA,$AC,$EA,$C0,$00,$03,$AA,$AA,$AC,$EA,$B0,$00,$0E,$AA,$AA
        db      $AC,$EA,$AC,$00,$0E,$AA,$95,$6C,$EA,$AC,$00,$3A,$AA,$5F,$5C,$EA
        db      $AB,$00,$3A,$AA,$7F,$DC,$E5,$5A,$00,$EA,$AA,$7F,$DC,$D7,$D6,$C0
        db      $EA,$AA,$5F,$5C,$DF,$F6,$C0,$EA,$AA,$95,$6C,$DF,$F6,$C0,$EA,$AA
        db      $AA,$AC,$D7,$D6,$C0,$EA,$AA,$FF,$FC,$E5,$5A,$C0,$3A,$AA,$C0,$00
        db      $EA,$AB,$00,$3A,$AA,$CF,$FF,$EA,$AB,$00,$0E,$AA,$CE,$AA,$AA,$AC
        db      $00,$0E,$AA,$CE,$AA,$AA,$AC,$00,$03,$AA,$CE,$AA,$AA,$B0,$00,$00
        db      $EA,$CE,$AA,$AA,$C0,$00,$00,$3A,$CE,$AA,$AB,$00,$00,$00,$0F,$CE
        db      $AA,$BC,$00,$00,$00,$00,$CE,$AB,$C0,$00,$00,$00,$00,$0F,$FC,$00
        db      $00,$00,$0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00,$00,$00,$FA
        db      $AB,$C0,$00,$00,$00,$0F,$AA,$AA,$BC,$00,$00,$00,$3A,$AA,$AA,$AB
        db      $00,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03,$AA,$AA,$AA,$AA,$B0,$00
        db      $0E,$AA,$AA,$AA,$AA,$AC,$00,$0F,$FF,$FF,$FA,$AA,$AC,$00,$00,$00
        db      $00,$3A,$55,$AB,$00,$3F,$FF,$FF,$39,$7D,$6B,$00,$EA,$95,$6B,$39
        db      $FF,$6A,$C0,$EA,$5F,$5B,$39,$FF,$6A,$C0,$EA,$7F,$DB,$39,$7D,$6A
        db      $C0,$EA,$7F,$DB,$3A,$55,$AA,$C0,$EA,$5F,$5B,$3F,$FF,$FF,$C0,$3A
        db      $95,$6B,$00,$00,$00,$00,$3A,$AA,$AB,$FF,$FF,$FF,$00,$0E,$AA,$AA
        db      $AA,$AA,$AC,$00,$0E,$AA,$AA,$AA,$AA,$AC,$00,$03,$AA,$AA,$AA,$AA
        db      $B0,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$0F,$AA,$AA,$BC,$00,$00,$00,$00,$FA,$AA,$C0,$00,$00,$00,$00
        db      $0F,$FC,$00,$00,$00,$0C,$0C,$07,$19,$00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$FA,$AB,$00,$00,$00,$00,$0F,$AA,$AB,$3C,$00,$00,$00,$3A
        db      $AA,$AB,$3B,$00,$00,$00,$EA,$A5,$5B,$3A,$C0,$00,$03,$AA,$97,$D7
        db      $3A,$B0,$00,$0E,$AA,$9F,$F7,$3A,$AC,$00,$0E,$AA,$9F,$F7,$3A,$AC
        db      $00,$3A,$AA,$97,$D7,$3A,$AB,$00,$3A,$AA,$A5,$5B,$3A,$AB,$00,$EA
        db      $AA,$AA,$AB,$3A,$AA,$C0,$EA,$AA,$FF,$FF,$3A,$AA,$C0,$EA,$AA,$C0
        db      $00,$3A,$AA,$C0,$EA,$AA,$CF,$FF,$FA,$AA,$C0,$EA,$AA,$CE,$AA,$AA
        db      $AA,$C0,$2A,$AA,$CE,$55,$AA,$AB,$00,$3A,$AA,$CD,$7D,$6A,$AB,$00
        db      $0E,$AA,$CD,$FF,$6A,$AC,$00,$0E,$AA,$CD,$FF,$6A,$AC,$00,$03,$AA
        db      $CD,$7D,$6A,$B0,$00,$00,$EA,$CE,$55,$AA,$C0,$00,$00,$3A,$CE,$AA
        db      $AB,$00,$00,$00,$0F,$CE,$AA,$BC,$00,$00,$00,$00,$CE,$AB,$C0,$00
        db      $00,$00,$00,$0F,$FC,$00,$00,$00,$0C,$0C,$07,$19,$00,$00,$0F,$FC
        db      $00,$00,$00,$00,$00,$EA,$AB,$C0,$00,$00,$00,$0F,$AA,$AA,$BC,$00
        db      $00,$00,$3A,$AA,$AA,$AB,$00,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$03
        db      $AA,$AA,$AA,$AA,$B0,$00,$0E,$AA,$AA,$AA,$AA,$AC,$00,$0E,$AA,$AA
        db      $AA,$AA,$AC,$00,$3F,$FF,$FF,$FA,$AA,$AB,$00,$00,$00,$00,$3A,$55
        db      $AB,$00,$FF,$FF,$FF,$39,$7D,$6A,$C0,$EA,$95,$6B,$39,$FF,$6A,$C0
        db      $EA,$5F,$5B,$39,$FF,$6A,$C0,$EA,$7F,$DB,$39,$7D,$6A,$C0,$EA,$7F
        db      $DB,$3A,$55,$AA,$C0,$3A,$5F,$5B,$3F,$FF,$FF,$00,$3A,$95,$6B,$00
        db      $00,$00,$00,$0E,$AA,$AB,$FF,$FF,$FC,$00,$0E,$AA,$AA,$AA,$AA,$AC
        db      $00,$03,$AA,$AA,$AA,$AA,$B0,$00,$00,$EA,$AA,$AA,$AA,$C0,$00,$00
        db      $3A,$AA,$AA,$AB,$00,$00,$00,$0F,$AA,$AA,$BC,$00,$00,$00,$00,$FA
        db      $AB,$C0,$00,$00,$00,$00,$0F,$FC,$00,$00,$00,$0C,$0C,$07,$19,$00
        db      $00,$0F,$FC,$00,$00,$00,$00,$00,$FA,$AC,$C0,$00,$00,$00,$0F,$AA
        db      $AC,$FC,$00,$00,$00,$3A,$AA,$AC,$EB,$00,$00,$00,$EA,$95,$6C,$EA
        db      $C0,$00,$03,$AA,$5F,$5C,$EA,$B0,$00,$0E,$AA,$7F,$DC,$EA,$AC,$00
        db      $0E,$AA,$7F,$DC,$EA,$AC,$00,$3A,$AA,$5F,$5C,$EA,$AB,$00,$3A,$AA
        db      $95,$6C,$EA,$AA,$00,$EA,$AA,$AA,$AC,$EA,$AA,$C0,$EA,$AB,$FF,$FC
        db      $EA,$AA,$C0,$EA,$AB,$00,$00,$EA,$AA,$C0,$EA,$AB,$3F,$FF,$EA,$AA
        db      $C0,$EA,$AB,$3A,$AA,$AA,$AA,$C0,$3A,$AB,$39,$56,$AA,$AB,$00,$3A
        db      $AB,$35,$F5,$AA,$AB,$00,$0E,$AB,$37,$FD,$AA,$AC,$00,$0E,$AB,$37
        db      $FD,$AA,$AC,$00,$03,$AB,$35,$F5,$AA,$B0,$00,$00,$EB,$39,$56,$AA
        db      $C0,$00,$00,$3B,$3A,$AA,$AB,$00,$00,$00,$0F,$3A,$AA,$BC,$00,$00
        db      $00,$00,$3A,$AB,$C0,$00,$00,$00,$00,$0F,$FC,$00,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_A native 2-bpp image
; 6 bytes/row = 24 pixels, 15 rows; 90 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_A_IMG_02:
        db      $09,$0E,$06,$0F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$3F,$F0,$00,$00
        db      $00,$03,$EA,$AF,$00,$00
        db      $00,$3E,$AA,$AA,$F0,$00
        db      $00,$EA,$AA,$AA,$AC,$00
        db      $03,$AA,$AA,$AA,$AB,$00
        db      $0E,$AA,$AA,$AA,$AA,$C0
        db      $3A,$AA,$AA,$AA,$AA,$B0
        db      $3A,$AA,$AA,$AA,$AA,$B0
        db      $FF,$FF,$FA,$55,$AA,$AC
        db      $00,$00,$39,$7D,$6A,$AC
        db      $00,$00,$39,$FF,$6A,$AB
        db      $00,$00,$39,$FF,$6A,$AB
        db      $00,$00,$39,$7D,$6A,$AB
        db      $00,$00,$3A,$55,$AA,$AB
        db      $00,$00,$3F,$FF,$FF,$FF
        db      $00,$09,$04,$18
        db      $00,$0C,$00,$00,$00,$0F,$C0,$00,$00,$0E,$B0,$00,$00,$0E,$AC,$00
        db      $00,$0E,$AB,$00,$00,$0E,$AA,$C0,$00,$0E,$AA,$C0,$00,$0E,$AA,$B0
        db      $00,$0E,$AA,$B0,$FF,$FE,$AA,$AC,$EA,$AA,$AA,$AC,$E5,$5A,$AA,$AC
        db      $D7,$D6,$AA,$AC,$DF,$F6,$AA,$AC,$DF,$F6,$AA,$B0,$D7,$D6,$AA,$B0
        db      $E5,$5A,$AA,$C0,$EA,$AA,$AA,$C0,$EA,$AA,$AB,$00,$EA,$AA,$AC,$00
        db      $EA,$AA,$B0,$00,$EA,$AB,$C0,$00,$EA,$BC,$00,$00,$FF,$C0,$00,$00
        db      $0E,$06,$06,$0F,$FF,$FF,$FF,$FC,$00,$00,$EA,$AA,$55,$AC,$00,$00
        db      $EA,$A9,$7D,$6C,$00,$00,$EA,$A9,$FF,$6C,$00,$00,$EA,$A9,$FF,$6C
        db      $00,$00,$3A,$A9,$7D,$6C,$00,$00,$3A,$AA,$55,$AF,$FF,$FF,$0E,$AA
        db      $AA,$AA,$AA,$AC,$0E,$AA,$AA,$AA,$AA,$AC,$03,$AA,$AA,$AA,$AA,$B0
        db      $00,$EA,$AA,$AA,$AA,$C0,$00,$3A,$AA,$AA,$AB,$00,$00,$0F,$AA,$AA
        db      $BC,$00,$00,$00,$FA,$AB,$C0,$00,$00,$00,$0F,$FC,$00,$00,$08,$0E
        db      $04,$18,$00,$00,$0F,$FC,$00,$00,$FA,$AC,$00,$0F,$AA,$AC,$00,$3A
        db      $AA,$AC,$00,$EA,$AA,$AC,$03,$AA,$AA,$AC,$0E,$AA,$AA,$AC,$0E,$AA
        db      $95,$6C,$3A,$AA,$5F,$5C,$3A,$AA,$7F,$DC,$EA,$AA,$7F,$DC,$EA,$AA
        db      $5F,$5C,$EA,$AA,$95,$6C,$EA,$AA,$AA,$AC,$EA,$AA,$FF,$FC,$3A,$AA
        db      $C0,$00,$3A,$AA,$C0,$00,$0E,$AA,$C0,$00,$0E,$AA,$C0,$00,$03,$AA
        db      $C0,$00,$00,$EA,$C0,$00,$00,$3A,$C0,$00,$00,$0F,$C0,$00,$00,$00
        db      $C0,$00,$08,$06,$06,$0F,$FF,$FF,$C0,$00,$00,$00,$EA,$AA,$C0,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00,$00,$EA,$AA,$C0,$00,$00,$00,$EA,$AA
        db      $C0,$00,$00,$00,$3A,$AA,$C0,$00,$00,$00,$3A,$AA,$FF,$FF,$FF,$FF
        db      $0E,$AA,$A9,$56,$AA,$AC,$0E,$AA,$A5,$F5,$AA,$AC,$03,$AA,$A7,$FD
        db      $AA,$B0,$00,$EA,$A7,$FD,$AA,$C0,$00,$3A,$A5,$F5,$AB,$00,$00,$0F
        db      $A9,$56,$BC,$00,$00,$00,$FA,$AA,$C0,$00,$00,$00,$0F,$FC,$00,$00
        db      $80,$40,$60,$30,$FF,$80,$40,$30,$40,$30,$40,$30,$40,$30,$40,$30
        db      $40,$30,$40,$30,$40,$30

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
        dw      $48B8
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
        dw      $48B2
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $48B4
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $48B6
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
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
        dw      $48B8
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
        dw      $48B2
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $48B4
        dw      XT_Bat
        dw      XT_LIT
        dw      $F2FA
        dw      XT_Bat
        dw      XT_BARRAY
        dw      $48B6
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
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

COMPLETE_FIGURE_A_CORRECT_THREAD_7:
        rst     $08
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_1
        dw      COMPLETE_FIGURE_A_CORRECT_LOOP_2
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $16
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG4_88_PAIR_0F
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REG4_A0_PAIR_0F
        dw      XT_LITbyte
        db      $13
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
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
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_2:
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
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $16
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_REG4_88_PAIR_0F
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_0F
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_0F_F0
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REG4_A0_PAIR_0F
        dw      XT_LITbyte
        db      $13
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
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
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_A_DIST_THREAD_3:
        rst     $08
        dw      COMPLETE_FIGURE_A_DIST_THREAD_1
        dw      COMPLETE_FIGURE_A_DIST_THREAD_2
        dw      XT_RETURN

        db      $04,$00,$89,$00
        db      $03,$D0,$46,$00,$03,$2E,$47,$C0,$03,$D0,$46,$C0,$03,$2E,$47,$00
        db      $00,$61,$4B,$04,$00,$89,$00,$04,$38,$41,$00,$04,$EB,$41,$C0,$04
        db      $38,$41,$C0,$04,$EB,$41,$00,$00,$78,$4B,$04,$00,$89,$00,$04,$04
        db      $44,$00,$04,$B7,$44,$C0,$04,$04,$44,$C0,$04,$B7,$44,$00,$00,$8F
        db      $4B,$04,$00,$89,$40,$04,$38,$41,$40,$04,$EB,$41,$80,$04,$38,$41
        db      $80,$04,$EB,$41,$00,$00,$A6,$4B,$00,$00,$90,$AA,$FF,$05,$00,$40
        db      $03,$00,$00,$EC,$30,$00,$17,$00,$70,$03,$D8,$01,$00,$00,$3A,$11
        db      $00,$8F,$FF,$90,$00,$28,$FC,$00,$00,$DF,$2D,$00,$30,$00,$90,$02
        db      $B0,$02,$00,$00,$00,$90,$AA,$FF,$DD,$FF,$40,$03,$00,$00,$16,$23
        db      $00,$EB,$FF,$58,$03,$00,$FE,$00,$00,$28,$11,$00,$E7,$FF,$28,$02
        db      $C4,$FC,$00,$00,$E7,$3C,$00,$2B,$00,$2C,$03,$38,$02,$00,$00,$00
        db      $90,$AA,$FF,$B5,$FF,$40,$03,$00,$00,$0C,$29,$00,$F4,$FF,$B8,$03
        db      $E0,$FE,$00,$00,$D0,$31,$00,$76,$00,$78,$01,$98,$03,$00,$00,$34
        db      $15,$00,$BC,$FF,$20,$01,$48,$FC,$00,$BA,$4B,$E5,$4B,$10,$4C,$1E
        db      $77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$63,$6F,$6D
        db      $70,$6C,$65,$74,$65,$64,$20,$66,$69,$67,$75,$72,$65,$3F,$00,$00
        db      $90,$3D,$00,$E2,$FF,$40,$06,$00,$00,$95,$EC,$FF,$0B,$00,$90,$FC
        db      $F0,$01,$00,$00,$9E,$F6,$FF,$09,$00,$10,$FD,$B0,$02,$00,$00,$A5
        db      $F8,$FF,$0A,$00,$90,$FD,$20,$03,$00,$00,$A7,$F9,$FF,$0A,$00,$C0
        db      $FD,$40,$03,$00,$00,$D9,$05,$00,$07,$00,$40,$02,$40,$03,$00,$00
        db      $40,$00,$00,$C8,$FF,$00,$00,$00,$FC,$00,$00,$00,$90,$1A,$00,$DA
        db      $FF,$37,$07,$00,$00,$40,$00,$00,$CE,$FF,$00,$00,$18,$FC,$00,$00
        db      $E0,$14,$00,$14,$00,$C0,$02,$C0,$02,$00,$00,$28,$0D,$00,$ED,$FF
        db      $28,$02,$C0,$FC,$00,$00,$E8,$0C,$00,$08,$00,$40,$03,$28,$02,$00
        db      $00,$1A,$0B,$00,$F8,$FF,$20,$03,$B0,$FD,$00,$00,$00,$3F,$00,$00
        db      $00,$E8,$03,$00,$00,$00,$00,$80,$F9,$FF,$00,$00,$18,$FC,$00,$00
        db      $00

COMPLETE_FIGURE_A_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA0
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $4C41
        dw      XT_LIT
        dw      $4C3B
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $15
        dw      XT_LIT
        dw      $FFD7
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $4854
        dw      $2CEB
        dw      XT_LIT
        dw      $4C60
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $46D0
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $4B5E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $46D0
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $17
        dw      XT_LIT
        dw      $FFD9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4138
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      COMPLETE_FIGURE_A_CORRECT_THREAD_7
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $4B75
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $4138
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LITbyte
        db      $1A
        dw      XT_LIT
        dw      $FFDA
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
COMPLETE_FIGURE_A_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4404
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $4B8C
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_A_DIST_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $4CAC
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $44
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4138
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $4BA3
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_A_DIST_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $4CAC
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LITbyte
        db      $44
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_A_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_A_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_A_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_A_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_A_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 2, 4.
COMPLETE_FIGURE_A_T0_2_4_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ4_COMPLETE_FIGURE_A_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_01:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $02,$5F,$FF,$FF,$FD,$60,$00
        db      $09,$7F,$FF,$7F,$FF,$58,$00
        db      $02,$5F,$FD,$5F,$FF,$D6,$00
        db      $A0,$97,$F5,$97,$FF,$F5,$80
        db      $98,$25,$D6,$25,$FF,$F5,$80
        db      $96,$09,$58,$09,$7F,$F5,$80
        db      $95,$82,$60,$82,$5F,$F5,$80
        db      $95,$60,$82,$60,$97,$F5,$80
        db      $97,$58,$09,$58,$25,$F5,$80
        db      $97,$D6,$25,$D6,$09,$75,$80
        db      $97,$F5,$97,$F5,$82,$55,$80
        db      $97,$FD,$5F,$FD,$60,$95,$80
        db      $97,$FF,$7D,$5F,$58,$25,$80
        db      $97,$FF,$F5,$97,$D6,$0A,$80
        db      $25,$FF,$F6,$A7,$F5,$82,$00
        db      $09,$7F,$F5,$97,$FD,$60,$00
        db      $02,$5F,$FD,$5F,$FD,$60,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $0C,$0F,$07,$1E,$00,$02
        db      $AA,$AA,$A0,$00,$00,$00,$09,$55,$55,$58,$00,$00,$00,$25,$55,$55
        db      $56,$00,$00,$00,$97,$FF,$FF,$F5,$80,$00,$02,$5F,$FF,$FF,$FD,$60
        db      $00,$09,$7F,$FF,$7F,$FF,$58,$00,$02,$5F,$FD,$5F,$FF,$D6,$00,$00
        db      $97,$F5,$97,$FF,$F5,$80,$00,$25,$D6,$25,$FF,$F5,$80,$00,$09,$58
        db      $09,$7F,$F5,$80,$00,$02,$60,$02,$5F,$F5,$80,$00,$00,$80,$00,$97
        db      $F5,$80,$A0,$00,$00,$00,$25,$F5,$80,$98,$00,$00,$00,$09,$75,$80
        db      $96,$00,$00,$00,$02,$55,$80,$95,$80,$00,$80,$00,$95,$80,$95,$60
        db      $02,$60,$00,$25,$80,$97,$58,$09,$58,$00,$0A,$80,$97,$D6,$25,$D6
        db      $00,$02,$00,$97,$F5,$97,$F5,$80,$00,$00,$97,$FD,$5F,$FD,$60,$00
        db      $00,$97,$FF,$7D,$5F,$58,$00,$00,$97,$FF,$F5,$97,$D6,$00,$00,$25
        db      $FF,$F6,$A7,$F5,$80,$00,$09,$7F,$F5,$97,$FD,$60,$00,$02,$5F,$FD
        db      $5F,$FD,$60,$00,$00,$97,$FF,$FF,$F5,$80,$00,$00,$25,$55,$55,$56
        db      $00,$00,$00,$09,$55,$55,$58,$00,$00,$00,$02,$AA,$AA,$A0,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $02,$5F,$FF,$DF,$FD,$60,$00
        db      $09,$7F,$FF,$57,$FF,$58,$00
        db      $25,$FF,$FD,$65,$FF,$D6,$00
        db      $97,$FF,$F5,$89,$7F,$F5,$80
        db      $25,$FF,$D6,$02,$5F,$F5,$80
        db      $09,$7F,$58,$20,$97,$F5,$80
        db      $82,$5D,$60,$98,$25,$F5,$80
        db      $A0,$95,$82,$56,$09,$75,$80
        db      $98,$26,$09,$75,$82,$55,$80
        db      $96,$08,$25,$FD,$60,$95,$80
        db      $95,$80,$97,$FF,$58,$25,$80
        db      $95,$62,$5F,$57,$D6,$09,$80
        db      $97,$59,$7D,$65,$F5,$82,$80
        db      $97,$D5,$FD,$A9,$FD,$60,$80
        db      $25,$F7,$FD,$A9,$FF,$58,$00
        db      $09,$7F,$FD,$65,$FF,$58,$00
        db      $02,$5F,$FF,$57,$FD,$60,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $0C,$0E,$07,$1E,$00,$02,$AA,$AA,$A0,$00,$00,$00,$09
        db      $55,$55,$58,$00,$00,$00,$25,$55,$55,$56,$00,$00,$00,$97,$FF,$FF
        db      $F5,$80,$00,$02,$5F,$FF,$DF,$FD,$60,$00,$09,$7F,$FF,$57,$FF,$58
        db      $00,$25,$FF,$FD,$65,$FF,$D6,$00,$97,$FF,$F5,$89,$7F,$F5,$80,$25
        db      $FF,$D6,$02,$5F,$F5,$80,$09,$7F,$58,$00,$97,$F5,$80,$02,$5D,$60
        db      $00,$25,$F5,$80,$00,$95,$80,$00,$09,$75,$80,$00,$26,$00,$00,$02
        db      $55,$80,$00,$08,$00,$00,$00,$95,$80,$00,$00,$00,$20,$00,$25,$80
        db      $80,$00,$00,$98,$00,$09,$80,$A0,$00,$02,$56,$00,$02,$80,$98,$00
        db      $09,$75,$80,$00,$80,$96,$00,$25,$FD,$60,$00,$00,$95,$80,$97,$FF
        db      $58,$00,$00,$95,$62,$5F,$57,$D6,$00,$00,$97,$59,$7D,$65,$F5,$80
        db      $00,$97,$D5,$FD,$A9,$FD,$60,$00,$25,$F7,$FD,$A9,$FF,$58,$00,$09
        db      $7F,$FD,$65,$FF,$58,$00,$02,$5F,$FF,$57,$FD,$60,$00,$00,$97,$FF
        db      $FF,$F5,$80,$00,$00,$25,$55,$55,$56,$00,$00,$00,$09,$55,$55,$58
        db      $00,$00,$00,$02,$AA,$AA,$A0,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $02,$5F,$FF,$FF,$FD,$60,$00
        db      $09,$75,$FF,$FF,$FF,$58,$00
        db      $25,$DA,$7F,$7F,$FF,$58,$00
        db      $97,$DA,$7D,$5F,$FD,$60,$80
        db      $97,$DA,$75,$97,$F5,$82,$80
        db      $97,$F5,$D6,$25,$D6,$09,$80
        db      $97,$FF,$58,$09,$58,$25,$80
        db      $97,$FD,$60,$82,$60,$95,$80
        db      $97,$F5,$82,$60,$82,$55,$80
        db      $97,$D6,$09,$58,$09,$75,$80
        db      $97,$58,$25,$D6,$25,$F5,$80
        db      $95,$60,$97,$F5,$97,$F5,$80
        db      $95,$82,$5F,$FD,$5F,$F5,$80
        db      $96,$09,$7F,$FF,$7F,$F5,$80
        db      $28,$25,$FF,$FF,$FF,$D6,$00
        db      $00,$97,$FF,$FF,$FF,$58,$00
        db      $02,$5F,$FF,$FF,$FD,$60,$00
        db      $00,$97,$FF,$FF,$F5,$80,$00
        db      $00,$25,$55,$55,$56,$00,$00
        db      $00,$09,$55,$55,$58,$00,$00
        db      $00,$02,$AA,$AA,$A0,$00,$00
        db      $0C,$0E,$07,$1E
        db      $00,$02,$AA,$AA,$A0,$00,$00,$00,$09,$55,$55,$58,$00,$00,$00,$25
        db      $55,$55,$56,$00,$00,$00,$97,$FF,$FF,$F5,$80,$00,$02,$5F,$FF,$FF
        db      $FD,$60,$00,$09,$75,$FF,$FF,$FF,$58,$00,$25,$DA,$7F,$7F,$FF,$58
        db      $00,$97,$DA,$7D,$5F,$FD,$60,$00,$97,$DA,$75,$97,$F5,$80,$00,$97
        db      $F5,$D6,$25,$D6,$00,$00,$97,$FF,$58,$09,$58,$00,$00,$97,$FD,$60
        db      $02,$60,$00,$00,$97,$F5,$80,$00,$80,$00,$80,$97,$D6,$00,$00,$00
        db      $02,$80,$97,$58,$00,$00,$00,$09,$80,$95,$60,$00,$00,$00,$25,$80
        db      $95,$80,$00,$80,$00,$95,$80,$96,$00,$02,$60,$02,$55,$80,$28,$00
        db      $09,$58,$09,$75,$80,$00,$00,$25,$D6,$25,$F5,$80,$00,$00,$97,$F5
        db      $97,$F5,$80,$00,$02,$5F,$FD,$5F,$F5,$80,$00,$09,$7F,$FF,$7F,$F5
        db      $80,$00,$25,$FF,$FF,$FF,$D6,$00,$00,$97,$FF,$FF,$FF,$58,$00,$02
        db      $5F,$FF,$FF,$FD,$60,$00,$00,$97,$FF,$FF,$F5,$80,$00,$00,$25,$55
        db      $55,$56,$00,$00,$00,$09,$55,$55,$58,$00,$00,$00,$02,$AA,$AA,$A0
        db      $00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 6 bytes/row = 24 pixels, 19 rows; 114 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_04:
        db      $0A,$07,$06,$13    ; X reference, Y reference, source-byte width, height
        db      $00,$2A,$AA,$AA,$00,$00
        db      $00,$95,$55,$55,$80,$00
        db      $02,$55,$55,$55,$60,$00
        db      $09,$7F,$FF,$FF,$58,$00
        db      $25,$FF,$FF,$FF,$D6,$00
        db      $97,$FF,$F7,$FF,$F5,$80
        db      $25,$FF,$D5,$FF,$FD,$60
        db      $09,$7F,$59,$7F,$FF,$58
        db      $02,$5D,$62,$5F,$FF,$58
        db      $00,$95,$80,$97,$FF,$58
        db      $00,$26,$00,$25,$FF,$58
        db      $00,$08,$00,$09,$7F,$58
        db      $00,$00,$00,$02,$5F,$58
        db      $00,$00,$00,$00,$97,$58
        db      $00,$00,$00,$00,$25,$58
        db      $00,$00,$00,$00,$09,$58
        db      $00,$00,$00,$00,$02,$58
        db      $00,$00,$00,$00,$00,$A8
        db      $00,$00,$00,$00,$00,$20
        db      $0B,$0A,$05,$17,$00,$00,$00,$20
        db      $00,$00,$00,$00,$98,$00,$00,$00,$02,$56,$00,$00,$00,$09,$75,$80
        db      $00,$00,$25,$FD,$60,$00,$00,$97,$FF,$58,$00,$02,$5F,$FF,$58,$00
        db      $00,$97,$FF,$58,$00,$00,$25,$FF,$58,$00,$00,$09,$7F,$58,$00,$00
        db      $02,$5F,$58,$00,$00,$09,$7F,$58,$00,$00,$25,$FF,$58,$00,$00,$97
        db      $FF,$58,$00,$02,$5F,$FF,$58,$00,$09,$7F,$FF,$58,$00,$25,$FF,$FD
        db      $60,$00,$97,$FF,$F5,$80,$02,$5F,$FF,$D6,$00,$09,$7F,$FF,$58,$00
        db      $25,$55,$55,$60,$00,$A5,$55,$55,$80,$00,$2A,$AA,$AA,$00,$00
; -----------------------------------------------------------------------------
; COMPLETE_FIGURE_B native 2-bpp image
; 6 bytes/row = 24 pixels, 18 rows; 108 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
COMPLETE_FIGURE_B_IMG_05:
        db      $0C,$03,$06,$12    ; X reference, Y reference, source-byte width, height
        db      $A0,$00,$00,$00,$00,$00
        db      $98,$00,$00,$00,$00,$00
        db      $96,$00,$00,$00,$00,$00
        db      $95,$80,$00,$80,$00,$00
        db      $95,$60,$02,$60,$00,$00
        db      $97,$58,$09,$58,$00,$00
        db      $97,$D6,$25,$D6,$00,$00
        db      $97,$F5,$97,$F5,$80,$00
        db      $97,$FD,$5F,$FD,$60,$00
        db      $97,$FF,$7D,$5F,$58,$00
        db      $97,$FF,$F5,$97,$D6,$00
        db      $25,$FF,$F6,$A7,$F5,$80
        db      $09,$7F,$F5,$97,$FD,$60
        db      $02,$5F,$FD,$5F,$FD,$60
        db      $00,$97,$FF,$FF,$F5,$80
        db      $00,$25,$55,$55,$56,$00
        db      $00,$09,$55,$55,$58,$00
        db      $00,$02,$AA,$AA,$A0,$00

COMPLETE_FIGURE_B_CORRECT_THREAD_1:
        rst     $08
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
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_CORRECT_LOOP_1_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_CORRECT_THREAD_1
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
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F8
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1_R
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_THREAD_2:
        rst     $08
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
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_LOOP_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
COMPLETE_FIGURE_B_CORRECT_LOOP_2_R:
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00B8
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      COMPLETE_FIGURE_B_CORRECT_THREAD_2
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
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F6
        dw      XT_BZERO
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2_R
        dw      XT_LIT
        dw      $F2F7
        dw      XT_BZERO
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_CORRECT_THREAD_3:
        rst     $08
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_2
        dw      COMPLETE_FIGURE_B_CORRECT_LOOP_1
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $15
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $00
        dw      XT_DUP
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_1
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $15
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

COMPLETE_FIGURE_B_DIST_THREAD_3:
        rst     $08
        dw      COMPLETE_FIGURE_B_DIST_THREAD_2
        dw      COMPLETE_FIGURE_B_DIST_THREAD_1
        dw      XT_RETURN

        db      $00,$00,$90,$EF,$FF,$D3,$FF,$00,$04,$00,$00,$B2,$F3,$FF,$25
        db      $00,$38,$FF,$34,$02,$00,$00,$D2,$08,$00,$11,$00,$FC,$00,$1C,$02
        db      $00,$00,$E8,$27,$00,$1A,$00,$F0,$01,$4C,$01,$00,$00,$3D,$04,$00
        db      $D0,$FF,$2C,$00,$B0,$FD,$00,$1E,$77,$68,$69,$63,$68,$20,$69,$73
        db      $20,$74,$68,$65,$20,$63,$6F,$6D,$70,$6C,$65,$74,$65,$64,$20,$66
        db      $69,$67,$75,$72,$65,$3F,$00,$00,$90,$AA,$FF,$E2,$FF,$80,$03,$00
        db      $00,$1B,$32,$00,$DA,$FF,$AC,$03,$28,$FD,$00,$00,$C4,$09,$00,$5B
        db      $00,$70,$00,$90,$04,$00,$00,$1C,$31,$00,$D8,$FF,$D4,$01,$80,$FE
        db      $00,$00,$00,$90,$AA,$FF,$BA,$FF,$40,$03,$00,$00,$FD,$7A,$00,$08
        db      $00,$E0,$03,$48,$00,$00,$00,$90,$B5,$FF,$1E,$00,$70,$FC,$78,$01
        db      $00,$00,$F6,$3D,$00,$0F,$00,$D8,$03,$F4,$00,$00,$00,$00,$90,$AA
        db      $FF,$0A,$00,$C0,$03,$00,$00,$F9,$4B,$00,$0C,$00,$98,$04,$C8,$00
        db      $00,$00,$53,$D6,$FF,$AD,$FF,$F0,$FD,$E0,$FB,$00,$00,$EA,$4B,$00
        db      $2C,$00,$F8,$03,$60,$02,$00,$59,$56,$03,$56,$2E,$56,$04,$00,$89
        db      $00,$02,$DF,$52,$00,$02,$55,$53,$C0,$02,$DF,$52,$C0,$02,$55,$53
        db      $00,$00,$8D,$56

COMPLETE_FIGURE_B_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $55E4
        dw      XT_LIT
        dw      $5684
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_ARRAY
        dw      $4080
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $16
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $FFF1
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      $53CC
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $55AE
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      $52DF
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $568A
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $52DF
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $FFF4
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $0F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $02,$00,$81,$02,$44,$4E,$03,$F7
        db      $4E,$00,$18,$57

COMPLETE_FIGURE_B_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4E44
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $5715
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      COMPLETE_FIGURE_B_CORRECT_THREAD_3
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $5715
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $FFEF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_CURRENT_OBJECT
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

COMPLETE_FIGURE_B_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $4FCD
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      COMPLETE_FIGURE_B_DIST_THREAD_3
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFF4
        dw      XT_LIT
        dw      $FFEF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $4FCD
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $2E
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $4E44
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD3
        dw      XT_LITbyte
        db      $0A
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $5156
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      COMPLETE_FIGURE_B_DIST_THREAD_3
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $FFF4
        dw      XT_LIT
        dw      $FFEF
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      $5156
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $2E
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      $4E44
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LITbyte
        db      $0E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

COMPLETE_FIGURE_B_ACTIONS:
        db      $04    ; action count
        dw      COMPLETE_FIGURE_B_SETUP_ACTION    ; setup action
        dw      COMPLETE_FIGURE_B_CORRECT_ACTION    ; correct answer
        dw      COMPLETE_FIGURE_B_SECOND_ACTION    ; second answer
        dw      COMPLETE_FIGURE_B_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 1, 3, 5.
COMPLETE_FIGURE_B_T1_3_5_INIT:
        rst     $08
        dw      XT_LIT
        dw      PPQ4_COMPLETE_FIGURE_B_ACTIONS
        dw      XT_RETURN
        db      $0A,$02,$07,$1B,$1D,$2F,$3C,$00,$00
        db      $55,$50,$00,$00,$00,$00,$05,$55,$55,$00,$00,$00,$00,$55,$55,$55
        db      $50,$00,$00,$00,$65,$55,$15,$10,$00,$00,$01,$95,$54,$04,$04,$00
        db      $00,$01,$95,$55,$04,$14,$00,$00,$05,$55,$54,$04,$05,$00,$00,$05
        db      $55,$54,$04,$05,$00,$00,$05,$55,$55,$15,$15,$44,$00,$05,$15,$55
        db      $55,$55,$04,$00,$04,$55,$55,$55,$55,$04,$00,$01,$45,$51,$55,$55
        db      $04,$00,$05,$15,$54,$55,$54,$04,$00,$14,$55,$55,$00,$00,$2A,$00
        db      $50,$55,$55,$55,$52,$AA,$80,$15,$00,$01,$55,$50,$2A,$80,$01,$52
        db      $A1,$55,$02,$AA,$80,$00,$2A,$01,$10,$00,$AA,$00,$00,$2A,$A1,$01
        db      $00,$00,$00,$00,$2A,$A1,$41,$40,$00,$00,$00,$0A,$81,$04,$00,$00
        db      $00,$00,$00,$01,$10,$00,$00,$00,$00,$00,$31,$00,$00,$00,$00,$00
        db      $00,$01,$00,$00,$00,$00,$00,$00,$0C,$FF,$00,$00,$00,$00,$00,$3F
        db      $FF,$C0,$00,$00,$00,$00,$3F,$FF,$C0,$00,$00,$09,$02,$05,$1A,$1D
        db      $2F,$3C,$00,$05,$55,$00,$00,$00,$55,$55,$50,$00,$05,$95,$55,$55
        db      $00,$06,$55,$55,$45,$40,$16,$55,$55,$01,$00,$15,$55,$55,$01,$00
        db      $55,$55,$55,$41,$40,$55,$55,$55,$01,$00,$55,$45,$55,$45,$54,$55
        db      $44,$55,$55,$50,$55,$44,$55,$15,$50,$15,$44,$55,$15,$40,$15,$44
        db      $55,$45,$40,$45,$41,$15,$50,$00,$10,$54,$45,$54,$00,$04,$14,$10
        db      $00,$00,$01,$05,$0A,$80,$00,$00,$80,$2A,$A0,$00,$00,$A8,$00,$A0
        db      $00,$00,$80,$40,$A0,$00,$00,$01,$0A,$80,$00,$00,$04,$00,$00,$3C
        db      $03,$C0,$00,$04,$3F,$0F,$FF,$00,$04,$FF,$03,$FF,$C0,$3F,$FC,$00
        db      $FF,$C0,$3F,$C0,$0C,$02,$07,$1A,$1D,$2F,$3C,$00,$00,$15,$54,$00
        db      $00,$00,$00,$01,$55,$55,$40,$00,$00,$00,$16,$55,$55,$54,$00,$00
        db      $00,$19,$55,$55,$44,$00,$00,$00,$59,$55,$55,$41,$00,$00,$00,$55
        db      $55,$55,$51,$00,$00,$01,$55,$55,$55,$40,$40,$00,$01,$55,$55,$55
        db      $50,$50,$00,$01,$55,$55,$55,$55,$40,$00,$01,$55,$54,$55,$55,$40
        db      $00,$01,$55,$54,$45,$45,$40,$00,$11,$55,$54,$11,$51,$40,$00,$40
        db      $55,$55,$04,$54,$00,$00,$10,$55,$51,$41,$15,$00,$00,$04,$15,$51
        db      $50,$40,$2A,$00,$00,$01,$51,$14,$14,$AA,$80,$0A,$80,$11,$15,$00
        db      $AA,$80,$00,$00,$01,$00,$0A,$A0,$80,$00,$00,$01,$10,$00,$00,$00
        db      $00,$F0,$14,$10,$00,$00,$00,$03,$F1,$40,$10,$00,$00,$00,$00,$F0
        db      $00,$10,$00,$00,$00,$00,$FF,$C0,$10,$00,$00,$00,$00,$3F,$C0,$DF
        db      $FC,$00,$00,$00,$0F,$03,$FF,$FF,$00,$00,$00,$00,$00,$FF,$FC,$00
        db      $00,$0E,$02,$07,$1A,$1D,$2F,$3C,$00,$00,$01,$55,$40,$00,$00,$00
        db      $00,$15,$55,$54,$00,$00,$00,$01,$65,$55,$55,$40,$00,$00,$01,$95
        db      $55,$55,$40,$00,$00,$05,$95,$55,$55,$50,$00,$00,$05,$55,$55,$55
        db      $50,$00,$00,$15,$55,$55,$55,$54,$00,$00,$15,$55,$55,$55,$55,$00
        db      $55,$55,$55,$55,$40,$00,$00,$10,$15,$55,$51,$55,$55,$00,$04,$15
        db      $55,$54,$00,$01,$00,$01,$15,$55,$55,$55,$41,$00,$00,$05,$55,$04
        db      $15,$01,$00,$02,$85,$55,$41,$04,$21,$20,$00,$81,$55,$50,$40,$A8
        db      $28,$00,$80,$15,$54,$10,$2A,$A8,$00,$08,$01,$55,$05,$02,$A0,$00
        db      $A0,$00,$00,$04,$00,$00,$00,$00,$00,$10,$10,$00,$00,$00,$00,$00
        db      $10,$40,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$30,$00
        db      $00,$00,$00,$00,$00,$FF,$F0,$00,$00,$00,$00,$00,$FF,$FC,$00,$00
        db      $00,$00,$00,$0F,$F0,$C0,$00,$00,$00,$00,$C0,$03,$00,$00,$0C,$02
        db      $06,$1A,$1D,$2F,$3C,$00,$00,$15,$54,$00,$00,$00,$01,$55,$55,$40
        db      $00,$00,$16,$55,$55,$54,$00,$00,$19,$55,$55,$50,$00,$00,$59,$55
        db      $55,$50,$00,$00,$55,$55,$55,$50,$00,$01,$55,$55,$55,$54,$00,$01
        db      $55,$55,$55,$55,$50,$01,$55,$55,$55,$55,$40,$01,$55,$54,$55,$55
        db      $40,$01,$55,$54,$11,$51,$40,$01,$55,$55,$04,$54,$40,$10,$55,$55
        db      $41,$15,$00,$40,$55,$51,$50,$40,$08,$10,$15,$50,$44,$15,$4A,$04
        db      $15,$54,$51,$00,$0A,$01,$01,$54,$14,$40,$AA,$00,$80,$15,$05,$00
        db      $A8,$00,$A0,$00,$01,$00,$00,$00,$00,$01,$00,$40,$00,$00,$00,$04
        db      $00,$40,$00,$00,$03,$10,$00,$10,$FC,$00,$0F,$C0,$00,$10,$FF,$00
        db      $03,$FC,$00,$03,$FC,$00,$00,$FF,$00,$3F,$F0,$00,$00,$FF,$00,$3F
        db      $00,$09,$02,$05,$1A,$1D,$2F,$3C,$00,$05,$55,$00,$00,$00,$55,$55
        db      $50,$00,$05,$95,$55,$55,$00,$06,$55,$54,$15,$00,$16,$55,$50,$04
        db      $00,$15,$55,$54,$05,$00,$55,$55,$50,$05,$00,$55,$55,$54,$05,$54
        db      $55,$55,$55,$55,$50,$55,$51,$55,$55,$50,$55,$44,$51,$55,$50,$55
        db      $10,$54,$55,$50,$14,$41,$55,$15,$40,$11,$05,$55,$40,$00,$04,$41
        db      $55,$55,$40,$05,$10,$05,$55,$00,$00,$4A,$81,$50,$A0,$00,$0A,$A1
        db      $02,$80,$00,$00,$A0,$00,$00,$3C,$4A,$A1,$00,$00,$FC,$02,$84,$00
        db      $00,$3F,$00,$04,$00,$00,$0F,$C0,$04,$00,$00,$0F,$C0,$34,$FC,$00
        db      $00,$00,$FF,$FF,$00,$00,$00,$3F,$FC,$00,$06,$01,$06,$1A,$1D,$2F
        db      $3C,$00,$05,$54,$00,$00,$00,$00,$55,$55,$40,$00,$00,$05,$95,$55
        db      $54,$00,$00,$06,$55,$55,$04,$00,$00,$16,$55,$55,$04,$00,$00,$15
        db      $55,$55,$01,$00,$00,$55,$55,$55,$01,$40,$00,$55,$55,$55,$45,$40
        db      $00,$55,$54,$41,$55,$02,$00,$55,$54,$51,$54,$88,$80,$55,$55,$11
        db      $52,$22,$00,$55,$55,$14,$52,$A8,$80,$15,$55,$44,$00,$2A,$00,$15
        db      $55,$45,$55,$28,$00,$05,$51,$50,$00,$00,$00,$05,$51,$15,$54,$00
        db      $00,$00,$51,$15,$40,$00,$00,$00,$11,$15,$00,$00,$00,$00,$01,$00
        db      $40,$00,$00,$00,$01,$05,$00,$00,$00,$00,$01,$10,$00,$00,$00,$00
        db      $F1,$00,$00,$00,$00,$00,$C1,$00,$00,$00,$00,$00,$0C,$3F,$00,$00
        db      $00,$00,$3F,$FF,$C0,$00,$00,$00,$3F,$3F,$00,$00,$00,$07,$00,$05
        db      $19,$1D,$2F,$3C,$00,$05,$54,$00,$00,$00,$54,$05,$40,$00,$05,$80
        db      $80,$54,$00,$06,$48,$88,$54,$00,$15,$48,$88,$55,$00,$14,$08,$88
        db      $55,$00,$54,$8A,$A8,$55,$40,$54,$8A,$A8,$55,$40,$54,$28,$A8,$55
        db      $40,$15,$21,$20,$55,$00,$15,$44,$01,$55,$00,$05,$11,$55,$54,$00
        db      $04,$45,$55,$54,$00,$01,$15,$55,$40,$00,$00,$04,$44,$00,$00,$00
        db      $00,$40,$00,$00,$00,$00,$40,$00,$00,$00,$00,$50,$00,$00,$00,$00
        db      $40,$00,$00,$00,$00,$40,$00,$00,$00,$00,$40,$00,$00,$00,$00,$40
        db      $00,$00,$00,$03,$3F,$C0,$00,$00,$0F,$FF,$F0,$00,$00,$0F,$CF,$C0
        db      $00,$01,$02,$05,$1B,$1D,$2F,$3C,$00,$01,$55,$00,$00,$00,$15,$55
        db      $50,$00,$01,$65,$55,$55,$00,$01,$95,$55,$55,$00,$05,$95,$04,$15
        db      $40,$05,$54,$82,$05,$40,$15,$52,$08,$81,$50,$00,$52,$A2,$21,$50
        db      $04,$52,$A8,$85,$50,$04,$50,$AA,$15,$40,$04,$51,$28,$55,$40,$04
        db      $44,$01,$55,$00,$04,$11,$55,$55,$00,$04,$45,$55,$50,$00,$05,$01
        db      $55,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$00,$00
        db      $00,$00,$04,$00,$00,$00,$00,$05,$00,$00,$00,$00,$04,$00,$00,$00
        db      $00,$04,$00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$00,$00,$00,$00
        db      $33,$FC,$00,$00,$00,$FF,$FF,$00,$00,$00,$FC,$FC,$00,$00,$00,$01
        db      $FF,$07,$18,$1D,$2F,$3C,$00,$00,$00,$00,$01,$50,$00,$00,$00,$00
        db      $00,$15,$55,$00,$00,$00,$00,$01,$50,$15,$50,$00,$00,$00,$01,$4A
        db      $15,$50,$00,$00,$00,$05,$20,$00,$14,$05,$00,$00,$04,$AA,$AA,$14
        db      $01,$50,$00,$14,$AA,$00,$15,$00,$15,$00,$00,$AA,$AA,$15,$00,$00
        db      $50,$15,$2A,$00,$15,$00,$00,$15,$40,$AA,$A8,$54,$00,$00,$00,$04
        db      $00,$00,$54,$04,$00,$00,$01,$55,$55,$50,$04,$00,$00,$01,$55,$55
        db      $50,$04,$00,$00,$00,$15,$55,$00,$04,$00,$00,$00,$01,$50,$00,$04
        db      $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$04,$00,$00
        db      $00,$00,$00,$00,$04,$00,$00,$00,$00,$00,$00,$04,$00,$00,$00,$00
        db      $00,$00,$04,$00,$00,$00,$00,$00,$00,$33,$FC,$00,$00,$00,$00,$00
        db      $FF,$FF,$00,$00,$00,$00,$00,$FC,$FC,$00,$00,$00,$00,$00,$01,$FC
        db      $06,$15,$1F,$2D,$3C,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$10
        db      $00,$0A,$00,$00,$00,$55,$55,$02,$A0,$00,$00,$55,$00,$00,$2A,$00
        db      $00,$55,$55,$00,$00,$A0,$2A,$15,$00,$00,$00,$2A,$80,$55,$54,$00
        db      $00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00
        db      $00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00
        db      $00,$00,$00,$0A,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08
        db      $00,$00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$08,$00,$00,$00,$00
        db      $00,$33,$FC,$00,$00,$00,$00,$FF,$FF,$00,$00,$00,$00,$FC,$FC,$00
        db      $00,$00,$00,$F4,$FF,$04,$0F,$1D,$20,$30,$00,$05,$40,$00,$00,$55
        db      $54,$00,$05,$40,$55,$40,$05,$00,$55,$40,$14,$00,$00,$50,$10,$00
        db      $00,$50,$50,$00,$00,$54,$00,$00,$00,$54,$00,$00,$00,$54,$00,$00
        db      $01,$50,$10,$00,$01,$50,$05,$55,$55,$40,$05,$55,$55,$40,$00,$55
        db      $54,$00,$00,$05,$40,$00,$04,$FF,$08,$19,$1F,$2D,$3C,$00,$00,$00
        db      $00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00
        db      $00,$00,$02,$00,$00,$08,$09,$00,$00,$00,$20,$00,$00,$80,$00,$00
        db      $00,$80,$00,$00,$40,$40,$80,$40,$10,$08,$08,$88,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$06,$06,$00,$00,$00,$00,$80,$00,$00,$00,$20
        db      $02,$20,$00,$00,$00,$00,$00,$42,$20,$08,$88,$80,$00,$00,$00,$00
        db      $10,$00,$00,$00,$00,$11,$80,$00,$00,$28,$0A,$01,$00,$00,$00,$00
        db      $40,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$24,$42,$40
        db      $00,$00,$04,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$00,$01,$00
        db      $00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$41,$09
        db      $00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00
        db      $00,$00,$00,$00,$00,$00,$08,$24,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$1C,$80,$03,$40,$00,$00,$00,$00,$00,$0C,$C0
        db      $00,$00,$00,$00,$00,$F4,$FE,$04,$0D,$1D,$20,$30,$00,$15,$00,$00
        db      $01,$55,$50,$00,$05,$55,$54,$00,$15,$55,$55,$00,$15,$55,$55,$00
        db      $55,$55,$55,$40,$55,$55,$55,$40,$55,$55,$55,$40,$15,$55,$55,$00
        db      $15,$55,$55,$00,$05,$55,$54,$00,$01,$55,$50,$00,$00,$15,$00,$00
        db      $F7,$04,$02,$0C,$1F,$2D,$30,$04,$40,$04,$44,$04,$44,$45,$54,$55
        db      $54,$15,$54,$05,$50,$00,$00,$00,$80,$00,$80,$00,$80,$2A,$80,$F6
        db      $02,$04,$0A,$1F,$2D,$30,$00,$00,$04,$40,$00,$10,$11,$00,$00,$10
        db      $44,$40,$00,$16,$51,$00,$00,$15,$94,$00,$00,$05,$50,$00,$00,$01
        db      $40,$00,$00,$20,$00,$00,$00,$80,$00,$00,$AA,$00,$00,$00,$F6,$02
        db      $03,$0B,$1F,$2D,$30,$01,$55,$40,$04,$01,$10,$15,$10,$00,$10,$10
        db      $00,$05,$40,$00,$00,$00,$00,$02,$00,$00,$02,$00,$00,$02,$00,$00
        db      $AA,$00,$00,$00,$00,$00,$F6,$FA,$03,$07,$1D,$2F,$30,$00,$04,$00
        db      $00,$04,$00,$00,$09,$40,$40,$10,$50,$11,$11,$50,$04,$10,$50,$00
        db      $09,$40,$F6,$F9,$03,$07,$1F,$2D,$30,$00,$04,$00,$00,$00,$00,$80
        db      $05,$40,$20,$20,$50,$0A,$15,$50,$00,$20,$50,$00,$05,$60,$0C,$02
        db      $06,$1A,$1D,$2F,$3C,$00,$00,$15,$54,$00,$00,$00,$01,$55,$55,$40
        db      $00,$00,$16,$55,$55,$54,$00,$00,$19,$55,$15,$14,$00,$00,$59,$54
        db      $04,$05,$00,$00,$55,$54,$04,$05,$00,$01,$55,$55,$04,$15,$40,$01
        db      $55,$54,$04,$05,$40,$00,$15,$55,$15,$15,$40,$55,$55,$55,$55,$55
        db      $40,$10,$05,$45,$55,$54,$40,$04,$55,$51,$55,$51,$00,$01,$00,$14
        db      $55,$45,$00,$00,$AA,$85,$00,$14,$00,$00,$2A,$85,$55,$54,$00,$00
        db      $00,$85,$55,$40,$00,$00,$2A,$01,$54,$00,$00,$00,$00,$10,$00,$00
        db      $00,$00,$00,$10,$04,$00,$00,$00,$00,$10,$05,$00,$00,$00,$00,$10
        db      $04,$00,$00,$00,$00,$10,$04,$00,$00,$00,$00,$10,$04,$00,$00,$00
        db      $00,$CC,$33,$FC,$00,$00,$03,$FF,$3F,$FF,$00,$00,$03,$FF,$3F,$3F
        db      $00,$10,$00,$81,$07,$60,$60,$07,$AE,$60,$07,$60,$60,$07,$AE,$60
        db      $07,$60,$60,$07,$AE,$60,$07,$60,$60,$07,$7F,$60,$07,$60,$60,$07
        db      $7F,$60,$07,$60,$60,$07,$7F,$60,$07,$AE,$60,$07,$60,$60,$07,$AE
        db      $60,$0F,$60,$60,$00,$B4,$61,$0C,$00,$81,$04,$FE,$5A,$04,$A1,$5B
        db      $04,$37,$58,$04,$FB,$58,$04,$84,$59,$04,$41,$5A,$04,$FE,$5A,$04
        db      $A1,$5B,$04,$37,$58,$04,$FB,$58,$04,$84,$59,$04,$41,$5A,$00,$EA
        db      $61,$05,$00,$81,$07,$37,$58,$0C,$2A,$5C,$0E,$CD,$5C,$0C,$51,$5D
        db      $46,$DF,$5D,$00,$14,$62,$02,$00,$81,$09,$D6,$60,$09,$F2,$60,$00
        db      $29,$62,$00,$00,$90,$7C,$FF,$4E,$00,$40,$07,$00,$00,$40,$00,$00
        db      $F3,$FF,$00,$00,$18,$FC,$00,$00,$C0,$00,$00,$07,$00,$00,$00,$E8
        db      $03,$00,$00,$40,$00,$00,$F9,$FF,$00,$00,$18,$FC,$00,$00,$C0,$00
        db      $00,$05,$00,$00,$00,$E8,$03,$00,$00,$40,$00,$00,$FB,$FF,$00,$00
        db      $18,$FC,$00,$00,$C0,$00,$00,$02,$00,$00,$00,$E8,$03,$00,$00,$40
        db      $00,$00,$FE,$FF,$00,$00,$18,$FC,$00,$CF,$99,$15,$A8,$1E,$09,$01
        db      $89,$00,$12,$01,$4B,$54,$1D,$09,$01,$0E,$61,$B4,$1C,$0C,$1E,$14
        db      $1F,$09,$01,$B1,$61,$B4,$1C,$09,$01,$7E,$00,$DF,$1B,$E9,$19,$09
        db      $01,$26,$62,$B4,$1C,$09,$01,$64,$00,$DF,$1B,$E9,$19,$F3,$1D,$A8
        db      $1E,$09,$01,$0E,$61,$B4,$1C,$0C,$1E,$0C,$1E,$09,$01,$89,$00,$12
        db      $01,$4C,$54,$1D,$09,$01,$E7,$61,$B4,$1C,$09,$01,$7C,$FF,$5F,$1C
        db      $CF,$1E,$E0,$1D,$21,$1F,$09,$01,$D4,$FE,$5B,$1D,$12,$01,$09,$DF
        db      $1B,$43,$1C,$E9,$19,$83,$1C,$E3,$01,$EA,$03,$0D,$63,$12,$01,$03
        db      $DF,$1B,$2C,$1A,$12,$01,$09,$DF,$1B,$43,$1C,$E9,$19,$83,$1C,$E3
        db      $01,$EA,$03,$22,$63,$12,$01,$03,$DF,$1B,$2C,$1A,$2A,$01,$E2,$03
        db      $24,$63,$30,$01,$EA,$03,$E4,$62,$E0,$1D,$09,$01,$11,$62,$B4,$1C
        db      $09,$01,$7C,$FF,$12,$01,$4C,$54,$1D,$12,$01,$5F,$DF,$1B,$E9,$19
        db      $09,$01,$13,$5F,$B4,$1C,$0C,$1E,$14,$1F,$09,$01,$32,$62,$D4,$24
        db      $09,$01,$25,$60,$B4,$1C,$37,$23,$12,$01,$1E,$DF,$1B,$2C,$1A,$09
        db      $01,$7C,$FF,$12,$01,$4C,$54,$1D,$09,$01,$8E,$5E,$B4,$1C,$0C,$1E
        db      $09,$01,$56,$5F,$B4,$1C,$0C,$1E,$12,$01,$0A,$DF,$1B,$2C,$1A,$0C
        db      $1E,$FD,$00,$00,$00,$01,$01,$00,$00,$00,$01,$01,$C0,$06,$06,$03
        db      $0D,$00,$00,$00,$00,$3F,$00,$03,$FF,$F0,$0F,$FF,$FC,$0F,$FF,$FC
        db      $3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$0F,$FF,$FC,$0F,$FF,$FC,$03
        db      $FF,$F0,$00,$3F,$00,$00,$00,$00,$06,$06,$03,$0D,$00,$00,$00,$00
        db      $3F,$00,$03,$FF,$F0,$0F,$FF,$FC,$0F,$FF,$C0,$3F,$F0,$00,$3F,$C0
        db      $00,$3F,$F0,$00,$0F,$FF,$C0,$0F,$FF,$FC,$03,$FF,$F0,$00,$3F,$00
        db      $00,$00,$00,$06,$05,$03,$0D,$00,$3F,$00,$03,$FF,$F0,$0F,$FF,$FC
        db      $0F,$FF,$FC,$3F,$FF,$FF,$3F,$FF,$FF,$3F,$FF,$FF,$0F,$FF,$FC,$0F
        db      $FF,$FC,$03,$FF,$F0,$00,$3F,$00,$00,$00,$00,$00,$00,$00,$06,$05
        db      $03,$0D,$00,$00,$00,$03,$00,$30,$0F,$00,$3C,$0F,$C0,$FC,$3F,$C0
        db      $FF,$3F,$C0,$FF,$3F,$F3,$FF,$0F,$FF,$FC,$0F,$FF,$FC,$03,$FF,$F0
        db      $00,$3F,$00,$00,$00,$00,$00,$00,$00,$05,$06,$03,$0C,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$00,$0C,$FC
        db      $00,$FC,$FF,$CF,$FC,$3F,$FF,$F0,$3F,$FF,$F0,$0F,$FF,$C0,$00,$FC
        db      $00,$00,$00,$00,$05,$05,$03,$0B,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$00,$0F,$FC,$00
        db      $FF,$FF,$C0,$3F,$FF,$00,$03,$F0,$00,$00,$00,$00,$05,$05,$03,$0C
        db      $00,$30,$00,$00,$30,$00,$0C,$00,$C0,$00,$00,$00,$00,$00,$00,$F0
        db      $00,$3C,$00,$00,$00,$00,$00,$00,$0C,$00,$C0,$00,$30,$00,$00,$30
        db      $00,$00,$00,$00,$00,$00,$90,$C1,$FF,$ED,$FF,$C0,$04,$00,$00,$00
        db      $1A,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$E5,$FF,$00
        db      $00,$04,$FF,$00,$00,$00,$14,$00,$00,$00,$FC,$00,$00,$00,$00,$00
        db      $C0,$00,$00,$11,$00,$00,$00,$FC,$00,$01,$00,$00,$00,$17,$00,$00
        db      $00,$FC,$00,$00,$00,$00,$00,$00,$90,$C1,$FF,$ED,$FF,$00,$06,$00
        db      $00,$00,$1A,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$D5
        db      $FF,$00,$00,$04,$FF,$00,$00,$00,$2F,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$C0,$00,$00,$11,$00,$00,$00,$FC,$00,$00,$00,$00,$0B,$00
        db      $00,$00,$FC,$00,$00,$00,$00,$00,$C0,$00,$00,$10,$00,$00,$00,$FC
        db      $00,$01,$00,$00,$80,$E9,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$00
        db      $90,$C1,$FF,$ED,$FF,$00,$08,$00,$00,$00,$1A,$00,$00,$00,$FC,$00
        db      $00,$00,$00,$00,$C0,$00,$00,$29,$00,$00,$00,$FC,$00,$00,$00,$00
        db      $13,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00
        db      $00,$04,$FF,$00,$00,$00,$08,$00,$00,$00,$FC,$00,$00,$00,$00,$00
        db      $40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$00,$00,$80,$FB,$FF,$00,$00
        db      $04,$FF,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$01
        db      $00,$00,$00,$17,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$00,$90,$C1
        db      $FF,$ED,$FF,$20,$08,$00,$00,$00,$2D,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$40,$00,$00,$E5,$FF,$00,$00,$04,$FF,$00,$00,$00,$08,$00
        db      $00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$F0,$FF,$00,$00,$04
        db      $FF,$00,$00,$00,$15,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$C0,$00
        db      $00,$10,$00,$00,$00,$FC,$00,$00,$00,$00,$09,$00,$00,$00,$FC,$00
        db      $00,$00,$00,$00,$C0,$00,$00,$11,$00,$00,$00,$FC,$00,$01,$00,$00
        db      $80,$E9,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$00,$90,$C1,$FF,$ED
        db      $FF,$00,$08,$00,$00,$00,$1A,$00,$00,$00,$FC,$00,$00,$00,$00,$00
        db      $C0,$00,$00,$29,$00,$00,$00,$FC,$00,$00,$00,$00,$37,$00,$00,$00
        db      $FC,$00,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$00
        db      $00,$80,$FA,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$40,$00,$00,$EF
        db      $FF,$00,$00,$04,$FF,$00,$00,$00,$08,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$01,$00,$00,$80,$E9
        db      $FF,$00,$00,$04,$FF,$00,$00,$00,$00,$00,$90,$C1,$FF,$ED,$FF,$40
        db      $0A,$00,$00,$00,$1B,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$C0,$00
        db      $00,$18,$00,$00,$00,$FC,$00,$00,$00,$80,$E8,$FF,$00,$00,$04,$FF
        db      $00,$00,$00,$00,$C0,$00,$00,$11,$00,$00,$00,$FC,$00,$00,$00,$00
        db      $2A,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00
        db      $00,$04,$FF,$00,$00,$00,$08,$00,$00,$00,$FC,$00,$00,$00,$00,$00
        db      $40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$00,$00,$80,$FA,$FF,$00,$00
        db      $04,$FF,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$01
        db      $00,$00,$00,$17,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$00,$90,$C1
        db      $FF,$ED,$FF,$C0,$02,$00,$00,$00,$2E,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$C0,$00,$00,$07,$00,$00,$00,$FC,$00,$00,$00,$00,$90,$C1
        db      $FF,$ED,$FF,$00,$04,$00,$00,$00,$1A,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$40,$00,$00,$E6,$FF,$00,$00,$04,$FF,$00,$00,$00,$14,$00
        db      $00,$00,$FC,$00,$00,$00,$00,$00,$C0,$00,$00,$21,$00,$00,$00,$FC
        db      $00,$00,$00,$00,$90,$C1,$FF,$ED,$FF,$40,$0C,$00,$00,$00,$19,$00
        db      $00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$E6,$FF,$00,$00,$04
        db      $FF,$00,$00,$80,$EA,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$40,$00
        db      $00,$EE,$FF,$00,$00,$04,$FF,$00,$00,$00,$05,$00,$00,$00,$04,$01
        db      $00,$00,$00,$00,$40,$00,$00,$F1,$FF,$00,$00,$04,$FF,$00,$00,$00
        db      $12,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$C0,$00,$00,$10,$00,$00
        db      $00,$FC,$00,$00,$00,$00,$1D,$00,$00,$00,$FC,$00,$00,$00,$00,$00
        db      $C0,$00,$00,$10,$00,$00,$00,$FC,$00,$00,$00,$80,$F7,$FF,$00,$00
        db      $04,$FF,$00,$00,$00,$00,$C0,$00,$00,$22,$00,$00,$00,$FC,$00,$00
        db      $00,$00,$90,$C1,$FF,$ED,$FF,$40,$02,$00,$00,$00,$23,$00,$00,$00
        db      $FC,$00,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$01
        db      $00,$00,$80,$EA,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$00,$90,$C1
        db      $FF,$ED,$FF,$40,$0A,$00,$00,$00,$09,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$C0,$00,$00,$11,$00,$00,$00,$FC,$00,$00,$00,$80,$F8,$FF
        db      $00,$00,$04,$FF,$00,$00,$00,$00,$C0,$00,$00,$11,$00,$00,$00,$FC
        db      $00,$00,$00,$00,$24,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00
        db      $00,$EF,$FF,$00,$00,$04,$FF,$00,$00,$80,$F8,$FF,$00,$00,$04,$FF
        db      $00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00,$00,$04,$FF,$00,$00,$00
        db      $08,$00,$00,$00,$FC,$00,$00,$00,$00,$00,$40,$00,$00,$EF,$FF,$00
        db      $00,$04,$FF,$01,$00,$00,$80,$E6,$FF,$00,$00,$04,$FF,$00,$00,$00
        db      $00,$00,$90,$C1,$FF,$ED,$FF,$C0,$08,$00,$00,$00,$25,$00,$00,$00
        db      $FC,$00,$00,$00,$00,$00,$40,$00,$00,$DE,$FF,$00,$00,$04,$FF,$00
        db      $00,$80,$F8,$FF,$00,$00,$04,$FF,$00,$00,$00,$00,$40,$00,$00,$F0
        db      $FF,$00,$00,$04,$FF,$00,$00,$80,$EC,$FF,$00,$00,$04,$FF,$00,$00
        db      $00,$00,$C0,$00,$00,$10,$00,$00,$00,$F8,$00,$00,$00,$80,$F7,$FF
        db      $00,$00,$0C,$FF,$00,$00,$00,$00,$C0,$00,$00,$12,$00,$00,$00,$F8
        db      $00,$01,$00,$00,$00,$1B,$00,$00,$00,$F8,$00,$00,$00,$00,$00,$00
        db      $90,$C1,$FF,$ED,$FF,$00,$0C,$00,$00,$00,$23,$00,$00,$00,$FC,$00
        db      $00,$00,$00,$00,$40,$00,$00,$DE,$FF,$00,$00,$04,$FF,$00,$00,$80
        db      $FA,$FF,$00,$00,$08,$FF,$00,$00,$00,$00,$40,$00,$00,$F0,$FF,$00
        db      $00,$08,$FF,$00,$00,$80,$D0,$FF,$00,$00,$04,$FF,$00,$00,$00,$00
        db      $40,$00,$00,$F0,$FF,$00,$00,$08,$FF,$00,$00,$80,$EC,$FF,$00,$00
        db      $04,$FF,$00,$00,$00,$00,$C0,$00,$00,$0F,$00,$00,$00,$F8,$00,$00
        db      $00,$80,$FC,$FF,$00,$00,$08,$FF,$00,$00,$00,$00,$C0,$00,$00,$11
        db      $00,$00,$00,$F8,$00,$00,$00,$00,$2C,$00,$00,$00,$FC,$00,$00,$00
        db      $00,$00,$C0,$00,$00,$11,$00,$00,$00,$F0,$00,$01,$00,$00,$00,$1A
        db      $00,$00,$00,$F4,$00,$00,$00,$00,$B4,$64,$F6,$64,$4E,$65,$BC,$65
        db      $2A,$66,$98,$66,$1C,$67,$3C,$67,$72,$67,$00,$68,$2C,$68,$B0,$68
        db      $1E,$69,$1E,$00,$25,$00,$25,$00,$1E,$00,$1E,$00,$36,$00,$41,$00
        db      $41,$00,$36,$00,$36,$00,$65,$00,$70,$00,$70,$00,$65,$00,$65,$00
        db      $81,$00,$88,$00,$88,$00,$81,$00,$81,$00,$1E,$00,$25,$00,$25,$00
        db      $1E,$00,$1E,$00,$36,$00,$38,$00,$38,$00,$40,$00,$40,$00,$38,$00
        db      $38,$00,$36,$00,$36,$00,$4B,$00,$5B,$00,$5B,$00,$54,$00,$54,$00
        db      $52,$00,$52,$00,$4B,$00,$4B,$00,$6E,$00,$70,$00,$70,$00,$6E,$00
        db      $6E,$00,$66,$00,$66,$00,$6E,$00,$6E,$00,$81,$00,$88,$00,$88,$00
        db      $81,$00,$81,$00,$4B,$00,$5B,$00,$5B,$00,$4B,$00,$4B,$00,$36,$00
        db      $38,$00,$38,$00,$36,$00,$36,$00,$4B,$00,$5B,$00,$5B,$00,$54,$00
        db      $54,$00,$52,$00,$52,$00,$4B,$00,$4B,$00,$6E,$00,$70,$00,$70,$00
        db      $6E,$00,$6E,$00,$1E,$00,$25,$00,$25,$00,$23,$00,$23,$00,$1E,$00
        db      $1E,$00,$36,$00,$40,$00,$40,$00,$36,$00,$36,$00,$66,$00,$70,$00
        db      $70,$00,$66,$00,$66,$00,$81,$00,$88,$00,$88,$00,$83,$00,$83,$00
        db      $81,$00,$81,$00,$1E,$00,$36,$00,$36,$00,$38,$00,$38,$00,$41,$00
        db      $41,$00,$1E,$00,$1E,$00,$4B,$00,$5B,$00,$5B,$00,$54,$00,$54,$00
        db      $52,$00,$52,$00,$4B,$00,$4B,$00,$66,$00,$6E,$00,$6E,$00,$70,$00
        db      $70,$00,$88,$00,$88,$00,$66,$00,$66,$00,$0D,$00,$25,$00,$25,$00
        db      $0D,$00,$0D,$00,$52,$00,$52,$00,$54,$00,$54,$00,$99,$00,$99,$00
        db      $81,$00,$81,$00,$99,$00,$99,$00,$81,$00,$81,$00,$99,$00,$99,$00
        db      $95,$00,$95,$00,$99,$00,$99,$00,$0D,$00,$0D,$00,$11,$00,$11,$00
        db      $0D,$00,$0D,$00,$25,$00,$25,$00,$0D,$00,$1F,$00,$1F,$00,$1D,$00
        db      $1D,$00,$1F,$00,$1F,$00,$1F,$00,$1D,$00,$1D,$00,$1F,$00,$1F,$00
        db      $1F,$00,$1D,$00,$1D,$00,$1F,$00,$1F,$00,$1F,$00,$1D,$00,$1D,$00
        db      $1F,$00,$0E,$00,$0E,$00,$0C,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00
        db      $FD,$FF,$FD,$FF,$FB,$FF,$FB,$FF,$F3,$FF,$F3,$FF,$0E,$00,$0E,$00
        db      $0E,$00,$0C,$00,$0C,$00,$FB,$FF,$FB,$FF,$0C,$00,$0C,$00,$0E,$00
        db      $0E,$00,$0E,$00,$F3,$FF,$F3,$FF,$FB,$FF,$FB,$FF,$FD,$FF,$FD,$FF
        db      $0E,$00,$0E,$00,$0E,$00,$0C,$00,$0C,$00,$0E,$00,$EC,$FF,$EC,$FF
        db      $EA,$FF,$EA,$FF,$EC,$FF,$E5,$FF,$E5,$FF,$D9,$FF,$D9,$FF,$E5,$FF
        db      $DB,$FF,$DB,$FF,$D9,$FF,$D9,$FF,$C8,$FF,$C8,$FF,$D9,$FF,$D9,$FF
        db      $DB,$FF,$E5,$FF,$E5,$FF,$D9,$FF,$D9,$FF,$E5,$FF,$CA,$FF,$CA,$FF
        db      $B8,$FF,$B8,$FF,$C8,$FF,$C8,$FF,$CA,$FF,$CA,$FF,$CA,$FF,$C8,$FF
        db      $C8,$FF,$CA,$FF,$CA,$FF,$CA,$FF,$C8,$FF,$C8,$FF,$CA,$FF,$CA,$FF
        db      $CA,$FF,$C8,$FF,$C8,$FF,$B8,$FF,$B8,$FF,$CA,$FF,$AA,$FF,$AA,$FF
        db      $BA,$FF,$BA,$FF,$AA,$FF,$AA,$FF,$A8,$FF,$A8,$FF,$AA,$FF,$BA,$FF
        db      $BA,$FF,$B8,$FF,$B8,$FF,$A8,$FF,$A8,$FF,$B8,$FF,$B8,$FF,$BA,$FF
        db      $AA,$FF,$AA,$FF,$BA,$FF,$BA,$FF,$AA,$FF,$AA,$FF,$A8,$FF,$A8,$FF
        db      $AA,$FF,$F3,$FF,$F3,$FF,$FD,$FF,$FD,$FF,$2A,$00,$2A,$00,$1D,$00
        db      $1D,$00,$2A,$00,$2A,$00,$FD,$FF,$FD,$FF,$F3,$FF,$F3,$FF,$E5,$FF
        db      $E5,$FF,$DB,$FF,$DB,$FF,$BA,$FF,$BA,$FF,$B8,$FF,$B8,$FF,$9D,$FF
        db      $9D,$FF,$B8,$FF,$B8,$FF,$BA,$FF,$BA,$FF,$DB,$FF,$DB,$FF,$E5,$FF
        db      $E5,$FF,$00,$09,$09,$09,$09,$00,$09,$09,$09,$09,$00,$09,$09,$09
        db      $09,$00,$09,$09,$09,$09,$00,$09,$09,$09,$09,$00,$09,$09,$09,$09
        db      $09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$09,$09,$00,$09,$09
        db      $09,$09,$09,$09,$09,$09,$00,$09,$09,$09,$09,$00,$09,$09,$09,$09
        db      $00,$09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$09,$09,$00,$09
        db      $09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$00,$09,$09,$09,$09,$00
        db      $09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$00,$09,$09,$09,$09
        db      $09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$09,$09,$00,$09,$09
        db      $09,$09,$09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$09,$09,$09
        db      $09,$09,$09,$09,$00,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09
        db      $09,$09,$09,$09,$09,$09,$CF,$12,$01,$20,$F2,$2A,$12,$01,$2E,$12
        db      $01,$5E,$12,$01,$2E,$71,$2B,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B
        db      $FD,$00,$CF,$12,$01,$30,$F2,$2A,$12,$01,$2E,$12,$01,$5E,$12,$01
        db      $2E,$71,$2B,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$FD,$00,$CF,$12
        db      $01,$0A,$09,$01,$A5,$00,$2E,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$6D
        db      $FD,$EF,$2B,$09,$01,$F5,$F2,$3F,$05,$06,$6D,$3E,$6D,$12,$01,$03
        db      $A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$22,$6D,$3E,$6D,$12,$01,$03
        db      $A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$09,$01,$F5,$F2,$53,$01,$2A
        db      $01,$1C,$02,$EA,$03,$59,$6D,$8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01
        db      $3D,$FD,$EF,$2B,$09,$01,$F5,$F2,$3F,$05,$06,$6D,$3E,$6D,$12,$01
        db      $03,$A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$22,$6D,$3E,$6D,$12,$01
        db      $03,$A8,$2B,$EA,$3F,$12,$01,$02,$A8,$2B,$09,$01,$F5,$F2,$53,$01
        db      $2A,$01,$1C,$02,$EA,$03,$9A,$6D,$8C,$2B,$FD,$00,$CF,$4A,$6D,$8B
        db      $6D,$FD,$00,$2E,$3E,$1F,$5E,$7E,$3E,$CF,$2A,$01,$09,$01,$6D,$FD
        db      $EF,$2B,$09,$01,$F4,$F2,$3F,$05,$12,$01,$0F,$F2,$2A,$12,$01,$00
        db      $36,$01,$2E,$2B,$12,$01,$28,$A8,$2B,$12,$01,$0F,$09,$01,$F8,$00
        db      $2E,$2B,$09,$01,$F4,$F2,$53,$01,$1A,$01,$D3,$6D,$53,$01,$09,$01
        db      $F4,$F2,$53,$01,$1A,$01,$D6,$6D,$53,$01,$09,$01,$F4,$F2,$53,$01
        db      $1A,$01,$D3,$6D,$53,$01,$71,$2B,$12,$01,$03,$A8,$2B,$09,$01,$F4
        db      $F2,$36,$01,$49,$05,$53,$01,$12,$01,$02,$1C,$02,$EA,$03,$F9,$6D
        db      $8C,$2B,$FD,$00,$CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$09,$01,$F3
        db      $F2,$3F,$05,$12,$01,$0F,$F2,$2A,$12,$01,$00,$36,$01,$2E,$2B,$12
        db      $01,$2C,$A8,$2B,$12,$01,$0F,$09,$01,$F8,$00,$2E,$2B,$09,$01,$F3
        db      $F2,$53,$01,$1A,$01,$D3,$6D,$53,$01,$09,$01,$F3,$F2,$53,$01,$1A
        db      $01,$D6,$6D,$53,$01,$09,$01,$F3,$F2,$53,$01,$1A,$01,$D3,$6D,$53
        db      $01,$71,$2B,$12,$01,$03,$A8,$2B,$09,$01,$F3,$F2,$36,$01,$49,$05
        db      $53,$01,$12,$01,$02,$1C,$02,$EA,$03,$64,$6E,$8C,$2B,$FD,$00,$CF
        db      $D9,$6D,$44,$6E,$FD,$00,$01,$20,$00,$00,$90,$74,$00,$0A,$00,$00
        db      $00,$00,$00,$00,$90,$74,$00,$DD,$FF,$00,$00,$00,$00,$00,$90,$74
        db      $00,$B0,$FF,$00,$00,$00,$B8,$6E,$C2,$6E,$CC,$6E,$B6,$81,$B6,$81
        db      $B6,$81,$50,$80,$70,$80,$F6,$81,$F6,$81,$C0,$80,$80,$80,$C0,$80
        db      $40,$81,$40,$81,$40,$81,$20,$81,$40,$81,$05,$0F,$FF,$DC,$6E,$E6
        db      $6E,$F0,$6E,$30,$02,$00,$81,$05,$8D,$63,$05,$B8,$63,$00,$07,$6F
        db      $02,$00,$81,$05,$E3,$63,$05,$0E,$64,$00,$13,$6F,$06,$00,$83,$00
        db      $07,$6F,$80,$13,$6F,$40,$07,$6F,$00,$13,$6F,$04,$00,$81,$03,$8D
        db      $63,$19,$39,$64,$19,$64,$64,$19,$8C,$64,$00,$2E,$6F,$00,$00,$00
        db      $0D,$06,$06,$0F,$03,$07,$00,$0F,$00,$04,$04,$04,$08,$08,$08,$00
        db      $00,$00,$00,$0E,$07,$08,$00,$06,$00,$0A,$0F,$0D,$00,$00,$00,$0A
        db      $00,$00,$00,$0B,$0F,$0D,$00,$0F,$07,$00,$0F,$0F,$0F,$02,$00,$81
        db      $01,$88,$63,$03,$83,$63,$00,$70,$6F,$23,$68,$6F,$77,$20,$6D,$61
        db      $6E,$79,$20,$6C,$65,$66,$74,$20,$74,$75,$72,$6E,$73,$20,$74,$6F
        db      $20,$74,$68,$65,$20,$66,$72,$75,$69,$74,$20,$3F,$20,$24,$68,$6F
        db      $77,$20,$6D,$61,$6E,$79,$20,$72,$69,$67,$68,$74,$20,$74,$75,$72
        db      $6E,$73,$20,$74,$6F,$20,$74,$68,$65,$20,$66,$72,$75,$69,$74,$20
        db      $3F,$20,$01,$31,$01,$32,$01,$33,$01,$34,$01,$35,$01,$36,$01,$37
        db      $02,$38,$20,$01,$39,$03,$31,$20,$31,$03,$31,$20,$32,$C6,$6F,$CE
        db      $6F,$CE,$6F,$D3,$6F,$C2,$6F,$CA,$6F,$C6,$6F,$CA,$6F,$C8,$6F,$D0
        db      $6F,$C4,$6F,$CE,$6F,$D0,$6F,$D9,$6F,$CC,$6F,$D5,$6F,$C4,$6F,$C4
        db      $6F,$C8,$6F,$C6,$6F,$CA,$6F,$CA,$6F,$DD,$6F,$ED,$6F,$F5,$6F,$C4
        db      $6F,$C8,$6F,$C8,$6F,$CA,$6F,$C6,$6F,$CA,$6F,$E5,$6F,$F1,$6F,$F9
        db      $6F,$C6,$6F,$C6,$6F,$C6,$6F,$C2,$6F,$C8,$6F,$C8,$6F,$C4,$6F,$C6
        db      $6F,$CE,$6F,$C2,$6F,$CA,$6F,$CA,$6F,$C8,$6F,$CC,$6F,$CC,$6F,$CC
        db      $6F,$CA,$6F,$D3,$6F,$CF,$9B,$1E,$2A,$01,$2A,$01,$54,$1D,$2A,$01
        db      $7D,$1E,$09,$01,$A4,$00,$2A,$01,$6F,$02,$B8,$02,$25,$01,$D2,$69
        db      $4C,$01,$12,$01,$52,$60,$01,$5F,$1C,$B8,$02,$25,$01,$1A,$6B,$4C
        db      $01,$30,$01,$5A,$01,$71,$1C,$B8,$02,$1A,$01,$62,$6C,$4C,$01,$5C
        db      $1E,$30,$26,$8A,$02,$93,$2C,$FD,$00,$CF,$5F,$1C,$09,$01,$78,$FF
        db      $09,$01,$F4,$FF,$54,$1D,$09,$01,$E7,$61,$B4,$1C,$E0,$1D,$A8,$1E
        db      $21,$1F,$09,$01,$2C,$01,$5B,$1D,$12,$01,$07,$DF,$1B,$43,$1C,$E9
        db      $19,$83,$1C,$E3,$01,$EA,$03,$C9,$70,$12,$01,$02,$DF,$1B,$2C,$1A
        db      $12,$01,$07,$DF,$1B,$43,$1C,$E9,$19,$83,$1C,$E3,$01,$EA,$03,$DE
        db      $70,$12,$01,$02,$DF,$1B,$2C,$1A,$2A,$01,$E2,$03,$E0,$70,$30,$01
        db      $EA,$03,$A0,$70,$E0,$1D,$37,$23,$FD,$00,$CF,$99,$15,$09,$01,$87
        db      $00,$09,$01,$89,$70,$DD,$2C,$37,$23,$EE,$8B,$2A,$01,$2A,$01,$09
        db      $01,$B6,$6E,$C4,$8B,$09,$01,$AD,$FF,$09,$01,$89,$70,$DD,$2C,$37
        db      $23,$09,$01,$DD,$F6,$1D,$1C,$2C,$1A,$0C,$1E,$02,$23,$54,$22,$FD
        db      $00,$01,$EA,$70,$CF,$09,$01,$EF,$F2,$53,$01,$FD,$00,$CF,$99,$15
        db      $24,$71,$EA,$03,$40,$71,$DC,$1E,$09,$01,$1C,$6F,$E2,$03,$46,$71
        db      $9B,$1E,$09,$01,$6D,$6F,$B4,$1C,$21,$1F,$30,$01,$40,$1F,$30,$01
        db      $2F,$1F,$24,$71,$EA,$03,$5E,$71,$1A,$85,$E2,$03,$60,$71,$CC,$6D
        db      $F7,$2C,$36,$01,$25,$01,$B8,$69,$4C,$01,$D4,$24,$12,$01,$05,$1C
        db      $02,$EA,$03,$85,$71,$37,$23,$09,$01,$F0,$F2,$53,$01,$25,$01,$CA
        db      $69,$4C,$01,$C2,$24,$37,$23,$09,$01,$FF,$F5,$3A,$05,$09,$01,$F5
        db      $F2,$3A,$05,$24,$71,$EA,$03,$9F,$71,$C8,$36,$E2,$03,$A1,$71,$AF
        db      $6E,$37,$23,$02,$23,$54,$22,$FD,$00,$01,$2D,$71,$CF,$99,$15,$A8
        db      $1E,$09,$01,$11,$62,$B4,$1C,$09,$01,$AD,$FF,$09,$01,$F4,$FF,$54
        db      $1D,$12,$01,$34,$DF,$1B,$E9,$19,$09,$01,$13,$5F,$F2,$2C,$09,$01
        db      $8E,$5E,$F2,$2C,$A8,$1E,$09,$01,$56,$5F,$F2,$2C,$12,$01,$0F,$DF
        db      $1B,$2C,$1A,$F3,$1D,$E0,$1D,$09,$01,$C1,$FF,$09,$01,$ED,$FF,$54
        db      $1D,$14,$1F,$09,$01,$B8,$63,$F2,$2C,$9B,$1E,$45,$70,$09,$01,$EF
        db      $F2,$3F,$05,$09,$01,$A9,$71,$BB,$22,$F7,$15,$F7,$2C,$25,$01,$88
        db      $31,$4C,$01,$B4,$1C,$DC,$1E,$09,$01,$FC,$FF,$09,$01,$E9,$FF,$54
        db      $1D,$0C,$1E,$02,$23,$54,$22,$FD,$00,$01,$AC,$71

LEFT_RIGHT_TURNS_ANSWER_THREAD:
        rst     $08
        dw      XT_LITbyte
        db      $40
        dw      XT_LITbyte
        db      $04
        dw      XT_OR
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LITbyte
        db      $02
        dw      XT_0
        dw      XT_DO
        dw      XT_DUP
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $02
        dw      XT_OVER
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_OVER
        dw      XT_plus
        dw      XT_ROT
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_ROT
        dw      XT_minussign
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

LEFT_RIGHT_TURNS_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $F2EF
        dw      XT_BZERO
        dw      XT_LIT
        dw      $6F3D
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_LIT
        dw      $FF92
        dw      XT_LIT
        dw      $FFCE
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_DUP
        dw      XT_LIT
        dw      $F2EE
        dw      XT_SBbang
        dw      XT_0BRANCH
        dw      LEFT_RIGHT_TURNS_SETUP_ACTION_C_1
        dw      XT_LIT
        dw      $6F79
        dw      XT_BRANCH
        dw      LEFT_RIGHT_TURNS_SETUP_ACTION_C_2
LEFT_RIGHT_TURNS_SETUP_ACTION_C_1:
        dw      XT_LIT
        dw      $6F9D
LEFT_RIGHT_TURNS_SETUP_ACTION_C_2:
        dw      XT_LIT
        dw      $6ED6
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $6EFA
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $06
        dw      XT_equal
        dw      XT_0BRANCH
        dw      LEFT_RIGHT_TURNS_SETUP_ACTION_C_3
        dw      XT_LITbyte
        db      $04
        dw      XT_BRANCH
        dw      LEFT_RIGHT_TURNS_SETUP_ACTION_C_4
LEFT_RIGHT_TURNS_SETUP_ACTION_C_3:
        dw      XT_LITbyte
        db      $02
LEFT_RIGHT_TURNS_SETUP_ACTION_C_4:
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2F0
        dw      XT_SBbang
        dw      XT_LIT
        dw      $7121
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $7229
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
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

LEFT_RIGHT_TURNS_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $13
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_DUP
        dw      XT_LIT
        dw      $F2EE
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      LEFT_RIGHT_TURNS_CORRECT_ACTION_C_1
        dw      XT_ARRAY
        dw      $700F
        dw      XT_BRANCH
        dw      LEFT_RIGHT_TURNS_CORRECT_ACTION_C_2
LEFT_RIGHT_TURNS_CORRECT_ACTION_C_1:
        dw      XT_ARRAY
        dw      $6FFD
LEFT_RIGHT_TURNS_CORRECT_ACTION_C_2:
        dw      XT_at
        dw      XT_SWAP
        dw      XT_LITbyte
        db      $05
        dw      XT_gt
        dw      XT_0BRANCH
        dw      LEFT_RIGHT_TURNS_CORRECT_ACTION_C_3
        dw      XT_LIT
        dw      $F2F0
        dw      XT_Bat
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
LEFT_RIGHT_TURNS_CORRECT_ACTION_C_3:
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      LEFT_RIGHT_TURNS_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E8
        dw      XT_BONE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $F2EF
        dw      XT_BONE
        dw      XT_SOUND_SETUP_BOTH_CHANNELS
        dw      XT_LIT
        dw      $71A9
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LEFT_RIGHT_TURNS_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $13
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7021
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      LEFT_RIGHT_TURNS_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FFC0
        dw      XT_LIT
        dw      $FFED
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LIT
        dw      $6F2B
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LEFT_RIGHT_TURNS_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $13
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7033
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      LEFT_RIGHT_TURNS_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $FFC0
        dw      XT_LIT
        dw      $FFED
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      CFG0_XT_QUESTION_PRESENTATION_SOUND
        dw      XT_LIT
        dw      $6F2B
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LEFT_RIGHT_TURNS_ACTIONS:
        db      $04    ; action count
        dw      LEFT_RIGHT_TURNS_SETUP_ACTION    ; setup action
        dw      LEFT_RIGHT_TURNS_CORRECT_ACTION    ; correct answer
        dw      LEFT_RIGHT_TURNS_SECOND_ACTION    ; second answer
        dw      LEFT_RIGHT_TURNS_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
LEFT_RIGHT_TURNS_V0_T0_INIT:
        rst     $08
        dw      XT_0
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
LEFT_RIGHT_TURNS_V1_T1_INIT:
        rst     $08
        dw      XT_1
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
LEFT_RIGHT_TURNS_V2_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
LEFT_RIGHT_TURNS_V3_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
LEFT_RIGHT_TURNS_V4_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
LEFT_RIGHT_TURNS_V5_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
LEFT_RIGHT_TURNS_V6_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $06
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
LEFT_RIGHT_TURNS_V7_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $07
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ4_LEFT_RIGHT_TURNS_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V0_T0_INIT    ; entry 0
        dw      COMPLETE_FIGURE_A_T0_2_4_INIT    ; entry 1

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V1_T1_INIT    ; entry 0
        dw      COMPLETE_FIGURE_B_T1_3_5_INIT    ; entry 1

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V2_T2_INIT    ; entry 0
        dw      COMPLETE_FIGURE_A_T0_2_4_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V3_T3_INIT    ; entry 0
        dw      COMPLETE_FIGURE_B_T1_3_5_INIT    ; entry 1

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V4_T4_INIT    ; entry 0
        dw      COMPLETE_FIGURE_A_T0_2_4_INIT    ; entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02    ; initializer count
        dw      LEFT_RIGHT_TURNS_V5_T5_INIT    ; entry 0
        dw      COMPLETE_FIGURE_B_T1_3_5_INIT    ; entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $01    ; initializer count
        dw      LEFT_RIGHT_TURNS_V6_T6_INIT    ; entry 0

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $01    ; initializer count
        dw      LEFT_RIGHT_TURNS_V7_T7_INIT    ; entry 0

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
        db      $00,$78,$00,$B0,$FF,$00,$00,$50,$00,$06,$B5,$FF,$2D,$00,$BA,$FF
        db      $32,$00,$7E,$FF,$6E,$00,$05,$7B,$FF,$B5,$FF,$BA,$FF,$36,$00,$69
        db      $00,$06,$6E,$00,$7E,$FF,$F6,$FF,$F1,$FF,$2D,$00,$B5,$FF,$08,$B5
        db      $FF,$2D,$00,$F1,$FF,$F6,$FF,$32,$00,$BA,$FF,$7E,$FF,$6E,$00,$07
        db      $00,$07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$BA
        db      $FF,$BA,$FF,$07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA
        db      $FF,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$E2,$FF,$E2,$FF,$EE,$FF,$BA
        db      $FF,$07,$00,$BA,$FF,$EE,$FF,$E2,$FF,$E2,$FF,$BA,$FF,$07,$00,$07
        db      $00,$07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF,$BA,$FF,$BA,$FF,$E2
        db      $FF,$E2,$FF,$09,$88,$FF,$D3,$FF,$2B,$00,$78,$00,$7E,$FF,$BA,$FF
        db      $F6,$FF,$32,$00,$6E,$00,$07,$00,$07,$00,$07,$00,$07,$00,$BA,$FF
        db      $BA,$FF,$BA,$FF,$BA,$FF,$BA,$FF,$38,$67,$38,$67,$FF,$69,$FF,$69
        db      $38,$67,$FF,$69,$38,$67,$FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67
        db      $FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67,$FF,$69,$FF,$69,$38,$67
        db      $F2,$6B,$F2,$6B,$49,$6C,$EA,$6C,$F2,$6B,$EA,$6C,$F2,$6B,$EA,$6C
        db      $49,$6C,$49,$6C,$02,$33,$30,$02,$31,$38,$02,$32,$31,$02,$32,$37
        db      $02,$31,$35,$02,$31,$32,$02,$32,$34,$01,$33,$01,$34,$01,$35,$02
        db      $31,$30,$01,$36,$01,$37,$01,$38,$01,$39,$23,$77,$68,$61,$74,$20
        db      $77,$61,$73,$20,$74,$68,$65,$20,$74,$6F,$74,$61,$6C,$20,$6E,$75
        db      $6D,$62,$65,$72,$20,$6F,$66,$20,$62,$61,$6C,$6C,$73,$3F,$21,$68
        db      $6F,$77,$20,$6D,$61,$6E,$79,$20,$72,$65,$64,$20,$62,$61,$6C,$6C
        db      $73,$20,$64,$69,$64,$20,$79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F
        db      $27,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$6A,$75,$67,$67,$6C,$65
        db      $72,$73,$20,$68,$61,$64,$20,$74,$68,$65,$69,$72,$20,$66,$6F,$6F
        db      $74,$20,$6F,$75,$74,$20,$3F,$20,$12,$73,$74,$75,$64,$79,$20,$74
        db      $68,$69,$73,$20,$70,$69,$63,$74,$75,$72,$65,$8B,$75,$91,$75,$9D
        db      $75,$94,$75,$8E,$75,$97,$75,$8E,$75,$A4,$75,$A9,$75,$A9,$75,$A0
        db      $75,$A2,$75,$AD,$75,$A9,$75,$A6,$75,$AF,$75,$8E,$75,$8E,$75,$8B
        db      $75,$8B,$75,$9A,$75,$8E,$75,$97,$75,$A2,$75,$AB,$75,$A4,$75,$A4
        db      $75,$A4,$75,$A9,$75,$A4,$75,$AD,$75,$A6,$75,$91,$75,$8B,$75,$8E
        db      $75,$9D,$75,$97,$75,$9A,$75,$91,$75,$A9,$75,$A4,$75,$A2,$75,$A9
        db      $75,$AB,$75,$AB,$75,$AF,$75,$AF,$75,$9A,$75,$7C,$74,$91,$74,$C5
        db      $74,$2A,$75,$A0,$74,$AD,$74,$B8,$74,$7C,$74,$2A,$75,$7C,$74,$91
        db      $74,$B8,$74,$C5,$74,$A0,$74,$7C,$74,$2A,$75,$D6,$74,$EA,$74,$1A
        db      $75,$3D,$75,$F8,$74,$04,$75,$0E,$75,$D6,$74,$3D,$75,$D6,$74,$EA
        db      $74,$0E,$75,$1A,$75,$F8,$74,$D6,$74,$3D,$75,$4F,$75,$4F,$75,$4F
        db      $75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$63,$75,$63,$75,$4F
        db      $75,$63,$75,$4F,$75,$4F,$75,$4F,$75,$4F,$75,$77,$75,$77,$75,$77
        db      $75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$77
        db      $75,$77,$75,$77,$75,$77,$75,$77,$75,$77,$75,$B1,$75,$B1,$75,$B1
        db      $75,$B1,$75,$B1,$75,$B1,$75,$B1,$75,$F7,$75,$F7,$75,$F7,$75,$F7
        db      $75,$F7,$75,$D5,$75,$D5,$75,$D5,$75,$D5,$75,$CF,$99,$15,$A8,$1E
        db      $34,$8B,$09,$01,$4C,$74,$B4,$1C,$12,$01,$3C,$DF,$1B,$E9,$19,$F3
        db      $1D,$02,$23,$54,$22,$FD,$00,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01
        db      $5B,$74,$B4,$1C,$12,$01,$3C,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54
        db      $22,$FD,$00,$02,$32,$77,$4E,$77,$CF,$4C,$01,$09,$01,$F1,$F2,$53
        db      $01,$A6,$01,$5A,$01,$4C,$01,$FD,$00,$CF,$A8,$1E,$F7,$2C,$25,$01
        db      $92,$76,$4C,$01,$53,$01,$09,$01,$F1,$F2,$32,$05,$09,$01,$F1,$F2
        db      $44,$05,$F7,$2C,$25,$01,$92,$76,$4C,$01,$95,$01,$09,$01,$F1,$F2
        db      $53,$01,$A6,$01,$5A,$01,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$B2,$76
        db      $6F,$77,$3C,$1D,$09,$01,$6A,$77,$BB,$22,$F7,$15,$F7,$2C,$25,$01
        db      $D2,$76,$6F,$77,$F2,$2C,$F7,$2C,$25,$01,$F2,$76,$6F,$77,$F2,$2C
        db      $09,$01,$F1,$F2,$53,$01,$DE,$01,$EA,$03,$93,$77,$37,$23,$FD,$00
        db      $CF,$99,$15,$09,$01,$C4,$FF,$09,$01,$DF,$FF,$09,$01,$1F,$76,$09
        db      $01,$25,$74,$09,$01,$2B,$74,$37,$8C,$09,$01,$34,$74,$F2,$8C,$09
        db      $01,$F2,$83,$36,$01,$67,$3D,$E7,$3D,$E7,$15,$09,$01,$80,$77,$DD
        db      $2C,$37,$23,$12,$01,$5A,$DF,$1B,$2C,$1A,$40,$2D,$09,$01,$9C,$FF
        db      $12,$01,$0F,$F7,$2C,$25,$01,$12,$77,$4C,$01,$C4,$8B,$09,$01,$DD
        db      $F6,$1D,$1C,$2C,$1A,$12,$01,$0A,$DF,$1B,$2C,$1A,$12,$01,$03,$2A
        db      $01,$6F,$02,$B8,$02,$25,$01,$F4,$F6,$4C,$01,$08,$16,$8A,$02,$02
        db      $23,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15,$4F,$8B,$F7,$15,$09,$01
        db      $E2,$FF,$12,$01,$04,$61,$8C,$12,$01,$4E,$7D,$1E,$F7,$2C,$25,$01
        db      $32,$76,$4C,$01,$B4,$1C,$83,$20,$02,$23,$F7,$15,$09,$01,$E8,$F6
        db      $3A,$05,$09,$01,$E7,$F6,$3A,$05,$83,$20,$0E,$1F,$AA,$1D,$12,$01
        db      $1C,$5A,$01,$3C,$1D,$00,$74,$E7,$15,$09,$01,$6A,$77,$BB,$22,$F7
        db      $15,$09,$01,$6A,$77,$BB,$22,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15
        db      $7B,$8B,$F7,$15,$09,$01,$E2,$FF,$12,$01,$04,$61,$8C,$12,$01,$4E
        db      $7D,$1E,$F7,$2C,$25,$01,$52,$76,$4C,$01,$B4,$1C,$83,$20,$02,$23
        db      $F7,$15,$83,$20,$93,$2C,$0E,$1F,$AA,$1D,$12,$01,$07,$5A,$01,$3C
        db      $1D,$09,$01,$2E,$48,$BB,$22,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15
        db      $12,$8C,$F7,$15,$09,$01,$E2,$FF,$12,$01,$04,$61,$8C,$12,$01,$4E
        db      $7D,$1E,$F7,$2C,$25,$01,$72,$76,$4C,$01,$B4,$1C,$83,$20,$02,$23
        db      $F7,$15,$83,$20,$93,$2C,$0E,$1F,$AA,$1D,$12,$01,$07,$5A,$01,$3C
        db      $1D,$09,$01,$2E,$48,$BB,$22,$F7,$15,$50,$8C,$FD,$00,$04,$E7,$77
        db      $5E,$78,$B4,$78,$F4,$78,$CF,$12,$01,$03,$32,$1B,$12,$01,$04,$5A
        db      $01,$2B,$8B,$09,$01,$34,$79,$FD,$00,$CF,$12,$01,$04,$32,$1B,$2B
        db      $8B,$09,$01,$34,$79,$FD,$00,$CF,$12,$01,$04,$32,$1B,$12,$01,$0C
        db      $5A,$01,$2B,$8B,$09,$01,$34,$79,$FD,$00,$CF,$12,$01,$05,$32,$1B
        db      $12,$01,$07,$5A,$01,$2B,$8B,$09,$01,$34,$79,$FD,$00,$01,$EB,$51
        db      $02,$3D,$79,$2D,$67,$02,$63,$5D,$20,$67,$01,$50,$79,$02,$EB,$51
        db      $2D,$67,$01,$5E,$79,$01,$63,$5D,$01,$71,$79,$84,$79,$87,$79,$8C
        db      $79,$91,$79,$94,$79,$99,$79,$9C,$79,$9F,$79,$F2,$2C,$02,$23,$F7
        db      $15,$F3,$1D,$56,$79,$09,$01,$B2,$6C,$F2,$2C,$91,$73,$12,$01,$32
        db      $DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37,$23,$12,$01,$14,$DF,$1B,$2C
        db      $1A,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$F7,$15,$09,$01,$D6,$FF
        db      $12,$01,$09,$61,$8C,$F7,$2C,$25,$01,$23,$78,$4C,$01,$F2,$2C,$02
        db      $23,$F7,$15,$F3,$1D,$56,$79,$09,$01,$B2,$6C,$F2,$2C,$91,$73,$12
        db      $01,$32,$DF,$1B,$2C,$1A,$F3,$1D,$C2,$1E,$37,$23,$12,$01,$14,$DF
        db      $1B,$2C,$1A,$50,$8C,$FD,$00,$04,$F2,$78,$64,$79,$9A,$79,$DC,$79
        db      $CF,$12,$01,$08,$32,$1B,$09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A
        db      $FD,$00,$CF,$12,$01,$08,$32,$1B,$12,$01,$08,$5A,$01,$09,$01,$E9
        db      $F6,$32,$05,$09,$01,$1E,$7A,$FD,$00,$CF,$12,$01,$08,$32,$1B,$12
        db      $01,$10,$5A,$01,$09,$01,$E9,$F6,$32,$05,$09,$01,$1E,$7A,$FD,$00
        db      $CF,$12,$01,$08,$32,$1B,$12,$01,$18,$5A,$01,$09,$01,$E9,$F6,$32
        db      $05,$09,$01,$1E,$7A,$FD,$00,$00,$00,$90,$2D,$00,$14,$00,$00,$02
        db      $00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$40,$00,$00
        db      $DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$5F,$00,$EE,$FF,$00,$01
        db      $00,$00,$80,$6A,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$90,$2D
        db      $00,$CC,$FF,$00,$02,$00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00
        db      $00,$00,$C0,$00,$00,$23,$00,$E8,$03,$00,$00,$00,$00,$00,$90,$D3
        db      $FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$AE,$FF,$00,$00,$18,$FC
        db      $00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00
        db      $EF,$FF,$00,$00,$18,$FC,$00,$7E,$7A,$9E,$7A,$B3,$7A,$1B,$77,$68
        db      $69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F
        db      $72,$20,$69,$6D,$61,$67,$65,$20,$3F,$18,$77,$68,$69,$63,$68,$20
        db      $74,$77,$6F,$20,$61,$72,$65,$20,$74,$68,$65,$20,$73,$61,$6D,$65
        db      $20,$3F,$0A,$02,$02,$00,$06,$09,$0D,$08,$05,$02,$00,$81,$03,$B2
        db      $6C,$03,$C0,$67,$00,$45,$7B,$0C,$00,$89,$00,$0A,$71,$69,$00,$0A
        db      $C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00,$0A,$71,$69,$00,$0A
        db      $C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00,$0A,$01,$6B,$00,$0A
        db      $6E,$6E,$00,$0A,$B2,$6C,$40,$0A,$6E,$6E,$00,$00,$51,$7B,$04,$7B
        db      $20,$7B,$04,$7B,$20,$7B,$00,$40,$40,$00,$CF,$99,$15,$09,$01,$7E
        db      $FF,$12,$01,$16,$F7,$2C,$25,$01,$85,$7B,$4C,$01,$09,$01,$FE,$7A
        db      $09,$01,$39,$7B,$37,$8C,$F7,$2C,$1A,$01,$8D,$7B,$53,$01,$03,$1F
        db      $09,$01,$97,$FF,$09,$01,$EE,$FF,$54,$1D,$09,$01,$B2,$6C,$F2,$2C
        db      $F6,$1E,$02,$23,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15,$4F,$8B,$12
        db      $01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA
        db      $03,$EC,$7B,$CF,$1E,$09,$01,$B2,$6C,$F2,$2C,$02,$23,$F7,$15,$F3
        db      $1D,$09,$01,$42,$7B,$B4,$1C,$37,$23,$D3,$74,$E7,$15,$34,$1E,$F6
        db      $1E,$E0,$1D,$09,$01,$4E,$7B,$B4,$1C,$09,$01,$73,$00,$DF,$1B,$E9
        db      $19,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$12,$01,$28,$09,$01,$F6
        db      $FF,$61,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$36,$7C,$CF,$1E,$09
        db      $01,$B2,$6C,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$37,$23,$5F,$74,$CF
        db      $1E,$34,$1E,$12,$01,$1E,$DF,$1B,$2C,$1A,$09,$01,$D3,$7A,$D4,$24
        db      $E9,$1E,$34,$1E,$37,$23,$50,$8C,$FD,$00,$CF,$99,$15,$12,$8C,$12
        db      $01,$28,$09,$01,$F6,$FF,$61,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03
        db      $7B,$7C,$CF,$1E,$09,$01,$2A,$70,$F2,$2C,$02,$23,$F7,$15,$F3,$1D
        db      $37,$23,$5F,$74,$CF,$1E,$34,$1E,$12,$01,$1E,$DF,$1B,$2C,$1A,$09
        db      $01,$D3,$7A,$D4,$24,$E9,$1E,$34,$1E,$37,$23,$50,$8C,$FD,$00,$04
        db      $91,$7B,$D1,$7B,$1C,$7C,$61,$7C,$CF,$12,$01,$04,$32,$1B,$09,$01
        db      $E9,$F6,$32,$05,$09,$01,$A6,$7C,$FD,$00,$03,$3A,$5C,$AE,$67,$7E
        db      $58,$03,$4E,$5C,$90,$58,$AF,$7C,$02,$67,$5C,$27,$7A,$04,$B2,$5C
        db      $AE,$67,$A7,$58,$39,$7A,$02,$80,$5C,$AF,$7C,$03,$99,$5C,$BE,$58
        db      $50,$7A,$03,$B2,$5C,$AF,$7C,$67,$7A,$03,$B2,$5C,$BE,$58,$67,$7A
        db      $C1,$7C,$C8,$7C,$CF,$7C,$D4,$7C,$DD,$7C,$E2,$7C,$E9,$7C,$F0,$7C
        db      $06,$A4,$79,$04,$6F,$7B,$00,$07,$7D,$0F,$07,$00,$08,$08,$08,$00
        db      $00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20
        db      $6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$3F,$15,$77,$68
        db      $69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20
        db      $61,$73,$3F,$19,$7D,$34,$7D,$19,$7D,$34,$7D,$00,$40,$40,$00,$CF
        db      $99,$15,$09,$01,$B0,$FF,$12,$01,$17,$F7,$2C,$25,$01,$4A,$7D,$4C
        db      $01,$09,$01,$FE,$7C,$09,$01,$10,$7D,$17,$8C,$F7,$2C,$1A,$01,$52
        db      $7D,$53,$01,$03,$1F,$A8,$1E,$12,$01,$5C,$09,$01,$F3,$FF,$54,$1D
        db      $09,$01,$04,$7D,$B4,$1C,$12,$01,$02,$2F,$1F,$12,$01,$28,$DF,$1B
        db      $E9,$19,$02,$23,$F7,$15,$30,$8C,$FD,$00,$CF,$99,$15,$2F,$8B,$09
        db      $01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA
        db      $03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3
        db      $1D,$37,$23,$E0,$1D,$12,$01,$14,$DF,$1B,$2C,$1A,$09,$01,$04,$7D
        db      $B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19,$12,$01,$0F,$DF,$1B,$2C,$1A
        db      $30,$8C,$FD,$00,$CF,$99,$15,$5B,$8B,$09,$01,$C9,$FF,$12,$01,$05
        db      $41,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$09,$7E,$E9,$1E,$E2,$03
        db      $0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D
        db      $12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$30,$8C,$FD,$00,$CF
        db      $99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12
        db      $01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E,$C2,$1E
        db      $09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09
        db      $01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$30,$8C
        db      $FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32
        db      $1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7
        db      $6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29
        db      $68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F
        db      $29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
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
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
