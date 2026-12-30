; Professor Pac-Man program ROM PPS3
; Bank configuration 0, CPU address $8000-$9FFF
; Configuration-0 presentation threads, sound patterns, text and graphics.
; Native mnemonics, threaded tokens, structured records and addressed data.
; See docs/reference/rom-range-inventory.md for physical ranges and source evidence.

        include "src/profpac_common.include"

        org     $8000

; Configuration-0 audio note/pattern byte region. This data is addressed by
; the LIT operands in SOUND_APPLY_PATTERN_* and the paired sound-state update
; words at $3D67/$3DE7; retained as bytes until its subrecord grammar is traced.
SOUND_PATTERN_DATA_8000:
        db      $5E,$5E,$5E,$00,$5E,$00,$5E,$00,$7E,$7E,$7E,$00,$7E,$00,$7E,$00 ; $8000
        db      $5E,$5E,$5E,$00,$5E,$5E,$5E,$00,$7E,$7E,$7E,$7E,$7E,$7E,$7E,$00 ; $8010
        db      $7E,$7E,$7E,$00,$7E,$00,$7E,$00,$A8,$A8,$A8,$00,$96,$00,$8D,$00 ; $8020
        db      $A8,$A8,$54,$54,$3E,$3E,$7E,$7E,$31,$31,$31,$31,$37,$37,$70,$70 ; $8030
        db      $5E,$5E,$5E,$00,$5E,$00,$5E,$00,$7E,$7E,$7E,$00,$7E,$00,$7E,$00 ; $8040
        db      $BD,$BD,$BD,$00,$96,$96,$96,$00,$7E,$7E,$7E,$7E,$7E,$7E,$7E,$00 ; $8050
        db      $70,$00,$70,$00,$8D,$00,$8D,$00,$4A,$00,$4A,$00,$54,$00,$54,$00 ; $8060
        db      $BD,$BD,$BD,$00,$7E,$7E,$7E,$00,$5E,$5E,$5E,$5E,$5E,$5E,$5E,$00 ; $8070
        db      $00,$00,$00,$00,$BD,$BD,$BD,$BD,$00,$00,$00,$00,$FD,$FD,$FD,$FD ; $8080
        db      $00,$00,$00,$00,$FD,$FD,$FD,$FD,$7E,$7E,$00,$00,$FD,$FD,$FD,$FD ; $8090
        db      $85,$85,$00,$00,$4A,$4A,$4A,$00,$3E,$3E,$31,$31,$42,$42,$42,$00 ; $80A0
        db      $71,$71,$71,$00,$FD,$FD,$FD,$00,$E1,$E1,$E1,$00,$C8,$C8,$C8,$00 ; $80B0
        db      $4A,$4A,$4A,$00,$3E,$3E,$3E,$00,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$00 ; $80C0
        db      $3E,$3E,$00,$00,$00,$00,$00,$00,$46,$46,$00,$00,$00,$00,$00,$00 ; $80D0
        db      $4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$4A,$00,$00 ; $80E0
        db      $3E,$3E,$3E,$00,$3E,$00,$3E,$00,$54,$54,$54,$00,$4A,$00,$46,$00 ; $80F0
        db      $29,$29,$00,$00,$1F,$1F,$00,$00,$A8,$A8,$A8,$00,$A8,$A8,$A8,$00 ; $8100
        db      $4A,$4A,$00,$00,$00,$00,$00,$00,$46,$46,$00,$00,$00,$00,$00,$00 ; $8110
        db      $3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$3E,$00,$00 ; $8120
        db      $37,$37,$37,$00,$46,$00,$46,$00,$96,$4A,$96,$00,$A8,$54,$A8,$00 ; $8130
        db      $1F,$1F,$1F,$00,$1F,$1F,$1F,$00,$25,$25,$25,$25,$25,$25,$25,$00 ; $8140
        db      $EE,$00,$EE,$00,$D4,$00,$EE,$00,$C8,$00,$EE,$00,$B2,$00,$C8,$00 ; $8150
        db      $77,$00,$77,$00,$6A,$00,$77,$00,$64,$00,$77,$00,$59,$00,$64,$00 ; $8160
        db      $3B,$00,$3B,$00,$34,$00,$3B,$00,$31,$00,$3B,$00,$2C,$00,$31,$00 ; $8170
        db      $80,$80,$80,$80,$80,$80,$80,$80,$D0,$80,$D0,$80,$02,$0A,$EF,$80 ; $8180
        db      $81,$84,$81,$88,$81,$22,$17,$17,$00,$00,$17,$00,$17,$00,$1F,$1F ; $8190
        db      $1F,$1F,$1F,$00,$1F,$00,$17,$17,$17,$17,$17,$00,$17,$00,$17,$00 ; $81A0
        db      $17,$00,$17,$00,$17,$00,$18,$00,$31,$00,$18,$00,$31,$00,$E1,$E1 ; $81B0
        db      $70,$00,$31,$31,$18,$00,$2E,$2E,$2E,$00,$00,$00,$00,$00,$00,$00 ; $81C0
        db      $00,$00,$00,$00,$00,$00,$00,$00,$2E,$00,$00,$00,$2E,$00,$4A,$4A ; $81D0
        db      $00,$00,$4A,$4A,$00,$00,$2E,$00,$2E,$00,$2E,$00,$2E,$00,$3E,$3E ; $81E0
        db      $00,$00,$3E,$3E,$00,$00,$31,$31,$00,$00,$31,$31,$00,$00,$70,$70 ; $81F0
        db      $37,$37,$64,$64,$31,$31,$5E,$5E,$5E,$00,$00,$00,$00,$00,$00,$00 ; $8200
        db      $00,$00,$00,$00,$00,$00,$2E,$00,$2E,$00,$2E,$00,$2E,$00,$25,$25 ; $8210
        db      $00,$00,$25,$25,$00,$00,$5E,$00,$5E,$00,$5E,$00,$5E,$00,$7E,$00 ; $8220
        db      $00,$7E,$7E,$00,$00,$00,$64,$00,$64,$00,$64,$00,$64,$00,$70,$70 ; $8230
        db      $70,$00,$64,$64,$64,$00,$5E,$5E,$5E,$00,$00,$00,$00,$00,$00,$00 ; $8240
        db      $00,$00,$00,$00,$00,$00,$4A,$00,$4A,$00,$00,$00,$00,$00,$00,$00 ; $8250
        db      $00,$00,$00,$00,$00,$00,$3E,$3E,$3E,$3E,$3E,$3E,$00,$00,$00,$00 ; $8260
        db      $00,$00,$00,$00,$00,$00,$E1,$00,$E1,$00,$70,$00,$5E,$00,$70,$70 ; $8270
        db      $00,$54,$54,$54,$00,$00,$37,$00,$37,$00,$54,$54,$70,$00,$70,$70 ; $8280
        db      $00,$37,$37,$37,$00,$00,$70,$00,$70,$00,$29,$29,$54,$00,$54,$00 ; $8290
        db      $00,$37,$37,$37,$00,$00,$00,$80,$10,$80,$20,$80,$30,$80,$40,$80 ; $82A0
        db      $50,$80,$60,$80,$70,$80,$80,$80,$80,$80,$90,$80,$A0,$80,$80,$80 ; $82B0
        db      $80,$80,$B0,$80,$C0,$80,$D0,$80,$E0,$80,$F0,$80,$00,$81,$10,$81 ; $82C0
        db      $20,$81,$30,$81,$40,$81,$08,$0A,$EF,$A6,$82,$B6,$82,$C6,$82,$22 ; $82D0
; (pattern -- ) Duplicate source state and invoke both fixed-ROM audio
; update words ($3D67/$3DE7), one for each cached sound state.
SOUND_UPDATE_BOTH_CHANNEL_STATES:
        rst     $08
        dw      XT_DUP
        dw      XT_SOUND_UPDATE_STATE_F6E2 ; $82E3 audio state $F6E2
        dw      XT_SOUND_UPDATE_STATE_F6E0 ; $82E5 audio state $F6E0
        dw      XT_RETURN
; Install sound-control pattern pointer $818C and update both channels.
SOUND_APPLY_PATTERN_818C:
        rst     $08
        dw      XT_LIT
        dw      $818C
        dw      SOUND_UPDATE_BOTH_CHANNEL_STATES
        dw      XT_RETURN
        db      $76,$82,$86,$82,$96,$82,$01,$0F,$FF,$F2,$82,$F4,$82,$F6,$82,$30 ; $82F2
; Install sound-control pattern pointer $82D6 and update both channels.
SOUND_APPLY_PATTERN_82D6:
        rst     $08
        dw      XT_LIT
        dw      $82D6
        dw      SOUND_UPDATE_BOTH_CHANNEL_STATES
        dw      XT_RETURN
