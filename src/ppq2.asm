; Professor Pac-Man question ROM PPQ2
; CPU address $4000-$7FFF when selected through port $F3
; Circle count, line intersections, figure mirror, picture count and image mirror.
; Root directory, TERSE initializers, reachable action threads and image records.

        include "src/profpac_question_common.include"

        org     QUESTION_ROM_WINDOW

PPQ2_CIRCLE_COUNT_ACTIONS                    equ     $5875
PPQ2_LINE_COUNT_ACTIONS                      equ     $5C31
PPQ2_FIGURE_MIRROR_ACTIONS                   equ     $67A5
PPQ2_PICTURE_COUNT_ACTIONS                   equ     $7A1E
PPQ2_IMAGE_MIRROR_ACTIONS                    equ     $7CA6


QUESTION_BANK_HEADER:
        dw      QUESTION_ROOT_DIRECTORY    ; root-directory pointer
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_01:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $03,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$50
        db      $00,$5A,$AA,$AA,$55,$40
        db      $00,$55,$55,$55,$55,$00
        db      $00,$05,$55,$55,$50,$00
; -----------------------------------------------------------------------------
; LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 3 bytes/row = 12 pixels, 26 rows; 78 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_01:
        db      $05,$0C,$03,$1A    ; X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00
        db      $3F,$F8,$00
        db      $3F,$F9,$00
        db      $3F,$F9,$00
        db      $3F,$F9,$00
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $3F,$F9,$40
        db      $0A,$A9,$40
        db      $01,$55,$40
        db      $01,$55,$40
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_02:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94
        db      $05,$7F,$FF,$FF,$FE,$94
        db      $03,$FF,$FF,$FF,$FE,$94
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $3F,$FF,$FF,$FF,$A5,$54
        db      $3F,$FE,$AA,$AA,$95,$50
        db      $FF,$FA,$55,$55,$55,$00
        db      $FF,$E9,$55,$55,$54,$00
        db      $FF,$E5,$50,$00,$00,$00
        db      $FF,$E5,$40,$00,$00,$00
        db      $FF,$E5,$00,$00,$00,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$AA,$AA,$94
        db      $05,$55,$55,$55,$55,$54
        db      $05,$55,$55,$55,$55,$54
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_03:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $2A,$A5,$40,$03,$FF,$94
        db      $05,$55,$00,$0F,$FF,$94
        db      $05,$57,$FF,$FF,$FE,$94
        db      $00,$03,$FF,$FF,$FE,$54
        db      $00,$03,$FF,$FF,$FA,$50
        db      $00,$03,$FF,$FF,$FD,$50
        db      $00,$00,$AA,$AF,$FE,$40
        db      $00,$00,$15,$57,$FF,$50
        db      $00,$00,$15,$57,$FF,$90
        db      $FF,$C0,$00,$03,$FF,$94
        db      $FF,$E0,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_04:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$3F,$F0,$00
        db      $00,$00,$00,$FF,$F8,$00
        db      $00,$00,$03,$FF,$F9,$40
        db      $00,$00,$0F,$FF,$F9,$40
        db      $00,$00,$3F,$FF,$F9,$40
        db      $00,$00,$FF,$FF,$F9,$40
        db      $00,$03,$FF,$BF,$F9,$40
        db      $00,$0F,$FE,$BF,$F9,$40
        db      $00,$3F,$FA,$7F,$F9,$40
        db      $00,$FF,$E9,$7F,$F9,$40
        db      $03,$FF,$A5,$7F,$F9,$40
        db      $0F,$FE,$95,$7F,$F9,$40
        db      $3F,$FA,$55,$3F,$F9,$40
        db      $FF,$FF,$FF,$FF,$FF,$40
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$BF,$FA,$94
        db      $05,$55,$55,$7F,$F9,$54
        db      $05,$55,$55,$7F,$F9,$40
        db      $00,$00,$00,$3F,$F9,$40
        db      $00,$00,$00,$3F,$F9,$40
        db      $00,$00,$00,$0A,$A9,$40
        db      $00,$00,$00,$01,$55,$40
        db      $00,$00,$00,$01,$55,$40
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_05:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$EA,$AA,$AA,$AA,$94
        db      $FF,$E5,$55,$55,$55,$54
        db      $FF,$E5,$55,$55,$55,$54
        db      $FF,$E5,$00,$00,$00,$00
        db      $FF,$EF,$FF,$FF,$00,$00
        db      $FF,$FF,$FF,$FF,$F0,$00
        db      $FF,$FF,$FF,$FF,$FC,$00
        db      $FF,$FF,$FF,$FF,$FD,$00
        db      $FF,$FE,$AA,$AF,$FF,$50
        db      $2A,$AA,$55,$5F,$FF,$90
        db      $05,$55,$55,$57,$FF,$94
        db      $05,$55,$40,$03,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $FF,$C0,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$50
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_06:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$00,$AA,$94
        db      $FF,$E5,$00,$00,$05,$54
        db      $FF,$EF,$FF,$FC,$05,$54
        db      $FF,$FF,$FF,$FF,$C0,$00
        db      $FF,$FF,$FF,$FF,$F8,$00
        db      $FF,$FF,$FF,$FF,$FD,$40
        db      $FF,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_07:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00
        db      $FF,$FF,$FF,$FF,$FF,$80
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $FF,$FF,$FF,$FF,$FF,$94
        db      $2A,$AA,$AA,$AB,$FF,$94
        db      $05,$55,$55,$57,$FF,$94
        db      $05,$55,$55,$57,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $00,$00,$00,$0F,$FF,$94
        db      $00,$00,$00,$3F,$FE,$94
        db      $00,$00,$00,$FF,$FA,$54
        db      $00,$00,$03,$FF,$E9,$54
        db      $00,$00,$0F,$FF,$A5,$50
        db      $00,$00,$3F,$FE,$95,$40
        db      $00,$00,$FF,$FA,$55,$00
        db      $00,$03,$FF,$E9,$54,$00
        db      $00,$0F,$FF,$A5,$50,$00
        db      $00,$3F,$FE,$95,$40,$00
        db      $00,$FF,$FA,$55,$00,$00
        db      $03,$FF,$E9,$54,$00,$00
        db      $0F,$FF,$A5,$50,$00,$00
        db      $3F,$FE,$95,$40,$00,$00
        db      $FF,$FA,$55,$00,$00,$00
        db      $2A,$A9,$54,$00,$00,$00
        db      $05,$55,$50,$00,$00,$00
        db      $05,$55,$40,$00,$00,$00
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_08:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FF,$94
        db      $3F,$FF,$FF,$FF,$FE,$94
        db      $0F,$FF,$FF,$FF,$FE,$54
        db      $03,$FF,$FF,$FF,$FA,$50
        db      $0F,$FF,$FF,$FF,$FD,$50
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$E5,$00,$03,$FF,$94
        db      $3F,$F5,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$54
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_09:
        db      $0B,$0C,$06,$1A    ; X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00
        db      $03,$FF,$FF,$FF,$C0,$00
        db      $0F,$FF,$FF,$FF,$F0,$00
        db      $3F,$FF,$FF,$FF,$FC,$00
        db      $3F,$FA,$AA,$AF,$FE,$40
        db      $FF,$E9,$55,$57,$FF,$50
        db      $FF,$E5,$55,$57,$FF,$90
        db      $FF,$E5,$40,$03,$FF,$94
        db      $FF,$F5,$00,$0F,$FF,$94
        db      $3F,$FF,$FF,$FF,$FF,$94
        db      $3F,$FF,$FF,$FF,$FF,$94
        db      $0F,$FF,$FF,$FF,$FF,$94
        db      $03,$FF,$FF,$FF,$FF,$94
        db      $00,$6A,$AA,$AF,$FF,$94
        db      $00,$15,$55,$57,$FF,$94
        db      $00,$05,$55,$57,$FF,$94
        db      $00,$00,$00,$03,$FF,$94
        db      $FF,$C0,$00,$03,$FF,$94
        db      $3F,$F8,$00,$0F,$FE,$94
        db      $3F,$FF,$FF,$FF,$FE,$54
        db      $0F,$FF,$FF,$FF,$FA,$50
        db      $07,$FF,$FF,$FF,$E9,$50
        db      $01,$BF,$FF,$FE,$A5,$40
        db      $00,$5A,$AA,$AA,$55,$00
        db      $00,$05,$55,$55,$54,$00
        db      $00,$01,$55,$55,$40,$00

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
; SHARED PRESENTATION SOUND AND RANDOM PATTERN TASKS
;
; Repeat the two-channel sound five times. A second task varies the
; presentation-state table over 22 updates and restores the fixed table.
;*****************************************************************************
PRESENTATION_SOUND_REPEAT_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $05
        dw      XT_LIT
        dw      PRESENTATION_REPEAT_COUNT_ADDR
        dw      XT_SBbang
PRESENTATION_SOUND_REPEAT_NEXT:
        dw      PRESENTATION_SOUND_BOTH_CHANNELS
        dw      XT_LITbyte
        db      $15
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_REPEAT_COUNT_ADDR
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      PRESENTATION_SOUND_REPEAT_NEXT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_CLEAR_TASK_ACTIVE_BIT
        dw      XT_RETURN

; Fill the current presentation table with random four-bit values.
PRESENTATION_RANDOM_PATTERN:
        rst     $08
        dw      XT_LITbyte
        db      $1C
        dw      XT_LITbyte
        db      $03
        dw      XT_DO
        dw      XT_LITbyte
        db      $10
        dw      XT_RANDOM_BELOW
        dw      XT_I
        dw      XT_LIT
        dw      $FDB0
        dw      XT_plus
        dw      XT_SBbang
        dw      XT_LOOP
        dw      XT_LIT
        dw      $FDAF
        dw      XT_BONE
        dw      XT_RETURN

PRESENTATION_RANDOM_PATTERN_TASK:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_INDEX_ADDR
        dw      XT_SBbang
PRESENTATION_RANDOM_PATTERN_NEXT:
        dw      PRESENTATION_RANDOM_PATTERN
        dw      XT_1
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_INDEX_ADDR
        dw      XT_DUP
        dw      XT_1minusBbang
        dw      XT_Bat
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      PRESENTATION_RANDOM_PATTERN_NEXT
        dw      XT_LIT
        dw      FIXED_PRESENTATION_RESTORE_TABLE
        dw      XT_LOAD_PRESENTATION_30_AND_SET_FDAF
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_CLEAR_TASK_ACTIVE_BIT
        dw      XT_RETURN

