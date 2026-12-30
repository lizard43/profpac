; Professor Pac-Man question ROM PPQ6
; CPU address $4000-$7FFF when selected through port $F3
; Hand placement memory and figure series memory.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ6_HAND_MEMORY_ACTIONS                     equ     $62F4
PPQ6_FIGURE_MEMORY_ACTIONS                   equ     $761E


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
FIGURE_MEMORY_SETUP_THREAD_1:
        rst     $08
        dw      XT_LITbyte
        db      $0C
        dw      XT_LIT
        dw      $8276
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_THREAD_2:
        rst     $08
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $00AA
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_THREAD_3:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_STATE_1:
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
        dw      FIGURE_MEMORY_SETUP_THREAD_2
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
        dw      FIGURE_MEMORY_SETUP_THREAD_2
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_3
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
        dw      FIGURE_MEMORY_SETUP_THREAD_3
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_STATE_2:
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
        dw      FIGURE_MEMORY_SETUP_THREAD_2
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
        dw      FIGURE_MEMORY_SETUP_THREAD_2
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_1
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
        dw      FIGURE_MEMORY_SETUP_THREAD_3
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
        dw      FIGURE_MEMORY_SETUP_THREAD_3
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LIT
        dw      $F2FF
        dw      XT_BONE
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_THREAD_4:
        rst     $08
        dw      FIGURE_MEMORY_SETUP_STATE_1
        dw      FIGURE_MEMORY_SETUP_STATE_2
        dw      XT_RETURN