; Install sound-control pattern pointer $82F8 and update both channels.
SOUND_APPLY_PATTERN_82F8:
        rst     $08
        dw      XT_LIT
        dw      $82F8
        dw      SOUND_UPDATE_BOTH_CHANNEL_STATES
        dw      XT_RETURN
        db      $F6,$81,$50,$80,$B6,$81,$50,$80,$B6,$81,$B6,$81,$80,$80,$70,$80 ; $8314
        db      $F6,$81,$80,$80,$F6,$81,$80,$80,$F6,$81,$C0,$80,$80,$80,$C0,$80 ; $8324
        db      $36,$82,$20,$81,$40,$81,$20,$81,$40,$81,$40,$81,$D0,$80,$40,$81 ; $8334
        db      $08,$0F,$AF,$14,$83,$24,$83,$34,$83,$30,$80,$80,$50,$81,$80,$80 ; $8344
        db      $50,$80,$80,$80,$50,$81,$80,$80,$70,$80,$80,$80,$60,$81,$80,$80 ; $8354
        db      $80,$80,$80,$80,$60,$81,$80,$80,$C0,$80,$D0,$80,$70,$81,$D0,$80 ; $8364
        db      $20,$81,$D0,$80,$70,$81,$D0,$80,$40,$81,$08,$0F,$FF,$4E,$83,$5E ; $8374
        db      $83,$6E,$83,$30,$50,$81,$50,$81,$80,$80,$50,$80,$50,$81,$50,$81 ; $8384
        db      $80,$80,$70,$80,$60,$81,$60,$81,$80,$80,$80,$80,$60,$81,$60,$81 ; $8394
        db      $80,$80,$C0,$80,$70,$81,$70,$81,$D0,$80,$20,$81,$70,$81,$70,$81 ; $83A4
        db      $D0,$80,$40,$81,$08,$0F,$FF,$88,$83,$98,$83,$A8,$83,$30,$80,$80 ; $83B4
        db      $60,$80,$80,$80,$70,$80,$80,$80,$B6,$81,$80,$80,$70,$80,$80,$80 ; $83C4
        db      $B0,$80,$80,$80,$C0,$80,$80,$80,$F6,$81,$80,$80,$C0,$80,$D0,$80 ; $83D4
        db      $30,$81,$D0,$80,$40,$81,$D0,$80,$40,$81,$D0,$80,$40,$81,$08,$0A ; $83E4
        db      $FA,$C2,$83,$D2,$83,$E2,$83,$22,$96,$81,$A6,$81,$B6,$81,$C6,$81 ; $83F4
        db      $D6,$81,$E6,$81,$F6,$81,$06,$82,$16,$82,$26,$82,$36,$82,$46,$82 ; $8404
        db      $04,$08,$F8,$FC,$83,$04,$84,$0C,$84,$30                         ; $8414
; Install sound-control pattern pointer $8414 and update both channels.
SOUND_APPLY_PATTERN_8414:
        rst     $08
        dw      XT_LIT
        dw      $8414
        dw      SOUND_UPDATE_BOTH_CHANNEL_STATES
        dw      XT_RETURN
        db      $7E,$4B,$35,$29,$22,$1C,$18,$1C,$22,$FC,$97,$6C,$53,$44,$39,$32 ; $8427
        db     $39,$44                      ; $8437 preserved data
; Recovered reachable TERSE word $8439
ROUND_TERSE_8439:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5FE
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $00
        dw     XT_LIT
        dw     $00B8
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LIT
        dw     $F5FF
        dw     XT_BZERO
ROUND_TERSE_8439_BR1:
        dw     XT_LIT
        dw     $F5FE
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8427
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_07
        dw     XT_LIT
        dw     $F5FE
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8430
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_06
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5FE
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $08
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8439_BR1
        dw     XT_LIT
        dw     $F5FE
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F5FF
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8439_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $84A6
ROUND_TERSE_84A6:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5FC
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $00
        dw     XT_LIT
        dw     $00B8
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
ROUND_TERSE_84A6_BR1:
        dw     XT_LIT
        dw     $F5FC
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8427
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_07
        dw     XT_LIT
        dw     $F5FC
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8430
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_06
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5FC
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $08
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_84A6_BR1
        dw     XT_LIT
        dw     $F5FC
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F5FF
        dw     XT_Bat
        dw     XT_0gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_84A6_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_851A:
        rst     $08
        dw      $8439                ; $851B execution token $8439
        dw      $84A6                ; $851D execution token $84A6
        dw      XT_RETURN
; Recovered reachable TERSE word $8521
ROUND_TERSE_8521:
        rst    $08
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_SOUND_PAIR_0F_00
        dw     XT_LIT
        dw     $F5F9
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F5FA
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $14
        dw     XT_LIT
        dw     $F5FB
        dw     XT_SBbang
        dw     XT_RETURN
SOUND_WRITE_REG5_FROM_F5FB:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_05
        dw      XT_RETURN
SOUND_ADVANCE_F5FB_F5FA:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5FA
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
SOUND_RETREAT_F5FB_ADVANCE_F5F9:
        rst     $08
        dw      XT_LIT
        dw      $F5FB
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5FB
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F9
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
; Recovered reachable TERSE word $8587
ROUND_TERSE_8587:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     ROUND_TERSE_8521
ROUND_TERSE_8587_BR1:
        dw     CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_ADVANCE_F5FB_F5FA
        dw     XT_LITbyte
        db     $04
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8587_BR1
        dw     XT_LIT
        dw     $F5FA
        dw     XT_BZERO
        dw     CFG0_XT_SOUND_WRITE_REG5_FROM_F5FB
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_RETREAT_F5FB_ADVANCE_F5F9
        dw     XT_LITbyte
        db     $05
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8587_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $85C0
ROUND_TERSE_85C0:
        rst    $08
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_SOUND_PAIR_0F_00
        dw     XT_LIT
        dw     $F5F6
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F5F7
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $14
        dw     XT_LIT
        dw     $F5F8
        dw     XT_SBbang
        dw     XT_RETURN
SOUND_WRITE_REG5_FROM_F5F8:
        rst     $08
        dw      XT_LIT
        dw      $F5F8
        dw      XT_Bat
        dw      XT_SOUND_WRITE_REGISTER_05
        dw      XT_RETURN
SOUND_ADVANCE_F5F8_F5F7:
        rst     $08
        dw      XT_LIT
        dw      $F5F8
        dw      XT_Bat
        dw      XT_LITbyte
        db      $02
        dw      XT_plus
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F7
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
SOUND_RETREAT_F5F8_ADVANCE_F5F6:
        rst     $08
        dw      XT_LIT
        dw      $F5F8
        dw      XT_Bat
        dw      XT_LITbyte
        db      $03
        dw      XT_minussign
        dw      XT_LIT
        dw      $F5F8
        dw      XT_SBbang
        dw      XT_LIT
        dw      $F5F6
        dw      XT_DUP
        dw      XT_1plusBbang
        dw      XT_Bat
        dw      XT_RETURN
; Recovered reachable TERSE word $8626
ROUND_TERSE_8626:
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
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     ROUND_TERSE_85C0
ROUND_TERSE_8626_BR1:
        dw     CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_ADVANCE_F5F8_F5F7
        dw     XT_LITbyte
        db     $05
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8626_BR1
        dw     XT_LIT
        dw     $F5F7
        dw     XT_BZERO
        dw     CFG0_XT_SOUND_WRITE_REG5_FROM_F5F8
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_RETREAT_F5F8_ADVANCE_F5F6
        dw     XT_LITbyte
        db     $04
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8626_BR1
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_866C:
        rst     $08
        dw      $8587                ; $866D execution token $8587
        dw      $8626                ; $866F execution token $8626
        dw      XT_RETURN
        db      $37,$37,$37,$37,$37,$00,$34,$34,$34,$34,$34,$00,$2E,$2E,$2E,$00 ; $8673
        db      $34,$34,$37,$37,$37,$00,$46,$46,$22,$22,$22,$22,$22,$00,$2E,$2E ; $8683
        db      $2E,$2E,$2E,$00,$5E,$5E,$5E,$00,$5E,$5E,$8D,$8D,$8D,$46,$46,$46 ; $8693
        db      $46,$46,$46,$46,$00,$00,$4A,$4A,$4A,$4A,$00,$00,$46,$46,$46,$46 ; $86A3
        db     $00,$00,$8D,$8D,$8D,$8D,$8D,$8D ; $86B3 preserved data
; Recovered reachable TERSE word $86BB
ROUND_TERSE_86BB:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5F5
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $0D
        dw     XT_LIT
        dw     $008F
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
ROUND_TERSE_86BB_BR1:
        dw     XT_LIT
        dw     $F5F5
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8673
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F5
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $868B
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F5
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $86A3
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5F5
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $17
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_86BB_BR1
        dw     XT_LIT
        dw     $F5F5
        dw     XT_BZERO
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $8720
ROUND_TERSE_8720:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5F3
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $0D
        dw     XT_LIT
        dw     $008F
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
ROUND_TERSE_8720_BR1:
        dw     XT_LIT
        dw     $F5F3
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8673
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F3
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $868B
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F3
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $86A3
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5F3
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $17
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8720_BR1
        dw     XT_LIT
        dw     $F5F3
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F5F4
        dw     XT_BONE
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_8798:
        rst     $08
        dw      $86BB                ; $8799 execution token $86BB
        dw      $8720                ; $879B execution token $8720
        dw      XT_RETURN
; Recovered reachable TERSE word $879F
ROUND_TERSE_879F:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $06
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $4E
        dw     XT_SOUND_WRITE_REGISTER_07
        dw     XT_LIT
        dw     $009F
        dw     XT_SOUND_WRITE_REGISTER_06
        dw     XT_LITbyte
        db     $4E
        dw     XT_SOUND_WRITE_REGISTER_05
        dw     XT_LITbyte
        db     $0F
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_04
        dw     XT_LITbyte
        db     $1A
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $87E1
ROUND_TERSE_87E1:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $4E
        dw     XT_SOUND_WRITE_REGISTER_07
        dw     XT_LIT
        dw     $009F
        dw     XT_SOUND_WRITE_REGISTER_06
        dw     XT_LITbyte
        db     $4E
        dw     XT_SOUND_WRITE_REGISTER_05
        dw     XT_LITbyte
        db     $0F
        dw     XT_LIT
        dw     $00FF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_04
        dw     XT_LITbyte
        db     $1A
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_8816:
        rst     $08
        dw      $879F                ; $8817 execution token $879F
        dw      $87E1                ; $8819 execution token $87E1
        dw      XT_RETURN
        db      $27,$27,$13,$13,$13,$00,$13,$13,$1A,$1A,$1A,$00,$1A,$1A,$27,$27 ; $881D
        db      $27,$27,$27,$27,$27,$27,$27,$00,$27,$27,$34,$34,$34,$00,$34,$34 ; $882D
        db      $4F,$4F,$4F,$4F,$4F,$4F,$4F,$4F,$9F,$9F,$4F,$4F,$4F,$00,$4F,$4F ; $883D
        db      $6A,$6A,$6A,$00,$6A,$6A,$9F,$9F,$9F,$9F,$9F,$9F,$27,$27,$13,$13 ; $884D
        db      $13,$00,$13,$13,$1A,$1A,$1A,$00,$1A,$1A,$27,$27,$27,$27,$27,$27 ; $885D
        db      $27,$27,$27,$00,$27,$27,$34,$34,$34,$00,$34,$34,$4F,$4F,$4F,$4F ; $886D
        db      $4F,$4F,$4F,$4F,$9F,$9F,$4F,$4F,$4F,$00,$4F,$4F,$6A,$6A,$6A,$00 ; $887D
        db     $6A,$6A,$9F,$9F,$9F,$9F,$9F,$9F ; $888D preserved data