; The two presentation tasks execute as children of the question action.
PRESENTATION_PATTERN_ACTIONS:
        db      $02
        dw      PRESENTATION_SOUND_REPEAT_TASK
        dw      PRESENTATION_RANDOM_PATTERN_TASK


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

        db      $0B,$0B,$06,$17,$00,$00,$FF,$FC,$00
        db      $00,$00,$3F,$00,$03,$F0,$00,$00,$F0,$00,$00,$3C,$00,$03,$C0,$00
        db      $00,$0F,$00,$0F,$00,$00,$00,$03,$C0,$3C,$00,$00,$00,$00,$F0,$30
        db      $00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$30,$C0,$00,$00,$00,$00
        db      $0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00
        db      $00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0
        db      $00,$00,$00,$00,$0C,$30,$00,$00,$00,$00,$30,$30,$00,$00,$00,$00
        db      $30,$3C,$00,$00,$00,$00,$F0,$0F,$00,$00,$00,$03,$C0,$03,$C0,$00
        db      $00,$0F,$00,$00,$F0,$00,$00,$3C,$00,$00,$3F,$00,$03,$F0,$00,$00
        db      $00,$FF,$FC,$00,$00,$13,$13,$0A,$27,$00,$00,$00,$01,$55,$55,$00
        db      $00,$00,$00,$00,$00,$00,$55,$00,$01,$54,$00,$00,$00,$00,$00,$05
        db      $40,$00,$00,$05,$40,$00,$00,$00,$00,$10,$00,$00,$00,$00,$10,$00
        db      $00,$00,$01,$40,$00,$00,$00,$00,$05,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$01,$40,$00,$00,$14,$00,$00,$00,$00,$00,$00,$50,$00,$00
        db      $50,$00,$00,$00,$00,$00,$00,$14,$00,$00,$40,$00,$00,$00,$00,$00
        db      $00,$04,$00,$01,$00,$00,$00,$00,$00,$00,$00,$01,$00,$04,$00,$00
        db      $00,$00,$00,$00,$00,$00,$40,$04,$00,$00,$00,$00,$00,$00,$00,$00
        db      $40,$14,$00,$00,$00,$00,$00,$00,$00,$00,$50,$10,$00,$00,$00,$00
        db      $00,$00,$00,$00,$10,$10,$00,$00,$00,$00,$00,$00,$00,$00,$10,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$40,$00,$00,$00,$00,$00,$00
        db      $00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$40,$00,$00
        db      $00,$00,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00
        db      $04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$50
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$10,$00,$00,$00,$00,$00,$00
        db      $00,$00,$10,$10,$00,$00,$00,$00,$00,$00,$00,$00,$10,$14,$00,$00
        db      $00,$00,$00,$00,$00,$00,$50,$04,$00,$00,$00,$00,$00,$00,$00,$00
        db      $40,$04,$00,$00,$00,$00,$00,$00,$00,$00,$40,$01,$00,$00,$00,$00
        db      $00,$00,$00,$01,$00,$00,$40,$00,$00,$00,$00,$00,$00,$04,$00,$00
        db      $50,$00,$00,$00,$00,$00,$00,$14,$00,$00,$14,$00,$00,$00,$00,$00
        db      $00,$50,$00,$00,$05,$00,$00,$00,$00,$00,$01,$40,$00,$00,$01,$40
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$10,$00,$00,$00,$00,$10,$00
        db      $00,$00,$00,$05,$40,$00,$00,$05,$40,$00,$00,$00,$00,$00,$55,$00
        db      $01,$54,$00,$00,$00,$00,$00,$00,$01,$55,$55,$00,$00,$00,$00,$17
        db      $17,$0C,$2F,$00,$00,$00,$00,$02,$AA,$AA,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$0A,$00
        db      $00,$00,$02,$80,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$2A
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00
        db      $00,$28,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$80,$00,$00
        db      $00,$00,$00,$00,$08,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00
        db      $02,$00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00
        db      $20,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$A0,$00,$00,$00
        db      $00,$00,$00,$00,$00,$28,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0A,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$08,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$80,$08,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$80,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$20,$A0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$28,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$08,$A0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$28,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$00,$20,$08,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$80,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$02
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02,$00,$00,$00,$00
        db      $00,$00,$00,$00,$00,$02,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00
        db      $00,$0A,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00
        db      $20,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$08,$00,$00,$00
        db      $00,$00,$00,$00,$00,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00
        db      $02,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$08,$00,$00,$00
        db      $00,$28,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$0A,$00,$00
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$2A
        db      $00,$00,$00,$00,$00,$00,$0A,$00,$00,$00,$02,$80,$00,$00,$00,$00
        db      $00,$00,$00,$AA,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$02
        db      $AA,$AA,$00,$00,$00,$00,$00,$13,$13,$0A,$27,$00,$00,$00,$03,$FF
        db      $FF,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$03,$FC,$00,$00,$00,$00
        db      $00,$0F,$C0,$00,$00,$0F,$C0,$00,$00,$00,$00,$30,$00,$00,$00,$00
        db      $30,$00,$00,$00,$03,$C0,$00,$00,$00,$00,$0F,$00,$00,$00,$0F,$00
        db      $00,$00,$00,$00,$03,$C0,$00,$00,$3C,$00,$00,$00,$00,$00,$00,$F0
        db      $00,$00,$F0,$00,$00,$00,$00,$00,$00,$3C,$00,$00,$C0,$00,$00,$00
        db      $00,$00,$00,$0C,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$0C
        db      $00,$00,$00,$00,$00,$00,$00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00
        db      $00,$00,$C0,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$F0,$30,$00,$00
        db      $00,$00,$00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$00,$00,$00,$00
        db      $30,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3C,$C0,$00,$00,$00,$00
        db      $00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00
        db      $00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00
        db      $00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00
        db      $0C,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3C,$30,$00,$00,$00,$00
        db      $00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$00,$00,$00,$00,$30,$3C
        db      $00,$00,$00,$00,$00,$00,$00,$00,$F0,$0C,$00,$00,$00,$00,$00,$00
        db      $00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$03,$00,$00
        db      $00,$00,$00,$00,$00,$03,$00,$00,$C0,$00,$00,$00,$00,$00,$00,$0C
        db      $00,$00,$F0,$00,$00,$00,$00,$00,$00,$3C,$00,$00,$3C,$00,$00,$00
        db      $00,$00,$00,$F0,$00,$00,$0F,$00,$00,$00,$00,$00,$03,$C0,$00,$00
        db      $03,$C0,$00,$00,$00,$00,$0F,$00,$00,$00,$00,$30,$00,$00,$00,$00
        db      $30,$00,$00,$00,$00,$0F,$C0,$00,$00,$0F,$C0,$00,$00,$00,$00,$00
        db      $FF,$00,$03,$FC,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00
        db      $00,$0F,$0F,$08,$1F,$00,$00,$02,$AA,$AA,$00,$00,$00,$00,$00,$2A
        db      $00,$02,$A0,$00,$00,$00,$02,$80,$00,$00,$0A,$00,$00,$00,$0A,$00
        db      $00,$00,$02,$80,$00,$00,$A0,$00,$00,$00,$00,$28,$00,$00,$80,$00
        db      $00,$00,$00,$08,$00,$02,$00,$00,$00,$00,$00,$02,$00,$0A,$00,$00
        db      $00,$00,$00,$02,$80,$08,$00,$00,$00,$00,$00,$00,$80,$20,$00,$00
        db      $00,$00,$00,$00,$20,$20,$00,$00,$00,$00,$00,$00,$20,$A0,$00,$00
        db      $00,$00,$00,$00,$28,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$A0,$00,$00
        db      $00,$00,$00,$00,$28,$20,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00
        db      $00,$00,$00,$00,$20,$08,$00,$00,$00,$00,$00,$00,$80,$0A,$00,$00
        db      $00,$00,$00,$02,$80,$02,$00,$00,$00,$00,$00,$02,$00,$00,$80,$00
        db      $00,$00,$00,$08,$00,$00,$A0,$00,$00,$00,$00,$28,$00,$00,$0A,$00
        db      $00,$00,$02,$80,$00,$00,$02,$80,$00,$00,$0A,$00,$00,$00,$00,$2A
        db      $00,$02,$A0,$00,$00,$00,$00,$02,$AA,$AA,$00,$00,$00,$0B,$0B,$06
        db      $17,$00,$00,$55,$54,$00,$00,$00,$15,$00,$01,$50,$00,$00,$50,$00
        db      $00,$14,$00,$01,$40,$00,$00,$05,$00,$05,$00,$00,$00,$01,$40,$14
        db      $00,$00,$00,$00,$50,$10,$00,$00,$00,$00,$10,$10,$00,$00,$00,$00
        db      $10,$40,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$40,$00,$00
        db      $00,$00,$04,$40,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$40
        db      $00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$10,$00,$00,$00,$00
        db      $10,$10,$00,$00,$00,$00,$10,$14,$00,$00,$00,$00,$50,$05,$00,$00
        db      $00,$01,$40,$01,$40,$00,$00,$05,$00,$00,$50,$00,$00,$14,$00,$00
        db      $15,$00,$01,$50,$00,$00,$00,$55,$54,$00,$00,$00,$00,$01,$01,$00
        db      $00,$00,$90,$9C,$FF,$B3,$FF,$00,$00,$00,$00,$00,$90,$00,$00,$B3
        db      $FF,$00,$00,$00,$00,$00,$90,$64,$00,$B3,$FF,$00,$00,$00,$F6,$FF
        db      $00,$00,$0A,$00,$E2,$FF,$00,$00,$1E,$00,$F6,$FF,$0A,$00,$CE,$FF
        db      $D8,$FF,$E2,$FF,$EC,$FF,$00,$00,$14,$00,$1E,$00,$28,$00,$32,$00
        db      $FE,$FF,$FE,$FF,$FE,$FF,$F6,$FF,$F6,$FF,$F6,$FF,$EE,$FF,$EE,$FF
        db      $DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF
        db      $DE,$FF,$93,$53,$1D,$55,$93,$53,$93,$53,$47,$4E,$93,$53,$09,$52
        db      $09,$52,$8F,$54,$8F,$54,$47,$4E,$8F,$54,$D1,$4F,$8F,$54,$47,$4E
        db      $8F,$54,$8F,$54,$09,$52,$B9,$4D,$09,$52,$93,$53,$47,$4E,$93,$53
        db      $47,$4E,$47,$4E,$D1,$4F,$D1,$4F,$D1,$4F,$47,$4E,$93,$53,$47,$4E
        db      $D1,$4F,$D1,$4F,$D1,$4F,$B9,$4D,$8F,$54,$B9,$4D,$47,$4E,$47,$4E
        db      $47,$4E,$B9,$4D,$B9,$4D,$8F,$54,$93,$53,$93,$53,$93,$53,$D1,$4F
        db      $93,$53,$93,$53,$93,$53,$8F,$54,$D1,$4F,$09,$52,$D1,$4F,$D1,$4F
        db      $93,$53,$D1,$4F,$47,$4E,$47,$4E,$1D,$55,$D1,$4F,$09,$52,$09,$52
        db      $93,$53,$09,$52,$09,$52,$D1,$4F,$1D,$55,$B9,$4D,$B9,$4D,$B9,$4D
        db      $09,$52,$09,$52,$09,$52,$D1,$4F,$D1,$4F,$47,$4E,$47,$4E,$47,$4E
        db      $47,$4E,$1D,$55,$47,$4E,$47,$4E,$47,$4E,$47,$4E,$8F,$54,$47,$4E
        db      $8F,$54,$47,$4E,$B9,$4D,$47,$4E,$47,$4E,$47,$4E,$93,$53,$09,$52
        db      $B9,$4D,$09,$52,$D1,$4F,$09,$52,$B9,$4D,$09,$52,$93,$53,$93,$53
        db      $D1,$4F,$93,$53,$09,$52,$D1,$4F,$09,$52,$B9,$4D,$B9,$4D,$8F,$54
        db      $09,$52,$B9,$4D,$93,$53,$47,$4E,$93,$53,$B9,$4D,$09,$52,$8F,$54
        db      $8F,$54,$D1,$4F,$8F,$54,$93,$53,$D1,$4F,$93,$53,$47,$4E,$47,$4E
        db      $B9,$4D,$09,$52,$B9,$4D,$09,$52,$B9,$4D,$09,$52,$B9,$4D,$09,$52
        db      $B9,$4D,$22,$55,$2C,$55,$36,$55,$1F,$68,$6F,$77,$20,$6D,$61,$6E
        db      $79,$20,$72,$65,$64,$20,$63,$69,$72,$63,$6C,$65,$73,$20,$61,$72
        db      $65,$20,$74,$68,$65,$72,$65,$20,$24,$68,$6F,$77,$20,$6D,$61,$6E
        db      $79,$20,$79,$65,$6C,$6C,$6F,$77,$20,$63,$69,$72,$63,$6C,$65,$73
        db      $20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$20,$3F,$20,$22,$68,$6F
        db      $77,$20,$6D,$61,$6E,$79,$20,$62,$6C,$75,$65,$20,$63,$69,$72,$63
        db      $6C,$65,$73,$20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$20,$3F,$20
        db      $EA,$55,$50,$56,$72,$56,$A6,$55,$C8,$55,$2E,$56,$0C,$56,$84,$55
        db      $84,$55,$A6,$55,$C8,$55,$EA,$55,$0C,$56,$2E,$56,$50,$56,$72,$56
        db      $0C,$56,$2E,$56,$72,$56,$84,$55,$50,$56,$C8,$55,$EA,$55,$A6,$55
        db      $F4,$40,$94,$41,$34,$42,$D4,$42,$74,$43,$14,$44,$B4,$44,$54,$45
        db      $94,$41,$F4,$40,$74,$43,$34,$42,$14,$44,$54,$45,$54,$45,$B4,$44
        db      $34,$42,$D4,$42,$D4,$42,$14,$44,$B4,$44,$74,$43,$74,$43,$14,$44
        db      $9A,$56,$BA,$56,$DF,$56,$02,$57,$12,$57,$22,$57