; Complete byte-identical image record: PPQ2:$4002 (PICTURE_COUNT_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_429C:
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
REPLICATED_IMAGE_429C_END:
; Complete byte-identical image record: PPQ2:$40A2 (PPQ2_SHARED_IMG_01).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_433C:
        db      $05,$0C,$03,$1A    ; X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00,$3F,$F8,$00,$3F,$F9,$00,$3F,$F9,$00,$3F,$F9,$00,$3F
        db      $F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9
        db      $40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40
        db      $3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F,$F9,$40,$3F
        db      $F9,$40,$3F,$F9,$40,$0A,$A9,$40,$01,$55,$40,$01,$55,$40
REPLICATED_IMAGE_433C_END:
; Complete byte-identical image record: PPQ2:$40F4 (PPQ2_SHARED_IMG_02).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_438E:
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
REPLICATED_IMAGE_438E_END:
; Complete byte-identical image record: PPQ2:$4194 (PPQ2_SHARED_IMG_03).
; Four-byte geometry and packed raster; local action ownership remains a separate reference.
REPLICATED_IMAGE_442E:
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
REPLICATED_IMAGE_442E_END:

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


FIGURE_MEMORY_DIST_THREAD_1:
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
        dw      XT_LIT
        dw      $0066
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LITbyte
        db      $38
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $07
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      $FFFF
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $18
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_1
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $03
        dw      XT_LIT
        dw      $FFFE
        dw      XT_LITbyte
        db      $20
        dw      XT_LIT
        dw      QUESTION_BANK_BASE
        dw      XT_LIT
        dw      $FFE4
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_1
        dw      XT_LITbyte
        db      $10
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $04
        dw      XT_0
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $FFF2
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_LITbyte
        db      $07
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $28
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
FIGURE_MEMORY_DIST_THREAD_2:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_LITbyte
        db      $1F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_LIT
        dw      $0068
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_LITbyte
        db      $20
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LIT
        dw      $0088
        dw      XT_LITbyte
        db      $50
        dw      XT_LIT
        dw      $0064
        dw      XT_SOUND_WRITE_REGISTER_TRIO_05_07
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
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_LITbyte
        db      $1F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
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
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

FIGURE_MEMORY_DIST_THREAD_3:
        rst     $08
        dw      FIGURE_MEMORY_DIST_THREAD_1
        dw      FIGURE_MEMORY_DIST_THREAD_2
        dw      XT_RETURN

SHARED_ANIMATION_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK,CFG0_XT_SET_OBJECT_PAIR_FROM_TASK_OFFSET,XT_SET_OBJECT_MODE_2
        dw      FIGURE_MEMORY_DIST_THREAD_3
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

        db      $18,$1F,$0C,$3F,$00
        db      $00,$00,$00,$00,$03,$FC,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0F,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$FF,$C0,$FF
        db      $00,$00,$00,$00,$00,$00,$03,$F0,$3F,$FF,$C3,$FF,$C0,$00,$00,$00
        db      $00,$00,$0F,$FC,$3F,$FF,$CF,$FF,$C0,$00,$00,$00,$00,$00,$0F,$FF
        db      $3F,$FF,$CF,$FF,$F0,$00,$00,$00,$00,$00,$3F,$FF,$3F,$FF,$CF,$FF
        db      $F0,$00,$00,$00,$00,$00,$3F,$FF,$3F,$FF,$CF,$FF,$F0,$00,$00,$00
        db      $00,$00,$3F,$FF,$3F,$FF,$CF,$FF,$F0,$00,$00,$00,$00,$00,$3F,$FF
        db      $3F,$FF,$CF,$FF,$F0,$00,$00,$00,$00,$00,$3F,$FF,$1F,$FF,$4F,$FF
        db      $F0,$00,$00,$00,$00,$00,$3F,$FF,$30,$00,$CF,$FF,$F0,$00,$00,$00
        db      $00,$00,$7F,$FD,$1F,$FF,$47,$FF,$D0,$0F,$C0,$00,$00,$00,$40,$03
        db      $3F,$FF,$CC,$00,$30,$7F,$F0,$00,$00,$00,$7F,$FD,$3F,$FF,$C7,$FF
        db      $D0,$FF,$F0,$00,$00,$00,$FF,$FF,$3F,$FF,$CF,$FF,$F0,$FF,$F0,$00
        db      $00,$00,$FF,$FF,$3F,$FF,$CF,$FF,$F0,$FF,$F0,$00,$00,$00,$FF,$FF
        db      $3F,$FF,$CF,$FF,$F0,$FF,$F0,$00,$00,$00,$FF,$FF,$1F,$FF,$4F,$FF
        db      $F0,$FF,$F0,$00,$00,$00,$FF,$FF,$30,$00,$CF,$FF,$F0,$FF,$D0,$00
        db      $00,$00,$FF,$FF,$1F,$FF,$47,$FF,$D0,$40,$30,$00,$00,$00,$7F,$FD
        db      $3F,$FF,$CC,$00,$31,$FF,$D0,$00,$00,$00,$C0,$03,$3F,$FF,$C7,$FF
        db      $D0,$FF,$F0,$00,$00,$00,$7F,$FD,$3F,$FF,$CF,$FF,$F0,$FF,$F0,$00
        db      $00,$00,$FF,$FF,$3F,$FF,$CF,$FF,$F0,$FF,$F0,$00,$00,$00,$FF,$FF
        db      $3F,$FF,$CF,$FF,$F0,$FF,$F0,$00,$00,$00,$FF,$FF,$3F,$FF,$CF,$FF
        db      $F1,$FF,$D0,$00,$00,$00,$FF,$FF,$3F,$FF,$CF,$FF,$F0,$40,$30,$00
        db      $00,$00,$FF,$FF,$0F,$FF,$0F,$FF,$F1,$FF,$C0,$00,$00,$00,$FF,$FF
        db      $00,$30,$03,$FF,$D3,$FF,$F0,$00,$FC,$00,$3F,$FC,$7D,$DF,$50,$33
        db      $03,$FF,$F0,$03,$FF,$00,$C0,$03,$3F,$FF,$FD,$5D,$D3,$FF,$F0,$03
        db      $FF,$C0,$37,$77,$FF,$FF,$FF,$FF,$F3,$FF,$F0,$03,$FF,$C0,$FF,$FF
        db      $CF,$FF,$FF,$FF,$FC,$FF,$F0,$03,$FF,$F3,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$0F,$C0,$03,$FF,$F3,$FF,$FF,$CF,$FF,$FF,$3F,$FF,$DC,$C0,$03
        db      $FF,$F3,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$40,$0F,$FF,$F3,$FF,$FF
        db      $F3,$FF,$FF,$3F,$FF,$FF,$D0,$0F,$FF,$F3,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$F0,$3F,$FF,$F3,$FF,$FF,$FF,$3F,$FF,$3F,$FF,$FF,$C0,$FF
        db      $FF,$C3,$FF,$FF,$FF,$F3,$FF,$CF,$FF,$FF,$D0,$FF,$F0,$03,$FF,$FF
        db      $FF,$F3,$F3,$0F,$FF,$FF,$10,$FF,$FF,$C0,$FF,$FF,$C0,$0C,$33,$03
        db      $FF,$FC,$40,$FF,$FF,$F0,$00,$30,$1D,$DD,$F0,$FD,$44,$4F,$30,$3F
        db      $FF,$FD,$0F,$CC,$C0,$0F,$FF,$3F,$FF,$FF,$C0,$3F,$FF,$F3,$F0,$FF
        db      $FF,$C3,$FF,$C3,$FF,$FF,$F0,$0F,$FF,$CF,$FF,$3F,$FF,$FC,$FF,$FF
        db      $0F,$FF,$F0,$0F,$FF,$3F,$FF,$CF,$FF,$FF,$3F,$FF,$F3,$FF,$F0,$0F
        db      $FF,$FF,$FF,$FF,$FF,$FF,$3F,$FF,$FC,$3F,$F0,$0F,$FF,$3F,$FF,$FF
        db      $FF,$FF,$3F,$FF,$FF,$FF,$F0,$0F,$FF,$3F,$FF,$FF,$FF,$FF,$CF,$FF
        db      $FF,$FF,$F0,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$CF,$FF,$FF,$FF,$F0,$0F
        db      $FF,$FF,$FF,$FF,$FF,$FF,$F3,$FF,$FF,$FF,$F0,$03,$FF,$FF,$FF,$FF
        db      $FF,$FF,$F3,$FF,$FF,$FF,$F0,$03,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$FF
        db      $FF,$FF,$F0,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FF,$FF,$CF,$FF,$FF,$FF,$C0,$00,$03,$FF,$FF,$FF
        db      $FF,$FF,$CF,$FF,$FF,$FF,$C0,$00,$00,$3F,$FF,$FF,$FF,$FF,$CF,$FF
        db      $FF,$FF,$C0,$00,$00,$0F,$FF,$FF,$FF,$FF,$0F,$FF,$FF,$FF,$00,$00
        db      $00,$03,$FF,$FF,$FF,$FF,$3F,$3F,$FF,$FF,$00,$00,$00,$00,$3F,$FF
        db      $FF,$FC,$CC,$FF,$FF,$FC,$00,$00,$00,$00,$03,$FF,$FF,$F3,$C3,$FF
        db      $FF,$C0,$00,$1C,$20,$0E,$41,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $3F,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$C0
        db      $00,$00,$00,$00,$00,$00,$00,$3F,$C0,$00,$00,$00,$FF,$F0,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$F0,$00,$00,$00,$FF,$F0,$00,$00,$00,$00
        db      $00,$00,$00,$FF,$FC,$00,$00,$03,$FF,$FC,$00,$00,$00,$00,$00,$00
        db      $00,$FF,$FF,$C0,$00,$03,$FF,$FC,$00,$00,$00,$00,$00,$00,$00,$FF
        db      $FF,$FF,$00,$03,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF
        db      $00,$00,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$3F,$FF,$FF,$C0,$00
        db      $FF,$FF,$00,$00,$00,$00,$00,$00,$00,$3F,$FF,$CF,$F0,$00,$FF,$FF
        db      $00,$00,$00,$00,$00,$00,$00,$0F,$FF,$FF,$F0,$00,$3F,$FF,$C0,$00
        db      $00,$00,$00,$00,$00,$00,$FC,$3F,$FC,$00,$00,$0F,$C0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$FF,$FC,$00,$3F,$FF,$C0,$3F,$C0,$00,$00,$00
        db      $00,$00,$0F,$FF,$FF,$00,$FF,$FF,$C0,$FF,$F0,$00,$00,$00,$00,$00
        db      $0F,$FF,$FF,$C0,$FF,$FF,$03,$FF,$F0,$00,$00,$00,$00,$00,$03,$FF
        db      $FF,$C0,$FF,$FF,$03,$FF,$C0,$00,$00,$00,$00,$00,$03,$FF,$FF,$C0
        db      $FF,$FF,$0F,$FF,$C0,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$FF,$FF
        db      $0F,$FF,$C0,$00,$00,$00,$00,$00,$00,$3F,$FF,$F0,$FF,$FF,$3F,$FF
        db      $00,$00,$00,$00,$0F,$FC,$00,$00,$0F,$F0,$3F,$FC,$3F,$FF,$00,$00
        db      $03,$FF,$FF,$FF,$00,$0F,$FF,$F0,$00,$C0,$3F,$FF,$00,$00,$0F,$FF
        db      $FF,$FF,$C0,$3F,$FF,$F3,$FF,$FC,$00,$3F,$00,$00,$3F,$FF,$FF,$FF
        db      $FC,$3F,$FF,$F3,$FF,$FC,$FF,$FC,$00,$00,$17,$FF,$FF,$FF,$FF,$3F
        db      $FF,$CF,$FF,$F3,$FF,$FC,$00,$00,$A9,$FF,$FF,$CF,$FF,$3F,$FF,$CF
        db      $FF,$F3,$FF,$F0,$00,$02,$A9,$FC,$FF,$CF,$FF,$3F,$FF,$CF,$FF,$CF
        db      $FF,$F0,$00,$2A,$A7,$FC,$FF,$CF,$FC,$3F,$FF,$0F,$FF,$CF,$FF,$F0
        db      $00,$00,$1F,$FC,$FF,$3F,$FC,$0F,$FF,$3F,$FF,$CF,$FF,$F0,$00,$FF
        db      $FF,$F0,$F0,$FF,$FC,$D0,$30,$3F,$FF,$03,$FF,$F0,$00,$3F,$FF,$C0
        db      $00,$FF,$F3,$FF,$C3,$0F,$FC,$3C,$03,$F0,$00,$0F,$FC,$00,$00,$3C
        db      $0F,$FF,$3F,$F3,$FC,$FF,$FF,$C0,$00,$00,$00,$00,$00,$03,$FF,$FF
        db      $FF,$FC,$00,$FF,$FF,$C0,$00,$3F,$F0,$00,$00,$0F,$FF,$FF,$FF,$FC
        db      $C3,$FF,$FF,$C0,$00,$FF,$FF,$00,$00,$0F,$FF,$FC,$FF,$CF,$C3,$FF
        db      $FF,$C0,$00,$FF,$FF,$00,$00,$0F,$FF,$FC,$FF,$3F,$F3,$FF,$FF,$00
        db      $00,$FF,$FF,$C0,$00,$0F,$FF,$FC,$3C,$FF,$FC,$3F,$FF,$00,$00,$3F
        db      $FF,$C0,$00,$03,$FF,$FC,$FF,$FF,$FF,$0F,$FF,$00,$00,$3F,$FF,$F0
        db      $00,$03,$FF,$F4,$F3,$FF,$FF,$F0,$FF,$00,$00,$3F,$FF,$F0,$00,$00
        db      $FC,$0C,$33,$FF,$FF,$FF,$FF,$00,$00,$3F,$FF,$F0,$00,$00,$00,$77
        db      $33,$FF,$FF,$FF,$FF,$00,$00,$3F,$FF,$F0,$00,$00,$1D,$FD,$03,$FF
        db      $FF,$FF,$FC,$00,$00,$3F,$FF,$C0,$00,$3F,$3F,$FF,$43,$FF,$FF,$FF
        db      $FC,$00,$00,$3F,$FF,$CF,$03,$FF,$0D,$FF,$D3,$FF,$FF,$FF,$FC,$00
        db      $00,$FF,$FF,$3F,$CF,$FF,$CF,$7F,$C3,$FF,$FF,$FF,$FC,$00,$00,$FF
        db      $FC,$FF,$CF,$FF,$FC,$FF,$0F,$FF,$FF,$FF,$FC,$00,$00,$FF,$33,$FF
        db      $3F,$FF,$FF,$34,$FF,$FF,$FF,$FF,$FC,$00,$00,$3F,$FF,$FC,$3F,$FF
        db      $FF,$01,$FF,$FF,$FF,$FF,$FC,$00,$00,$3F,$FF,$FC,$FF,$FF,$FF,$C7
        db      $FF,$FF,$FF,$FF,$FC,$00,$00,$3F,$FF,$F3,$FF,$FF,$FF,$CF,$FF,$FF
        db      $FF,$FF,$FC,$00,$00,$0F,$FF,$F3,$FF,$FF,$FC,$3F,$FF,$FF,$FF,$FF
        db      $FC,$00,$00,$03,$FF,$CF,$FF,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$F0,$00
        db      $00,$00,$FF,$CF,$FF,$FF,$F3,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00
        db      $FF,$CF,$FF,$FF,$F7,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$3F,$FF
        db      $FF,$FF,$CF,$FF,$FF,$FF,$FF,$FF,$C0,$00,$00,$00,$0F,$FF,$FF,$FF
        db      $DF,$FF,$FF,$FF,$FF,$FF,$C0,$00,$00,$00,$03,$FF,$FF,$FF,$DF,$FF
        db      $FF,$FF,$FF,$FF,$00,$00,$00,$00,$03,$FF,$FF,$FF,$3F,$FF,$FF,$FF
        db      $FF,$FC,$00,$00,$00,$00,$00,$FF,$FF,$FF,$3F,$FF,$FF,$FF,$FF,$FC
        db      $00,$00,$00,$00,$00,$3F,$FF,$FF,$7F,$FF,$FF,$FF,$FF,$FC,$00,$00
        db      $00,$00,$00,$0F,$FF,$FF,$5F,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00
        db      $00,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00
        db      $3F,$FF,$0F,$FF,$FF,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$03,$FF
        db      $FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$FF
        db      $FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FC
        db      $00,$00,$00,$00,$00,$18,$20,$0C,$40,$00,$00,$00,$00,$00,$02,$80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1A,$A4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$1A,$A7,$00,$A8,$00,$00,$00,$00,$00,$00
        db      $0F,$C0,$DA,$A7,$06,$AB,$00,$00,$00,$00,$00,$00,$3A,$B0,$DA,$A7
        db      $36,$A9,$C0,$00,$00,$00,$00,$00,$DA,$9C,$DA,$A7,$36,$A9,$C0,$00
        db      $00,$00,$00,$00,$DA,$9C,$F0,$0F,$36,$A9,$C0,$00,$00,$00,$00,$00
        db      $DA,$9C,$FF,$FF,$36,$A9,$C0,$00,$00,$00,$00,$00,$F0,$3C,$FF,$FF
        db      $3C,$03,$C0,$00,$00,$00,$00,$00,$FF,$FC,$FF,$FF,$3F,$FF,$C0,$00
        db      $00,$00,$00,$00,$FF,$FC,$75,$7D,$3F,$FF,$C0,$00,$00,$00,$00,$00
        db      $FF,$FC,$7F,$FF,$3F,$77,$C0,$00,$00,$00,$00,$01,$F7,$D4,$75,$5D
        db      $1F,$FF,$40,$0A,$00,$00,$00,$01,$7F,$DC,$FF,$FF,$3D,$57,$C0,$6A
        db      $C0,$00,$00,$01,$D7,$74,$FF,$FF,$1F,$FF,$43,$6A,$C0,$00,$00,$01
        db      $FF,$FC,$FF,$FF,$3F,$FF,$C3,$6A,$C0,$00,$00,$03,$FF,$FC,$FF,$FF
        db      $3F,$FF,$C3,$C0,$C0,$00,$00,$03,$FF,$FC,$FF,$FF,$3F,$FF,$C3,$FF
        db      $C0,$00,$00,$03,$FF,$FC,$F5,$DF,$3F,$FF,$C3,$FF,$C0,$00,$00,$03
        db      $FF,$FC,$DF,$F7,$1D,$D7,$C3,$57,$C0,$00,$00,$03,$5F,$DC,$5F,$7D
        db      $1F,$FD,$41,$7F,$C0,$00,$00,$01,$FF,$F4,$DF,$F7,$3F,$5F,$43,$57
        db      $40,$00,$00,$03,$DC,$5C,$F7,$77,$17,$FD,$43,$FF,$C0,$00,$00,$01
        db      $FF,$F4,$FF,$FF,$3D,$57,$C3,$FF,$C0,$00,$00,$03,$F5,$7C,$FF,$FF
        db      $3F,$FF,$C3,$FF,$C0,$00,$00,$03,$FF,$FC,$FF,$FF,$3F,$FF,$C3,$FF
        db      $C0,$00,$00,$03,$FF,$FC,$FF,$FF,$3F,$FF,$C1,$F5,$C0,$00,$00,$03
        db      $FF,$FC,$FF,$FF,$3F,$FF,$C3,$7F,$C0,$00,$00,$03,$FF,$FC,$FF,$FC
        db      $0F,$FF,$C7,$5D,$40,$00,$00,$03,$FF,$F0,$0F,$F3,$F3,$FF,$CF,$FF
        db      $C0,$03,$F0,$03,$FF,$CF,$FF,$FF,$FF,$FD,$0F,$FF,$C0,$0A,$9C,$01
        db      $FF,$FF,$FF,$DD,$FF,$DF,$CF,$FF,$C0,$0A,$9F,$03,$FF,$77,$FF,$FD
        db      $FF,$F7,$F1,$FF,$C0,$0A,$9F,$03,$FF,$FD,$FF,$FD,$FF,$FD,$FF,$5F
        db      $40,$0A,$9F,$CF,$FF,$75,$FF,$FD,$FF,$FD,$FF,$FF,$40,$0A,$9F,$CF
        db      $FF,$FD,$FF,$75,$FF,$F7,$FF,$F7,$40,$05,$7F,$CF,$FF,$FD,$7F,$DF
        db      $FD,$F7,$FF,$F7,$C0,$3F,$FF,$CF,$FF,$F7,$FF,$DF,$FF,$5F,$FF,$D7
        db      $C0,$3F,$FF,$CF,$FF,$D7,$FF,$FF,$FF,$FF,$FF,$DF,$40,$5F,$FF,$CF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FD,$DF,$C0,$F7,$FF,$0F,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$7F,$40,$5F,$F5,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $C0,$FF,$FF,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$40,$5F,$FF,$3F
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$FF,$FF,$3F,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$C0,$7F,$FF,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $C0,$FF,$FF,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$40,$FF,$FC,$3F
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$FF,$F3,$3F,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$40,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $C0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$40,$3F,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$3F,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$FF,$40,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
        db      $00,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$03,$FF,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$F4,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0
        db      $00,$00,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C0,$00,$00,$00,$FF
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$40,$00,$00,$00,$3F,$FF,$FF,$FF,$FF
        db      $FF,$FF,$FF,$00,$00,$00,$00,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$00
        db      $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$D0,$00,$00,$00,$00,$00
        db      $3F,$FF,$FF,$FF,$FF,$FF,$C0,$00,$00,$20,$20,$0E,$3F,$00,$00,$00
        db      $3F,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FC
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF
        db      $F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$F0,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$03,$FF,$FF,$F0,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$03,$FF,$03,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$03,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $FF,$FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$FF,$FF
        db      $C0,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$0F,$FF,$FF,$C0,$00
        db      $03,$FF,$0F,$00,$00,$00,$00,$00,$00,$3F,$FF,$FF,$C0,$CF,$0F,$FF
        db      $CF,$FC,$00,$00,$00,$00,$00,$FF,$FF,$FF,$C3,$FF,$CF,$FF,$CF,$FF
        db      $F0,$00,$00,$00,$00,$FF,$FF,$FF,$C3,$FF,$C3,$FF,$CF,$FF,$FC,$00
        db      $00,$00,$03,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$CF,$FF,$FF,$00,$00,$00
        db      $03,$FF,$FF,$FF,$C3,$FF,$F3,$FF,$3F,$FF,$FF,$C0,$00,$00,$0F,$FF
        db      $FF,$FF,$C3,$FF,$F3,$FF,$3F,$F0,$FF,$FC,$00,$00,$0F,$FF,$FF,$FF
        db      $01,$FF,$F4,$FF,$3F,$0F,$FF,$FF,$00,$00,$0F,$FF,$F0,$00,$FF,$FF
        db      $F0,$FF,$3F,$3F,$FF,$FD,$C0,$00,$3F,$FF,$FF,$F3,$FC,$FF,$FC,$FF
        db      $0C,$3F,$FF,$FF,$C0,$00,$3F,$FF,$FF,$FC,$FF,$3F,$F0,$7C,$00,$FF
        db      $FF,$FF,$C0,$00,$FF,$FF,$FF,$FF,$3F,$CF,$00,$00,$00,$FF,$FF,$F7
        db      $C0,$00,$FF,$FF,$FF,$FF,$0F,$F0,$3F,$FF,$FF,$FF,$FF,$FF,$C0,$03
        db      $FF,$FF,$FF,$FF,$CF,$C0,$C0,$0F,$FF,$FF,$FF,$FF,$C0,$0F,$FF,$FF
        db      $FF,$FF,$F3,$C0,$EA,$A3,$FF,$F7,$FF,$FF,$00,$3F,$FF,$FF,$FF,$FF
        db      $F3,$C0,$EA,$A3,$FF,$F5,$FF,$F0,$3C,$FC,$FF,$FF,$FF,$FF,$FC,$F0
        db      $EA,$A3,$FF,$FD,$FF,$C0,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$F0,$EA,$A3
        db      $FF,$F7,$FC,$03,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$F0,$EA,$8F,$FF,$FF
        db      $00,$3D,$FF,$FC,$FF,$FF,$FF,$FF,$FF,$C0,$3F,$FF,$FF,$F0,$0F,$FF
        db      $FF,$FC,$3F,$FF,$FF,$FF,$FF,$CC,$00,$00,$00,$03,$FF,$FF,$7F,$FC
        db      $3F,$FF,$FF,$FF,$FF,$C3,$03,$FF,$FF,$FF,$FF,$7F,$7F,$FF,$0F,$FF
        db      $FF,$FF,$FF,$0C,$A8,$0F,$FF,$FF,$FF,$FF,$7C,$FF,$C3,$FF,$FF,$FF
        db      $FF,$0F,$AA,$8F,$FF,$FF,$FF,$FF,$70,$FF,$00,$FF,$FF,$FF,$F0,$0E
        db      $AA,$8F,$D7,$FF,$FF,$FD,$C0,$FC,$33,$FF,$FF,$FF,$0D,$0F,$AA,$8F
        db      $D7,$FF,$FF,$FD,$00,$FF,$FF,$FF,$FF,$C3,$07,$43,$E8,$3F,$F7,$FF
        db      $FF,$F0,$00,$FF,$FF,$FF,$C3,$1D,$FC,$00,$0F,$FF,$F7,$FF,$F0,$03
        db      $00,$FF,$CF,$FF,$FF,$FD,$3C,$FF,$F0,$00,$00,$00,$00,$FF,$00,$FF
        db      $F3,$FF,$FF,$FF,$F3,$00,$0F,$FF,$FF,$FF,$FF,$FF,$00,$F0,$F3,$FF
        db      $FF,$FF,$C3,$AA,$A3,$FF,$FF,$FF,$FF,$FF,$00,$FF,$C3,$FF,$FF,$FF
        db      $F3,$AA,$A8,$FF,$FF,$FF,$F7,$FC,$00,$FF,$F3,$FF,$FF,$FF,$F3,$AA
        db      $A8,$FF,$FF,$FF,$F7,$FC,$00,$FF,$F3,$FF,$FF,$FF,$F3,$AA,$83,$FD
        db      $7F,$FF,$F7,$F0,$00,$FF,$F3,$FF,$FF,$FF,$F0,$FF,$FF,$FD,$FF,$FF
        db      $F3,$C0,$00,$3F,$F3,$FF,$FF,$FF,$FC,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0F,$FC,$FF,$FF,$FF,$FF,$C3,$FF,$FF,$FF,$FF,$FF,$00,$00,$0F
        db      $FC,$3F,$FF,$FF,$FF,$CC,$03,$F5,$CF,$FF,$DF,$C0,$00,$0F,$FF,$3F
        db      $FF,$FF,$FF,$0E,$A8,$FD,$FF,$FF,$DF,$C0,$00,$03,$F0,$0F,$FF,$FF
        db      $FF,$CE,$A8,$F7,$FF,$FF,$7F,$00,$00,$00,$FD,$C3,$FF,$FF,$FF,$CE
        db      $A3,$F7,$7F,$FF,$5C,$00,$00,$00,$FD,$F0,$FF,$FF,$FF,$F3,$FF,$FF
        db      $7F,$FF,$C0,$00,$00,$00,$3F,$C0,$3F,$FF,$FF,$FC,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$03,$FF,$FF,$FF,$CF,$FF,$03,$00,$00,$00
        db      $00,$00,$00,$00,$00,$3F,$FF,$FF,$C3,$FF,$CC,$00,$00,$00,$00,$2E
        db      $00,$2E,$00,$31,$00,$31,$00,$34,$00,$34,$00,$31,$00,$31,$00,$01
        db      $5A,$01,$5A,$01,$5A,$01,$5A,$01,$5A,$01,$5A,$01,$5A,$01,$5A,$01
        db      $5A,$01,$5A,$01,$5A,$01,$5A,$04,$0F,$FF,$11,$5A,$19,$5A,$21,$5A
        db      $30,$02,$0F,$FF,$11,$5A,$19,$5A,$21,$5A,$27,$02,$0F,$FF,$11,$5A
        db      $19,$5A,$21,$5A,$20

HAND_MEMORY_DIST_THREAD_1:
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

HAND_MEMORY_DIST_THREAD_2:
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

HAND_MEMORY_DIST_THREAD_3:
        rst     $08
        dw      HAND_MEMORY_DIST_THREAD_2
        dw      HAND_MEMORY_DIST_THREAD_1
        dw      XT_RETURN

        db      $00,$00,$90,$9C,$FF,$00
        db      $00,$00,$00,$00,$00,$00,$90,$9C,$FF,$D8,$FF,$00,$00,$00,$00,$00
        db      $90,$9C,$FF,$B0,$FF,$00,$00,$00,$BC,$5A,$C6,$5A,$D0,$5A,$0D,$00
        db      $00,$0F,$0F,$0D,$0D,$06,$06,$07,$02,$02,$0E,$08,$05,$09,$04,$03
        db      $09,$03,$00,$0F,$0A,$07,$0D,$05,$01,$07,$03,$00,$0F,$0E,$07,$0E
        db      $09,$01,$E0,$5A,$E9,$5A,$F2,$5A,$FB,$5A,$02,$00,$89,$40,$28,$FD
        db      $4C,$40,$6E,$F5,$4F,$00,$00,$0F,$5B,$02,$00,$81,$28,$FD,$4C,$64
        db      $8B,$56,$00,$1E,$5B,$83,$FF,$C1,$FF,$00,$00,$3F,$00,$7D,$00,$29
        db      $73,$74,$75,$64,$79,$20,$74,$68,$65,$73,$65,$20,$61,$6E,$64,$20
        db      $72,$65,$6D,$65,$6D,$62,$65,$72,$20,$74,$68,$65,$69,$72,$20,$70
        db      $6C,$61,$63,$65,$6D,$65,$6E,$74,$20,$1B,$77,$68,$69,$63,$68,$20
        db      $68,$61,$6E,$64,$73,$20,$77,$65,$72,$65,$20,$6C,$65,$66,$74,$20
        db      $68,$61,$6E,$64,$73,$1C,$77,$68,$69,$63,$68,$20,$68,$61,$6E,$64
        db      $73,$20,$77,$65,$72,$65,$20,$72,$69,$67,$68,$74,$20,$68,$61,$6E
        db      $64,$73,$0D,$6E,$6F,$6E,$65,$20,$6F,$66,$20,$74,$68,$65,$6D,$20
        db      $04,$61,$6E,$64,$20,$02,$2C,$20,$04,$61,$6C,$6C,$20,$01,$20,$02
        db      $31,$20,$02,$32,$20,$02,$33,$20,$02,$34,$20,$02,$35,$20,$B1,$5B
        db      $B4,$5B,$B7,$5B,$BA,$5B,$BD,$5B,$FD,$4C,$FD,$4C,$FD,$4C,$FD,$4C
        db      $FD,$4C,$87,$53,$87,$53,$FD,$4C,$87,$53,$87,$53,$FD,$4C,$FD,$4C
        db      $87,$53,$FD,$4C,$FD,$4C,$87,$53,$FD,$4C,$87,$53,$FD,$4C,$87,$53
        db      $FD,$4C,$87,$53,$FD,$4C,$87,$53,$FD,$4C,$CA,$5B,$CA,$5B,$D4,$5B
        db      $D4,$5B,$DE,$5B,$DE,$5B,$E8,$5B,$F2,$5B,$CA,$5B,$CA,$5B,$D4,$5B
        db      $D4,$5B,$DE,$5B,$DE,$5B,$E8,$5B,$F2,$5B,$AA,$5B,$B1,$5B,$B7,$5B
        db      $B1,$5B,$B1,$5B,$B4,$5B,$B1,$5B,$B1,$5B,$B1,$5B,$BA,$5B,$B1,$5B
        db      $B4,$5B,$B4,$5B,$B1,$5B,$BD,$5B,$B1,$5B,$AF,$5B,$A2,$5B,$A7,$5B
        db      $A2,$5B,$A2,$5B,$AF,$5B,$A7,$5B,$A7,$5B,$A7,$5B,$AF,$5B,$A7,$5B
        db      $A7,$5B,$A7,$5B,$A2,$5B,$AF,$5B,$A7,$5B,$AF,$5B,$B7,$5B,$BA,$5B
        db      $BD,$5B,$BD,$5B,$AF,$5B,$B7,$5B,$B4,$5B,$BA,$5B,$AF,$5B,$B7,$5B
        db      $B7,$5B,$B7,$5B,$B4,$5B,$AF,$5B,$B7,$5B,$AF,$5B,$AF,$5B,$A2,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$A7,$5B,$A2,$5B,$A2,$5B,$AF,$5B,$A7,$5B
        db      $A2,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$BD,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$BA,$5B,$BD,$5B,$BD,$5B,$AF,$5B,$BA,$5B
        db      $BA,$5B,$BA,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$94,$5B,$B4,$5B,$B1,$5B
        db      $B4,$5B,$B4,$5B,$B1,$5B,$B4,$5B,$B7,$5B,$B4,$5B,$B1,$5B,$B4,$5B
        db      $B1,$5B,$B1,$5B,$B7,$5B,$B1,$5B,$B4,$5B,$AF,$5B,$A7,$5B,$A7,$5B
        db      $A7,$5B,$A7,$5B,$A7,$5B,$AF,$5B,$A2,$5B,$A2,$5B,$A7,$5B,$AF,$5B
        db      $A2,$5B,$A2,$5B,$A7,$5B,$A7,$5B,$A2,$5B,$AF,$5B,$BA,$5B,$B4,$5B
        db      $B7,$5B,$B7,$5B,$B7,$5B,$AF,$5B,$BA,$5B,$B7,$5B,$B4,$5B,$AF,$5B
        db      $BD,$5B,$BD,$5B,$BA,$5B,$B4,$5B,$BA,$5B,$AF,$5B,$A2,$5B,$AF,$5B
        db      $A2,$5B,$A2,$5B,$A7,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A7,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$A2,$5B,$A7,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B
        db      $BA,$5B,$BA,$5B,$BA,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$B7,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$BD,$5B,$B7,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$BA,$5B,$AF,$5B,$B1,$5B,$B1,$5B,$BA,$5B
        db      $BA,$5B,$B1,$5B,$B1,$5B,$B4,$5B,$B4,$5B,$B1,$5B,$B1,$5B,$B4,$5B
        db      $B7,$5B,$B4,$5B,$B1,$5B,$94,$5B,$B1,$5B,$AF,$5B,$A2,$5B,$A2,$5B
        db      $A2,$5B,$A7,$5B,$A7,$5B,$A2,$5B,$A2,$5B,$A7,$5B,$A2,$5B,$A7,$5B
        db      $A2,$5B,$A7,$5B,$A7,$5B,$AF,$5B,$A7,$5B,$AF,$5B,$B4,$5B,$BD,$5B
        db      $BD,$5B,$B7,$5B,$BA,$5B,$BA,$5B,$BD,$5B,$B4,$5B,$BA,$5B,$B7,$5B
        db      $BD,$5B,$B7,$5B,$B4,$5B,$AF,$5B,$B7,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$A2,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$A7,$5B
        db      $AF,$5B,$A7,$5B,$A7,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$BD,$5B,$BD,$5B,$AF,$5B,$AF,$5B,$B7,$5B,$AF,$5B,$BA,$5B
        db      $AF,$5B,$BA,$5B,$BA,$5B,$AF,$5B,$BA,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B
        db      $AF,$5B,$A2,$5B,$A2,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B
        db      $AF,$5B,$BD,$5B,$BD,$5B,$AF,$5B,$AF,$5B,$B4,$5B,$BA,$5B,$B7,$5B
        db      $B1,$5B,$B4,$5B,$B4,$5B,$B7,$5B,$B1,$5B,$B7,$5B,$B4,$5B,$B4,$5B
        db      $B1,$5B,$B1,$5B,$B4,$5B,$AA,$5B,$B4,$5B,$A7,$5B,$A2,$5B,$AF,$5B
        db      $A2,$5B,$A2,$5B,$A2,$5B,$A7,$5B,$A2,$5B,$A7,$5B,$A7,$5B,$A2,$5B
        db      $A2,$5B,$A2,$5B,$A2,$5B,$AF,$5B,$A7,$5B,$B7,$5B,$BD,$5B,$AF,$5B
        db      $B4,$5B,$BA,$5B,$B7,$5B,$BA,$5B,$BD,$5B,$BA,$5B,$B7,$5B,$BD,$5B
        db      $BA,$5B,$B4,$5B,$BA,$5B,$AF,$5B,$BA,$5B,$A7,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B,$A2,$5B,$A7,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$BA,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B,$BD,$5B,$BA,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$A2,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$A2,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$BD,$5B,$AF,$5B
        db      $AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$AF,$5B,$5B,$5B,$77,$5B,$1C,$5C
        db      $FC,$5C,$3C,$5C,$1C,$5D,$5C,$5C,$3C,$5D,$7C,$5C,$5C,$5D,$9C,$5C
        db      $7C,$5D,$BC,$5C,$9C,$5D,$DC,$5C,$BC,$5D,$DC,$5D,$DC,$5D,$FC,$5D
        db      $FC,$5D,$1C,$5E,$1C,$5E,$3C,$5E,$3C,$5E,$5C,$5E,$5C,$5E,$7C,$5E
        db      $7C,$5E,$9C,$5E,$9C,$5E,$BC,$5E,$BC,$5E,$DC,$5E,$DC,$5E,$FC,$5E
        db      $FC,$5E,$1C,$5F,$1C,$5F,$3C,$5F,$3C,$5F,$5C,$5F,$5C,$5F,$7C,$5F
        db      $7C,$5F,$00,$C0,$C0,$C0,$C0,$00,$40,$00,$80,$80,$00,$00,$00,$40
        db      $40,$80,$00,$80,$C0,$80,$00,$40,$C0,$40,$00,$80,$00,$C0,$80,$80
        db      $40,$80,$40,$C0,$40,$00,$40,$40,$00,$C0,$F4,$5F,$F9,$5F,$FE,$5F
        db      $03,$60,$08,$60,$0D,$60,$12,$60,$17,$60,$17,$60,$12,$60,$0D,$60
        db      $08,$60,$03,$60,$FE,$5F,$F9,$5F,$F4,$5F,$CF,$12,$01,$02,$7D,$1E
        db      $83,$20,$93,$2C,$FD,$00,$CF,$A8,$1E,$09,$01,$83,$FF,$09,$01,$E7
        db      $FF,$54,$1D,$12,$01,$05,$2A,$01,$6F,$02,$F7,$2C,$25,$01,$FC,$5B
        db      $4C,$01,$B8,$02,$A6,$01,$5A,$01,$4C,$01,$B4,$1C,$F7,$2C,$25,$01
        db      $1C,$60,$4C,$01,$B8,$02,$5A,$01,$53,$01,$03,$1F,$B8,$02,$25,$01
        db      $27,$5B,$4C,$01,$24,$1D,$A8,$1E,$0C,$1E,$8A,$02,$2A,$01,$03,$1F
        db      $09,$01,$83,$FF,$09,$01,$B0,$FF,$54,$1D,$12,$01,$05,$2A,$01,$6F
        db      $02,$B8,$02,$25,$01,$C0,$5B,$4C,$01,$8E,$1E,$B8,$02,$25,$01,$27
        db      $5B,$4C,$01,$24,$1D,$A8,$1E,$3C,$60,$8A,$02,$37,$23,$FD,$00,$CF
        db      $93,$2C,$09,$01,$6E,$00,$09,$01,$C4,$FF,$54,$1D,$09,$01,$8B,$56
        db      $B4,$1C,$09,$01,$E8,$03,$6B,$1D,$12,$01,$04,$09,$01,$EA,$F6,$32
        db      $05,$12,$01,$02,$40,$1F,$09,$01,$E8,$03,$6B,$1D,$2A,$01,$71,$1C
        db      $51,$1C,$E9,$19,$09,$01,$18,$FC,$6B,$1D,$09,$01,$E7,$FF,$71,$1C
        db      $51,$1C,$E9,$19,$09,$01,$EA,$F6,$36,$01,$44,$05,$53,$01,$DE,$01
        db      $EA,$03,$E8,$60,$37,$23,$FD,$00

HAND_MEMORY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2FC
        dw      XT_SBbang
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FF83
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $5B31
        dw      XT_LIT
        dw      $5ADA
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $5B04
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $6048
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $5A29
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_SET_OBJ_DELAY_FROM_FEA0
        dw      XT_LIT
        dw      $0118
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $6048
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_REAPPLY_CACHED_OBJECT_SETUP
        dw      XT_LIT
        dw      $FF9E
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_ARRAY
        dw      CFG1_CLEAR_TWO_PLAYER_TIME_INDEX_XT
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

        db      $A0,$5F,$A4,$5F,$A8,$5F,$AC,$5F,$B0,$5F,$B4,$5F
        db      $B8,$5F

HAND_MEMORY_ANSWER_THREAD:
        rst     $08
        dw      XT_at
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_RETURN

HAND_MEMORY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $0C
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $61A6
        dw      HAND_MEMORY_ANSWER_THREAD
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_LIT
        dw      $5A33
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFE7
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $5B0C
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $008C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $5A3D
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0
        dw      XT_LIT
        dw      $60C1
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LIT
        dw      $F6DD
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $BC,$5F,$C0,$5F,$C4,$5F,$C8,$5F,$CC,$5F,$D0,$5F
        db      $D4,$5F

HAND_MEMORY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $0C
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $6246
        dw      HAND_MEMORY_ANSWER_THREAD
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      HAND_MEMORY_DIST_THREAD_3
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_LIT
        dw      $60C1
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

        db      $D8,$5F,$DC,$5F,$E0
        db      $5F,$E4,$5F,$E8,$5F,$EC,$5F,$F0,$5F

HAND_MEMORY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFE2
        dw      XT_LITbyte
        db      $0C
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LITbyte
        db      $07
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $629D
        dw      HAND_MEMORY_ANSWER_THREAD
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_DRAW_CURRENT_GLYPH_STRING
        dw      XT_LOOP
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $F6E7
        dw      XT_BONE
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      HAND_MEMORY_DIST_THREAD_3
        dw      XT_LITbyte
        db      $02
        dw      XT_SET_TASK_BYTE_0C
        dw      XT_LIT
        dw      $60C1
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

HAND_MEMORY_ACTIONS:
        db      $04    ; action count
        dw      HAND_MEMORY_SETUP_ACTION    ; setup action
        dw      HAND_MEMORY_CORRECT_ACTION    ; correct answer
        dw      HAND_MEMORY_SECOND_ACTION    ; second answer
        dw      HAND_MEMORY_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 1.
HAND_MEMORY_V0_1_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
HAND_MEMORY_V2_3_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
HAND_MEMORY_V4_6_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
HAND_MEMORY_V7_9_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $07
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
HAND_MEMORY_V10_12_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
HAND_MEMORY_V13_15_T6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0D
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
HAND_MEMORY_V0_15_T7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $10
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      PPQ6_HAND_MEMORY_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_01:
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
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_02:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$FA,$AC,$C0,$00,$00
        db      $00,$0F,$AA,$AC,$FC,$00,$00
        db      $00,$3A,$AA,$AC,$EB,$00,$00
        db      $00,$EA,$AA,$AC,$EA,$C0,$00
        db      $03,$AA,$AA,$AC,$EA,$B0,$00
        db      $0E,$AA,$AA,$AC,$EA,$AC,$00
        db      $0E,$AA,$AA,$AC,$EA,$AC,$00
        db      $3A,$AA,$FF,$FC,$EA,$AB,$00
        db      $3A,$AA,$C0,$00,$EA,$AB,$00
        db      $E9,$56,$CF,$FF,$EA,$AA,$C0
        db      $E5,$F5,$CE,$AA,$AA,$AA,$C0
        db      $E7,$FD,$CE,$55,$AA,$AA,$C0
        db      $E7,$FD,$CD,$7D,$6A,$AA,$C0
        db      $E5,$F5,$CD,$FF,$6A,$AA,$C0
        db      $29,$56,$CD,$FF,$6A,$AB,$00
        db      $3A,$AA,$CD,$7D,$6A,$AB,$00
        db      $0E,$AA,$CE,$55,$AA,$AC,$00
        db      $0E,$AA,$CE,$AA,$AA,$AC,$00
        db      $03,$AA,$CE,$AA,$AA,$B0,$00
        db      $00,$EA,$CE,$AA,$AA,$C0,$00
        db      $00,$3A,$CE,$AA,$AB,$00,$00
        db      $00,$0F,$CE,$AA,$BC,$00,$00
        db      $00,$00,$CE,$AB,$C0,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_03:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FC,$F0,$00,$00
        db      $00,$0E,$AA,$B3,$AC,$00,$00
        db      $00,$3A,$AA,$CE,$AB,$00,$00
        db      $00,$EA,$AB,$3A,$AA,$C0,$00
        db      $03,$AA,$AC,$EA,$AA,$B0,$00
        db      $0E,$AA,$B3,$AA,$55,$AC,$00
        db      $3A,$AA,$CE,$A9,$7D,$6B,$00
        db      $EA,$AB,$3A,$A9,$FF,$6A,$C0
        db      $EA,$AC,$EA,$A9,$FF,$6A,$C0
        db      $EA,$B3,$AA,$A9,$7D,$6A,$C0
        db      $EA,$B3,$AA,$AA,$55,$AA,$C0
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0
        db      $EA,$B0,$00,$00,$00,$00,$00
        db      $EA,$B3,$FF,$FF,$FF,$FF,$C0
        db      $EA,$B3,$AA,$AA,$AA,$AA,$C0
        db      $EA,$B3,$A9,$56,$AA,$AA,$C0
        db      $EA,$B3,$A5,$F5,$AA,$AA,$C0
        db      $3A,$B3,$A7,$FD,$AA,$AB,$00
        db      $0E,$B3,$A7,$FD,$AA,$AC,$00
        db      $03,$B3,$A5,$F5,$AA,$B0,$00
        db      $00,$F3,$A9,$56,$AA,$C0,$00
        db      $00,$33,$AA,$AA,$AB,$00,$00
        db      $00,$03,$AA,$AA,$AC,$00,$00
        db      $00,$03,$FF,$FF,$F0,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_04:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$EA,$AA,$AA,$AA,$C0,$00
        db      $03,$AA,$AA,$AA,$AA,$B0,$00
        db      $0F,$FF,$FF,$FF,$AA,$AC,$00
        db      $00,$00,$00,$00,$EA,$AB,$00
        db      $FF,$FF,$FC,$FF,$3A,$AA,$C0
        db      $EA,$AA,$AC,$EA,$CE,$AA,$C0
        db      $EA,$AA,$AC,$EA,$B3,$AA,$C0
        db      $EA,$55,$AC,$EA,$AC,$EA,$C0
        db      $E9,$7D,$6C,$EA,$AB,$3A,$C0
        db      $E9,$FF,$6C,$EA,$AA,$CE,$C0
        db      $E9,$FF,$6C,$EA,$AA,$B3,$C0
        db      $E9,$7D,$6C,$EA,$AA,$AC,$C0
        db      $EA,$55,$AC,$E9,$56,$AB,$00
        db      $EA,$AA,$AC,$E5,$F5,$AA,$C0
        db      $EA,$AA,$AC,$E7,$FD,$AA,$C0
        db      $3A,$AA,$AC,$E7,$FD,$AB,$00
        db      $0E,$AA,$AC,$E5,$F5,$AC,$00
        db      $03,$AA,$AC,$E9,$56,$B0,$00
        db      $00,$EA,$AC,$EA,$AA,$C0,$00
        db      $00,$3A,$AC,$EA,$AB,$00,$00
        db      $00,$0E,$AC,$EA,$AC,$00,$00
        db      $00,$03,$FC,$FF,$F0,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_05:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$EA,$AA,$AA,$AA,$C0,$00
        db      $03,$AA,$AA,$AA,$AA,$B0,$00
        db      $0F,$AA,$AA,$AA,$AA,$AC,$00
        db      $03,$EA,$AA,$EA,$AA,$AB,$00
        db      $F0,$FA,$AB,$FA,$AA,$AA,$C0
        db      $FC,$3E,$AF,$3E,$AA,$AA,$C0
        db      $EF,$0F,$BC,$0F,$AA,$AA,$C0
        db      $EB,$C3,$F0,$C3,$EA,$AA,$C0
        db      $EA,$F0,$C3,$F0,$FA,$AA,$C0
        db      $EA,$BC,$0F,$BC,$3E,$AA,$C0
        db      $EA,$AF,$3E,$AF,$0F,$AA,$C0
        db      $EA,$AB,$FA,$AB,$C3,$EA,$C0
        db      $EA,$AA,$EA,$AA,$F0,$FA,$C0
        db      $EA,$AA,$A5,$5A,$BC,$3E,$C0
        db      $EA,$AA,$97,$D6,$AF,$0F,$C0
        db      $3A,$AA,$9F,$F6,$AB,$C3,$00
        db      $0E,$AA,$9F,$F6,$AA,$F0,$00
        db      $03,$AA,$97,$D6,$AA,$B0,$00
        db      $00,$EA,$A5,$5A,$AA,$C0,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$03,$FF,$FF,$F0,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_06:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$03,$FF,$FF,$F0,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$EA,$AA,$AA,$AA,$C0,$00
        db      $03,$95,$6A,$AA,$AA,$B0,$00
        db      $0E,$5F,$5A,$AA,$AA,$AC,$00
        db      $3A,$7F,$DA,$AA,$AA,$BC,$00
        db      $EA,$7F,$DA,$EA,$AA,$F0,$C0
        db      $EA,$5F,$5B,$FA,$AB,$C3,$C0
        db      $EA,$95,$6F,$3E,$AF,$0F,$C0
        db      $EA,$AA,$BC,$0F,$BC,$3E,$C0
        db      $EA,$AA,$F0,$C3,$F0,$FA,$C0
        db      $EA,$AB,$C3,$F0,$C3,$EA,$C0
        db      $EA,$AF,$0F,$BC,$0F,$AA,$C0
        db      $EA,$BC,$3E,$AF,$3E,$AA,$C0
        db      $EA,$F0,$FA,$AB,$FA,$AA,$C0
        db      $EB,$C3,$EA,$AA,$EA,$AA,$C0
        db      $EF,$0F,$AA,$AA,$AA,$AA,$C0
        db      $3C,$3E,$AA,$AA,$AA,$AB,$00
        db      $00,$FA,$AA,$AA,$AA,$AC,$00
        db      $03,$EA,$AA,$AA,$AA,$B0,$00
        db      $00,$EA,$AA,$AA,$AA,$C0,$00
        db      $00,$3A,$AA,$AA,$AB,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$03,$FF,$FF,$F0,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_07:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$0F,$FF,$AF,$FC,$00,$00
        db      $00,$00,$03,$AC,$00,$00,$00
        db      $00,$FF,$F3,$AC,$FF,$C0,$00
        db      $FF,$EA,$B3,$AC,$EA,$FF,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $D5,$EA,$B3,$AC,$EA,$D5,$C0
        db      $FF,$EA,$B3,$FC,$EA,$FF,$C0
        db      $00,$EA,$B0,$00,$EA,$C0,$00
        db      $00,$3A,$BF,$FF,$EB,$00,$00
        db      $00,$0E,$AA,$AA,$AC,$00,$00
        db      $00,$03,$AA,$AA,$B0,$00,$00
        db      $00,$00,$EA,$AA,$C0,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_08:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$0F,$FC,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$EA,$AB,$00,$00,$00
        db      $00,$03,$AA,$AB,$30,$00,$00
        db      $00,$0E,$AA,$AB,$3C,$00,$00
        db      $00,$3A,$AA,$AB,$3B,$00,$00
        db      $00,$EA,$FF,$FF,$3A,$C0,$00
        db      $FF,$EA,$C0,$00,$3A,$FF,$C0
        db      $D5,$EA,$CF,$FF,$FA,$D5,$C0
        db      $D5,$EA,$CE,$AA,$AA,$D5,$C0
        db      $D5,$EA,$CE,$AA,$AA,$D5,$C0
        db      $FF,$EA,$CF,$FF,$FA,$FF,$C0
        db      $00,$EA,$C0,$00,$3A,$C0,$00
        db      $00,$3A,$FF,$FF,$3B,$00,$00
        db      $00,$0E,$AA,$AB,$3C,$00,$00
        db      $00,$03,$AA,$AB,$30,$00,$00
        db      $00,$00,$EA,$AB,$00,$00,$00
        db      $00,$00,$3F,$FF,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0D,$5C,$00,$00,$00
        db      $00,$00,$0F,$FC,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_09:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$54,$40,$00,$00
        db      $00,$01,$55,$54,$50,$00,$00
        db      $00,$05,$FF,$D4,$54,$00,$00
        db      $00,$17,$AA,$D4,$55,$00,$00
        db      $00,$5E,$AA,$D4,$5D,$40,$00
        db      $01,$7A,$AA,$D4,$5F,$50,$00
        db      $05,$EA,$AA,$D4,$5E,$D4,$00
        db      $17,$AA,$AA,$D4,$5E,$B5,$00
        db      $5E,$AB,$FF,$D4,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$55,$54,$5E,$AD,$40
        db      $5E,$AB,$50,$00,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$55,$5E,$AD,$40
        db      $5E,$AB,$51,$7F,$FE,$AD,$40
        db      $5E,$AB,$51,$7A,$AA,$AD,$40
        db      $5E,$AB,$51,$7A,$AA,$AD,$40
        db      $17,$AB,$51,$7A,$AA,$B5,$00
        db      $05,$EB,$51,$7A,$AA,$D4,$00
        db      $01,$7B,$51,$7A,$AB,$50,$00
        db      $00,$5F,$51,$7A,$AD,$40,$00
        db      $00,$17,$51,$7A,$B5,$00,$00
        db      $00,$05,$51,$7F,$D4,$00,$00
        db      $00,$01,$51,$55,$50,$00,$00
        db      $00,$00,$51,$55,$40,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 7 bytes/row = 28 pixels, 25 rows; 175 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_10:
        db      $0C,$0C,$07,$19    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$40,$00,$00
        db      $00,$01,$55,$55,$50,$00,$00
        db      $00,$05,$FF,$FF,$D4,$00,$00
        db      $00,$17,$AA,$AA,$B5,$00,$00
        db      $00,$5E,$AA,$AA,$AD,$40,$00
        db      $01,$7A,$AA,$AA,$AB,$50,$00
        db      $05,$EA,$AA,$AA,$AA,$D4,$00
        db      $17,$FF,$FF,$FF,$EA,$B5,$00
        db      $55,$55,$55,$55,$EA,$AD,$40
        db      $55,$55,$55,$55,$EA,$AD,$40
        db      $00,$00,$00,$05,$EA,$AD,$40
        db      $55,$55,$55,$45,$EA,$AD,$40
        db      $55,$55,$55,$45,$FF,$FD,$40
        db      $5F,$FF,$FD,$45,$55,$55,$40
        db      $5E,$AA,$AD,$45,$55,$55,$40
        db      $5E,$AA,$AD,$40,$00,$00,$00
        db      $5E,$AA,$AD,$55,$55,$55,$40
        db      $17,$AA,$AD,$55,$55,$55,$00
        db      $05,$EA,$AF,$FF,$FF,$D4,$00
        db      $01,$7A,$AA,$AA,$AB,$50,$00
        db      $00,$5E,$AA,$AA,$AD,$40,$00
        db      $00,$17,$AA,$AA,$B5,$00,$00
        db      $00,$05,$FF,$FF,$D4,$00,$00
        db      $00,$01,$55,$55,$50,$00,$00
        db      $00,$00,$55,$55,$40,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 30 rows; 240 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_11:
        db      $0E,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$50
        db      $40,$00,$00,$00,$00,$00,$00,$10
        db      $4F,$FF,$FF,$FF,$FF,$FF,$FF,$10
        db      $4C,$00,$00,$00,$00,$00,$03,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$00,$00,$00,$00,$00,$03,$10
        db      $4F,$FF,$FF,$FF,$FF,$FF,$FF,$10
        db      $40,$00,$00,$00,$00,$00,$00,$10
        db      $55,$55,$55,$55,$55,$55,$55,$50
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 29 rows; 232 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_12:
        db      $0E,$0E,$08,$1D    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00
        db      $00,$00,$00,$10,$40,$00,$00,$00
        db      $00,$00,$00,$10,$40,$00,$00,$00
        db      $00,$00,$00,$4F,$10,$00,$00,$00
        db      $00,$00,$00,$4F,$10,$00,$00,$00
        db      $00,$00,$01,$30,$C4,$00,$00,$00
        db      $00,$00,$01,$30,$C4,$00,$00,$00
        db      $00,$00,$04,$CA,$31,$00,$00,$00
        db      $00,$00,$04,$CA,$31,$00,$00,$00
        db      $00,$00,$13,$2A,$8C,$40,$00,$00
        db      $00,$00,$13,$2A,$8C,$40,$00,$00
        db      $00,$00,$4C,$AA,$A3,$10,$00,$00
        db      $00,$00,$4C,$AA,$A3,$10,$00,$00
        db      $00,$01,$32,$AA,$A8,$C4,$00,$00
        db      $00,$01,$32,$AA,$A8,$C4,$00,$00
        db      $00,$04,$CA,$AA,$AA,$31,$00,$00
        db      $00,$04,$CA,$AA,$AA,$31,$00,$00
        db      $00,$13,$2A,$AA,$AA,$8C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$8C,$40,$00
        db      $00,$4C,$AA,$AA,$AA,$A3,$10,$00
        db      $00,$4C,$AA,$AA,$AA,$A3,$10,$00
        db      $01,$32,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$A8,$C4,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$31,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$31,$00
        db      $13,$00,$00,$00,$00,$00,$0C,$40
        db      $13,$FF,$FF,$FF,$FF,$FF,$FC,$40
        db      $40,$00,$00,$00,$00,$00,$00,$10
        db      $55,$55,$55,$55,$55,$55,$55,$50
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 32 rows; 256 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_13:
        db      $0F,$0F,$08,$20    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$40,$00,$00,$00
        db      $00,$00,$00,$04,$10,$00,$00,$00
        db      $00,$00,$00,$13,$C4,$00,$00,$00
        db      $00,$00,$00,$4C,$31,$00,$00,$00
        db      $00,$00,$01,$32,$8C,$40,$00,$00
        db      $00,$00,$04,$CA,$A3,$10,$00,$00
        db      $00,$00,$13,$2A,$A8,$C4,$00,$00
        db      $00,$00,$4C,$AA,$AA,$31,$00,$00
        db      $00,$01,$32,$AA,$AA,$8C,$40,$00
        db      $00,$04,$CA,$AA,$AA,$A3,$10,$00
        db      $00,$13,$2A,$AA,$AA,$A8,$C4,$00
        db      $00,$4C,$AA,$AA,$AA,$AA,$31,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$8C,$40
        db      $04,$CA,$AA,$AA,$AA,$AA,$A3,$10
        db      $13,$2A,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$AA,$31
        db      $4C,$AA,$AA,$AA,$AA,$AA,$AA,$31
        db      $13,$2A,$AA,$AA,$AA,$AA,$A8,$C4
        db      $04,$CA,$AA,$AA,$AA,$AA,$A3,$10
        db      $01,$32,$AA,$AA,$AA,$AA,$8C,$40
        db      $00,$4C,$AA,$AA,$AA,$AA,$31,$00
        db      $00,$13,$2A,$AA,$AA,$A8,$C4,$00
        db      $00,$04,$CA,$AA,$AA,$A3,$10,$00
        db      $00,$01,$32,$AA,$AA,$8C,$40,$00
        db      $00,$00,$4C,$AA,$AA,$31,$00,$00
        db      $00,$00,$13,$2A,$A8,$C4,$00,$00
        db      $00,$00,$04,$CA,$A3,$10,$00,$00
        db      $00,$00,$01,$32,$8C,$40,$00,$00
        db      $00,$00,$00,$4C,$31,$00,$00,$00
        db      $00,$00,$00,$13,$C4,$00,$00,$00
        db      $00,$00,$00,$04,$10,$00,$00,$00
        db      $00,$00,$00,$01,$40,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 31 rows; 248 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_14:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$55,$54,$00,$00,$00
        db      $00,$00,$05,$40,$05,$40,$00,$00
        db      $00,$00,$54,$3F,$F0,$54,$00,$00
        db      $00,$01,$43,$C0,$0F,$05,$00,$00
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00
        db      $00,$14,$C2,$AA,$AA,$0C,$50,$00
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00
        db      $01,$4C,$AA,$AA,$AA,$A8,$C5,$00
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $53,$2A,$AA,$AA,$AA,$AA,$A3,$14
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $14,$CA,$AA,$AA,$AA,$AA,$8C,$50
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $05,$32,$AA,$AA,$AA,$AA,$31,$40
        db      $01,$4C,$AA,$AA,$AA,$A8,$C5,$00
        db      $00,$53,$2A,$AA,$AA,$A3,$14,$00
        db      $00,$14,$C2,$AA,$AA,$0C,$50,$00
        db      $00,$05,$3C,$2A,$A0,$F1,$40,$00
        db      $00,$01,$43,$C0,$0F,$05,$00,$00
        db      $00,$00,$54,$3F,$F0,$54,$00,$00
        db      $00,$00,$05,$40,$05,$40,$00,$00
        db      $00,$00,$00,$55,$54,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 31 rows; 248 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_15:
        db      $0F,$0F,$08,$1F    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$15,$55,$55,$50,$00,$00
        db      $00,$00,$40,$00,$00,$04,$00,$00
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00
        db      $00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$01,$3F,$FF,$FF,$F1,$00,$00
        db      $00,$00,$40,$00,$00,$04,$00,$00
        db      $00,$00,$15,$55,$55,$50,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 30 rows; 240 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_16:
        db      $0E,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$00,$00,$00,$00
        db      $00,$00,$00,$50,$50,$00,$00,$00
        db      $00,$00,$05,$0F,$05,$00,$00,$00
        db      $00,$00,$50,$F0,$F0,$50,$00,$00
        db      $00,$05,$0F,$0A,$0F,$05,$00,$00
        db      $00,$50,$F0,$AA,$A0,$F0,$50,$00
        db      $05,$0F,$0A,$AA,$AA,$0F,$05,$00
        db      $10,$F0,$AA,$AA,$AA,$A0,$F0,$40
        db      $4F,$0A,$AA,$AA,$AA,$AA,$0F,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A3,$10
        db      $4F,$0A,$AA,$AA,$AA,$AA,$0F,$10
        db      $10,$F0,$AA,$AA,$AA,$A0,$F0,$40
        db      $05,$0F,$0A,$AA,$AA,$0F,$05,$00
        db      $00,$50,$F0,$AA,$A0,$F0,$50,$00
        db      $00,$05,$0F,$0A,$0F,$05,$00,$00
        db      $00,$00,$50,$F0,$F0,$50,$00,$00
        db      $00,$00,$05,$0F,$05,$00,$00,$00
        db      $00,$00,$00,$50,$50,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$00,$00
; -----------------------------------------------------------------------------
; HAND_PLACEMENT_MEMORY native 2-bpp image
; 8 bytes/row = 32 pixels, 30 rows; 240 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
HAND_MEMORY_IMG_17:
        db      $0F,$0E,$08,$1E    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$55,$55,$55,$54,$00,$00
        db      $00,$01,$00,$00,$00,$01,$00,$00
        db      $00,$04,$FF,$FF,$FF,$FC,$40,$00
        db      $00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $4C,$AA,$AA,$AA,$AA,$AA,$A8,$C4
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $13,$2A,$AA,$AA,$AA,$AA,$A3,$10
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $04,$CA,$AA,$AA,$AA,$AA,$8C,$40
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $01,$32,$AA,$AA,$AA,$AA,$31,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$4C,$AA,$AA,$AA,$A8,$C4,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$13,$2A,$AA,$AA,$A3,$10,$00
        db      $00,$04,$C0,$00,$00,$0C,$40,$00
        db      $00,$04,$FF,$FF,$FF,$FC,$40,$00
        db      $00,$01,$00,$00,$00,$01,$00,$00
        db      $00,$00,$55,$55,$55,$54,$00,$00
        db      $00,$00,$90,$BA,$FF,$00,$00,$D0,$08,$00,$00,$F5,$37,$00,$0F,$00
        db      $48,$08,$48,$02,$00,$00,$FE,$36,$00,$02,$00,$B4,$08,$70,$00,$00
        db      $00,$1D,$1D,$00,$E7,$FF,$AC,$06,$44,$FA,$00,$00,$40,$00,$00,$E4
        db      $FF,$00,$00,$1C,$F7,$00,$00,$5E,$ED,$FF,$EB,$FF,$F8,$F9,$58,$F9
        db      $00,$00,$7F,$DE,$FF,$FF,$FF,$E8,$F6,$CC,$FF,$00,$00,$9F,$E4,$FF
        db      $1A,$00,$60,$F9,$58,$06,$00,$00,$C3,$03,$00,$24,$00,$B0,$00,$3C
        db      $09,$00,$00,$00,$90,$BA,$FF,$DA,$FF,$80,$08,$00,$00,$ED,$37,$00
        db      $1B,$00,$AC,$07,$D8,$03,$00,$00,$F4,$2C,$00,$0D,$00,$4C,$08,$80
        db      $02,$00,$00,$0F,$21,$00,$F3,$FF,$30,$08,$DC,$FC,$00,$00,$3B,$04
        db      $00,$E2,$FF,$10,$01,$34,$F7,$00,$00,$61,$ED,$FF,$EE,$FF,$8C,$F9
        db      $D4,$F9,$00,$00,$7F,$D7,$FF,$FF,$FF,$F8,$F6,$CC,$FF,$00,$00,$9E
        db      $E7,$FF,$17,$00,$44,$F9,$1C,$06,$00,$00,$CA,$0A,$00,$26,$00,$3C
        db      $02,$F0,$08,$00,$00,$00,$90,$BA,$FF,$B5,$FF,$80,$08,$00,$00,$01
        db      $58,$00,$FF,$FF,$98,$08,$D0,$FF,$00,$00,$FA,$27,$00,$06,$00,$AC
        db      $08,$4C,$01,$00,$00,$EE,$21,$00,$10,$00,$FC,$07,$C4,$03,$00,$00
        db      $C5,$05,$00,$28,$00,$14,$01,$E0,$08,$00,$00,$9F,$E5,$FF,$1A,$00
        db      $78,$F9,$40,$06,$00,$00,$7E,$D6,$FF,$FE,$FF,$DC,$F6,$8C,$FF,$00
        db      $00,$5F,$EA,$FF,$E9,$FF,$A4,$F9,$58,$F9,$00,$00,$3A,$05,$00,$E1
        db      $FF,$60,$01,$CC,$F6,$00,$3A,$71,$9C,$71,$FE,$71,$13,$73,$74,$75
        db      $64,$79,$20,$74,$68,$65,$73,$65,$20,$66,$69,$67,$75,$72,$65,$73
        db      $24,$77,$68,$69,$63,$68,$20,$6F,$62,$6A,$65,$63,$74,$20,$77,$61
        db      $73,$20,$6E,$6F,$74,$20,$69,$6E,$20,$74,$68,$65,$20,$73,$65,$72
        db      $69,$65,$73,$3F,$20,$1C,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74
        db      $68,$65,$20,$73,$61,$6D,$65,$20,$73,$65,$71,$75,$65,$6E,$63,$65
        db      $3F,$20,$24,$77,$68,$69,$63,$68,$20,$64,$69,$64,$20,$6E,$6F,$74
        db      $20,$62,$65,$6C,$6F,$6E,$67,$20,$69,$6E,$20,$74,$68,$65,$20,$73
        db      $65,$72,$69,$65,$73,$3F,$20,$22,$68,$6F,$77,$20,$6D,$61,$6E,$79
        db      $20,$20,$20,$20,$20,$20,$20,$20,$27,$73,$20,$64,$69,$64,$20,$79
        db      $6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$20,$20,$68,$6F,$77,$20,$6D
        db      $61,$6E,$79,$20,$63,$69,$72,$63,$6C,$65,$73,$20,$64,$69,$64,$20
        db      $79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$20,$20,$68,$6F,$77,$20
        db      $6D,$61,$6E,$79,$20,$73,$71,$75,$61,$72,$65,$73,$20,$64,$69,$64
        db      $20,$79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$20,$22,$68,$6F,$77
        db      $20,$6D,$61,$6E,$79,$20,$74,$72,$69,$61,$6E,$67,$6C,$65,$73,$20
        db      $64,$69,$64,$20,$79,$6F,$75,$20,$63,$6F,$75,$6E,$74,$3F,$20
; -----------------------------------------------------------------------------
; FIGURE_SERIES_MEMORY native 2-bpp image
; 4 bytes/row = 16 pixels, 4 rows; 16 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MEMORY_IMG_01:
        db      $04,$04,$04,$04    ; X reference, Y reference, source-byte width, height
        db      $04,$05,$05,$05
        db      $05,$05,$06,$06
        db      $06,$06,$06,$06
        db      $06,$06,$06,$06
        db      $06
; -----------------------------------------------------------------------------
; FIGURE_SERIES_MEMORY native 2-bpp image
; 4 bytes/row = 16 pixels, 4 rows; 16 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MEMORY_IMG_02:
        db      $04,$04,$04,$04    ; X reference, Y reference, source-byte width, height
        db      $04,$05,$05,$05
        db      $05,$05,$01,$01
        db      $01,$01,$01,$01
        db      $01,$01,$01,$01
        db      $01

FIGURE_MEMORY_PRESENT_RENDER:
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
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $28
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LOOP
        dw      XT_DROP
        dw      XT_RETURN

        db      $8C,$2D,$F2
        db      $44,$28,$45,$31,$45,$3A,$45,$16,$45,$E9,$44,$8C,$2D,$F2,$44,$28
        db      $45,$31,$45,$3A,$45,$43,$45,$CE,$44,$F2,$44,$43,$45,$04,$45,$D7
        db      $44,$04,$45,$8C,$2D,$31,$45

FIGURE_MEMORY_PRESENT_THREAD:
        rst     $08
        dw      XT_LIT
        dw      $F2F9
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_THREAD_5:
        rst     $08
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_THREAD_6:
        rst     $08
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7369
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_SETUP_THREAD_6_C_3
        dw      XT_LITbyte
        db      $05
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_SETUP_THREAD_6_C_1
        dw      XT_LIT
        dw      $FF9C
        dw      XT_BRANCH
        dw      FIGURE_MEMORY_SETUP_THREAD_6_C_2
FIGURE_MEMORY_SETUP_THREAD_6_C_1:
        dw      XT_LIT
        dw      $FFB0
FIGURE_MEMORY_SETUP_THREAD_6_C_2:
        dw      XT_BRANCH
        dw      FIGURE_MEMORY_SETUP_THREAD_6_C_4
FIGURE_MEMORY_SETUP_THREAD_6_C_3:
        dw      XT_DROP
        dw      XT_LIT
        dw      $FFBA
FIGURE_MEMORY_SETUP_THREAD_6_C_4:
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $04
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_SETUP_THREAD_5
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7369
        dw      XT_Bat
        dw      FIGURE_MEMORY_PRESENT_RENDER
        dw      XT_RETURN

FIGURE_MEMORY_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFB5
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LIT
        dw      $7266
        dw      XT_LIT
        dw      $F2F9
        dw      XT_at
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $73B7
        dw      XT_at
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      FIGURE_MEMORY_SETUP_THREAD_6
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      FIGURE_MEMORY_SETUP_THREAD_4
        dw      XT_LIT
        dw      $F2FF
        dw      XT_SET_OBJ_WORD_13_AND_FLAG1
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $14
        dw      XT_LITbyte
        db      $02
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_SETUP_THREAD_5
        dw      XT_DUP
        dw      XT_LIT
        dw      $72E1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_SETUP_ACTION_C
        dw      XT_LIT
        dw      $FFF4
        dw      XT_LITbyte
        db      $15
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $0C
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $0A
        dw      XT_minussign
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
FIGURE_MEMORY_SETUP_ACTION_C:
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

FIGURE_MEMORY_ANSWER_THREAD:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_2splat
        dw      XT_ROT
        dw      XT_plus
        dw      XT_at
        dw      XT_SWAP
        dw      XT_BARRAY
        dw      $737E
        dw      XT_Bat
        dw      FIGURE_MEMORY_PRESENT_RENDER
        dw      XT_RETURN

FIGURE_MEMORY_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $06
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $737E
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_CORRECT_ACTION_C_1
        dw      XT_LITbyte
        db      $40
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_0
        dw      XT_LIT
        dw      $FFE2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_BRANCH
        dw      FIGURE_MEMORY_CORRECT_ACTION_C_2
FIGURE_MEMORY_CORRECT_ACTION_C_1:
        dw      XT_LITbyte
        db      $04
        dw      XT_LIT
        dw      $F6EB
        dw      XT_SBbang
FIGURE_MEMORY_CORRECT_ACTION_R:
        dw      XT_LIT
        dw      $FFBA
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $06
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
        dw      XT_LIT
        dw      $F6EB
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_CORRECT_ACTION_R
FIGURE_MEMORY_CORRECT_ACTION_C_2:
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

FIGURE_MEMORY_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $08
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $09
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_SECOND_ACTION_C_1
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      FIGURE_MEMORY_DIST_THREAD_3
        dw      XT_LIT
        dw      SHARED_ANIMATION_DESCRIPTOR
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $35
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_BRANCH
        dw      FIGURE_MEMORY_SECOND_ACTION_C_2
FIGURE_MEMORY_SECOND_ACTION_C_1:
        dw      XT_LIT
        dw      $FFBA
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $08
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
FIGURE_MEMORY_SECOND_ACTION_C_2:
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MEMORY_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LITbyte
        db      $0A
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $09
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MEMORY_REMAINING_ACTION_C_1
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      FIGURE_MEMORY_DIST_THREAD_3
        dw      XT_LIT
        dw      SHARED_ANIMATION_DESCRIPTOR
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $35
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_BRANCH
        dw      FIGURE_MEMORY_REMAINING_ACTION_C_2
FIGURE_MEMORY_REMAINING_ACTION_C_1:
        dw      XT_LIT
        dw      $FFBA
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LITbyte
        db      $0A
        dw      FIGURE_MEMORY_PRESENT_THREAD
        dw      FIGURE_MEMORY_ANSWER_THREAD
FIGURE_MEMORY_REMAINING_ACTION_C_2:
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MEMORY_ACTIONS:
        db      $04    ; action count
        dw      FIGURE_MEMORY_SETUP_ACTION    ; setup action
        dw      FIGURE_MEMORY_CORRECT_ACTION    ; correct answer
        dw      FIGURE_MEMORY_SECOND_ACTION    ; second answer
        dw      FIGURE_MEMORY_REMAINING_ACTION    ; remaining answer

        db      $DE,$64,$78
        db      $63,$2B,$64,$44,$66,$91,$65,$DE,$64,$2B,$64,$78,$63,$44,$66,$91
        db      $65,$78,$63,$91,$65,$78,$63,$2B,$64,$44,$66,$91,$65,$91,$65,$78
        db      $63,$44,$66,$78,$63,$DE,$64,$91,$65,$78,$63,$44,$66,$2B,$64,$DE
        db      $64,$78,$63,$91,$65,$44,$66,$F7,$66,$78,$63,$F7,$66,$2B,$64,$91
        db      $65,$F7,$66,$44,$66,$78,$63,$2B,$64,$78,$63,$DE,$64,$44,$66,$91
        db      $65,$2B,$64,$44,$66,$78,$63,$44,$66,$2B,$64,$DE,$64,$F7,$66,$F7
        db      $66,$78,$63,$44,$66,$78,$63,$91,$65,$44,$66,$78,$63,$44,$66,$78
        db      $63,$DE,$64,$44,$66,$9C,$42,$3C,$43,$8E,$43,$2E,$44,$27,$76,$31
        db      $76,$5B,$76,$93,$76,$67,$76,$47,$76,$73,$76,$7D,$76,$51,$76,$47
        db      $76,$5B,$76,$31,$76,$31,$76,$31,$76,$5B,$76,$7D,$76,$27,$76,$31
        db      $76,$5B,$76,$93,$76,$67,$76,$47,$76,$73,$76,$7D,$76,$51,$76,$47
        db      $76,$A3,$76,$A3,$76,$A1,$76,$89,$76,$67,$76,$3D,$76,$31,$76,$3D
        db      $76,$67,$76,$89,$76,$5B,$76,$51,$76,$5B,$76,$89,$76,$3D,$76,$51
        db      $76,$A5,$76,$A5,$76,$A3,$76,$7D,$76,$3D,$76,$27,$76,$3D,$76,$47
        db      $76,$73,$76,$7D,$76,$51,$76,$3D,$76,$51,$76,$93,$76,$27,$76,$31
        db      $76,$A1,$76,$A1,$76,$A5,$76,$51,$76,$73,$76,$67,$76,$9F,$72,$9F
        db      $72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F
        db      $72,$E1,$72,$E1,$72,$E1,$72,$7A,$72,$7A,$72,$7A,$72,$F7,$66,$78
        db      $63,$DE,$64,$60,$72,$27,$77,$A7,$76,$C7,$76,$E7,$76,$07,$77,$47
        db      $77

; Rooted by tier slot 0.
FIGURE_MEMORY_V0_4_T0_INIT:
        rst     $08
        dw      XT_LIT
        dw      $774D
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
FIGURE_MEMORY_V5_9_T3_INIT:
        rst     $08
        dw      XT_LIT
        dw      $774D
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
FIGURE_MEMORY_V10_15_T4_INIT:
        rst     $08
        dw      XT_LIT
        dw      $774D
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $06
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN
        db      $76,$6A,$6A,$6B,$5A,$6D,$56,$6E,$56,$6C,$52,$6F,$76,$6A,$6A
        db      $6B,$56,$6E,$5A,$6D,$52,$6F,$56,$6C,$6A,$6B,$76,$6A,$52,$6F,$5A
        db      $6D,$56,$6E,$56,$6C,$5A,$6D,$56,$6E,$5A,$6D,$56,$6C,$5A,$6D,$46
        db      $70,$56,$6E,$5A,$6D,$6A,$6B,$46,$70,$76,$6A,$5A,$6D,$46,$70,$56
        db      $6E,$76,$6A,$6A,$6B,$5A,$6D,$56,$6C,$6A,$6B,$56,$6C,$5A,$6D,$56
        db      $6E,$46,$70,$76,$6A,$6A,$6B,$56,$6C,$56,$6E,$5A,$6D,$52,$6F,$46
        db      $70,$52,$6F,$56,$6E,$76,$6A,$56,$6C,$5A,$6D,$6A,$6B,$52,$6F,$5A
        db      $6D,$6A,$6B,$76,$6A,$56,$6E,$56,$6C,$56,$6C,$5A,$6D,$76,$6A,$6A
        db      $6B,$56,$6C,$56,$6E,$76,$6A,$5A,$6D,$56,$6C,$6A,$6B,$56,$6E,$46
        db      $70,$56,$6C,$76,$6A,$56,$6C,$46,$70,$5A,$6D,$56,$6E,$46,$70,$56
        db      $6E,$76,$6A,$56,$6C,$56,$6E,$5A,$6D,$52,$6F,$5A,$6D,$76,$6A,$5A
        db      $6D,$56,$6C,$52,$6F,$56,$6E,$76,$6A,$56,$6C,$76,$6A,$76,$6A,$56
        db      $6E,$56,$6C,$6A,$6B,$6A,$6B,$52,$6F,$46,$70,$6A,$6B,$B9,$77,$55
        db      $78,$01,$78,$19,$78,$31,$78,$C5,$77,$0D,$78,$F5,$77,$B9,$77,$F5
        db      $77,$61,$78,$B9,$77,$DD,$77,$E9,$77,$B9,$77,$DD,$77,$61,$78,$0D
        db      $78,$6D,$78,$79,$78,$DD,$77,$B9,$77,$55,$78,$01,$78,$19,$78,$31
        db      $78,$C5,$77,$0D,$78,$F5,$77,$B9,$77,$F5,$77,$01,$78,$F5,$77,$19
        db      $78,$31,$78,$DD,$77,$A5,$76,$A3,$76,$9F,$76,$A5,$76,$A5,$76,$9F
        db      $76,$C5,$77,$E9,$77,$0D,$78,$25,$78,$01,$78,$B9,$77,$D1,$77,$19
        db      $78,$C5,$77,$55,$78,$25,$78,$31,$78,$E9,$77,$D1,$77,$31,$78,$A3
        db      $76,$A5,$76,$A1,$76,$A1,$76,$A3,$76,$A3,$76,$D1,$77,$F5,$77,$C5
        db      $77,$31,$78,$D1,$77,$3D,$78,$01,$78,$E9,$77,$3D,$78,$61,$78,$49
        db      $78,$19,$78,$F5,$77,$B9,$77,$C5,$77,$A1,$76,$A1,$76,$A3,$76,$A3
        db      $76,$A1,$76,$A1,$76,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$9F
        db      $72,$9F,$72,$9F,$72,$9F,$72,$9F,$72,$7A,$72,$7A,$72,$7A,$72,$7A
        db      $72,$BC,$72,$04,$73,$04,$73,$25,$73,$25,$73,$46,$73,$46,$73,$60
        db      $72,$2D,$79,$85,$78,$AF,$78,$D9,$78,$03,$79

; Rooted by tier slot 1.
FIGURE_MEMORY_V10_14_T1_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7957
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
FIGURE_MEMORY_V0_4_T3_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7957
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
FIGURE_MEMORY_V15_20_T5_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7957
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $06
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0F
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 6.
FIGURE_MEMORY_V5_9_T6_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7957
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN
        db      $AA,$67,$78,$63,$2B,$64,$10,$69,$5D,$68,$AA,$67,$2B,$64,$78
        db      $63,$10,$69,$5D,$68,$78,$63,$5D,$68,$78,$63,$2B,$64,$10,$69,$5D
        db      $68,$5D,$68,$78,$63,$10,$69,$78,$63,$AA,$67,$5D,$68,$78,$63,$10
        db      $69,$2B,$64,$AA,$67,$78,$63,$5D,$68,$10,$69,$C3,$69,$78,$63,$C3
        db      $69,$2B,$64,$5D,$68,$C3,$69,$10,$69,$78,$63,$2B,$64,$78,$63,$AA
        db      $67,$10,$69,$5D,$68,$2B,$64,$10,$69,$78,$63,$10,$69,$2B,$64,$AA
        db      $67,$C3,$69,$C3,$69,$78,$63,$10,$69,$78,$63,$5D,$68,$10,$69,$78
        db      $63,$10,$69,$78,$63,$AA,$67,$10,$69,$E2,$79,$02,$7A,$16,$7A,$38
        db      $7A,$0C,$7A,$EC,$79,$2E,$7A,$4E,$7A,$02,$7A,$22,$7A,$22,$7A,$EC
        db      $79,$EC,$79,$16,$7A,$22,$7A,$38,$7A,$E2,$79,$02,$7A,$16,$7A,$38
        db      $7A,$0C,$7A,$EC,$79,$2E,$7A,$4E,$7A,$02,$7A,$22,$7A,$A1,$76,$A3
        db      $76,$A1,$76,$22,$7A,$EC,$79,$F8,$79,$EC,$79,$0C,$7A,$22,$7A,$44
        db      $7A,$F8,$79,$F8,$79,$16,$7A,$44,$7A,$0C,$7A,$16,$7A,$A3,$76,$A5
        db      $76,$A3,$76,$F8,$79,$F8,$79,$E2,$79,$F8,$79,$F8,$79,$2E,$7A,$4E
        db      $7A,$E2,$79,$02,$7A,$0C,$7A,$38,$7A,$EC,$79,$0C,$7A,$A5,$76,$A1
        db      $76,$A5,$76,$2E,$7A,$38,$7A,$22,$7A,$78,$63,$78,$63,$AA,$67,$60
        db      $72,$27,$77,$5A,$7A,$7A,$7A,$9A,$7A,$BA,$7A,$DA,$7A

; Rooted by tier slot 1.
FIGURE_MEMORY_V0_4_T1_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7AE0
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
FIGURE_MEMORY_V5_9_T2_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7AE0
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $05
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 7.
FIGURE_MEMORY_V10_15_T7_INIT:
        rst     $08
        dw      XT_LIT
        dw      $7AE0
        dw      XT_LIT
        dw      $F2F9
        dw      XT_bang
        dw      XT_LITbyte
        db      $06
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0A
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ6_FIGURE_MEMORY_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $01    ; initializer count
        dw      FIGURE_MEMORY_V0_4_T0_INIT    ; entry 0

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $03    ; initializer count
        dw      HAND_MEMORY_V0_1_T1_INIT    ; entry 0
        dw      FIGURE_MEMORY_V0_4_T1_INIT    ; entry 1
        dw      FIGURE_MEMORY_V10_14_T1_INIT    ; entry 2

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      HAND_MEMORY_V2_3_T2_INIT    ; entry 0
        dw      FIGURE_MEMORY_V5_9_T2_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $03    ; initializer count
        dw      HAND_MEMORY_V4_6_T3_INIT    ; entry 0
        dw      FIGURE_MEMORY_V5_9_T3_INIT    ; entry 1
        dw      FIGURE_MEMORY_V0_4_T3_INIT    ; entry 2

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02    ; initializer count
        dw      HAND_MEMORY_V7_9_T4_INIT    ; entry 0
        dw      FIGURE_MEMORY_V10_15_T4_INIT    ; entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $02    ; initializer count
        dw      HAND_MEMORY_V10_12_T5_INIT    ; entry 0
        dw      FIGURE_MEMORY_V15_20_T5_INIT    ; entry 1

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $02    ; initializer count
        dw      HAND_MEMORY_V13_15_T6_INIT    ; entry 0
        dw      FIGURE_MEMORY_V5_9_T6_INIT    ; entry 1

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $02    ; initializer count
        dw      HAND_MEMORY_V0_15_T7_INIT    ; entry 0
        dw      FIGURE_MEMORY_V10_15_T7_INIT    ; entry 1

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
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$40,$01,$40,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$05,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$05,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$05,$00,$00,$55,$6A,$AA,$AA,$AA,$AA,$AA,$AA,$A8,$00,$00,$01
        db      $40,$01,$55,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0,$00,$00,$55,$55
        db      $56,$A8,$2A,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$00,$00,$15,$54,$01,$A8
        db      $28,$00,$00,$00,$00,$00,$00,$00,$00,$05,$55,$55,$55,$6A,$AA,$AA
        db      $AA,$AA,$AA,$AA,$A0,$00,$00,$15,$55,$55,$55,$54,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$54,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$50,$00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$50,$00,$00,$00,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14
        db      $00,$00,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$00
        db      $01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$55,$55,$55,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$15,$55,$50,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$90,$B0,$FF,$03,$00,$80,$03
        db      $00,$00,$FE,$7D,$00,$06,$00,$78,$05,$40,$00,$0A,$00,$69,$D4,$FF
        db      $E4,$FF,$98,$F9,$F0,$FB,$00,$00,$12,$3B,$00,$E5,$FF,$38,$08,$20
        db      $FC,$00,$00,$00,$90,$CE,$FF,$DB,$FF,$C0,$03,$00,$00,$F6,$54,$00
        db      $15,$00,$48,$05,$50,$01,$0A,$00,$67,$D9,$FF,$E5,$FF,$30,$FC,$50
        db      $FD,$00,$00,$03,$3F,$00,$FC,$FF,$70,$05,$9C,$FF,$00,$00,$00,$90
        db      $B0,$FF,$B3,$FF,$80,$03,$00,$00,$FF,$7E,$00,$01,$00,$78,$05,$20
        db      $00,$0A,$00,$96,$D4,$FF,$1B,$00,$84,$FB,$B0,$02,$00,$00,$FE,$38
        db      $00,$02,$00,$04,$06,$4C,$00,$00,$7D,$7C,$A8,$7C,$D3,$7C,$02,$00
        db      $81,$06,$A4,$79,$04,$6F,$7B,$00,$07,$7D,$0F,$07,$00,$08,$08,$08
        db      $00,$00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65
        db      $20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$3F,$15,$77
        db      $68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65
        db      $20,$61,$73,$3F,$19,$7D,$34,$7D,$19,$7D,$34,$7D,$00,$40,$40,$00
        db      $CF,$99,$15,$09,$01,$B0,$FF,$12,$01,$17,$F7,$2C,$25,$01,$4A,$7D
        db      $4C,$01,$09,$01,$FE,$7C,$09,$01,$10,$7D,$37,$8C,$F7,$2C,$1A,$01
        db      $52,$7D,$53,$01,$03,$1F,$A8,$1E,$12,$01,$5C,$09,$01,$F3,$FF,$54
        db      $1D,$09,$01,$04,$7D,$B4,$1C,$12,$01,$02,$2F,$1F,$12,$01,$28,$DF
        db      $1B,$E9,$19,$02,$23,$F7,$15,$50,$8C,$FD,$00,$CF,$99,$15,$4F,$8B
        db      $09,$01,$C9,$FF,$12,$01,$05,$61,$8C,$F7,$2C,$12,$01,$02,$08,$02
        db      $EA,$03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15
        db      $F3,$1D,$37,$23,$E0,$1D,$12,$01,$14,$DF,$1B,$2C,$1A,$09,$01,$04
        db      $7D,$B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19,$12,$01,$0F,$DF,$1B,$2C
        db      $1A,$50,$8C,$FD,$00,$CF,$99,$15,$7B,$8B,$09,$01,$C9,$FF,$12,$01
        db      $05,$61,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$09,$7E,$E9,$1E,$E2
        db      $03,$0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3
        db      $1D,$12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$50,$8C,$FD,$00
        db      $CF,$99,$15,$12,$8C,$09,$01,$C9,$FF,$12,$01,$05,$61,$8C,$F7,$2C
        db      $12,$01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E,$C2
        db      $1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C
        db      $09,$01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$50
        db      $8C,$FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04
        db      $32,$1B,$2B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02
        db      $B7,$6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54
        db      $29,$68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D
        db      $6F,$29,$68,$02,$6B,$6F,$29,$68,$80,$7E,$85,$7E,$8A,$7E,$91,$7E
        db      $98,$7E,$9F,$7E,$A4,$7E,$A9,$7E,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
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
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