; Recovered reachable TERSE word $8895
ROUND_TERSE_8895:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5F2
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00AF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
ROUND_TERSE_8895_BR1:
        dw     XT_LIT
        dw     $F5F2
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $881D
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F2
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8831
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F2
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8845
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5F2
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $13
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_8895_BR1
        dw     XT_LIT
        dw     $F5F2
        dw     XT_BZERO
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $88FA
ROUND_TERSE_88FA:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LIT
        dw     $F5F1
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $03
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $30
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LITbyte
        db     $0A
        dw     XT_LIT
        dw     $00AF
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
ROUND_TERSE_88FA_BR1:
        dw     XT_LIT
        dw     $F5F1
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8859
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F1
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $886D
        dw     XT_Bat
        dw     XT_LIT
        dw     $F5F1
        dw     XT_Bat
        dw     XT_BARRAY
        dw     $8881
        dw     XT_Bat
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5F1
        dw     XT_DUP
        dw     XT_1plusBbang
        dw     XT_Bat
        dw     XT_LITbyte
        db     $13
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_88FA_BR1
        dw     XT_LIT
        dw     $F5F1
        dw     XT_BZERO
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_896C:
        rst     $08
        dw      $8895                ; $896D execution token $8895
        dw      $88FA                ; $896F execution token $88FA
        dw      XT_RETURN
TERSE_COLON_8973:
        rst     $08
        dw      XT_LITbyte
        db      $0B
        dw      XT_LIT
        dw      $00BB
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
SOUND_PAIR_0F_FF:
        rst     $08
        dw      XT_LITbyte
        db      $0F
        dw      XT_LIT
        dw      $00FF
        dw      XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw      XT_RETURN
; Recovered reachable TERSE word $898B
ROUND_TERSE_898B:
        rst    $08
        dw     XT_1
        dw     XT_LIT
        dw     $FD6D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $28
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LIT
        dw     $0081
        dw     XT_SOUND_WRITE_REGISTER_04
        dw     XT_LIT
        dw     $F5F0
        dw     XT_BZERO
        dw     XT_LIT
        dw     $006A
        dw     XT_LITbyte
        db     $34
        dw     XT_LITbyte
        db     $1A
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $10
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $08
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $08
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $006A
        dw     XT_LIT
        dw     $0085
        dw     XT_LITbyte
        db     $42
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $14
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $59
        dw     XT_LITbyte
        db     $3B
        dw     XT_LITbyte
        db     $2C
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $14
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $20
        dw     XT_LIT
        dw     $0085
        dw     XT_LITbyte
        db     $42
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $28
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
; Recovered reachable TERSE word $8A51
ROUND_TERSE_8A51:
        rst    $08
        dw     XT_1
        dw     XT_LIT
        dw     $FD3D
        dw     XT_SOUND_RECORD_CHANNEL_STATE
        dw     XT_LITbyte
        db     $28
        dw     XT_SOUND_WRITE_REGISTER_08
        dw     XT_LIT
        dw     $0081
        dw     XT_SOUND_WRITE_REGISTER_04
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $02
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $34
        dw     XT_LIT
        dw     $006A
        dw     XT_LITbyte
        db     $2C
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $10
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $08
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $08
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $006A
        dw     XT_LIT
        dw     $0085
        dw     XT_LITbyte
        db     $42
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $14
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $59
        dw     XT_LITbyte
        db     $3B
        dw     XT_LITbyte
        db     $2C
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $14
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $20
        dw     XT_LIT
        dw     $0085
        dw     XT_LITbyte
        db     $42
        dw     XT_SOUND_WRITE_REGISTER_TRIO_05_07
        dw     CFG0_XT_SOUND_PAIR_0F_FF
        dw     XT_LITbyte
        db     $28
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LITbyte
        db     $00
        dw     XT_LITbyte
        db     $00
        dw     XT_SOUND_WRITE_REGISTER_PAIR_02_03
        dw     XT_LITbyte
        db     $04
        dw     XT_SOUND_SET_CHANNEL_WORD_10
        dw     XT_LIT
        dw     $F5F0
        dw     XT_BONE
        dw     XT_SOUND_REFRESH_CHANNEL_STATE
        dw     XT_RETURN
TERSE_COLON_8B24:
        rst     $08
        dw      $898B                ; $8B25 execution token $898B
        dw      $8A51                ; $8B27 execution token $8A51
        dw      XT_RETURN
TERSE_COLON_8B2B:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_VARIANT_ADDR
        dw      XT_SBbang
        dw      XT_RETURN
TERSE_COLON_8B34:
        rst     $08
        dw      XT_GET_CURRENT_TASK
        dw      XT_LITbyte
        db      $45
        dw      XT_plus
        dw      XT_at
        dw      XT_LITbyte
        db      $47
        dw      XT_minussign
        dw      XT_DUP
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_SWAP
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_RETURN
TERSE_COLON_8B4F:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_GET_CURRENT_TASK
        dw      XT_OVER
        dw      XT_ARRAY
        dw      $F6F4
        dw      XT_bang
        dw      XT_DUP
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_SBbang
        dw      XT_2splat
        dw      XT_LIT
        dw      QUESTION_SLOT_RENDER_TABLE_ADDR
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_RETURN
TERSE_COLON_8B7B:
        rst     $08
L8B7C:
        dw      XT_LITbyte
        db      $03
        dw      XT_RANDOM_BELOW
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_Bat
        dw      XT_OVER
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      L8B7C
        dw      XT_GET_CURRENT_TASK
        dw      XT_OVER
        dw      XT_ARRAY
        dw      $F6F4
        dw      XT_bang
        dw      XT_DUP
        dw      XT_2splat
        dw      XT_LIT
        dw      QUESTION_SLOT_RENDER_TABLE_ADDR
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_LIT
        dw      QUESTION_CORRECT_SLOT_ADDR
        dw      XT_Bat
        dw      XT_OR
        dw      XT_LITbyte
        db      $03
        dw      XT_SWAP
        dw      XT_minussign
        dw      XT_LIT
        dw      QUESTION_REMAINING_SLOT_ADDR
        dw      XT_SBbang
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_RETURN
TERSE_COLON_8BC4:
        rst     $08
        dw      XT_DUP
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      QUESTION_OBJECT_WORD_1D_CACHE_ADDR
        dw      XT_bang
        dw      XT_DUP
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_LIT
        dw      QUESTION_OBJECT_VALUE_2_CACHE_ADDR
        dw      XT_bang
        dw      XT_DUP
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_LIT
        dw      QUESTION_OBJECT_VALUE_1_CACHE_ADDR
        dw      XT_bang
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN
TERSE_COLON_8BEE:
        rst     $08
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LITbyte
        db      $0A
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_LIT
        dw      QUESTION_OBJECT_WORD_1D_CACHE_ADDR
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_LIT
        dw      QUESTION_OBJECT_VALUE_1_CACHE_ADDR
        dw      XT_at
        dw      XT_LIT
        dw      QUESTION_OBJECT_VALUE_2_CACHE_ADDR
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_INITIALIZE_OBJECT_DRAW_STATE
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN
TERSE_COLON_8C12:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_REMAINING_SLOT_ADDR
        dw      XT_Bat
        dw      XT_GET_CURRENT_TASK
        dw      XT_OVER
        dw      XT_ARRAY
        dw      $F6F4
        dw      XT_bang
        dw      XT_2splat
        dw      XT_LIT
        dw      QUESTION_SLOT_RENDER_TABLE_ADDR
        dw      XT_at
        dw      XT_plus
        dw      XT_at
        dw      XT_CONFIGURE_OBJECT_RENDER
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_RETURN
TERSE_COLON_8C37:
        rst     $08
        dw      XT_CLEAR_PRESENTATION_TABLE
        dw      XT_LIT
        dw      QUESTION_SLOT_RENDER_TABLE_ADDR
        dw      XT_bang
        dw      TERSE_COLON_8BC4
        dw      XT_MARK_CURRENT_OBJECT_FOR_UPDATE
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_GET_CURRENT_TASK
        dw      XT_LIT
        dw      QUESTION_SCENE_TASK_ADDR
        dw      XT_bang
        dw      XT_RETURN
        db      $CF,$09,$01,$FA,$F6,$3A,$05,$54,$22,$FD,$00,$AA,$31,$2F,$32,$9A ; $8C50
        db      $32
TERSE_COLON_8C61:
        rst     $08
        dw      XT_LITbyte
        db      $03
        dw      XT_0
        dw      XT_DO
        dw      XT_I
        dw      XT_ARRAY
        dw      $F6F4
        dw      XT_at
        dw      XT_GET_CURRENT_TASK
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L8CBB
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_2
        dw      XT_DUP
        dw      XT_ROT
        dw      XT_plus
        dw      XT_I
        dw      XT_ARRAY
        dw      $F707
        dw      XT_bang
        dw      XT_GET_CURRENT_TASK
        dw      XT_GET_CURRENT_OBJECT_VALUE_1
        dw      XT_ROT
        dw      XT_OVER
        dw      XT_plus
        dw      XT_I
        dw      XT_ARRAY
        dw      $F70D
        dw      XT_bang
        dw      XT_I
        dw      XT_ARRAY
        dw      $8C5B
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_I
        dw      XT_ARRAY
        dw      $F70D
        dw      XT_at
        dw      XT_I
        dw      XT_ARRAY
        dw      $F707
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
L8CBB:
        dw      XT_LOOP
        dw      XT_SET_CURRENT_OBJECT_VALUE_1
        dw      XT_SET_CURRENT_OBJECT_VALUE_2
        dw      XT_RESET_OBJECT_DRAW_STATE
        dw      XT_RETURN