CIRCLE_COUNT_SETUP_RENDER:
        rst     $08
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_0
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $11
        dw      XT_0
        dw      XT_DO
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $5768
        dw      XT_at
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_I
        dw      XT_2splat
        dw      XT_plus
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_I
        dw      XT_ARRAY
        dw      $5540
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_I
        dw      XT_ARRAY
        dw      $5562
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LOOP
        dw      XT_RETURN

CIRCLE_COUNT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2FD
        dw      XT_SBbang
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $16
        dw      XT_LIT
        dw      $F2FD
        dw      XT_Bat
        dw      XT_ARRAY
        dw      $5762
        dw      XT_at
        dw      XT_LIT
        dw      $5694
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      CIRCLE_COUNT_SETUP_RENDER
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CIRCLE_COUNT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5732
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CIRCLE_COUNT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5742
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CIRCLE_COUNT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5752
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

CIRCLE_COUNT_ACTIONS:
        db      $04    ; action count
        dw      CIRCLE_COUNT_SETUP_ACTION    ; setup action
        dw      CIRCLE_COUNT_CORRECT_ACTION    ; correct answer
        dw      CIRCLE_COUNT_SECOND_ACTION    ; second answer
        dw      CIRCLE_COUNT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
CIRCLE_COUNT_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_CIRCLE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
CIRCLE_COUNT_V2_3_T1_INIT:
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
        dw      PPQ2_CIRCLE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
CIRCLE_COUNT_V4_5_T3_INIT:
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
        dw      PPQ2_CIRCLE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 5, 7.
CIRCLE_COUNT_V6_7_T5_7_INIT:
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
        dw      PPQ2_CIRCLE_COUNT_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$9C,$FF,$B5,$FF,$00,$00
        db      $00,$00,$00,$90,$00,$00,$B5,$FF,$00,$00,$00,$00,$00,$90,$64,$00
        db      $B5,$FF,$00,$00,$00,$D5,$58,$DF,$58,$E9,$58,$0F,$0F,$0B,$01,$00
        db      $0F,$00,$0F,$00,$0D,$02,$01,$0F,$0E,$01,$06,$00,$09,$00,$09,$09
        db      $0F,$00,$09,$C9,$FF,$EC,$FF,$00,$00,$23,$00,$B5,$FF,$55,$00,$B5
        db      $FF,$32,$00,$23,$00,$A1,$FF,$A1,$FF,$46,$00,$46,$00,$24,$00,$9D
        db      $FF,$CB,$FF,$D0,$FF,$12,$00,$08,$00,$03,$00,$EE,$FF,$D4,$FF,$00
        db      $00,$D0,$FF,$03,$00,$C6,$FF,$C6,$FF,$03,$00,$CA,$FF,$FE,$FF,$00
        db      $00,$01,$00,$03,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $02,$00,$00,$00,$00,$03,$00,$02,$00,$00,$00,$00,$00,$02,$00,$00
        db      $03,$00,$02,$00,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00
        db      $00,$00,$08,$07,$01,$00,$00,$00,$00,$01,$00,$01,$00,$02,$00,$00
        db      $00,$00,$03,$00,$02,$00,$00,$00,$00,$00,$00,$00,$08,$00,$00,$07
        db      $06,$00,$00,$05,$00,$00,$00,$00,$04,$03,$00,$01,$00,$00,$02,$03
        db      $00,$01,$00,$00,$00,$00,$00,$00,$01,$02,$00,$00,$00,$00,$00,$03
        db      $04,$05,$00,$08,$00,$00,$00,$02,$00,$01,$00,$00,$02,$00,$01,$00
        db      $02,$00,$00,$00,$00,$00,$01,$00,$00,$04,$05,$00,$00,$08,$07,$06
        db      $00,$01,$02,$00,$00,$01,$00,$02,$00,$03,$00,$02,$00,$01,$03,$00
        db      $00,$00,$00,$00,$08,$00,$01,$00,$00,$00,$01,$02,$07,$00,$00,$00
        db      $00,$06,$00,$00,$08,$00,$07,$00,$06,$03,$00,$00,$00,$00,$00,$08
        db      $01,$02,$00,$00,$01,$00,$00,$00,$03,$01,$02,$03,$00,$00,$00,$00
        db      $00,$00,$00,$01,$00,$03,$04,$05,$00,$00,$00,$01,$00,$00,$06,$07
        db      $01,$02,$03,$00,$00,$00,$00,$01,$02,$03,$00,$00,$00,$00,$00,$4D
        db      $59,$5C,$59,$6B,$59,$7A,$59,$89,$59,$98,$59,$A7,$59,$B6,$59,$C5
        db      $59,$D4,$59,$E3,$59,$F2,$59,$01,$5A,$10,$5A,$1F,$5A,$2E,$5A,$F4
        db      $40,$94,$41,$34,$42,$34,$42,$D4,$42,$D4,$42,$74,$43,$74,$43,$14
        db      $44,$14,$44,$B4,$44,$B4,$44,$B4,$44,$54,$45,$54,$45,$54,$45,$94
        db      $41,$94,$41,$D4,$42,$34,$42,$34,$42,$D4,$42,$D4,$42,$74,$43,$D4
        db      $42,$B4,$44,$74,$43,$74,$43,$14,$44,$D4,$42,$14,$44,$74,$43,$A2
        db      $40,$F4,$40,$74,$43,$D4,$42,$74,$43,$94,$41,$14,$44,$14,$44,$74
        db      $43,$54,$45,$14,$44,$54,$45,$54,$45,$B4,$44,$B4,$44,$B4,$44,$34
        db      $42,$34,$42,$94,$41,$74,$43,$14,$44,$34,$42,$34,$42,$B4,$44,$34
        db      $42,$74,$43,$D4,$42,$14,$44,$74,$43,$14,$44,$74,$43,$14,$44

LINE_COUNT_SETUP_THREAD:
        rst     $08
        dw      XT_0
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_SET_CURRENT_OBJECT_MODE_1
        dw      XT_LIT
        dw      $FFA6
        dw      XT_LITbyte
        db      $13
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $0F
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $5911
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_AXIS_A
        dw      XT_I
        dw      XT_ARRAY
        dw      $592F
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_AXIS_B
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5A3D
        dw      XT_at
        dw      XT_I
        dw      XT_plus
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_BYTE_18
        dw      XT_DRAW_OBJECT_AND_SAVE_AXES
        dw      XT_LOOP
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN

LINE_COUNT_PRESENT_THREAD:
        rst     $08
        dw      XT_LIT
        dw      $F2FC
        dw      XT_Bat
        dw      XT_RETURN

        db      $21,$68,$6F,$77,$20
        db      $6D,$61,$6E,$79,$20,$69,$6E,$74,$65,$72,$73,$65,$63,$74,$69,$6F
        db      $6E,$73,$20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$3F,$19,$68,$6F
        db      $77,$20,$6D,$61,$6E,$79,$20,$6C,$69,$6E,$65,$73,$20,$61,$72,$65
        db      $20,$74,$68,$65,$72,$65,$3F,$29,$5B,$4B,$5B

LINE_COUNT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF9C
        dw      XT_LITbyte
        db      $14
        dw      LINE_COUNT_PRESENT_THREAD
        dw      XT_ARRAY
        dw      $5B65
        dw      XT_at
        dw      XT_LIT
        dw      $58F3
        dw      XT_LIT
        dw      FIXED_PRESENTATION_PATTERN
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $58F9
        dw      CFG0_XT_LOAD_PRESENTATION_TABLE
        dw      LINE_COUNT_SETUP_THREAD
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LINE_COUNT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      LINE_COUNT_PRESENT_THREAD
        dw      XT_0BRANCH
        dw      LINE_COUNT_CORRECT_ACTION_C_1
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5A7D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_BRANCH
        dw      LINE_COUNT_CORRECT_ACTION_C_2
LINE_COUNT_CORRECT_ACTION_C_1:
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5A5D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
LINE_COUNT_CORRECT_ACTION_C_2:
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      PRESENTATION_PATTERN_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $58F9
        dw      CFG0_XT_LOAD_PRESENTATION_TABLE
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LINE_COUNT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5A9D
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LINE_COUNT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $5ABD
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

LINE_COUNT_ACTIONS:
        db      $04    ; action count
        dw      LINE_COUNT_SETUP_ACTION    ; setup action
        dw      LINE_COUNT_CORRECT_ACTION    ; correct answer
        dw      LINE_COUNT_SECOND_ACTION    ; second answer
        dw      LINE_COUNT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 0.
LINE_COUNT_V0_1_T0_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 1.
LINE_COUNT_V2_4_T1_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 2.
LINE_COUNT_V5_7_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $05
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 4.
LINE_COUNT_V8_11_T4_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
LINE_COUNT_V12_15_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $0C
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LIT
        dw      $F2FC
        dw      XT_BZERO
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 3, 6, 7.
LINE_COUNT_V4_15_T3_6_7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $0C
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $04
        dw      XT_plus
        dw      CFG0_XT_SET_QUESTION_VARIANT_BYTE
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      $F2FC
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_LINE_COUNT_ACTIONS
        dw      XT_RETURN
FIGURE_MIRROR_CORRECT_STATE_1:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $0A
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_STATE_2:
        rst     $08
        dw      XT_LITbyte
        db      $30
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_SOUND_PAIR_0F_00
        dw      XT_LIT
        dw      $F2F9
        dw      XT_BZERO
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      XT_LITbyte
        db      $40
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_THREAD_1:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_05
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_STATE_3:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F2FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_STATE_4:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_STATE_5:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F2FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_STATE_6:
        rst     $08
        dw      XT_LIT
        dw      $F2FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F2FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F2F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_LOOP_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      FIGURE_MIRROR_CORRECT_STATE_2
FIGURE_MIRROR_CORRECT_LOOP_1_R_1:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_3
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_1
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_1
        dw      FIGURE_MIRROR_CORRECT_STATE_1
FIGURE_MIRROR_CORRECT_LOOP_1_R_2:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_5
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_2
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_6
        dw      XT_0
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_2
        dw      FIGURE_MIRROR_CORRECT_STATE_2
FIGURE_MIRROR_CORRECT_LOOP_1_R_3:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_3
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_3
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_1_R_3
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_LOOP_2:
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
        db      $04
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_2
FIGURE_MIRROR_CORRECT_LOOP_2_R_1:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_3
        dw      XT_LITbyte
        db      $03
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_1
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_1
        dw      FIGURE_MIRROR_CORRECT_STATE_1
FIGURE_MIRROR_CORRECT_LOOP_2_R_2:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_5
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_2
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_6
        dw      XT_0
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_2
        dw      FIGURE_MIRROR_CORRECT_STATE_2
FIGURE_MIRROR_CORRECT_LOOP_2_R_3:
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_3
        dw      XT_LITbyte
        db      $04
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_3
        dw      XT_LIT
        dw      $F2FA
        dw      XT_BZERO
        dw      FIGURE_MIRROR_CORRECT_THREAD_1
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      FIGURE_MIRROR_CORRECT_STATE_4
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_LOOP_2_R_3
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_THREAD_2:
        rst     $08
        dw      FIGURE_MIRROR_CORRECT_LOOP_2
        dw      FIGURE_MIRROR_CORRECT_LOOP_1
        dw      XT_RETURN

        db      $11
        db      $13,$09,$14,$00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00,$00,$15
        db      $54,$00,$00,$00,$00,$00,$00,$00,$15,$D4,$00,$00,$00,$00,$00,$00
        db      $00,$57,$F4,$00,$00,$00,$00,$00,$00,$00,$53,$C5,$00,$00,$00,$00
        db      $00,$00,$00,$5F,$F5,$00,$00,$00,$00,$00,$00,$01,$5D,$75,$40,$00
        db      $00,$00,$00,$00,$00,$57,$D5,$00,$00,$00,$00,$00,$00,$01,$57,$D5
        db      $40,$00,$00,$00,$00,$00,$05,$5F,$FD,$40,$00,$00,$00,$00,$00,$01
        db      $FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FB,$FB,$C0,$00,$00,$00,$00
        db      $00,$03,$EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00
        db      $A0,$00,$00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C
        db      $00,$55,$40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF
        db      $7F,$D5,$5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF
        db      $FE,$AA,$AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40
        db      $00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00
        db      $15,$D4,$00,$00,$00,$00,$00,$00,$00,$57,$F4,$00,$00,$00,$00,$00
        db      $00,$00,$5F,$F5,$00,$00,$00,$00,$00,$00,$00,$5F,$F5,$00,$00,$00
        db      $00,$00,$00,$01,$5D,$75,$40,$00,$00,$00,$00,$00,$00,$57,$D5,$00
        db      $00,$00,$00,$00,$00,$01,$57,$D5,$40,$00,$00,$00,$00,$00,$05,$5F
        db      $FD,$40,$00,$00,$00,$00,$00,$01,$FF,$FF,$C0,$00,$00,$00,$00,$00
        db      $00,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03,$EA,$EA,$F0,$00,$00,$00
        db      $00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00,$00,$0F,$0A,$A8,$3C,$00
        db      $19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55,$40,$00,$00,$03,$C2,$A0
        db      $F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5,$5F,$55,$70,$FF,$F5,$55
        db      $5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA,$AA,$AB,$FF,$FF,$F0,$11
        db      $11,$09,$12,$00,$00,$00,$05,$50,$00,$00,$00,$00,$00,$00,$00,$15
        db      $54,$00,$00,$00,$00,$00,$00,$00,$15,$55,$00,$00,$00,$00,$00,$00
        db      $00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$55,$F5,$40,$00,$00,$00
        db      $00,$00,$01,$57,$F5,$10,$00,$00,$00,$00,$00,$00,$57,$D5,$40,$00
        db      $00,$00,$00,$00,$05,$5F,$F5,$50,$00,$00,$00,$00,$00,$05,$DF,$DD
        db      $C0,$00,$00,$00,$00,$00,$01,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03
        db      $EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00
        db      $00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55
        db      $40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5
        db      $5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA
        db      $AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00
        db      $00,$00,$00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$00,$15,$54
        db      $00,$00,$00,$00,$00,$00,$00,$55,$70,$00,$00,$00,$00,$00,$00,$00
        db      $54,$C0,$00,$00,$00,$00,$00,$00,$00,$5F,$F0,$00,$00,$00,$00,$00
        db      $00,$01,$5F,$74,$00,$00,$00,$00,$00,$00,$00,$57,$D4,$00,$00,$00
        db      $00,$00,$00,$01,$57,$D5,$00,$00,$00,$00,$00,$00,$05,$5F,$F7,$00
        db      $00,$00,$00,$00,$00,$01,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FB
        db      $FB,$C0,$00,$00,$00,$00,$00,$03,$EA,$EA,$F0,$00,$00,$00,$00,$00
        db      $03,$EA,$AA,$F0,$00,$00,$A0,$00,$00,$0F,$0A,$A8,$3C,$00,$19,$00
        db      $00,$00,$0F,$0A,$A8,$3C,$00,$55,$40,$00,$00,$03,$C2,$A0,$F0,$00
        db      $55,$40,$FF,$F5,$55,$FF,$7F,$D5,$5F,$55,$70,$FF,$F5,$55,$5F,$7D
        db      $55,$5F,$D5,$F0,$FF,$FF,$FE,$AA,$AA,$AB,$FF,$FF,$F0,$11,$13,$09
        db      $14,$00,$00,$00,$05,$50,$00,$00,$00,$00,$00,$00,$00,$05,$54,$00
        db      $00,$00,$00,$00,$00,$00,$17,$54,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $D5,$00,$00,$00,$00,$00,$00,$00,$03,$15,$00,$00,$00,$00,$00,$00
        db      $00,$0F,$F5,$00,$00,$00,$00,$00,$00,$00,$1D,$F5,$40,$00,$00,$00
        db      $00,$00,$00,$17,$D5,$00,$00,$00,$00,$00,$00,$00,$57,$D5,$40,$00
        db      $00,$00,$00,$00,$00,$5F,$FD,$40,$00,$00,$00,$00,$00,$00,$FF,$FF
        db      $C0,$00,$00,$00,$00,$00,$00,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03
        db      $EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00
        db      $00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55
        db      $40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5
        db      $5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA
        db      $AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00
        db      $00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$15,$D4
        db      $00,$00,$00,$00,$00,$00,$00,$57,$F4,$00,$02,$00,$00,$00,$00,$00
        db      $53,$C5,$00,$02,$00,$00,$00,$00,$00,$5F,$F5,$00,$02,$00,$00,$00
        db      $00,$01,$5D,$75,$40,$02,$00,$00,$00,$00,$00,$57,$D5,$00,$02,$00
        db      $00,$00,$00,$01,$57,$D5,$40,$02,$00,$00,$00,$00,$05,$5F,$FD,$40
        db      $02,$00,$00,$00,$00,$01,$FF,$FF,$C0,$03,$C0,$00,$00,$00,$00,$FB
        db      $FB,$F0,$0F,$C0,$00,$00,$00,$03,$EA,$EA,$FC,$3E,$00,$00,$00,$00
        db      $03,$EA,$AA,$3F,$F2,$00,$A0,$00,$00,$0F,$0A,$A8,$0F,$C2,$19,$00
        db      $00,$00,$0F,$0A,$A8,$03,$00,$55,$40,$00,$00,$03,$C2,$A0,$00,$00
        db      $55,$40,$FF,$F5,$55,$FF,$55,$55,$5F,$55,$70,$FF,$F5,$55,$5F,$55
        db      $55,$5F,$D5,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 20 rows; 180 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_01:
        db      $11,$13,$09,$14    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00
        db      $00,$00,$00,$15,$54,$00,$00,$00,$00
        db      $00,$00,$00,$15,$D4,$00,$00,$00,$00
        db      $00,$00,$00,$57,$F4,$00,$00,$00,$00
        db      $00,$00,$00,$53,$C5,$00,$00,$00,$00
        db      $00,$00,$00,$5F,$F5,$00,$00,$00,$20
        db      $00,$00,$01,$5D,$75,$40,$00,$00,$80
        db      $00,$00,$00,$57,$D5,$00,$00,$02,$00
        db      $00,$00,$01,$57,$D5,$40,$00,$08,$00
        db      $00,$00,$05,$5F,$FD,$40,$00,$20,$00
        db      $00,$00,$01,$FF,$FF,$C0,$03,$C0,$00
        db      $00,$00,$00,$FB,$FB,$F0,$0F,$C0,$00
        db      $00,$00,$03,$EA,$EA,$FC,$3E,$00,$00
        db      $00,$00,$03,$EA,$AA,$3F,$F0,$00,$A0
        db      $00,$00,$0F,$0A,$A8,$0F,$C0,$19,$00
        db      $00,$00,$0F,$0A,$A8,$03,$00,$55,$40
        db      $00,$00,$03,$C2,$A0,$00,$00,$55,$40
        db      $FF,$F5,$55,$FF,$55,$55,$5F,$55,$70
        db      $FF,$F5,$55,$5F,$55,$55,$5F,$D5,$F0
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0
        db      $11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00
        db      $00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$15,$D4
        db      $00,$00,$00,$00,$00,$20,$00,$57,$F4,$00,$00,$00,$00,$00,$20,$00
        db      $53,$C5,$00,$00,$00,$00,$00,$20,$00,$5F,$F5,$00,$00,$00,$00,$00
        db      $20,$01,$5D,$75,$40,$00,$00,$00,$00,$20,$00,$57,$D5,$00,$00,$00
        db      $00,$00,$20,$01,$57,$D5,$40,$00,$00,$00,$00,$20,$05,$5F,$FD,$40
        db      $00,$00,$00,$00,$F0,$01,$FF,$FF,$C0,$00,$00,$00,$00,$FC,$03,$FB
        db      $FB,$C0,$00,$00,$00,$00,$2F,$0F,$EA,$EA,$F0,$00,$00,$00,$00,$23
        db      $FF,$2A,$AA,$F0,$00,$00,$A0,$00,$20,$FC,$0A,$A8,$3C,$00,$19,$00
        db      $00,$00,$30,$0A,$A8,$3C,$00,$55,$40,$00,$00,$00,$02,$A0,$F0,$00
        db      $55,$40,$FF,$F5,$55,$55,$7F,$D5,$5F,$55,$70,$FF,$F5,$55,$55,$7D
        db      $55,$5F,$D5,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 20 rows; 180 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_02:
        db      $12,$13,$09,$14    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$50,$00,$00,$00,$00
        db      $00,$00,$00,$05,$55,$00,$00,$00,$00
        db      $00,$00,$00,$05,$75,$00,$00,$00,$00
        db      $00,$00,$00,$15,$FD,$00,$00,$00,$00
        db      $00,$00,$00,$14,$F1,$40,$00,$00,$00
        db      $80,$00,$00,$17,$FD,$40,$00,$00,$00
        db      $20,$00,$00,$57,$5D,$50,$00,$00,$00
        db      $08,$00,$00,$15,$F5,$40,$00,$00,$00
        db      $02,$00,$00,$55,$F5,$50,$00,$00,$00
        db      $00,$80,$01,$57,$FF,$50,$00,$00,$00
        db      $00,$3C,$00,$7F,$FF,$F0,$00,$00,$00
        db      $00,$3F,$00,$FE,$FE,$F0,$00,$00,$00
        db      $00,$0B,$C3,$FA,$BA,$BC,$00,$00,$00
        db      $00,$00,$FF,$CA,$AA,$BC,$00,$00,$28
        db      $00,$00,$3F,$02,$AA,$0F,$00,$06,$40
        db      $00,$00,$0C,$02,$AA,$0F,$00,$15,$50
        db      $00,$00,$00,$00,$A8,$3C,$00,$15,$50
        db      $3F,$FD,$55,$55,$5F,$F5,$57,$D5,$5C
        db      $3F,$FD,$55,$55,$5F,$55,$57,$F5,$7C
        db      $3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 8 bytes/row = 32 pixels, 14 rows; 112 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_03:
        db      $10,$FF,$08,$0E    ; X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $55,$55,$55,$55,$55,$55,$55,$55
        db      $50,$00,$00,$00,$00,$00,$00,$05
        db      $50,$00,$00,$00,$00,$00,$00,$05
        db      $00,$00,$90,$B0,$FF,$BA,$FF
        db      $00,$00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90
        db      $50,$00,$BA,$FF,$00,$00,$00,$0D,$00,$00,$00,$00,$0C,$0D,$07,$07
        db      $9B,$65,$A5,$65,$AF,$65,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20
        db      $68,$65,$72,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65
        db      $20,$3F,$13,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20
        db      $73,$61,$6D,$65,$20,$3F,$0E,$00,$81,$05,$C1,$5E,$06,$B7,$63,$08
        db      $6F,$64,$06,$B7,$63,$08,$6F,$64,$05,$C1,$5E,$06,$79,$5F,$05,$C1
        db      $5E,$06,$79,$5F,$05,$C1,$5E,$06,$47,$62,$08,$FF,$62,$06,$47,$62
        db      $08,$FF,$62,$00,$FB,$65,$04,$00,$81,$08,$C1,$5E,$08,$D7,$60,$08
        db      $C1,$5E,$08,$8F,$61,$00,$2B,$66,$02,$00,$81,$08,$C1,$5E,$08,$31
        db      $60,$00,$3D,$66,$C8,$65,$E4,$65