TERSE_COLON_8CC5:
        rst     $08
        dw      XT_2slash
        dw      XT_0BRANCH
        dw      L8CCE
        dw      XT_DRAW_CURRENT_OBJECT
L8CCE:
        dw      XT_RETURN
TERSE_COLON_8CD0:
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
TERSE_COLON_8CF2:
        rst     $08
        dw      XT_LITbyte
        db      $1B
        dw      XT_LITbyte
        db      $03
        dw      XT_COPY_PRESENTATION_TABLE
        dw      XT_LIT
        dw      $FDAF
        dw      XT_BONE
        dw      XT_RETURN
; Animation frame with four-byte geometry, 14 source bytes per row, 19 rows; frame-list descriptor pps3:$8F25.
PROGRAM_IMAGE_8D03:
        db      $07,$00,$0E,$13,$1F,$2A,$30,$55,$AA,$55,$5A,$A5,$55,$AA,$55,$5A      ; $8D03
        db      $A5,$55,$AA,$55,$5A,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8D13
        db      $00,$00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8D23
        db      $02,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80      ; $8D33
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00      ; $8D43
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00      ; $8D53
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00      ; $8D63
        db      $00,$00,$00,$00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00      ; $8D73
        db      $00,$00,$00,$00,$01,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8D83
        db      $00,$00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8D93
        db      $02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40      ; $8DA3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$80,$00,$00      ; $8DB3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00      ; $8DC3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00      ; $8DD3
        db      $00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00,$00,$00      ; $8DE3
        db      $00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8DF3
        db      $00,$00,$01,$55,$5A,$A9,$55,$5A,$A9,$55,$6A,$A5,$55,$AA              ; $8E03
PROGRAM_IMAGE_8D03_END:
        db      $95,$56                                                              ; $8E11
        db      $A9
; Animation frame with four-byte geometry, 14 source bytes per row, 19 rows; frame-list descriptor pps3:$8F25.
PROGRAM_IMAGE_8E14:
        db      $07,$00,$0E,$13,$1A,$2F,$30,$56,$AA,$95,$6A,$A9,$56,$AA,$95          ; $8E14
        db      $6A,$A9,$56,$AA,$95,$6A,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8E23
        db      $00,$00,$00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8E33
        db      $00,$02,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02      ; $8E43
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00      ; $8E53
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00      ; $8E63
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00      ; $8E73
        db      $00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00,$00      ; $8E83
        db      $00,$00,$00,$00,$00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8E93
        db      $00,$00,$00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8EA3
        db      $00,$02,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02      ; $8EB3
        db      $40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40,$00      ; $8EC3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40,$00,$00,$00      ; $8ED3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00      ; $8EE3
        db      $00,$00,$00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00,$00      ; $8EF3
        db      $00,$00,$00,$00,$00,$01,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8F03
        db      $00,$00,$00,$01,$95,$5A,$AA,$95,$5A,$AA,$55,$AA,$A5,$56,$AA          ; $8F13
PROGRAM_IMAGE_8E14_END:
        db      $95
        db      $5A,$AA                                                              ; $8F23
; Extended descriptor prefix; flag bit 7 set; operand pps9:$CC7A. Variable payload begins at +3 and remains separately reviewed.
PROGRAM_DESCRIPTOR_HEADER_8F25:
        db      $02,$00,$81                                                          ; $8F25
PROGRAM_DESCRIPTOR_HEADER_8F25_END:
; Animation duration / little-endian frame pointer records, configuration 0; zero duration redirects to list start. Native consumer PPS1:$1708-$17CF.
PROGRAM_FRAME_LIST_8F25:
        db      $07                     ; $8F28 frame duration
        dw      PROGRAM_IMAGE_8D03                  ; $8F29 frame image pointer
        db      $07                     ; $8F2B frame duration
        dw      PROGRAM_IMAGE_8E14                  ; $8F2C frame image pointer
        db      $00                     ; $8F2E zero-duration redirect
        dw      PROGRAM_FRAME_LIST_8F25             ; $8F2F restart frame list
PROGRAM_FRAME_LIST_8F25_END:
        db      $00,$0A                                                              ; $8F31
        db      $06,$0D,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $8F33
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $8F43
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $8F53
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $8F63
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $8F73
; Direct 2-bpp object image; four-byte geometry, 12 source bytes per row, 13 rows; descriptor operand $915E/$9222.
PROGRAM_IMAGE_8F83:
        db      $06,$0A,$0C,$0D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8F83
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8F93
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FA3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FB3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FC3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FD3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FE3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $8FF3
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $9003
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00      ; $9013
PROGRAM_IMAGE_8F83_END:
        db      $19,$FF,$0D,$08,$1F,$20,$30,$15,$55,$55,$55,$55,$55,$55,$55,$55 ; $9023
        db      $55,$55,$55,$40,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55 ; $9033
        db      $50,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$50,$55,$55 ; $9043
        db      $55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55 ; $9053
        db      $55,$55,$55,$55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$55,$55,$55 ; $9063
        db      $55,$55,$55,$55,$50,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55 ; $9073
        db      $55,$50,$15,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55,$40,$0C ; $9083
        db     $64,$6F,$75,$62,$6C,$65,$20,$73,$63,$6F,$72,$65 ; $9093 preserved data
; Recovered reachable TERSE word $909F
PLAYER_PROMPT_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     QUESTION_ROUND_MODE_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_equal
        dw     XT_0BRANCH
        dw     PLAYER_PROMPT_TASK_BR1
        dw     XT_LITbyte
        db     $3C
        dw     XT_BRANCH
        dw     PLAYER_PROMPT_TASK_BR2
PLAYER_PROMPT_TASK_BR1:
        dw     XT_LIT
        dw     $FF64
PLAYER_PROMPT_TASK_BR2:
        dw     XT_LITbyte
        db     $21
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_LITbyte
        db     $0B
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $9092
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
        db      $06,$70,$75,$70,$69,$6C,$20,$01,$31,$01,$32                          ; $90D3
; Counted glyph string; 12 characters; descriptor operand $9246 followed by glyph rendering.
PROGRAM_TEXT_90DE:
        db      $0C,$20,$20,$20,$69                                                  ; $90DE
        db      $6E,$63,$6F,$72,$72,$65,$63,$74                                      ; $90E3
PROGRAM_TEXT_90DE_END:
        db      $05,$20,$6F,$6E,$6C,$79,$0C,$20                                      ; $90EB
        db     $20,$20,$74,$72,$79,$20,$61,$67,$61,$69,$6E ; $90F3 preserved data
; Recovered reachable TERSE word $90FE
ROUND_TERSE_90FE:
        rst    $08
        dw     XT_LIT
        dw     CURRENT_PLAYER_INDEX_ADDR
        dw     XT_Bat
        dw     XT_1
        dw     XT_gt
        dw     XT_0BRANCH
        dw     ROUND_TERSE_90FE_BR3
        dw     XT_LIT
        dw     $90D3
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_GLYPH_STRING
        dw     XT_FETCH_BYTE_F727
        dw     XT_0BRANCH
        dw     ROUND_TERSE_90FE_BR1
        dw     XT_LIT
        dw     $90DA
        dw     XT_BRANCH
        dw     ROUND_TERSE_90FE_BR2
ROUND_TERSE_90FE_BR1:
        dw     XT_LIT
        dw     $90DC
ROUND_TERSE_90FE_BR2:
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_DRAW_CURRENT_GLYPH_STRING
        dw     XT_LIT
        dw     $90EB
        dw     XT_BRANCH
        dw     ROUND_TERSE_90FE_BR4
ROUND_TERSE_90FE_BR3:
        dw     XT_LIT
        dw     $90F1
ROUND_TERSE_90FE_BR4:
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_RETURN
        db     $0B,$20,$20,$20,$20,$74      ; $913D preserved data
        db      $69,$6D,$65,$20,$75,$70                                         ; $9143
TERSE_COLON_9149:
        rst     $08
        dw      XT_CLEAR_CURRENT_OBJECT_FLAGS_6_7
        dw      XT_LIT
        dw      $FFD6
        dw      XT_LITbyte
        db      $23
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_LITbyte
        db      $0D
        dw      XT_SET_CURRENT_OBJECT_BYTE_18
        dw      XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw      XT_LIT
        dw      $8F83
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DRAW_CURRENT_OBJECT
        dw      XT_SET_OBJECT_MODE_2
        dw      XT_LIT
        dw      $913D
        dw      XT_SET_CURRENT_OBJECT_WORD_1D
        dw      XT_UPDATE_OBJECT_GLYPH
        dw      XT_RETURN
        db      $CF,$12,$01,$04,$09,$01,$EA,$F6,$32,$05,$21,$1F,$12,$01,$20,$09 ; $9170
        db      $01,$BF,$00,$D8,$02,$12,$01,$08,$DF,$1B,$2C,$1A,$2A,$01,$09,$01 ; $9180
        db      $BF,$00,$D8,$02,$12,$01,$06,$DF,$1B,$2C,$1A,$09,$01,$EA,$F6,$36 ; $9190
        db     $01,$44,$05,$53,$01,$DE,$01,$EA,$03,$7A,$91,$37,$23,$FD,$00 ; $91A0 preserved data
; Recovered reachable TERSE word $91AF
ANSWER_INPUT_GATE_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LIT
        dw     $F724
        dw     XT_BZERO
        dw     XT_1
        dw     XT_SET_TASK_BYTE_0C
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_LITbyte
        db     $63
        dw     XT_SET_CURRENT_OBJECT_VALUE_2
        dw     XT_LIT
        dw     $9023
        dw     XT_SET_CURRENT_OBJECT_WORD_1D