FIGURE_MIRROR_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF74
        dw      XT_LITbyte
        db      $14
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $6646
        dw      XT_at
        dw      XT_LIT
        dw      $65C2
        dw      XT_LIT
        dw      $65B9
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $65F8
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $57
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MIRROR_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_zeroequal
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_CORRECT_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
FIGURE_MIRROR_CORRECT_ACTION_C:
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $62FF
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      FIGURE_MIRROR_CORRECT_THREAD_2
        dw      XT_LIT
        dw      $FFEF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $663A
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $56
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MIRROR_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_0BRANCH
        dw      FIGURE_MIRROR_SECOND_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
FIGURE_MIRROR_SECOND_ACTION_C:
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $62FF
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFEF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6628
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFE3
        dw      XT_LITbyte
        db      $04
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MIRROR_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LIT
        dw      $FFD8
        dw      XT_LITbyte
        db      $05
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $646F
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFEF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $6628
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LITbyte
        db      $3C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $6527
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_LIT
        dw      $FFE3
        dw      XT_LITbyte
        db      $04
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      SHARED_ANIMATION_ACTIONS
        dw      XT_START_COUNTED_ACTION_LIST
        dw      XT_YIELD_ACTION_TASK
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

FIGURE_MIRROR_ACTIONS:
        db      $04    ; action count
        dw      FIGURE_MIRROR_SETUP_ACTION    ; setup action
        dw      FIGURE_MIRROR_CORRECT_ACTION    ; correct answer
        dw      FIGURE_MIRROR_SECOND_ACTION    ; second answer
        dw      FIGURE_MIRROR_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 0, 3.