ANSWER_INPUT_GATE_TASK_BR1:
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ANSWER_INPUT_GATE_TASK_BR2
        dw     XT_LITbyte
        db     $60
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_DRAW_CURRENT_OBJECT
ANSWER_INPUT_GATE_TASK_BR2:
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ANSWER_INPUT_GATE_TASK_BR3
        dw     XT_LIT
        dw     $FFA0
        dw     XT_SET_CURRENT_OBJECT_VALUE_1
        dw     XT_DRAW_CURRENT_OBJECT
ANSWER_INPUT_GATE_TASK_BR3:
        dw     XT_LITbyte
        db     $20
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F724
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ANSWER_INPUT_GATE_TASK_BR1
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
; Recovered reachable TERSE word $9207
ROUND_TERSE_9207:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_LIT
        dw     $F71E
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $0F
        dw     XT_SET_CURRENT_OBJECT_BYTE_18
        dw     XT_LIT
        dw     $FFD6
        dw     XT_LITbyte
        db     $23
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     XT_CLEAR_CURRENT_OBJECT_MODE_BITS
        dw     XT_LIT
        dw     $8F83
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_DRAW_CURRENT_OBJECT
        dw     XT_SET_OBJECT_MODE_2
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     ROUND_TERSE_9207_BR3
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_Bat
        dw     XT_LIT
        dw     BONUS_QUESTION_FLAG_ADDR
        dw     XT_Bat
        dw     XT_XOR
        dw     XT_0BRANCH
        dw     ROUND_TERSE_9207_BR1
        dw     XT_LIT
        dw     $90DE
        dw     XT_APPLY_OBJECT_DESCRIPTOR
        dw     XT_UPDATE_OBJECT_GLYPH
        dw     XT_BRANCH
        dw     ROUND_TERSE_9207_BR3
ROUND_TERSE_9207_BR1:
        dw     XT_LITbyte
        db     $05
        dw     XT_LIT
        dw     $F71F
        dw     XT_SBbang
ROUND_TERSE_9207_BR2:
        dw     XT_LIT
        dw     $FFD6
        dw     XT_LITbyte
        db     $23
        dw     XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw     ROUND_TERSE_90FE
        dw     XT_LITbyte
        db     $10
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_LIT
        dw     $F71F
        dw     XT_DUP
        dw     XT_1minusBbang
        dw     XT_Bat
        dw     XT_zeroequal
        dw     XT_0BRANCH
        dw     ROUND_TERSE_9207_BR2
ROUND_TERSE_9207_BR3:
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
TERSE_COLON_927F:
        rst     $08
        dw      XT_LITbyte
        db      $15
        dw      XT_READ_PORT_AND_DISCARD
        dw      XT_LIT
        dw      $F720
        dw      XT_BZERO
        dw      XT_RETURN
; Recovered reachable TERSE word $928D
ROUND_TERSE_928D:
        rst    $08
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ROUND_TERSE_928D_BR1
        dw     XT_LIT
        dw     $0070
        dw     XT_BRANCH
        dw     ROUND_TERSE_928D_BR2
ROUND_TERSE_928D_BR1:
        dw     XT_0
ROUND_TERSE_928D_BR2:
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ROUND_TERSE_928D_BR3
        dw     XT_LITbyte
        db     $07
        dw     XT_BRANCH
        dw     ROUND_TERSE_928D_BR4
ROUND_TERSE_928D_BR3:
        dw     XT_0
ROUND_TERSE_928D_BR4:
        dw     XT_OR
        dw     XT_DUP
        dw     XT_LIT
        dw     $F720
        dw     XT_SBbang
        dw     XT_LIT
        dw     $0100
        dw     XT_star
        dw     XT_LITbyte
        db     $15
        dw     XT_plus
        dw     XT_READ_PORT_AND_DISCARD
        dw     XT_RETURN
TERSE_COLON_92D2:
        rst     $08
        dw      XT_LIT
        dw      $F720
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_ROT
        dw      XT_OR
        dw      XT_DUP
        dw      XT_ROT
        dw      XT_SBbang
        dw      XT_LIT
        dw      $0100
        dw      XT_star
        dw      XT_LITbyte
        db      $15
        dw      XT_plus
        dw      XT_READ_PORT_AND_DISCARD
        dw      XT_RETURN
TERSE_COLON_92F4:
        rst     $08
        dw      XT_COM
        dw      XT_LIT
        dw      $F720
        dw      XT_DUP
        dw      XT_Bat
        dw      XT_ROT
        dw      XT_AND
        dw      XT_DUP
        dw      XT_ROT
        dw      XT_SBbang
        dw      XT_LIT
        dw      $0100
        dw      XT_star
        dw      XT_LITbyte
        db      $15
        dw      XT_plus
        dw      XT_READ_PORT_AND_DISCARD
        dw      XT_RETURN
TERSE_COLON_9318:
        rst     $08
        dw      XT_COM
        dw      XT_LITbyte
        db      $07
        dw      XT_AND
        dw      XT_RETURN
TERSE_COLON_9322:
        rst     $08
        dw      XT_DUP
        dw      XT_1
        dw      XT_equal
        dw      XT_OVER
        dw      XT_LITbyte
        db      $02
        dw      XT_equal
        dw      XT_OR
        dw      XT_OVER
        dw      XT_LITbyte
        db      $04
        dw      XT_equal
        dw      XT_OR
        dw      XT_0BRANCH
        dw      L935D
        dw      XT_LIT
        dw      $F757
        dw      XT_2DUP
        dw      XT_Bat
        dw      XT_not_equal
        dw      XT_0BRANCH
        dw      L9355
        dw      XT_SBbang
        dw      XT_1
        dw      XT_BRANCH
        dw      L9359
L9355:
        dw      XT_2DROP
        dw      XT_0
L9359:
        dw      XT_BRANCH
        dw      L9361
L935D:
        dw      XT_DROP
        dw      XT_0
L9361:
        dw      XT_RETURN
TERSE_COLON_9363:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_INPUT_ARMED_ADDR
        dw      XT_Bat
        dw      XT_0BRANCH
        dw      L9392
        dw      XT_LIT
        dw      QUESTION_SELECTED_SLOT_ADDR
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $8C5B
        dw      XT_at
        dw      XT_APPLY_OBJECT_DESCRIPTOR
        dw      XT_DUP
        dw      XT_ARRAY
        dw      $F70D
        dw      XT_at
        dw      XT_SWAP
        dw      XT_ARRAY
        dw      $F707
        dw      XT_at
        dw      XT_SET_CURRENT_OBJECT_VALUE_PAIR
        dw      XT_DRAW_CURRENT_OBJECT
L9392:
        dw      XT_RETURN
TERSE_COLON_9394:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_CURSOR_STATE_ADDR
        dw      XT_Bat
        dw      XT_LIT
        dw      $F6E6
        dw      XT_Bat
        dw      XT_1
        dw      XT_equal
        dw      XT_0BRANCH
        dw      L93AB
        dw      XT_SWAP_LOW_BYTE_NIBBLES
L93AB:
        dw      TERSE_COLON_927F
        dw      TERSE_COLON_92D2
        dw      XT_RETURN
TERSE_COLON_93B1:
        rst     $08
        dw      XT_LIT
        dw      QUESTION_CURSOR_STATE_ADDR
        dw      XT_Bat
        dw      XT_DUP
        dw      XT_SWAP_LOW_BYTE_NIBBLES
        dw      XT_OR
        dw      TERSE_COLON_92F4
        dw      XT_LIT
        dw      CURRENT_PLAYER_INDEX_ADDR
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      L93E4
        dw      XT_LIT
        dw      $0070
        dw      XT_LIT
        dw      $F6E6
        dw      XT_Bat
        dw      XT_1
        dw      XT_gt
        dw      XT_0BRANCH
        dw      L93E2
        dw      XT_SWAP_LOW_BYTE_NIBBLES
L93E2:
        dw      TERSE_COLON_92F4
L93E4:
        dw      XT_RETURN
; Recovered reachable TERSE word $93E6
ANSWER_SELECTION_TASK:
        rst    $08
        dw     XT_ENTER_ACTION_TASK
        dw     XT_WAIT_FOR_CHILD_ACTIONS
        dw     XT_LIT
        dw     $F6E6
        dw     XT_BZERO
        dw     XT_LIT
        dw     $F725
        dw     XT_BZERO
ANSWER_SELECTION_TASK_BR1:
        dw     XT_RESCHEDULE_CURRENT_OBJECT
        dw     XT_LITbyte
        db     $04
        dw     XT_LIT
        dw     QUESTION_SELECTED_SLOT_ADDR
        dw     XT_SBbang
        dw     XT_0
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR3
        dw     XT_LITbyte
        db     $11
        dw     XT_INP
        dw     XT_SWAP_LOW_BYTE_NIBBLES
        dw     $9318
        dw     XT_DUP
        dw     $9322
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR2
        dw     XT_2slash
        dw     XT_LIT
        dw     QUESTION_SELECTED_SLOT_ADDR
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F727
        dw     XT_BONE
        dw     XT_LIT
        dw     $F6E6
        dw     XT_BONE
        dw     XT_LIT
        dw     $F725
        dw     XT_BONE
        dw     XT_BRANCH
        dw     ANSWER_SELECTION_TASK_BR3
ANSWER_SELECTION_TASK_BR2:
        dw     XT_DROP
ANSWER_SELECTION_TASK_BR3:
        dw     $34FB
        dw     XT_NOT
        dw     XT_1
        dw     XT_LIT
        dw     $E146
        dw     XT_TEST_INDEXED_BIT
        dw     XT_AND
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR5
        dw     XT_LITbyte
        db     $11
        dw     XT_INP
        dw     $9318
        dw     XT_DUP
        dw     $9322
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR4
        dw     XT_2slash
        dw     XT_LIT
        dw     QUESTION_SELECTED_SLOT_ADDR
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F727
        dw     XT_BZERO
        dw     XT_LITbyte
        db     $02
        dw     XT_LIT
        dw     $F6E6
        dw     XT_SBbang
        dw     XT_LIT
        dw     $F725
        dw     XT_BONE
        dw     XT_BRANCH
        dw     ANSWER_SELECTION_TASK_BR5
ANSWER_SELECTION_TASK_BR4:
        dw     XT_DROP
ANSWER_SELECTION_TASK_BR5:
        dw     $34FB
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_Bat
        dw     XT_OR
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR1
        dw     XT_LIT
        dw     $F724
        dw     XT_BONE
        dw     XT_LIT
        dw     $F6E7
        dw     XT_BONE
        dw     XT_LIT
        dw     QUESTION_RESPONSE_LATCH_ADDR
        dw     XT_Bat
        dw     XT_NOT
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR10
        dw     XT_SET_OBJECT_MODE_2
        dw     $9363
        dw     XT_IS_SELECTED_ANSWER_CORRECT
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR6
        dw     $830B
        dw     $9394
        dw     XT_LIT
        dw     $9170
        dw     XT_SET_OBJ_WORD_48_INCREMENTED
        dw     XT_SWAP_TASK_THREAD_IP
        dw     XT_BRANCH
        dw     ANSWER_SELECTION_TASK_BR9
ANSWER_SELECTION_TASK_BR6:
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_Bat
        dw     XT_0BRANCH
        dw     ANSWER_SELECTION_TASK_BR7
        dw     $896C
        dw     XT_BRANCH
        dw     ANSWER_SELECTION_TASK_BR8
ANSWER_SELECTION_TASK_BR7:
        dw     $8816
ANSWER_SELECTION_TASK_BR8:
        dw     $93B1
ANSWER_SELECTION_TASK_BR9:
        dw     XT_LITbyte
        db     $10
        dw     XT_SET_TASK_VECTOR_0D
        dw     XT_INSTALL_OBJECT_UPDATE_SET_FLAG5
        dw     XT_BRANCH
        dw     ANSWER_SELECTION_TASK_BR11
ANSWER_SELECTION_TASK_BR10:
        dw     XT_LIT
        dw     QUESTION_RESPONSE_READY_ADDR
        dw     XT_BONE
ANSWER_SELECTION_TASK_BR11:
        dw     XT_CLEAR_TASK_ACTIVE_BIT
        dw     XT_RETURN
        db     $1C,$14,$0D,$15,$AF,$11,$01,$00,$00,$00 ; $94EC preserved data
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $94F6
        db      $50,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$00,$01,$40 ; $9506
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$50,$00,$00,$14,$04,$00,$00 ; $9516
        db      $00,$80,$00,$00,$00,$05,$01,$55,$55,$01,$41,$40,$00,$00,$20,$00 ; $9526
        db      $00,$00,$50,$14,$00,$00,$50,$14,$10,$00,$00,$08,$00,$00,$05,$00 ; $9536
        db      $45,$59,$95,$44,$01,$00,$00,$00,$02,$00,$00,$50,$01,$14,$15,$50 ; $9546
        db      $51,$00,$10,$00,$00,$00,$83,$45,$00,$04,$53,$C5,$4F,$14,$40,$01 ; $9556
        db      $40,$00,$03,$F3,$D0,$00,$12,$4C,$31,$30,$C6,$10,$10,$03,$C0,$0F ; $9566
        db      $01,$70,$00,$06,$4C,$31,$30,$C6,$40,$00,$01,$40,$1C,$FC,$70,$00 ; $9576
        db      $25,$8C,$31,$30,$C9,$60,$54,$01,$40,$1F,$C0,$74,$00,$15,$60,$01 ; $9586
        db      $00,$25,$50,$14,$00,$34,$0F,$3F,$34,$00,$15,$1F,$F4,$7F,$D1,$51 ; $9596
        db      $14,$10,$0F,$07,$F0,$30,$00,$15,$65,$55,$55,$65,$51,$00,$17,$FF ; $95A6
        db      $01,$FD,$C0,$01,$25,$55,$58,$95,$55,$61,$40,$41,$40,$00,$57,$05 ; $95B6
        db      $05,$25,$15,$55,$55,$51,$62,$42,$17,$FD,$00,$00,$09,$16,$05,$45 ; $95C6
        db      $55,$55,$45,$42,$55,$01,$40,$00,$00,$02,$58,$09,$50,$55,$54,$15 ; $95D6
        db      $80,$AA,$17,$F4,$00,$00,$02,$60,$02,$56,$00,$02,$56,$00,$00,$05 ; $95E6
        db      $50,$00,$00,$00,$80,$00,$95,$55,$55,$58,$00,$00,$00,$00,$00,$00 ; $95F6
        db      $00,$00,$00,$00,$0A,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $9606
        db      $00,$AF,$E8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0A,$FF,$FE ; $9616
        db      $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AF,$FF,$FF,$E8,$38,$00 ; $9626
        db      $00,$00,$C0,$00,$00,$00,$0A,$FE,$AA,$AA,$FE,$8E,$B0,$00,$00,$30 ; $9636
        db      $00,$00,$00,$AF,$EB,$FF,$FF,$AF,$E8,$20,$00,$00,$0C,$00,$00,$0A ; $9646
        db      $FF,$BF,$FF,$FF,$FB,$FE,$30,$00,$00,$03,$00,$00,$AF,$FE,$FC,$3F ; $9656
        db      $F0,$FE,$FF,$20,$00,$00,$00,$C3,$8A,$FF,$FB,$F3,$CF,$CF,$3F,$BF ; $9666
        db      $32,$80,$00,$03,$F3,$E3,$FF,$EF,$CC,$33,$30,$CF,$E3,$23,$03,$C0 ; $9676
        db      $0F,$42,$B0,$3F,$3F,$CC,$33,$30,$CF,$F3,$30,$02,$80,$2D,$FC,$B0 ; $9686
        db      $03,$FF,$CC,$33,$30,$CF,$FC,$A8,$02,$80,$2F,$C0,$B8,$00,$3F,$F0 ; $9696
        db      $03,$00,$3F,$F0,$28,$03,$38,$0F,$3F,$38,$00,$3F,$EF,$FB,$BF,$EF ; $96A6
        db      $F3,$28,$20,$0F,$0B,$F0,$30,$00,$3F,$FA,$AF,$EA,$BF,$F3,$0C,$2B ; $96B6
        db      $FF,$02,$FE,$C0,$03,$3F,$FF,$FC,$FF,$FF,$F3,$C0,$82,$83,$00,$AB ; $96C6
        db      $0F,$0F,$3F,$3F,$FF,$FF,$F3,$F3,$C3,$2B,$FE,$00,$00,$0F,$3F,$0F ; $96D6
        db      $CF,$FF,$FF,$CF,$C3,$FF,$02,$83,$00,$00,$03,$FC,$0F,$F0,$FF,$FC ; $96E6
        db      $3F,$C0,$FF,$2B,$F8,$00,$00,$03,$F0,$03,$FF,$00,$03,$FF,$00,$00 ; $96F6
        db      $0A,$A0,$00,$00,$00,$C0,$00,$FF,$FF,$FF,$FC,$00,$00,$00,$00          ; $9706
; Animation frame with four-byte geometry, 12 source bytes per row, 21 rows; frame-list descriptor pps4:$BD80.
PROGRAM_IMAGE_9715:
        db      $1D
        db      $14,$0C,$15,$AF,$FC,$00,$00,$00,$00,$00,$00,$00,$01,$50,$00,$00      ; $9716
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$05,$00,$00,$00,$00,$00,$00      ; $9726
        db      $00,$00,$00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$14      ; $9736
        db      $00,$00,$05,$01,$00,$00,$00,$00,$00,$00,$01,$40,$55,$55,$40,$50      ; $9746
        db      $50,$00,$00,$00,$00,$00,$14,$05,$00,$00,$3C,$05,$04,$00,$A0,$00      ; $9756
        db      $00,$01,$40,$10,$56,$55,$3F,$C0,$40,$00,$0A,$80,$00,$14,$00,$45      ; $9766
        db      $55,$40,$03,$F0,$04,$00,$00,$A8,$D1,$40,$01,$14,$01,$1F,$FF,$FC      ; $9776
        db      $00,$50,$00,$FC,$F4,$00,$04,$50,$CC,$1D,$F7,$FC,$04,$00,$03,$C0      ; $9786
        db      $5C,$00,$01,$50,$0C,$00,$03,$FF,$00,$00,$07,$3F,$1C,$00,$09,$60      ; $9796
        db      $3C,$7F,$FF,$FC,$15,$00,$07,$F0,$1D,$00,$05,$58,$00,$1D,$F7,$FC      ; $97A6
        db      $44,$00,$03,$CF,$CD,$00,$05,$47,$FD,$00,$03,$FC,$50,$00,$01,$FC      ; $97B6
        db      $0C,$00,$05,$69,$56,$8F,$FF,$FC,$54,$00,$00,$7F,$70,$00,$45,$56      ; $97C6
        db      $AA,$8D,$F5,$40,$96,$00,$00,$01,$C1,$41,$44,$05,$55,$A0,$00,$08      ; $97D6
        db      $25,$40,$00,$00,$02,$45,$82,$A0,$55,$55,$55,$51,$05,$40,$00,$00      ; $97E6
        db      $00,$96,$01,$58,$25,$80,$25,$50,$8A,$80,$00,$00,$00,$98,$00,$55      ; $97F6
        db      $80,$25,$85,$40,$00,$00,$00,$00,$00,$20,$00,$25,$55,$55,$56          ; $9806