FIGURE_MIRROR_V0_1_T0_3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $02
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_FIGURE_MIRROR_ACTIONS
        dw      XT_RETURN
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 39 rows; 429 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_02:
        db      $16,$FF,$0B,$27    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$30,$00,$00,$00,$00
        db      $00,$00,$00,$00,$C0,$00,$0C,$00,$00,$00,$00
        db      $00,$00,$00,$03,$3C,$00,$C3,$00,$00,$00,$00
        db      $00,$00,$00,$03,$C1,$55,$3F,$00,$00,$00,$00
        db      $00,$00,$00,$03,$05,$55,$CF,$00,$00,$00,$00
        db      $00,$00,$00,$0C,$1F,$FC,$03,$C0,$00,$00,$00
        db      $00,$00,$00,$0C,$40,$F0,$13,$C0,$00,$00,$00
        db      $00,$00,$00,$30,$DF,$0F,$73,$C0,$00,$00,$00
        db      $00,$00,$00,$7C,$DA,$0A,$73,$D0,$00,$00,$00
        db      $00,$00,$00,$7C,$D8,$52,$73,$D0,$00,$00,$00
        db      $00,$00,$05,$70,$5F,$FF,$50,$D5,$00,$00,$00
        db      $00,$00,$15,$40,$F0,$F0,$F0,$05,$40,$00,$00
        db      $00,$00,$54,$03,$FC,$F3,$FC,$01,$50,$00,$00
        db      $00,$01,$50,$43,$3F,$FF,$CC,$10,$55,$00,$00
        db      $00,$15,$41,$53,$C3,$FC,$3C,$54,$15,$40,$00
        db      $00,$55,$05,$54,$F4,$01,$F1,$55,$05,$50,$00
        db      $01,$54,$10,$14,$3D,$57,$C1,$50,$01,$55,$00
        db      $04,$00,$45,$05,$00,$00,$05,$41,$40,$05,$40
        db      $10,$54,$00,$45,$FF,$5F,$F5,$04,$01,$41,$50
        db      $41,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$54
        db      $41,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$15
        db      $41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$55
        db      $45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$51,$54
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$50
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 36 rows; 396 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_03:
        db      $17,$FC,$0B,$24    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$01,$55,$40,$00,$00,$00,$00
        db      $00,$00,$00,$00,$05,$55,$50,$00,$00,$00,$00
        db      $00,$00,$00,$00,$17,$FF,$D4,$00,$00,$00,$00
        db      $00,$00,$00,$00,$10,$3C,$04,$00,$00,$00,$00
        db      $00,$00,$00,$0F,$77,$C3,$DD,$F0,$00,$00,$00
        db      $00,$00,$00,$3C,$76,$82,$9D,$3C,$00,$00,$00
        db      $00,$00,$00,$0C,$76,$40,$9D,$30,$00,$00,$00
        db      $00,$00,$00,$0F,$50,$00,$00,$F1,$50,$00,$00
        db      $00,$00,$01,$40,$C0,$FC,$30,$01,$55,$00,$00
        db      $00,$00,$15,$54,$33,$00,$C3,$01,$55,$00,$00
        db      $00,$01,$55,$54,$0F,$FF,$0C,$01,$55,$40,$00
        db      $00,$15,$55,$50,$7D,$FC,$F0,$C0,$55,$54,$00
        db      $00,$15,$55,$01,$55,$FF,$03,$00,$14,$14,$00
        db      $01,$40,$00,$55,$55,$5F,$FC,$10,$00,$01,$00
        db      $05,$55,$55,$55,$45,$FF,$00,$15,$50,$40,$40
        db      $55,$55,$55,$54,$00,$00,$0F,$55,$51,$54,$54
        db      $55,$55,$55,$00,$15,$40,$D5,$15,$41,$54,$14
        db      $55,$55,$40,$00,$FF,$F0,$00,$00,$05,$55,$15
        db      $15,$54,$00,$43,$FF,$FF,$3F,$00,$05,$54,$15
        db      $00,$00,$15,$4F,$FF,$FF,$FF,$F0,$55,$54,$15
        db      $00,$00,$55,$0F,$FF,$FF,$FF,$F0,$55,$54,$55
        db      $00,$00,$55,$0F,$FF,$FF,$FF,$F0,$15,$50,$04
        db      $00,$00,$55,$03,$FF,$C3,$FF,$C0,$15,$50,$00
        db      $00,$00,$55,$13,$FF,$F7,$FF,$C5,$15,$40,$00
        db      $00,$00,$55,$14,$3F,$FF,$FC,$04,$55,$00,$00
        db      $00,$00,$55,$15,$40,$FF,$00,$10,$54,$00,$00
        db      $00,$00,$15,$15,$50,$00,$15,$51,$54,$00,$00
        db      $00,$00,$05,$15,$45,$55,$45,$51,$50,$00,$00
        db      $00,$00,$05,$01,$55,$01,$55,$41,$50,$00,$00
        db      $00,$00,$05,$40,$00,$00,$00,$01,$40,$00,$00
        db      $00,$00,$05,$40,$00,$00,$00,$05,$40,$00,$00
        db      $00,$00,$05,$50,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$01,$50,$00,$00,$03,$77,$50,$00,$00
        db      $00,$00,$0D,$CF,$00,$00,$3F,$FF,$F0,$00,$00
        db      $00,$00,$F3,$30,$C0,$00,$C0,$CC,$CC,$00,$00
        db      $00,$00,$F3,$30,$C0,$00,$C0,$CC,$CC,$00,$00
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 39 rows; 429 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_04:
        db      $16,$FF,$0B,$27    ; X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00
        db      $00,$00,$00,$55,$7D,$00,$00,$55,$00,$00,$00
        db      $00,$00,$01,$50,$FF,$C0,$01,$51,$40,$00,$00
        db      $00,$00,$05,$40,$FF,$F0,$05,$50,$50,$00,$00
        db      $00,$00,$15,$00,$3F,$FF,$45,$14,$54,$00,$00
        db      $00,$00,$54,$00,$3F,$F3,$1D,$C4,$15,$00,$00
        db      $00,$01,$54,$00,$3F,$30,$35,$F0,$05,$40,$00
        db      $00,$05,$50,$3D,$33,$33,$FF,$C0,$01,$50,$00
        db      $00,$15,$40,$F1,$33,$0F,$FF,$F0,$01,$54,$00
        db      $00,$55,$00,$31,$33,$3C,$F3,$00,$00,$55,$00
        db      $01,$54,$00,$3C,$C3,$33,$33,$F0,$00,$15,$40
        db      $05,$50,$00,$00,$0C,$33,$30,$00,$00,$15,$50
        db      $15,$54,$00,$13,$C0,$33,$3F,$00,$00,$05,$54
        db      $55,$55,$55,$53,$3F,$33,$00,$55,$00,$00,$55
        db      $55,$55,$55,$53,$C3,$33,$CC,$55,$55,$14,$55
        db      $50,$55,$55,$54,$F4,$00,$01,$55,$55,$55,$50
        db      $00,$01,$50,$04,$3D,$57,$C1,$40,$15,$55,$55
        db      $00,$00,$05,$45,$00,$00,$05,$45,$50,$00,$00
        db      $01,$54,$00,$45,$FF,$5F,$F5,$04,$05,$50,$00
        db      $01,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$00
        db      $01,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$00
        db      $05,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$00
        db      $05,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$00
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$50,$00
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$00
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH, PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 40 rows; 440 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_10:
        db      $16,$00,$0B,$28    ; X reference, Y reference, source-byte width, height
        db      $30,$CC,$00,$00,$00,$00,$00,$00,$00,$00,$3F
        db      $F0,$CC,$00,$00,$00,$00,$00,$00,$00,$00,$03
        db      $F0,$00,$00,$00,$00,$00,$00,$00,$00,$30,$F3
        db      $FF,$FC,$03,$00,$00,$00,$00,$00,$03,$CC,$0F
        db      $3F,$FF,$FF,$00,$05,$55,$40,$00,$03,$FF,$FF
        db      $15,$7F,$00,$00,$15,$55,$50,$00,$0F,$FF,$F0
        db      $01,$5D,$00,$00,$1F,$FF,$D0,$00,$0F,$D5,$40
        db      $00,$55,$00,$00,$40,$F0,$14,$00,$03,$54,$00
        db      $00,$55,$00,$0D,$DF,$0F,$77,$00,$00,$54,$00
        db      $01,$54,$00,$31,$DA,$0A,$74,$C0,$00,$55,$00
        db      $00,$54,$00,$0D,$D8,$52,$77,$00,$00,$55,$00
        db      $01,$54,$00,$0C,$5F,$FF,$53,$00,$00,$55,$00
        db      $01,$50,$00,$00,$F0,$F0,$F0,$00,$00,$55,$00
        db      $05,$50,$00,$03,$FC,$F3,$FC,$00,$00,$15,$00
        db      $05,$50,$00,$43,$3F,$FF,$CC,$10,$00,$15,$40
        db      $05,$50,$01,$53,$C3,$FC,$3C,$54,$00,$15,$40
        db      $15,$50,$05,$54,$F4,$01,$F1,$55,$00,$15,$50
        db      $15,$50,$10,$14,$3D,$57,$C1,$50,$00,$15,$50
        db      $14,$00,$45,$05,$00,$00,$05,$41,$40,$05,$50
        db      $10,$54,$00,$45,$FF,$5F,$F5,$04,$01,$41,$54
        db      $41,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$54
        db      $41,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$15
        db      $41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$55
        db      $45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$51,$54
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$50
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
        db      $16,$00,$0B,$28,$00,$00,$03,$FF,$C0,$00,$00,$00,$00,$00,$3F,$00
        db      $00,$0F,$FC,$3C,$00,$00,$00,$00,$00,$03,$00,$01,$FF,$FF,$0F,$00
        db      $00,$00,$00,$30,$F3,$00,$15,$FF,$F3,$00,$00,$00,$00,$03,$CC,$0F
        db      $00,$17,$7F,$33,$00,$00,$55,$00,$03,$FF,$FF,$00,$55,$C3,$33,$00
        db      $05,$75,$50,$0F,$FF,$F0,$00,$55,$0F,$30,$03,$D4,$0F,$54,$0F,$D5
        db      $40,$00,$55,$00,$00,$0C,$34,$0F,$D4,$03,$54,$00,$00,$55,$00,$00
        db      $0F,$5B,$CF,$F5,$00,$54,$00,$01,$54,$00,$00,$01,$48,$C0,$0D,$00
        db      $55,$00,$00,$54,$00,$00,$0F,$C0,$3F,$05,$00,$55,$00,$01,$54,$00
        db      $00,$3F,$FD,$03,$04,$00,$55,$00,$01,$50,$00,$00,$F3,$0F,$0A,$54
        db      $00,$55,$00,$05,$50,$00,$00,$F3,$CF,$C1,$DC,$00,$15,$00,$05,$50
        db      $00,$54,$F3,$F0,$F5,$4C,$00,$15,$40,$05,$50,$01,$54,$F4,$FC,$F7
        db      $F0,$00,$15,$40,$15,$50,$05,$54,$34,$0F,$F0,$01,$00,$15,$50,$15
        db      $50,$10,$14,$35,$40,$C1,$50,$00,$15,$50,$14,$00,$45,$05,$01,$7F
        db      $05,$41,$40,$05,$50,$10,$54,$00,$45,$40,$00,$35,$04,$01,$41,$54
        db      $41,$55,$00,$05,$55,$05,$55,$10,$05,$50,$54,$41,$55,$40,$17,$FF
        db      $FF,$FD,$40,$15,$54,$15,$41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50
        db      $55,$45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55,$04,$55,$04,$7F
        db      $FF,$FF,$FF,$D1,$55,$51,$54,$00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55
        db      $40,$50,$00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00,$00,$15,$45
        db      $4F,$FF,$DF,$FF,$14,$55,$00,$00,$00,$15,$41,$50,$FF,$FF,$F0,$11
        db      $54,$00,$00,$00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00,$00,$01
        db      $45,$55,$40,$00,$55,$45,$50,$00,$00,$00,$01,$40,$55,$15,$55,$15
        db      $45,$40,$00,$00,$00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00,$00
        db      $00,$10,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$14,$00,$00,$00
        db      $00,$15,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00,$00,$00,$37,$3C,$00
        db      $00,$FF,$FF,$C0,$00,$00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH native 2-bpp image