PROGRAM_IMAGE_9715_END:
        db      $00
        db      $00,$00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$00,$00 ; $9816
        db      $00,$00,$00,$00,$2B,$FA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02 ; $9826
        db      $BF,$FF,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$2B,$FF,$FF,$FA,$0E ; $9836
        db      $00,$00,$00,$00,$00,$00,$02,$BF,$AA,$AA,$BF,$A3,$AC,$00,$00,$00 ; $9846
        db      $00,$00,$2B,$FA,$FF,$FF,$3C,$3A,$08,$00,$F0,$00,$00,$02,$BF,$EF ; $9856
        db      $FF,$FF,$3F,$CF,$8C,$00,$0F,$C0,$00,$2B,$FF,$BF,$FF,$C0,$03,$F3 ; $9866
        db      $C8,$00,$00,$FC,$E2,$BF,$FE,$FC,$03,$2F,$FF,$FC,$CC,$A0,$00,$FC ; $9876
        db      $F8,$FF,$FB,$F0,$CC,$2E,$FB,$FC,$C8,$C0,$03,$D0,$AC,$0F,$CF,$F0 ; $9886
        db      $0C,$C0,$03,$FF,$0C,$00,$0B,$7F,$2C,$00,$FF,$F0,$3C,$BF,$FF,$FF ; $9896
        db      $2A,$00,$0B,$F0,$2E,$00,$0F,$FC,$00,$2E,$FB,$FC,$CB,$00,$03,$CF ; $98A6
        db      $CE,$00,$0F,$FB,$FE,$00,$03,$FC,$F0,$00,$02,$FC,$0C,$00,$0F,$FE ; $98B6
        db      $AB,$CF,$FF,$FC,$FC,$00,$00,$BF,$B0,$00,$CF,$FF,$FF,$CE,$FA,$80 ; $98C6
        db      $FF,$00,$00,$02,$C3,$C3,$CC,$0F,$FF,$F0,$00,$0C,$3F,$C0,$00,$00 ; $98D6
        db      $03,$CF,$C3,$F0,$FF,$FF,$FF,$F3,$0F,$C0,$00,$00,$00,$FF,$03,$FC ; $98E6
        db      $3F,$C0,$3F,$F0,$CF,$C0,$00,$00,$00,$FC,$00,$FF,$C0,$3F,$CF,$C0 ; $98F6
        db      $00,$00,$00,$00,$00,$30,$00,$3F,$FF,$FF,$FF,$00,$00,$00              ; $9906
; Animation frame with four-byte geometry, 12 source bytes per row, 21 rows; frame-list descriptor pps4:$BD80.
PROGRAM_IMAGE_9914:
        db      $1D,$14                                                              ; $9914
        db      $0C,$15,$AF,$FC,$00,$00,$00,$00,$00,$00,$00,$01,$50,$00,$00,$00      ; $9916
        db      $00,$00,$00,$00,$00,$00,$00,$14,$05,$00,$00,$00,$00,$00,$00,$00      ; $9926
        db      $00,$00,$01,$40,$00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00      ; $9936
        db      $00,$05,$01,$00,$00,$00,$00,$00,$00,$01,$40,$55,$55,$40,$50,$50      ; $9946
        db      $00,$00,$00,$00,$00,$14,$05,$00,$00,$3C,$05,$04,$00,$A0,$00,$00      ; $9956
        db      $01,$40,$10,$56,$55,$3F,$C0,$40,$00,$0A,$80,$00,$14,$00,$45,$55      ; $9966
        db      $40,$03,$F0,$04,$00,$00,$A8,$D1,$40,$01,$14,$01,$1F,$FF,$FC,$00      ; $9976
        db      $50,$00,$FC,$F4,$00,$04,$50,$30,$1D,$F7,$FC,$04,$00,$03,$C0,$5C      ; $9986
        db      $00,$01,$53,$00,$00,$03,$FF,$00,$00,$07,$3F,$1C,$00,$09,$63,$C0      ; $9996
        db      $7F,$FF,$FC,$15,$00,$07,$F0,$1D,$00,$05,$58,$00,$1D,$F7,$FC,$44      ; $99A6
        db      $00,$03,$CF,$CD,$00,$05,$47,$FD,$00,$03,$FC,$50,$00,$01,$FC,$0C      ; $99B6
        db      $00,$05,$69,$56,$8F,$FF,$FC,$54,$00,$00,$7F,$70,$00,$49,$56,$AA      ; $99C6
        db      $8D,$F5,$40,$96,$00,$00,$01,$C1,$41,$49,$55,$55,$60,$00,$08,$25      ; $99D6
        db      $40,$00,$00,$02,$45,$81,$50,$25,$50,$55,$51,$05,$40,$00,$00,$00      ; $99E6
        db      $96,$00,$09,$81,$89,$25,$50,$8A,$80,$00,$00,$00,$98,$00,$55,$50      ; $99F6
        db      $25,$45,$40,$00,$00,$00,$00,$00,$20,$00,$25,$55,$55,$56              ; $9A06
PROGRAM_IMAGE_9914_END:
        db      $00,$00                                                              ; $9A14
        db      $00,$00,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$00,$00,$00 ; $9A16
        db      $00,$00,$00,$2B,$FA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$BF ; $9A26
        db      $FF,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$2B,$FF,$FF,$FA,$0E,$00 ; $9A36
        db      $00,$00,$00,$00,$00,$02,$BF,$AA,$AA,$BF,$A3,$AC,$00,$00,$00,$00 ; $9A46
        db      $00,$2B,$FA,$FF,$FF,$3C,$3A,$08,$00,$F0,$00,$00,$02,$BF,$EF,$FF ; $9A56
        db      $FF,$3F,$CF,$8C,$00,$0F,$C0,$00,$2B,$FF,$BF,$FF,$C0,$03,$F3,$C8 ; $9A66
        db      $00,$00,$FC,$E2,$BF,$FE,$FC,$03,$2F,$FF,$FC,$CC,$A0,$00,$FC,$F8 ; $9A76
        db      $FF,$FB,$F0,$30,$2E,$FB,$FC,$C8,$C0,$03,$D0,$AC,$0F,$CF,$F3,$00 ; $9A86
        db      $C0,$03,$FF,$0C,$00,$0B,$7F,$2C,$00,$FF,$F3,$C0,$BF,$FF,$FF,$2A ; $9A96
        db      $00,$0B,$F0,$2E,$00,$0F,$FC,$00,$2E,$FB,$FC,$CB,$00,$03,$CF,$CE ; $9AA6
        db      $00,$0F,$FB,$FE,$00,$03,$FC,$F0,$00,$02,$FC,$0C,$00,$0F,$FE,$AB ; $9AB6
        db      $CF,$FF,$FC,$FC,$00,$00,$BF,$B0,$00,$CF,$FF,$FF,$CE,$FA,$80,$FF ; $9AC6
        db      $00,$00,$02,$C3,$C3,$CF,$FF,$FF,$F0,$00,$0C,$3F,$C0,$00,$00,$03 ; $9AD6
        db      $CF,$C3,$F0,$3F,$F0,$FF,$F3,$0F,$C0,$00,$00,$00,$FF,$00,$0F,$C3 ; $9AE6
        db      $CF,$3F,$F0,$CF,$C0,$00,$00,$00,$FC,$00,$FF,$F0,$3F,$CF,$C0,$00 ; $9AF6
        db      $00,$00,$00,$00,$30,$00,$3F,$FF,$FF,$FF,$00,$00,$00                  ; $9B06
; Animation frame with four-byte geometry, 9 source bytes per row, 21 rows; frame-list descriptor pps4:$BD4D.
PROGRAM_IMAGE_9B13:
        db      $12,$14,$09                                                          ; $9B13
        db      $15,$AF,$BD,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00      ; $9B16
        db      $05,$01,$40,$00,$00,$00,$00,$00,$00,$50,$00,$14,$00,$00,$00,$00      ; $9B26
        db      $00,$05,$00,$00,$01,$40,$40,$00,$00,$00,$50,$15,$55,$50,$14,$14      ; $9B36
        db      $00,$00,$05,$01,$40,$00,$05,$01,$41,$00,$00,$50,$04,$15,$99,$50      ; $9B46
        db      $40,$10,$00,$05,$00,$11,$55,$55,$55,$10,$01,$00,$50,$00,$45,$00      ; $9B56
        db      $54,$01,$44,$00,$14,$00,$01,$14,$FF,$13,$FC,$51,$01,$00,$00,$00      ; $9B66
        db      $54,$03,$10,$0C,$54,$00,$00,$00,$02,$58,$C3,$13,$0C,$96,$05,$40      ; $9B76
        db      $00,$01,$56,$00,$10,$02,$55,$01,$40,$00,$11,$55,$55,$55,$55,$55      ; $9B86
        db      $11,$40,$00,$11,$51,$FF,$57,$FD,$15,$10,$00,$00,$52,$56,$55,$55      ; $9B96
        db      $56,$56,$14,$00,$00,$52,$55,$55,$89,$55,$56,$14,$00,$01,$60,$54      ; $9BA6
        db      $55,$55,$54,$54,$25,$00,$01,$60,$95,$05,$55,$41,$58,$25,$00,$05      ; $9BB6
        db      $80,$25,$60,$00,$25,$60,$09,$40,$05,$80,$09,$55,$55,$55              ; $9BC6
PROGRAM_IMAGE_9B13_END:
        db      $80,$09                                                              ; $9BD4
        db      $40,$00,$00,$00,$00,$A8,$00,$00,$00,$00,$00,$00,$00,$0A,$FE,$80 ; $9BD6
        db      $00,$00,$00,$00,$00,$00,$AF,$FF,$E8,$00,$00,$00,$00,$00,$0A,$FF ; $9BE6
        db      $FF,$FE,$83,$80,$00,$00,$00,$AF,$EA,$AA,$AF,$E8,$EB,$00,$00,$0A ; $9BF6
        db      $FE,$BF,$FF,$FA,$FE,$82,$00,$00,$AF,$FB,$FF,$FF,$FF,$BF,$E3,$00 ; $9C06
        db      $0A,$FF,$EF,$FF,$FF,$FF,$EF,$F2,$00,$AF,$FF,$BF,$00,$FC,$03,$FB ; $9C16
        db      $F3,$28,$3F,$FE,$FC,$FF,$33,$FC,$FE,$32,$30,$03,$F3,$FC,$03,$30 ; $9C26
        db      $0C,$FF,$33,$00,$00,$3F,$FC,$C3,$33,$0C,$FF,$CA,$80,$00,$03,$FF ; $9C36
        db      $00,$30,$03,$FF,$02,$80,$00,$33,$FF,$FF,$EF,$FF,$FF,$32,$80,$00 ; $9C46
        db      $33,$FE,$FF,$BB,$FE,$FF,$30,$C0,$00,$F3,$FF,$AA,$FE,$AB,$FF,$3C ; $9C56
        db      $00,$00,$F3,$FF,$FF,$CF,$FF,$FF,$3C,$00,$03,$F0,$FC,$FF,$FF,$FC ; $9C66
        db      $FC,$3F,$00,$03,$F0,$FF,$0F,$FF,$C3,$FC,$3F,$00,$0F,$C0,$3F,$F0 ; $9C76
        db      $00,$3F,$F0,$0F,$C0,$0F,$C0,$0F,$FF,$FF,$FF,$C0,$0F,$C0              ; $9C86