; 11 bytes/row = 44 pixels, 40 rows; 440 packed pixel bytes
; Pixels are packed MSB-first in two-bit groups.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_IMG_01:
        db      $16,$00,$0B,$28    ; X reference, Y reference, source-byte width, height
        db      $FC,$00,$00,$00,$00,$00,$00,$00,$00,$33,$0C
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$00,$33,$0F
        db      $CF,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$0F
        db      $F0,$33,$C0,$00,$00,$00,$00,$00,$C0,$3F,$FF
        db      $FF,$FF,$C0,$00,$01,$55,$50,$00,$FF,$FF,$FC
        db      $0F,$FF,$F0,$00,$05,$55,$54,$00,$00,$FD,$54
        db      $01,$57,$F0,$00,$07,$FF,$F4,$00,$00,$75,$40
        db      $00,$15,$C0,$00,$14,$0F,$01,$00,$00,$55,$00
        db      $00,$15,$00,$00,$DD,$F0,$F7,$70,$00,$55,$00
        db      $00,$55,$00,$03,$1D,$A0,$A7,$4C,$00,$15,$40
        db      $00,$55,$00,$00,$DD,$85,$27,$70,$00,$15,$00
        db      $00,$55,$00,$00,$C5,$FF,$F5,$30,$00,$15,$40
        db      $00,$55,$00,$00,$0F,$0F,$0F,$00,$00,$05,$40
        db      $00,$54,$00,$00,$3F,$CF,$3F,$C0,$00,$05,$50
        db      $01,$54,$00,$04,$33,$FF,$FC,$C1,$00,$05,$50
        db      $01,$54,$00,$15,$3C,$3F,$C3,$C5,$40,$05,$50
        db      $05,$54,$00,$55,$4F,$40,$1F,$15,$50,$05,$54
        db      $05,$54,$00,$05,$43,$D5,$7C,$14,$04,$05,$54
        db      $05,$50,$01,$41,$50,$00,$00,$50,$51,$00,$14
        db      $15,$41,$40,$10,$5F,$F5,$FF,$51,$00,$15,$04
        db      $15,$05,$50,$04,$55,$5F,$55,$50,$00,$55,$41
        db      $54,$15,$54,$01,$7F,$FF,$FF,$D4,$01,$55,$41
        db      $55,$05,$54,$01,$FF,$FF,$FF,$F4,$01,$55,$41
        db      $55,$05,$55,$47,$FF,$FF,$FF,$FD,$05,$55,$51
        db      $15,$45,$55,$47,$FF,$FF,$FF,$FD,$10,$55,$10
        db      $05,$01,$55,$03,$FF,$FF,$FF,$FD,$10,$55,$00
        db      $00,$01,$55,$10,$FF,$F0,$FF,$F1,$11,$55,$00
        db      $00,$00,$55,$14,$FF,$F7,$FF,$F1,$51,$54,$00
        db      $00,$00,$15,$44,$0F,$FF,$FF,$05,$41,$54,$00
        db      $00,$00,$05,$41,$00,$3F,$C0,$55,$51,$40,$00
        db      $00,$00,$05,$51,$55,$00,$01,$55,$51,$40,$00
        db      $00,$00,$01,$51,$54,$55,$54,$55,$01,$40,$00
        db      $00,$00,$01,$50,$55,$50,$15,$50,$05,$00,$00
        db      $00,$00,$00,$50,$00,$00,$00,$00,$04,$00,$00
        db      $00,$00,$00,$54,$00,$00,$00,$00,$14,$00,$00
        db      $00,$00,$00,$15,$00,$00,$00,$00,$54,$00,$00
        db      $00,$00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00
        db      $00,$00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00
        db      $40,$20,$38,$30,$CF,$2A,$01,$09
        db      $01,$6D,$FD,$EF,$2B,$09,$01,$88,$00,$35,$2B,$12,$01,$0F,$12,$01
        db      $00,$2E,$2B,$09,$01,$D1,$4F,$F2,$2A,$09,$01,$80,$00,$12,$01,$40
        db      $12,$01,$60,$71,$2B,$12,$01,$08,$A8,$2B,$12,$01,$00,$12,$01,$00
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$09,$01,$F8,$F2,$36,$01,$53,$01,$36
        db      $01,$12,$01,$03,$1C,$02,$EA,$03,$42,$72,$43,$01,$3F,$05,$2A,$01
        db      $E2,$03,$46,$72,$46,$01,$49,$05,$1A,$01,$E6,$71,$53,$01,$F2,$2A
        db      $12,$01,$0F,$12,$01,$00,$2E,$2B,$12,$01,$10,$A8,$2B,$8C,$2B,$FD
        db      $00,$CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$00,$12,$01,$00
        db      $2E,$2B,$12,$01,$03,$A8,$2B,$09,$01,$88,$00,$35,$2B,$12,$01,$0F
        db      $12,$01,$00,$2E,$2B,$09,$01,$D1,$4F,$F2,$2A,$09,$01,$80,$00,$12
        db      $01,$40,$12,$01,$60,$71,$2B,$12,$01,$08,$A8,$2B,$12,$01,$00,$12
        db      $01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$09,$01,$F8,$F2,$36,$01,$53
        db      $01,$36,$01,$12,$01,$03,$1C,$02,$EA,$03,$C4,$72,$43,$01,$3F,$05
        db      $2A,$01,$E2,$03,$C8,$72,$46,$01,$49,$05,$1A,$01,$E6,$71,$53,$01
        db      $F2,$2A,$12,$01,$0F,$12,$01,$00,$2E,$2B,$12,$01,$10,$A8,$2B,$8C
        db      $2B,$FD,$00,$CF,$EA,$71,$5F,$72,$FD,$00

PPQ2_SHARED_DIST_THREAD:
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
        db      $40
        dw      XT_SOUND_WRITE_REGISTER_08
        dw      XT_LITbyte
        db      $00
        dw      XT_SOUND_WRITE_REGISTER_01
        dw      XT_1
        dw      XT_LITbyte
        db      $03
        dw      XT_LITbyte
        db      $03
        dw      XT_1
        dw      XT_LITbyte
        db      $00
        dw      XT_LIT
        dw      $00FF
        dw      XT_LIT
        dw      $FFF9
        dw      XT_SOUND_LOAD_SIX_STATE_BYTES
        dw      XT_RETURN

PICTURE_COUNT_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $1A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $17
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PICTURE_COUNT_DIST_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1D
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ2_SHARED_DIST_THREAD
        dw      XT_LITbyte
        db      $1A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $06
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $03
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PICTURE_COUNT_DIST_THREAD_3:
        rst     $08
        dw      PICTURE_COUNT_DIST_THREAD_1
        dw      PICTURE_COUNT_DIST_THREAD_2
        dw      XT_RETURN

PICTURE_COUNT_CORRECT_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $18
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

PICTURE_COUNT_CORRECT_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $33
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN
PICTURE_COUNT_CORRECT_THREAD_3:
        rst     $08
        dw      PICTURE_COUNT_CORRECT_THREAD_1
        dw      PICTURE_COUNT_CORRECT_THREAD_2
        dw      XT_RETURN

IMAGE_MIRROR_DIST_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $05
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_20
        dw      XT_LITbyte
        db      $1A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $06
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
        db      $0A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      PPQ2_SHARED_DIST_THREAD
        dw      XT_LITbyte
        db      $1A
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_SOUND_PROFILE_REG8_4A
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $11
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_17_DD
        dw      XT_LITbyte
        db      $10
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_DIST_THREAD_3:
        rst     $08
        dw      IMAGE_MIRROR_DIST_THREAD_1
        dw      IMAGE_MIRROR_DIST_THREAD_2
        dw      XT_RETURN

IMAGE_MIRROR_CORRECT_THREAD_1:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_FIRST_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $08
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_CORRECT_THREAD_2:
        rst     $08
        dw      XT_0
        dw      XT_LIT
        dw      SOUND_SECOND_CHANNEL_STATE_ADDR
        dw      XT_SOUND_RECORD_CHANNEL_STATE
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $1B
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_PROFILE_TRIO_80_40_60
        dw      XT_LITbyte
        db      $19
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_LOAD_STATE_PROFILE_03
        dw      XT_SOUND_PAIR_00_00
        dw      XT_LITbyte
        db      $02
        dw      XT_SOUND_SET_CHANNEL_WORD_10
        dw      XT_SOUND_REFRESH_CHANNEL_STATE
        dw      XT_RETURN

IMAGE_MIRROR_CORRECT_THREAD_3:
        rst     $08
        dw      IMAGE_MIRROR_CORRECT_THREAD_1
        dw      IMAGE_MIRROR_CORRECT_THREAD_2
        dw      XT_RETURN

        db      $00,$00,$90,$A6
        db      $FF,$CE,$FF,$40,$03,$00,$00,$00,$00,$00,$B3,$FF,$00,$00,$18,$FC
        db      $00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00
        db      $EF,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$00,$00,$CE,$FF,$40,$03
        db      $00,$00,$00,$00,$00,$B3,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00
        db      $12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18
        db      $FC,$00,$00,$00,$90,$5A,$00,$CE,$FF,$40,$03,$00,$00,$00,$00,$00
        db      $B3,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8
        db      $03,$00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18,$FC,$00,$DA,$74,$05
        db      $75,$30,$75,$04,$00,$81,$09,$01,$6B,$09,$C0,$67,$09,$B2,$6C,$09
        db      $71,$69,$00,$64,$75,$04,$00,$89,$00,$05,$01,$6B,$00,$07,$6E,$6E
        db      $00,$07,$B2,$6C,$40,$07,$6E,$6E,$00,$00,$76,$75,$0A,$02,$02,$00
        db      $06,$09,$0D,$08,$05,$06,$B0,$FF,$00,$00,$50,$00,$B0,$FF,$00,$00
        db      $50,$00,$23,$00,$23,$00,$23,$00,$CC,$FF,$CC,$FF,$CC,$FF,$08,$A6
        db      $FF,$DD,$FF,$23,$00,$5A,$00,$A6,$FF,$DD,$FF,$23,$00,$5A,$00,$23
        db      $00,$23,$00,$23,$00,$23,$00,$CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$0A
        db      $88,$FF,$C4,$FF,$00,$00,$3C,$00,$78,$00,$88,$FF,$C4,$FF,$00,$00
        db      $3C,$00,$78,$00,$23,$00,$23,$00,$23,$00,$23,$00,$23,$00,$CC,$FF
        db      $CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$0C,$88,$FF,$C4,$FF,$00,$00,$3C
        db      $00,$78,$00,$78,$00,$88,$FF,$88,$FF,$C4,$FF,$00,$00,$3C,$00,$78
        db      $00,$23,$00,$23,$00,$23,$00,$23,$00,$23,$00,$F5,$FF,$F5,$FF,$CC
        db      $FF,$CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$01,$6B,$B2,$6C,$C0,$67,$71
        db      $69,$71,$69,$01,$6B,$B2,$6C,$B2,$6C,$C0,$67,$B2,$6C,$B2,$6C,$C0
        db      $67,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$71,$69,$C0,$67,$01,$6B,$71
        db      $69,$01,$6B,$71,$69,$C0,$67,$C0,$67,$01,$6B,$B2,$6C,$C0,$67,$01
        db      $6B,$01,$6B,$C0,$67,$B2,$6C,$01,$6B,$B2,$6C,$B2,$6C,$71,$69,$01
        db      $6B,$71,$69,$B2,$6C,$01,$6B,$71,$69,$B2,$6C,$B2,$6C,$01,$6B,$71
        db      $69,$C0,$67,$0E,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$77,$65,$72
        db      $65,$20,$12,$73,$74,$75,$64,$79,$20,$74,$68,$69,$73,$20,$70,$69
        db      $63,$74,$75,$72,$65,$93,$75,$93,$75,$93,$75,$93,$75,$93,$75,$93
        db      $75,$93,$75,$93,$75,$AC,$75,$AC,$75,$AC,$75,$AC,$75,$AC,$75,$AC
        db      $75,$AC,$75,$AC,$75,$CD,$75,$CD,$75,$CD,$75,$CD,$75,$CD,$75,$CD
        db      $75,$CD,$75,$CD,$75,$F6,$75,$F6,$75,$F6,$75,$F6,$75,$F6,$75,$F6
        db      $75,$F6,$75,$F6,$75,$A0,$75,$A0,$75,$A0,$75,$A0,$75,$A0,$75,$A0
        db      $75,$A0,$75,$A0,$75,$BD,$75,$BD,$75,$BD,$75,$BD,$75,$BD,$75,$BD
        db      $75,$BD,$75,$BD,$75,$E2,$75,$E2,$75,$E2,$75,$E2,$75,$E2,$75,$E2
        db      $75,$E2,$75,$E2,$75,$0F,$76,$0F,$76,$0F,$76,$0F,$76,$0F,$76,$0F
        db      $76,$0F,$76,$0F,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B
        db      $76,$3B,$76,$3B,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B
        db      $76,$3B,$76,$3B,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B
        db      $76,$3B,$76,$3B,$76,$4F,$76,$4F,$76,$4F,$76,$4F,$76,$67,$76,$67
        db      $76,$67,$76,$67,$76,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0
        db      $67,$71,$69,$B2,$6C,$F4,$40,$A2,$40,$F4,$40,$A2,$40,$A2,$40,$F4
        db      $40,$A2,$40,$F4,$40,$F4,$40,$A2,$40,$F4,$40,$94,$41,$A2,$40,$94
        db      $41,$F4,$40,$F4,$40,$F4,$40,$F4,$40,$F4,$40,$34,$42,$F4,$40,$94
        db      $41,$94,$41,$F4,$40,$D4,$42,$34,$42,$A2,$40,$F4,$40,$94,$41,$A2
        db      $40,$34,$42,$D4,$42,$94,$41,$94,$41,$94,$41,$D4,$42,$F4,$40,$34
        db      $42,$02,$40,$94,$41,$D4,$42,$74,$43,$94,$41,$B4,$44,$34,$42,$34
        db      $42,$A2,$40,$74,$43,$94,$41,$34,$42,$02,$40,$D4,$42,$34,$42,$A2
        db      $40,$74,$43,$34,$42,$14,$44,$F4,$40,$02,$40,$94,$41,$D4,$42,$02
        db      $40,$F4,$40,$14,$44,$74,$43,$02,$40,$34,$42,$02,$40,$94,$41,$74
        db      $43,$D4,$42,$A2,$40,$A2,$40,$02,$40,$D4,$42,$F4,$40,$02,$40,$A2
        db      $40,$34,$42,$A2,$40,$D4,$42,$74,$43,$94,$41,$F4,$40,$A2,$40,$34
        db      $42,$D4,$42,$94,$41,$74,$43,$74,$43,$94,$41,$02,$40,$34,$42,$94
        db      $41,$D4,$42,$74,$43,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$61,$75
        db      $B4,$1C,$12,$01,$23,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD
        db      $00,$01,$63,$78,$CF,$4C,$01,$09,$01,$F7,$F2,$53,$01,$A6,$01,$5A
        db      $01,$4C,$01,$FD,$00,$CF,$A8,$1E,$F7,$2C,$25,$01,$A3,$76,$4C,$01
        db      $53,$01,$09,$01,$F7,$F2,$32,$05,$09,$01,$F7,$F2,$44,$05,$F7,$2C
        db      $25,$01,$A3,$76,$4C,$01,$95,$01,$09,$01,$F7,$F2,$53,$01,$A6,$01
        db      $5A,$01,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$E3,$76,$82,$78,$3C,$1D
        db      $E1,$72,$09,$01,$7F,$78,$BB,$22,$F7,$15,$F7,$2C,$25,$01,$23,$77
        db      $82,$78,$F2,$2C,$09,$01,$F7,$F2,$53,$01,$DE,$01,$EA,$03,$A6,$78
        db      $37,$23,$FD,$00

PICTURE_COUNT_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FFC4
        dw      XT_LIT
        dw      $FFDF
        dw      XT_LIT
        dw      $7690
        dw      XT_LIT
        dw      $755B
        dw      XT_LIT
        dw      $758A
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_LIT
        dw      $7893
        dw      XT_SET_OBJ_WORD_48_INCREMENTED
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $5F
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_SCREEN_INTERCEPT_FIXED_ARGS
        dw      XT_LIT
        dw      $FFA1
        dw      XT_LITbyte
        db      $14
        dw      XT_LIT
        dw      $7681
        dw      CFG0_XT_CACHE_AND_APPLY_OBJECT_SETUP
        dw      XT_LITbyte
        db      $28
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7763
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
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

PICTURE_COUNT_ANSWER_THREAD:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_LITbyte
        db      $1E
        dw      XT_plus
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_RETURN

PICTURE_COUNT_CORRECT_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_CORRECT_RANDOM_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $77A3
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PICTURE_COUNT_ANSWER_THREAD
        dw      PICTURE_COUNT_CORRECT_THREAD_3
        dw      XT_LIT
        dw      $7573
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $006C
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

PICTURE_COUNT_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $77E3
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PICTURE_COUNT_ANSWER_THREAD
        dw      XT_LIT
        dw      $6CB2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      PICTURE_COUNT_DIST_THREAD_3
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SET_OBJ_FLAG7_CLEAR_FLAG6
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

PICTURE_COUNT_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_YIELD_ACTION_TASK
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $09
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7823
        dw      XT_at
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      PICTURE_COUNT_ANSWER_THREAD
        dw      XT_LIT
        dw      $6CB2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      PICTURE_COUNT_DIST_THREAD_3
        dw      XT_LITbyte
        db      $32
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SET_OBJ_FLAG7_CLEAR_FLAG6
        dw      XT_SWAP_TASK_THREAD_IP
        dw      XT_LITbyte
        db      $14
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN
PICTURE_COUNT_ACTIONS:
        db      $04    ; action count
        dw      PICTURE_COUNT_SETUP_ACTION    ; setup action
        dw      PICTURE_COUNT_CORRECT_ACTION    ; correct answer
        dw      PICTURE_COUNT_SECOND_ACTION    ; second answer
        dw      PICTURE_COUNT_REMAINING_ACTION    ; remaining answer

; Rooted by tier slot 2.
PICTURE_COUNT_V0_7_T2_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_PICTURE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 3.
PICTURE_COUNT_V8_15_T3_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $08
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_PICTURE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slot 5.
PICTURE_COUNT_V16_23_T5_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $10
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_PICTURE_COUNT_ACTIONS
        dw      XT_RETURN

; Rooted by tier slots 6, 7.
PICTURE_COUNT_V24_31_T6_7_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $08
        dw      XT_RANDOM_BELOW
        dw      XT_LITbyte
        db      $18
        dw      XT_plus
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_PICTURE_COUNT_ACTIONS
        dw      XT_RETURN
        db      $00,$00,$90,$2D,$00,$14,$00,$00,$02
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
        db      $20,$7B,$04,$7B,$20,$7B,$00,$40,$40,$00

IMAGE_MIRROR_SETUP_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      XT_LIT
        dw      $FF7E
        dw      XT_LITbyte
        db      $16
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_ARRAY
        dw      $7B85
        dw      XT_at
        dw      XT_LIT
        dw      $7AFE
        dw      XT_LIT
        dw      $7B39
        dw      CFG0_XT_CONFIGURE_QUESTION_SCENE
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_BARRAY
        dw      $7B8D
        dw      XT_Bat
        dw      XT_STORE_CURRENT_OBJECT_FLAGS_17
        dw      XT_LIT
        dw      $FF97
        dw      XT_LIT
        dw      $FFEE
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LIT
        dw      $6CB2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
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
        dw      XT_LIT
        dw      $FFF6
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
        dw      $6CB2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_LIT
        dw      $7B42
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_SWAP_TASK_THREAD_IP
        dw      IMAGE_MIRROR_CORRECT_THREAD_3
        dw      XT_RESCHEDULE_CURRENT_OBJECT
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_CLEAR_OBJ_WORDS_23_25_27_29
        dw      XT_LIT
        dw      $7B4E
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_LIT
        dw      $0073
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_CLEAR_FLAG5
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_SECOND_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_SECOND_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFF6
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_SECOND_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_SECOND_ACTION_C:
        dw      XT_LIT
        dw      $6CB2
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      IMAGE_MIRROR_DIST_THREAD_3
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $7AD3
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_REMAINING_ACTION:
        rst     $08
        dw      XT_ENTER_ACTION_TASK
        dw      CFG0_XT_PLACE_DISTRACTOR_REMAINING_SLOT
        dw      XT_LITbyte
        db      $28
        dw      XT_LIT
        dw      $FFF6
        dw      CFG0_XT_UPDATE_OTHER_SLOT_OBJECTS
        dw      XT_GET_QUESTION_VARIANT_BYTE
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      IMAGE_MIRROR_REMAINING_ACTION_C
        dw      XT_SET_OBJECT_MODE_1
IMAGE_MIRROR_REMAINING_ACTION_C:
        dw      XT_LIT
        dw      $702A
        dw      XT_APPLY_AND_DRAW_OBJECT
        dw      XT_WAIT_FOR_CHILD_ACTIONS
        dw      XT_YIELD_ACTION_TASK
        dw      XT_RENDER_CURRENT_OBJECT
        dw      XT_SWAP_TASK_THREAD_IP
        dw      IMAGE_MIRROR_DIST_THREAD_3
        dw      XT_SET_OBJECT_MODE_1
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_LITbyte
        db      $1E
        dw      XT_SET_TASK_VECTOR_0D
        dw      XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw      XT_LIT
        dw      $7AD3
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_SET_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_UPDATE_OBJECT_POSITION_DRAW
        dw      XT_SWAP_TASK_THREAD_IP
        dw      CFG0_XT_COMPLETE_QUESTION_ACTION
        dw      XT_RETURN

IMAGE_MIRROR_ACTIONS:
        db      $04    ; action count
        dw      IMAGE_MIRROR_SETUP_ACTION    ; setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION    ; correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION    ; second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION    ; remaining answer

; Rooted by tier slots 1, 4, 6.
IMAGE_MIRROR_V0_3_T1_4_6_INIT:
        rst     $08
        dw      XT_LITbyte
        db      $04
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_LIT
        dw      PPQ2_IMAGE_MIRROR_ACTIONS
        dw      XT_RETURN

; Root tier slot 0.
QUESTION_TIER_0_BUCKET:
        db      $03    ; initializer count
        dw      LINE_COUNT_V0_1_T0_INIT    ; entry 0
        dw      FIGURE_MIRROR_V0_1_T0_3_INIT    ; entry 1
        dw      CIRCLE_COUNT_V0_1_T0_INIT    ; entry 2

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $03    ; initializer count
        dw      LINE_COUNT_V2_4_T1_INIT    ; entry 0
        dw      CIRCLE_COUNT_V2_3_T1_INIT    ; entry 1
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT    ; entry 2

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02    ; initializer count
        dw      LINE_COUNT_V5_7_T2_INIT    ; entry 0
        dw      PICTURE_COUNT_V0_7_T2_INIT    ; entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $04    ; initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT    ; entry 0
        dw      FIGURE_MIRROR_V0_1_T0_3_INIT    ; entry 1
        dw      CIRCLE_COUNT_V4_5_T3_INIT    ; entry 2
        dw      PICTURE_COUNT_V8_15_T3_INIT    ; entry 3

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02    ; initializer count
        dw      LINE_COUNT_V8_11_T4_INIT    ; entry 0
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT    ; entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $03    ; initializer count
        dw      LINE_COUNT_V12_15_T5_INIT    ; entry 0
        dw      CIRCLE_COUNT_V6_7_T5_7_INIT    ; entry 1
        dw      PICTURE_COUNT_V16_23_T5_INIT    ; entry 2

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $03    ; initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT    ; entry 0
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT    ; entry 1
        dw      PICTURE_COUNT_V24_31_T6_7_INIT    ; entry 2

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $03    ; initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT    ; entry 0
        dw      CIRCLE_COUNT_V6_7_T5_7_INIT    ; entry 1
        dw      PICTURE_COUNT_V24_31_T6_7_INIT    ; entry 2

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