; Animation frame with four-byte geometry, 9 source bytes per row, 21 rows; frame-list descriptor pps4:$BD4D.
PROGRAM_IMAGE_9C94:
        db      $12,$14                                                              ; $9C94
        db      $09,$15,$AF,$BD,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00      ; $9C96
        db      $00,$05,$01,$40,$00,$00,$00,$00,$00,$00,$50,$00,$14,$00,$00,$00      ; $9CA6
        db      $00,$00,$05,$00,$00,$01,$40,$40,$00,$00,$00,$50,$15,$55,$50,$14      ; $9CB6
        db      $14,$00,$00,$05,$01,$40,$00,$05,$01,$41,$00,$00,$50,$04,$15,$99      ; $9CC6
        db      $50,$40,$10,$00,$05,$00,$11,$55,$55,$55,$10,$01,$00,$50,$00,$45      ; $9CD6
        db      $00,$54,$01,$44,$00,$14,$00,$01,$14,$FF,$13,$FC,$51,$01,$00,$00      ; $9CE6
        db      $00,$54,$C0,$13,$00,$54,$00,$00,$00,$02,$58,$F0,$13,$C0,$96,$05      ; $9CF6
        db      $40,$00,$01,$56,$00,$10,$02,$55,$01,$40,$00,$11,$55,$55,$55,$55      ; $9D06
        db      $55,$11,$40,$00,$11,$51,$FF,$57,$FD,$15,$10,$00,$00,$52,$56,$55      ; $9D16
        db      $55,$56,$56,$14,$00,$00,$52,$55,$55,$89,$55,$56,$14,$00,$01,$60      ; $9D26
        db      $54,$55,$55,$54,$54,$25,$00,$01,$60,$95,$05,$55,$41,$58,$25,$00      ; $9D36
        db      $05,$80,$25,$60,$00,$25,$60,$09,$40,$05,$80,$09,$55,$55,$55          ; $9D46
PROGRAM_IMAGE_9C94_END:
        db      $80
        db      $09,$40,$00,$00,$00,$00,$A8,$00,$00,$00,$00,$00,$00,$00,$0A,$FE ; $9D56
        db      $80,$00,$00,$00,$00,$00,$00,$AF,$FF,$E8,$00,$00,$00,$00,$00,$0A ; $9D66
        db      $FF,$FF,$FE,$83,$80,$00,$00,$00,$AF,$EA,$AA,$AF,$E8,$EB,$00,$00 ; $9D76
        db      $0A,$FE,$BF,$FF,$FA,$FE,$82,$00,$00,$AF,$FB,$FF,$FF,$FF,$BF,$E3 ; $9D86
        db      $00,$0A,$FF,$EF,$FF,$FF,$FF,$EF,$F2,$00,$AF,$FF,$BF,$00,$FC,$03 ; $9D96
        db      $FB,$F3,$28,$3F,$FE,$FC,$FF,$33,$FC,$FE,$32,$30,$03,$F3,$FC,$C0 ; $9DA6
        db      $33,$00,$FF,$33,$00,$00,$3F,$FC,$F0,$33,$C0,$FF,$CA,$80,$00,$03 ; $9DB6
        db      $FF,$00,$30,$03,$FF,$02,$80,$00,$33,$FF,$FF,$EF,$FF,$FF,$32,$80 ; $9DC6
        db      $00,$33,$FE,$FF,$BB,$FE,$FF,$30,$C0,$00,$F3,$FF,$AA,$FE,$AB,$FF ; $9DD6
        db      $3C,$00,$00,$F3,$FF,$FF,$CF,$FF,$FF,$3C,$00,$03,$F0,$FC,$FF,$FF ; $9DE6
        db      $FC,$FC,$3F,$00,$03,$F0,$FF,$0F,$FF,$C3,$FC,$3F,$00,$0F,$C0,$3F ; $9DF6
        db      $F0,$00,$3F,$F0,$0F,$C0,$0F,$C0,$0F,$FF,$FF,$FF,$C0,$0F,$C0          ; $9E06
; Animation frame with four-byte geometry, 9 source bytes per row, 21 rows; frame-list descriptor pps4:$BD4D.
PROGRAM_IMAGE_9E15:
        db      $12
        db      $14,$09,$15,$AF,$BD,$00,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00      ; $9E16
        db      $00,$00,$05,$01,$40,$00,$00,$00,$00,$00,$00,$50,$00,$14,$00,$00      ; $9E26
        db      $00,$00,$00,$05,$00,$00,$01,$40,$40,$00,$00,$00,$50,$15,$55,$50      ; $9E36
        db      $14,$14,$00,$00,$05,$01,$40,$00,$05,$01,$41,$00,$00,$50,$04,$15      ; $9E46
        db      $99,$50,$40,$10,$00,$05,$00,$11,$55,$55,$55,$10,$01,$00,$50,$00      ; $9E56
        db      $45,$00,$54,$01,$44,$00,$14,$00,$01,$14,$75,$11,$74,$51,$01,$00      ; $9E66
        db      $00,$00,$54,$55,$11,$54,$54,$00,$00,$00,$02,$58,$55,$11,$54,$96      ; $9E76
        db      $05,$40,$00,$01,$56,$00,$10,$02,$55,$01,$40,$00,$11,$55,$55,$55      ; $9E86
        db      $55,$55,$11,$40,$00,$11,$51,$FF,$57,$FD,$15,$10,$00,$00,$52,$56      ; $9E96
        db      $55,$55,$56,$56,$14,$00,$00,$52,$55,$55,$89,$55,$56,$14,$00,$01      ; $9EA6
        db      $60,$54,$55,$55,$54,$54,$25,$00,$01,$60,$95,$05,$55,$41,$58,$25      ; $9EB6
        db      $00,$05,$80,$25,$60,$00,$25,$60,$09,$40,$05,$80,$09,$55,$55,$55      ; $9EC6
PROGRAM_IMAGE_9E15_END:
        db      $80,$09,$40,$00,$00,$00,$00,$A8,$00,$00,$00,$00,$00,$00,$00,$0A ; $9ED6
        db      $FE,$80,$00,$00,$00,$00,$00,$00,$AF,$FF,$E8,$00,$00,$00,$00,$00 ; $9EE6
        db      $0A,$FF,$FF,$FE,$83,$80,$00,$00,$00,$AF,$EA,$AA,$AF,$E8,$EB,$00 ; $9EF6
        db      $00,$0A,$FE,$BF,$FF,$FA,$FE,$82,$00,$00,$AF,$FB,$FF,$FF,$FF,$BF ; $9F06
        db      $E3,$00,$0A,$FF,$EF,$FF,$FF,$FF,$EF,$F2,$00,$AF,$FF,$BF,$00,$FC ; $9F16
        db      $03,$FB,$F3,$28,$3F,$FE,$FC,$FF,$33,$FC,$FE,$32,$30,$03,$F3,$FC ; $9F26
        db      $FF,$33,$FC,$FF,$33,$00,$00,$3F,$FC,$FF,$33,$FC,$FF,$CA,$80,$00 ; $9F36
        db      $03,$FF,$00,$30,$03,$FF,$02,$80,$00,$33,$FF,$FF,$EF,$FF,$FF,$32 ; $9F46
        db      $80,$00,$33,$FE,$FF,$BB,$FE,$FF,$30,$C0,$00,$F3,$FF,$AA,$FE,$AB ; $9F56
        db      $FF,$3C,$00,$00,$F3,$FF,$FF,$CF,$FF,$FF,$3C,$00,$03,$F0,$FC,$FF ; $9F66
        db      $FF,$FC,$FC,$3F,$00,$03,$F0,$FF,$0F,$FF,$C3,$FC,$3F,$00,$0F,$C0 ; $9F76
        db      $3F,$F0,$00,$3F,$F0,$0F,$C0,$0F,$C0,$0F,$FF,$FF,$FF,$C0,$0F,$C0 ; $9F86
; Direct 2-bpp object image; four-byte geometry, 11 source bytes per row, 9 rows; descriptor operand pps9:$C130; ROUND_STATUS_DISPLAY_TASK.
PROGRAM_IMAGE_9F96:
        db      $18,$04,$0B,$09,$1D,$20,$30,$55,$54,$05,$00,$50,$15,$55,$00,$50      ; $9F96
        db      $14,$00,$50,$05,$05,$00,$50,$14,$01,$40,$50,$14,$00,$50,$05,$05      ; $9FA6
        db      $00,$50,$14,$01,$40,$50,$14,$00,$50,$05,$05,$00,$50,$14,$01,$40      ; $9FB6
        db      $50,$14,$00,$55,$54,$05,$00,$50,$15,$55,$00,$50,$14,$00,$50,$00      ; $9FC6
        db      $05,$00,$50,$14,$00,$00,$50,$14,$00,$50,$00,$05,$00,$50,$14,$00      ; $9FD6
        db      $00,$50,$14,$00,$50,$00,$05,$00,$50,$14,$00,$00,$50,$14,$00,$50      ; $9FE6
        db      $00,$01,$55,$40,$14,$00,$00                                          ; $9FF6
PROGRAM_IMAGE_9F96_END:
        db      $50,$15,$55                                                          ; $9FFD
