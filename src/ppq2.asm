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
        dw      QUESTION_ROOT_DIRECTORY                                         ; $4000 root-directory pointer
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_01:
        db      $0B,$0C,$06,$1A                                                 ; $4002 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $4006 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $400C row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $4012 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $4018 row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $401E row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $4024 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $402A row 06: 3333321111111113333321..
        db      $FF,$E5,$40,$03,$FF,$94                                         ; $4030 row 07: 333332111......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4036 row 08: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $403C row 09: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4042 row 10: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4048 row 11: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $404E row 12: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4054 row 13: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $405A row 14: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4060 row 15: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $4066 row 16: 33333211.......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $406C row 17: 33333211.......33333211.
        db      $3F,$F5,$00,$0F,$FE,$94                                         ; $4072 row 18: .3333311......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $4078 row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$54                                         ; $407E row 20: ..333333333333333322111.
        db      $03,$FF,$FF,$FF,$E9,$50                                         ; $4084 row 21: ...3333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$50                                         ; $408A row 22: ...1233333333332221111..
        db      $00,$5A,$AA,$AA,$55,$40                                         ; $4090 row 23: ....11222222222211111...
        db      $00,$55,$55,$55,$55,$00                                         ; $4096 row 24: ....1111111111111111....
        db      $00,$05,$55,$55,$50,$00                                         ; $409C row 25: ......111111111111......
; -----------------------------------------------------------------------------
; LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 3 bytes/row = 12 pixels, 26 rows; 78 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_01:
        db      $05,$0C,$03,$1A                                                 ; $40A2 X reference, Y reference, source-byte width, height
        db      $3F,$F0,$00                                                     ; $40A6 row 00: .33333......
        db      $3F,$F8,$00                                                     ; $40A9 row 01: .333332.....
        db      $3F,$F9,$00                                                     ; $40AC row 02: .3333321....
        db      $3F,$F9,$00                                                     ; $40AF row 03: .3333321....
        db      $3F,$F9,$00                                                     ; $40B2 row 04: .3333321....
        db      $3F,$F9,$40                                                     ; $40B5 row 05: .33333211...
        db      $3F,$F9,$40                                                     ; $40B8 row 06: .33333211...
        db      $3F,$F9,$40                                                     ; $40BB row 07: .33333211...
        db      $3F,$F9,$40                                                     ; $40BE row 08: .33333211...
        db      $3F,$F9,$40                                                     ; $40C1 row 09: .33333211...
        db      $3F,$F9,$40                                                     ; $40C4 row 10: .33333211...
        db      $3F,$F9,$40                                                     ; $40C7 row 11: .33333211...
        db      $3F,$F9,$40                                                     ; $40CA row 12: .33333211...
        db      $3F,$F9,$40                                                     ; $40CD row 13: .33333211...
        db      $3F,$F9,$40                                                     ; $40D0 row 14: .33333211...
        db      $3F,$F9,$40                                                     ; $40D3 row 15: .33333211...
        db      $3F,$F9,$40                                                     ; $40D6 row 16: .33333211...
        db      $3F,$F9,$40                                                     ; $40D9 row 17: .33333211...
        db      $3F,$F9,$40                                                     ; $40DC row 18: .33333211...
        db      $3F,$F9,$40                                                     ; $40DF row 19: .33333211...
        db      $3F,$F9,$40                                                     ; $40E2 row 20: .33333211...
        db      $3F,$F9,$40                                                     ; $40E5 row 21: .33333211...
        db      $3F,$F9,$40                                                     ; $40E8 row 22: .33333211...
        db      $0A,$A9,$40                                                     ; $40EB row 23: ..2222211...
        db      $01,$55,$40                                                     ; $40EE row 24: ...111111...
        db      $01,$55,$40                                                     ; $40F1 row 25: ...111111...
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_02:
        db      $0B,$0C,$06,$1A                                                 ; $40F4 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $40F8 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $40FE row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $4104 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $410A row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $4110 row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $4116 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $411C row 06: 3333321111111113333321..
        db      $2A,$A5,$40,$03,$FF,$94                                         ; $4122 row 07: .22222111......33333211.
        db      $05,$55,$00,$0F,$FF,$94                                         ; $4128 row 08: ..111111......333333211.
        db      $05,$7F,$FF,$FF,$FE,$94                                         ; $412E row 09: ..111333333333333332211.
        db      $03,$FF,$FF,$FF,$FE,$94                                         ; $4134 row 10: ...33333333333333332211.
        db      $0F,$FF,$FF,$FF,$FA,$54                                         ; $413A row 11: ..333333333333333322111.
        db      $3F,$FF,$FF,$FF,$A5,$54                                         ; $4140 row 12: .3333333333333332211111.
        db      $3F,$FE,$AA,$AA,$95,$50                                         ; $4146 row 13: .333333222222222211111..
        db      $FF,$FA,$55,$55,$55,$00                                         ; $414C row 14: 33333322111111111111....
        db      $FF,$E9,$55,$55,$54,$00                                         ; $4152 row 15: 3333322111111111111.....
        db      $FF,$E5,$50,$00,$00,$00                                         ; $4158 row 16: 3333321111..............
        db      $FF,$E5,$40,$00,$00,$00                                         ; $415E row 17: 333332111...............
        db      $FF,$E5,$00,$00,$00,$00                                         ; $4164 row 18: 33333211................
        db      $FF,$FF,$FF,$FF,$FF,$80                                         ; $416A row 19: 333333333333333333332...
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $4170 row 20: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $4176 row 21: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $417C row 22: 33333333333333333333211.
        db      $2A,$AA,$AA,$AA,$AA,$94                                         ; $4182 row 23: .2222222222222222222211.
        db      $05,$55,$55,$55,$55,$54                                         ; $4188 row 24: ..111111111111111111111.
        db      $05,$55,$55,$55,$55,$54                                         ; $418E row 25: ..111111111111111111111.
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_03:
        db      $0B,$0C,$06,$1A                                                 ; $4194 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $4198 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $419E row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $41A4 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $41AA row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $41B0 row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $41B6 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $41BC row 06: 3333321111111113333321..
        db      $2A,$A5,$40,$03,$FF,$94                                         ; $41C2 row 07: .22222111......33333211.
        db      $05,$55,$00,$0F,$FF,$94                                         ; $41C8 row 08: ..111111......333333211.
        db      $05,$57,$FF,$FF,$FE,$94                                         ; $41CE row 09: ..111113333333333332211.
        db      $00,$03,$FF,$FF,$FE,$54                                         ; $41D4 row 10: .......3333333333332111.
        db      $00,$03,$FF,$FF,$FA,$50                                         ; $41DA row 11: .......333333333332211..
        db      $00,$03,$FF,$FF,$FD,$50                                         ; $41E0 row 12: .......333333333333111..
        db      $00,$00,$AA,$AF,$FE,$40                                         ; $41E6 row 13: ........2222223333321...
        db      $00,$00,$15,$57,$FF,$50                                         ; $41EC row 14: .........1111113333311..
        db      $00,$00,$15,$57,$FF,$90                                         ; $41F2 row 15: .........1111113333321..
        db      $FF,$C0,$00,$03,$FF,$94                                         ; $41F8 row 16: 33333..........33333211.
        db      $FF,$E0,$00,$03,$FF,$94                                         ; $41FE row 17: 333332.........33333211.
        db      $3F,$F5,$00,$0F,$FE,$94                                         ; $4204 row 18: .3333311......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $420A row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$54                                         ; $4210 row 20: ..333333333333333322111.
        db      $07,$FF,$FF,$FF,$E9,$50                                         ; $4216 row 21: ..13333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$40                                         ; $421C row 22: ...123333333333222111...
        db      $00,$5A,$AA,$AA,$55,$00                                         ; $4222 row 23: ....1122222222221111....
        db      $00,$05,$55,$55,$54,$00                                         ; $4228 row 24: ......1111111111111.....
        db      $00,$01,$55,$55,$40,$00                                         ; $422E row 25: .......1111111111.......
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_04:
        db      $0B,$0C,$06,$1A                                                 ; $4234 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$3F,$F0,$00                                         ; $4238 row 00: .............33333......
        db      $00,$00,$00,$FF,$F8,$00                                         ; $423E row 01: ............3333332.....
        db      $00,$00,$03,$FF,$F9,$40                                         ; $4244 row 02: ...........3333333211...
        db      $00,$00,$0F,$FF,$F9,$40                                         ; $424A row 03: ..........33333333211...
        db      $00,$00,$3F,$FF,$F9,$40                                         ; $4250 row 04: .........333333333211...
        db      $00,$00,$FF,$FF,$F9,$40                                         ; $4256 row 05: ........3333333333211...
        db      $00,$03,$FF,$BF,$F9,$40                                         ; $425C row 06: .......33333233333211...
        db      $00,$0F,$FE,$BF,$F9,$40                                         ; $4262 row 07: ......333332233333211...
        db      $00,$3F,$FA,$7F,$F9,$40                                         ; $4268 row 08: .....3333322133333211...
        db      $00,$FF,$E9,$7F,$F9,$40                                         ; $426E row 09: ....33333221133333211...
        db      $03,$FF,$A5,$7F,$F9,$40                                         ; $4274 row 10: ...333332211133333211...
        db      $0F,$FE,$95,$7F,$F9,$40                                         ; $427A row 11: ..3333322111133333211...
        db      $3F,$FA,$55,$3F,$F9,$40                                         ; $4280 row 12: .33333221111.33333211...
        db      $FF,$FF,$FF,$FF,$FF,$40                                         ; $4286 row 13: 333333333333333333331...
        db      $FF,$FF,$FF,$FF,$FF,$80                                         ; $428C row 14: 333333333333333333332...
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $4292 row 15: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $4298 row 16: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $429E row 17: 33333333333333333333211.
        db      $2A,$AA,$AA,$BF,$FA,$94                                         ; $42A4 row 18: .2222222222223333322211.
        db      $05,$55,$55,$7F,$F9,$54                                         ; $42AA row 19: ..111111111113333321111.
        db      $05,$55,$55,$7F,$F9,$40                                         ; $42B0 row 20: ..1111111111133333211...
        db      $00,$00,$00,$3F,$F9,$40                                         ; $42B6 row 21: .............33333211...
        db      $00,$00,$00,$3F,$F9,$40                                         ; $42BC row 22: .............33333211...
        db      $00,$00,$00,$0A,$A9,$40                                         ; $42C2 row 23: ..............2222211...
        db      $00,$00,$00,$01,$55,$40                                         ; $42C8 row 24: ...............111111...
        db      $00,$00,$00,$01,$55,$40                                         ; $42CE row 25: ...............111111...
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_05:
        db      $0B,$0C,$06,$1A                                                 ; $42D4 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00                                         ; $42D8 row 00: 33333333333333333333....
        db      $FF,$FF,$FF,$FF,$FF,$80                                         ; $42DE row 01: 333333333333333333332...
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $42E4 row 02: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $42EA row 03: 33333333333333333333211.
        db      $FF,$EA,$AA,$AA,$AA,$94                                         ; $42F0 row 04: 33333222222222222222211.
        db      $FF,$E5,$55,$55,$55,$54                                         ; $42F6 row 05: 33333211111111111111111.
        db      $FF,$E5,$55,$55,$55,$54                                         ; $42FC row 06: 33333211111111111111111.
        db      $FF,$E5,$00,$00,$00,$00                                         ; $4302 row 07: 33333211................
        db      $FF,$EF,$FF,$FF,$00,$00                                         ; $4308 row 08: 3333323333333333........
        db      $FF,$FF,$FF,$FF,$F0,$00                                         ; $430E row 09: 333333333333333333......
        db      $FF,$FF,$FF,$FF,$FC,$00                                         ; $4314 row 10: 3333333333333333333.....
        db      $FF,$FF,$FF,$FF,$FD,$00                                         ; $431A row 11: 33333333333333333331....
        db      $FF,$FE,$AA,$AF,$FF,$50                                         ; $4320 row 12: 3333333222222233333311..
        db      $2A,$AA,$55,$5F,$FF,$90                                         ; $4326 row 13: .222222211111133333321..
        db      $05,$55,$55,$57,$FF,$94                                         ; $432C row 14: ..111111111111133333211.
        db      $05,$55,$40,$03,$FF,$94                                         ; $4332 row 15: ..1111111......33333211.
        db      $00,$00,$00,$03,$FF,$94                                         ; $4338 row 16: ...............33333211.
        db      $FF,$C0,$00,$03,$FF,$94                                         ; $433E row 17: 33333..........33333211.
        db      $3F,$F5,$00,$0F,$FE,$94                                         ; $4344 row 18: .3333311......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $434A row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$50                                         ; $4350 row 20: ..33333333333333332211..
        db      $07,$FF,$FF,$FF,$E9,$50                                         ; $4356 row 21: ..13333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$40                                         ; $435C row 22: ...123333333333222111...
        db      $00,$5A,$AA,$AA,$55,$00                                         ; $4362 row 23: ....1122222222221111....
        db      $00,$05,$55,$55,$54,$00                                         ; $4368 row 24: ......1111111111111.....
        db      $00,$01,$55,$55,$40,$00                                         ; $436E row 25: .......1111111111.......
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_06:
        db      $0B,$0C,$06,$1A                                                 ; $4374 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $4378 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $437E row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $4384 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $438A row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $4390 row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $4396 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $439C row 06: 3333321111111113333321..
        db      $FF,$E5,$40,$00,$AA,$94                                         ; $43A2 row 07: 333332111.......2222211.
        db      $FF,$E5,$00,$00,$05,$54                                         ; $43A8 row 08: 33333211..........11111.
        db      $FF,$EF,$FF,$FC,$05,$54                                         ; $43AE row 09: 333332333333333...11111.
        db      $FF,$FF,$FF,$FF,$C0,$00                                         ; $43B4 row 10: 33333333333333333.......
        db      $FF,$FF,$FF,$FF,$F8,$00                                         ; $43BA row 11: 3333333333333333332.....
        db      $FF,$FF,$FF,$FF,$FD,$40                                         ; $43C0 row 12: 333333333333333333311...
        db      $FF,$FA,$AA,$AF,$FE,$40                                         ; $43C6 row 13: 333333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $43CC row 14: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $43D2 row 15: 3333321111111113333321..
        db      $FF,$E5,$40,$03,$FF,$94                                         ; $43D8 row 16: 333332111......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $43DE row 17: 33333211.......33333211.
        db      $3F,$F5,$00,$0F,$FE,$94                                         ; $43E4 row 18: .3333311......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $43EA row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$54                                         ; $43F0 row 20: ..333333333333333322111.
        db      $07,$FF,$FF,$FF,$E9,$50                                         ; $43F6 row 21: ..13333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$40                                         ; $43FC row 22: ...123333333333222111...
        db      $00,$5A,$AA,$AA,$55,$00                                         ; $4402 row 23: ....1122222222221111....
        db      $00,$05,$55,$55,$54,$00                                         ; $4408 row 24: ......1111111111111.....
        db      $00,$01,$55,$55,$40,$00                                         ; $440E row 25: .......1111111111.......
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_07:
        db      $0B,$0C,$06,$1A                                                 ; $4414 X reference, Y reference, source-byte width, height
        db      $FF,$FF,$FF,$FF,$FF,$00                                         ; $4418 row 00: 33333333333333333333....
        db      $FF,$FF,$FF,$FF,$FF,$80                                         ; $441E row 01: 333333333333333333332...
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $4424 row 02: 33333333333333333333211.
        db      $FF,$FF,$FF,$FF,$FF,$94                                         ; $442A row 03: 33333333333333333333211.
        db      $2A,$AA,$AA,$AB,$FF,$94                                         ; $4430 row 04: .2222222222222233333211.
        db      $05,$55,$55,$57,$FF,$94                                         ; $4436 row 05: ..111111111111133333211.
        db      $05,$55,$55,$57,$FF,$94                                         ; $443C row 06: ..111111111111133333211.
        db      $00,$00,$00,$03,$FF,$94                                         ; $4442 row 07: ...............33333211.
        db      $00,$00,$00,$0F,$FF,$94                                         ; $4448 row 08: ..............333333211.
        db      $00,$00,$00,$3F,$FE,$94                                         ; $444E row 09: .............3333332211.
        db      $00,$00,$00,$FF,$FA,$54                                         ; $4454 row 10: ............33333322111.
        db      $00,$00,$03,$FF,$E9,$54                                         ; $445A row 11: ...........333333221111.
        db      $00,$00,$0F,$FF,$A5,$50                                         ; $4460 row 12: ..........333333221111..
        db      $00,$00,$3F,$FE,$95,$40                                         ; $4466 row 13: .........333333221111...
        db      $00,$00,$FF,$FA,$55,$00                                         ; $446C row 14: ........333333221111....
        db      $00,$03,$FF,$E9,$54,$00                                         ; $4472 row 15: .......333333221111.....
        db      $00,$0F,$FF,$A5,$50,$00                                         ; $4478 row 16: ......333333221111......
        db      $00,$3F,$FE,$95,$40,$00                                         ; $447E row 17: .....333333221111.......
        db      $00,$FF,$FA,$55,$00,$00                                         ; $4484 row 18: ....333333221111........
        db      $03,$FF,$E9,$54,$00,$00                                         ; $448A row 19: ...333333221111.........
        db      $0F,$FF,$A5,$50,$00,$00                                         ; $4490 row 20: ..333333221111..........
        db      $3F,$FE,$95,$40,$00,$00                                         ; $4496 row 21: .333333221111...........
        db      $FF,$FA,$55,$00,$00,$00                                         ; $449C row 22: 333333221111............
        db      $2A,$A9,$54,$00,$00,$00                                         ; $44A2 row 23: .2222221111.............
        db      $05,$55,$50,$00,$00,$00                                         ; $44A8 row 24: ..11111111..............
        db      $05,$55,$40,$00,$00,$00                                         ; $44AE row 25: ..1111111...............
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT, PICTURE_COUNT_MEMORY native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_08:
        db      $0B,$0C,$06,$1A                                                 ; $44B4 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $44B8 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $44BE row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $44C4 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $44CA row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $44D0 row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $44D6 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $44DC row 06: 3333321111111113333321..
        db      $FF,$E5,$40,$03,$FF,$94                                         ; $44E2 row 07: 333332111......33333211.
        db      $3F,$F5,$00,$0F,$FF,$94                                         ; $44E8 row 08: .3333311......333333211.
        db      $3F,$FF,$FF,$FF,$FE,$94                                         ; $44EE row 09: .3333333333333333332211.
        db      $0F,$FF,$FF,$FF,$FE,$54                                         ; $44F4 row 10: ..333333333333333332111.
        db      $03,$FF,$FF,$FF,$FA,$50                                         ; $44FA row 11: ...3333333333333332211..
        db      $0F,$FF,$FF,$FF,$FD,$50                                         ; $4500 row 12: ..33333333333333333111..
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $4506 row 13: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $450C row 14: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $4512 row 15: 3333321111111113333321..
        db      $FF,$E5,$40,$03,$FF,$94                                         ; $4518 row 16: 333332111......33333211.
        db      $FF,$E5,$00,$03,$FF,$94                                         ; $451E row 17: 33333211.......33333211.
        db      $3F,$F5,$00,$0F,$FE,$94                                         ; $4524 row 18: .3333311......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $452A row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$54                                         ; $4530 row 20: ..333333333333333322111.
        db      $07,$FF,$FF,$FF,$E9,$50                                         ; $4536 row 21: ..13333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$40                                         ; $453C row 22: ...123333333333222111...
        db      $00,$5A,$AA,$AA,$55,$00                                         ; $4542 row 23: ....1122222222221111....
        db      $00,$05,$55,$55,$54,$00                                         ; $4548 row 24: ......1111111111111.....
        db      $00,$01,$55,$55,$40,$00                                         ; $454E row 25: .......1111111111.......
; -----------------------------------------------------------------------------
; COLORED_CIRCLE_COUNT, LINE_INTERSECTION_COUNT native 2-bpp image
; 6 bytes/row = 24 pixels, 26 rows; 156 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_09:
        db      $0B,$0C,$06,$1A                                                 ; $4554 X reference, Y reference, source-byte width, height
        db      $00,$3F,$FF,$FC,$00,$00                                         ; $4558 row 00: .....3333333333.........
        db      $03,$FF,$FF,$FF,$C0,$00                                         ; $455E row 01: ...33333333333333.......
        db      $0F,$FF,$FF,$FF,$F0,$00                                         ; $4564 row 02: ..3333333333333333......
        db      $3F,$FF,$FF,$FF,$FC,$00                                         ; $456A row 03: .333333333333333333.....
        db      $3F,$FA,$AA,$AF,$FE,$40                                         ; $4570 row 04: .33333222222223333321...
        db      $FF,$E9,$55,$57,$FF,$50                                         ; $4576 row 05: 3333322111111113333311..
        db      $FF,$E5,$55,$57,$FF,$90                                         ; $457C row 06: 3333321111111113333321..
        db      $FF,$E5,$40,$03,$FF,$94                                         ; $4582 row 07: 333332111......33333211.
        db      $FF,$F5,$00,$0F,$FF,$94                                         ; $4588 row 08: 33333311......333333211.
        db      $3F,$FF,$FF,$FF,$FF,$94                                         ; $458E row 09: .3333333333333333333211.
        db      $3F,$FF,$FF,$FF,$FF,$94                                         ; $4594 row 10: .3333333333333333333211.
        db      $0F,$FF,$FF,$FF,$FF,$94                                         ; $459A row 11: ..333333333333333333211.
        db      $03,$FF,$FF,$FF,$FF,$94                                         ; $45A0 row 12: ...33333333333333333211.
        db      $00,$6A,$AA,$AF,$FF,$94                                         ; $45A6 row 13: ....1222222222333333211.
        db      $00,$15,$55,$57,$FF,$94                                         ; $45AC row 14: .....111111111133333211.
        db      $00,$05,$55,$57,$FF,$94                                         ; $45B2 row 15: ......11111111133333211.
        db      $00,$00,$00,$03,$FF,$94                                         ; $45B8 row 16: ...............33333211.
        db      $FF,$C0,$00,$03,$FF,$94                                         ; $45BE row 17: 33333..........33333211.
        db      $3F,$F8,$00,$0F,$FE,$94                                         ; $45C4 row 18: .333332.......333332211.
        db      $3F,$FF,$FF,$FF,$FE,$54                                         ; $45CA row 19: .3333333333333333332111.
        db      $0F,$FF,$FF,$FF,$FA,$50                                         ; $45D0 row 20: ..33333333333333332211..
        db      $07,$FF,$FF,$FF,$E9,$50                                         ; $45D6 row 21: ..13333333333333322111..
        db      $01,$BF,$FF,$FE,$A5,$40                                         ; $45DC row 22: ...123333333333222111...
        db      $00,$5A,$AA,$AA,$55,$00                                         ; $45E2 row 23: ....1122222222221111....
        db      $00,$05,$55,$55,$54,$00                                         ; $45E8 row 24: ......1111111111111.....
        db      $00,$01,$55,$55,$40,$00                                         ; $45EE row 25: .......1111111111.......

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

        db      $0B,$0B,$06,$17,$00,$00,$FF,$FC,$00 ; $4DB9
        db      $00,$00,$3F,$00,$03,$F0,$00,$00,$F0,$00,$00,$3C,$00,$03,$C0,$00 ; $4DC2
        db      $00,$0F,$00,$0F,$00,$00,$00,$03,$C0,$3C,$00,$00,$00,$00,$F0,$30 ; $4DD2
        db      $00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$30,$C0,$00,$00,$00,$00 ; $4DE2
        db      $0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00 ; $4DF2
        db      $00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$0C,$C0 ; $4E02
        db      $00,$00,$00,$00,$0C,$30,$00,$00,$00,$00,$30,$30,$00,$00,$00,$00 ; $4E12
        db      $30,$3C,$00,$00,$00,$00,$F0,$0F,$00,$00,$00,$03,$C0,$03,$C0,$00 ; $4E22
        db      $00,$0F,$00,$00,$F0,$00,$00,$3C,$00,$00,$3F,$00,$03,$F0,$00,$00 ; $4E32
        db      $00,$FF,$FC,$00,$00,$13,$13,$0A,$27,$00,$00,$00,$01,$55,$55,$00 ; $4E42
        db      $00,$00,$00,$00,$00,$00,$55,$00,$01,$54,$00,$00,$00,$00,$00,$05 ; $4E52
        db      $40,$00,$00,$05,$40,$00,$00,$00,$00,$10,$00,$00,$00,$00,$10,$00 ; $4E62
        db      $00,$00,$01,$40,$00,$00,$00,$00,$05,$00,$00,$00,$05,$00,$00,$00 ; $4E72
        db      $00,$00,$01,$40,$00,$00,$14,$00,$00,$00,$00,$00,$00,$50,$00,$00 ; $4E82
        db      $50,$00,$00,$00,$00,$00,$00,$14,$00,$00,$40,$00,$00,$00,$00,$00 ; $4E92
        db      $00,$04,$00,$01,$00,$00,$00,$00,$00,$00,$00,$01,$00,$04,$00,$00 ; $4EA2
        db      $00,$00,$00,$00,$00,$00,$40,$04,$00,$00,$00,$00,$00,$00,$00,$00 ; $4EB2
        db      $40,$14,$00,$00,$00,$00,$00,$00,$00,$00,$50,$10,$00,$00,$00,$00 ; $4EC2
        db      $00,$00,$00,$00,$10,$10,$00,$00,$00,$00,$00,$00,$00,$00,$10,$50 ; $4ED2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$40,$00,$00,$00,$00,$00,$00 ; $4EE2
        db      $00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$40,$00,$00 ; $4EF2
        db      $00,$00,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00 ; $4F02
        db      $04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00 ; $4F12
        db      $00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$00,$00,$00,$00,$04,$50 ; $4F22
        db      $00,$00,$00,$00,$00,$00,$00,$00,$14,$10,$00,$00,$00,$00,$00,$00 ; $4F32
        db      $00,$00,$10,$10,$00,$00,$00,$00,$00,$00,$00,$00,$10,$14,$00,$00 ; $4F42
        db      $00,$00,$00,$00,$00,$00,$50,$04,$00,$00,$00,$00,$00,$00,$00,$00 ; $4F52
        db      $40,$04,$00,$00,$00,$00,$00,$00,$00,$00,$40,$01,$00,$00,$00,$00 ; $4F62
        db      $00,$00,$00,$01,$00,$00,$40,$00,$00,$00,$00,$00,$00,$04,$00,$00 ; $4F72
        db      $50,$00,$00,$00,$00,$00,$00,$14,$00,$00,$14,$00,$00,$00,$00,$00 ; $4F82
        db      $00,$50,$00,$00,$05,$00,$00,$00,$00,$00,$01,$40,$00,$00,$01,$40 ; $4F92
        db      $00,$00,$00,$00,$05,$00,$00,$00,$00,$10,$00,$00,$00,$00,$10,$00 ; $4FA2
        db      $00,$00,$00,$05,$40,$00,$00,$05,$40,$00,$00,$00,$00,$00,$55,$00 ; $4FB2
        db      $01,$54,$00,$00,$00,$00,$00,$00,$01,$55,$55,$00,$00,$00,$00,$17 ; $4FC2
        db      $17,$0C,$2F,$00,$00,$00,$00,$02,$AA,$AA,$00,$00,$00,$00,$00,$00 ; $4FD2
        db      $00,$00,$00,$AA,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$0A,$00 ; $4FE2
        db      $00,$00,$02,$80,$00,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$2A ; $4FF2
        db      $00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$02,$80,$00,$00,$00 ; $5002
        db      $00,$28,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$80,$00,$00 ; $5012
        db      $00,$00,$00,$00,$08,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00 ; $5022
        db      $02,$00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00 ; $5032
        db      $20,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$A0,$00,$00,$00 ; $5042
        db      $00,$00,$00,$00,$00,$28,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00 ; $5052
        db      $00,$0A,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02 ; $5062
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$08,$00,$00,$00,$00 ; $5072
        db      $00,$00,$00,$00,$00,$00,$80,$08,$00,$00,$00,$00,$00,$00,$00,$00 ; $5082
        db      $00,$00,$80,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20 ; $5092
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00,$00,$00 ; $50A2
        db      $00,$00,$00,$00,$00,$00,$20,$A0,$00,$00,$00,$00,$00,$00,$00,$00 ; $50B2
        db      $00,$00,$28,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80 ; $50C2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00 ; $50D2
        db      $00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$00,$00 ; $50E2
        db      $00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80 ; $50F2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00,$00,$00 ; $5102
        db      $00,$00,$00,$00,$00,$00,$08,$A0,$00,$00,$00,$00,$00,$00,$00,$00 ; $5112
        db      $00,$00,$28,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20 ; $5122
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00,$00,$00 ; $5132
        db      $00,$00,$00,$00,$00,$00,$20,$08,$00,$00,$00,$00,$00,$00,$00,$00 ; $5142
        db      $00,$00,$80,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$02 ; $5152
        db      $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02,$00,$00,$00,$00 ; $5162
        db      $00,$00,$00,$00,$00,$02,$00,$02,$80,$00,$00,$00,$00,$00,$00,$00 ; $5172
        db      $00,$0A,$00,$00,$A0,$00,$00,$00,$00,$00,$00,$00,$00,$28,$00,$00 ; $5182
        db      $20,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$08,$00,$00,$00 ; $5192
        db      $00,$00,$00,$00,$00,$80,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00 ; $51A2
        db      $02,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$08,$00,$00,$00 ; $51B2
        db      $00,$28,$00,$00,$00,$00,$00,$00,$A0,$00,$00,$00,$00,$0A,$00,$00 ; $51C2
        db      $00,$00,$00,$02,$80,$00,$00,$00,$00,$02,$A0,$00,$00,$00,$00,$2A ; $51D2
        db      $00,$00,$00,$00,$00,$00,$0A,$00,$00,$00,$02,$80,$00,$00,$00,$00 ; $51E2
        db      $00,$00,$00,$AA,$00,$02,$A8,$00,$00,$00,$00,$00,$00,$00,$00,$02 ; $51F2
        db      $AA,$AA,$00,$00,$00,$00,$00,$13,$13,$0A,$27,$00,$00,$00,$03,$FF ; $5202
        db      $FF,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$03,$FC,$00,$00,$00,$00 ; $5212
        db      $00,$0F,$C0,$00,$00,$0F,$C0,$00,$00,$00,$00,$30,$00,$00,$00,$00 ; $5222
        db      $30,$00,$00,$00,$03,$C0,$00,$00,$00,$00,$0F,$00,$00,$00,$0F,$00 ; $5232
        db      $00,$00,$00,$00,$03,$C0,$00,$00,$3C,$00,$00,$00,$00,$00,$00,$F0 ; $5242
        db      $00,$00,$F0,$00,$00,$00,$00,$00,$00,$3C,$00,$00,$C0,$00,$00,$00 ; $5252
        db      $00,$00,$00,$0C,$00,$03,$00,$00,$00,$00,$00,$00,$00,$03,$00,$0C ; $5262
        db      $00,$00,$00,$00,$00,$00,$00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00 ; $5272
        db      $00,$00,$C0,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$F0,$30,$00,$00 ; $5282
        db      $00,$00,$00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$00,$00,$00,$00 ; $5292
        db      $30,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3C,$C0,$00,$00,$00,$00 ; $52A2
        db      $00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0 ; $52B2
        db      $00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00 ; $52C2
        db      $00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00 ; $52D2
        db      $00,$00,$00,$00,$00,$00,$0C,$C0,$00,$00,$00,$00,$00,$00,$00,$00 ; $52E2
        db      $0C,$F0,$00,$00,$00,$00,$00,$00,$00,$00,$3C,$30,$00,$00,$00,$00 ; $52F2
        db      $00,$00,$00,$00,$30,$30,$00,$00,$00,$00,$00,$00,$00,$00,$30,$3C ; $5302
        db      $00,$00,$00,$00,$00,$00,$00,$00,$F0,$0C,$00,$00,$00,$00,$00,$00 ; $5312
        db      $00,$00,$C0,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$C0,$03,$00,$00 ; $5322
        db      $00,$00,$00,$00,$00,$03,$00,$00,$C0,$00,$00,$00,$00,$00,$00,$0C ; $5332
        db      $00,$00,$F0,$00,$00,$00,$00,$00,$00,$3C,$00,$00,$3C,$00,$00,$00 ; $5342
        db      $00,$00,$00,$F0,$00,$00,$0F,$00,$00,$00,$00,$00,$03,$C0,$00,$00 ; $5352
        db      $03,$C0,$00,$00,$00,$00,$0F,$00,$00,$00,$00,$30,$00,$00,$00,$00 ; $5362
        db      $30,$00,$00,$00,$00,$0F,$C0,$00,$00,$0F,$C0,$00,$00,$00,$00,$00 ; $5372
        db      $FF,$00,$03,$FC,$00,$00,$00,$00,$00,$00,$03,$FF,$FF,$00,$00,$00 ; $5382
        db      $00,$0F,$0F,$08,$1F,$00,$00,$02,$AA,$AA,$00,$00,$00,$00,$00,$2A ; $5392
        db      $00,$02,$A0,$00,$00,$00,$02,$80,$00,$00,$0A,$00,$00,$00,$0A,$00 ; $53A2
        db      $00,$00,$02,$80,$00,$00,$A0,$00,$00,$00,$00,$28,$00,$00,$80,$00 ; $53B2
        db      $00,$00,$00,$08,$00,$02,$00,$00,$00,$00,$00,$02,$00,$0A,$00,$00 ; $53C2
        db      $00,$00,$00,$02,$80,$08,$00,$00,$00,$00,$00,$00,$80,$20,$00,$00 ; $53D2
        db      $00,$00,$00,$00,$20,$20,$00,$00,$00,$00,$00,$00,$20,$A0,$00,$00 ; $53E2
        db      $00,$00,$00,$00,$28,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00 ; $53F2
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00 ; $5402
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$80,$00,$00 ; $5412
        db      $00,$00,$00,$00,$08,$80,$00,$00,$00,$00,$00,$00,$08,$A0,$00,$00 ; $5422
        db      $00,$00,$00,$00,$28,$20,$00,$00,$00,$00,$00,$00,$20,$20,$00,$00 ; $5432
        db      $00,$00,$00,$00,$20,$08,$00,$00,$00,$00,$00,$00,$80,$0A,$00,$00 ; $5442
        db      $00,$00,$00,$02,$80,$02,$00,$00,$00,$00,$00,$02,$00,$00,$80,$00 ; $5452
        db      $00,$00,$00,$08,$00,$00,$A0,$00,$00,$00,$00,$28,$00,$00,$0A,$00 ; $5462
        db      $00,$00,$02,$80,$00,$00,$02,$80,$00,$00,$0A,$00,$00,$00,$00,$2A ; $5472
        db      $00,$02,$A0,$00,$00,$00,$00,$02,$AA,$AA,$00,$00,$00,$0B,$0B,$06 ; $5482
        db      $17,$00,$00,$55,$54,$00,$00,$00,$15,$00,$01,$50,$00,$00,$50,$00 ; $5492
        db      $00,$14,$00,$01,$40,$00,$00,$05,$00,$05,$00,$00,$00,$01,$40,$14 ; $54A2
        db      $00,$00,$00,$00,$50,$10,$00,$00,$00,$00,$10,$10,$00,$00,$00,$00 ; $54B2
        db      $10,$40,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$40,$00,$00 ; $54C2
        db      $00,$00,$04,$40,$00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$40 ; $54D2
        db      $00,$00,$00,$00,$04,$40,$00,$00,$00,$00,$04,$10,$00,$00,$00,$00 ; $54E2
        db      $10,$10,$00,$00,$00,$00,$10,$14,$00,$00,$00,$00,$50,$05,$00,$00 ; $54F2
        db      $00,$01,$40,$01,$40,$00,$00,$05,$00,$00,$50,$00,$00,$14,$00,$00 ; $5502
        db      $15,$00,$01,$50,$00,$00,$00,$55,$54,$00,$00,$00,$00,$01,$01,$00 ; $5512
        db      $00,$00,$90,$9C,$FF,$B3,$FF,$00,$00,$00,$00,$00,$90,$00,$00,$B3 ; $5522
        db      $FF,$00,$00,$00,$00,$00,$90,$64,$00,$B3,$FF,$00,$00,$00,$F6,$FF ; $5532
        db      $00,$00,$0A,$00,$E2,$FF,$00,$00,$1E,$00,$F6,$FF,$0A,$00,$CE,$FF ; $5542
        db      $D8,$FF,$E2,$FF,$EC,$FF,$00,$00,$14,$00,$1E,$00,$28,$00,$32,$00 ; $5552
        db      $FE,$FF,$FE,$FF,$FE,$FF,$F6,$FF,$F6,$FF,$F6,$FF,$EE,$FF,$EE,$FF ; $5562
        db      $DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF,$DE,$FF ; $5572
        db      $DE,$FF,$93,$53,$1D,$55,$93,$53,$93,$53,$47,$4E,$93,$53,$09,$52 ; $5582
        db      $09,$52,$8F,$54,$8F,$54,$47,$4E,$8F,$54,$D1,$4F,$8F,$54,$47,$4E ; $5592
        db      $8F,$54,$8F,$54,$09,$52,$B9,$4D,$09,$52,$93,$53,$47,$4E,$93,$53 ; $55A2
        db      $47,$4E,$47,$4E,$D1,$4F,$D1,$4F,$D1,$4F,$47,$4E,$93,$53,$47,$4E ; $55B2
        db      $D1,$4F,$D1,$4F,$D1,$4F,$B9,$4D,$8F,$54,$B9,$4D,$47,$4E,$47,$4E ; $55C2
        db      $47,$4E,$B9,$4D,$B9,$4D,$8F,$54,$93,$53,$93,$53,$93,$53,$D1,$4F ; $55D2
        db      $93,$53,$93,$53,$93,$53,$8F,$54,$D1,$4F,$09,$52,$D1,$4F,$D1,$4F ; $55E2
        db      $93,$53,$D1,$4F,$47,$4E,$47,$4E,$1D,$55,$D1,$4F,$09,$52,$09,$52 ; $55F2
        db      $93,$53,$09,$52,$09,$52,$D1,$4F,$1D,$55,$B9,$4D,$B9,$4D,$B9,$4D ; $5602
        db      $09,$52,$09,$52,$09,$52,$D1,$4F,$D1,$4F,$47,$4E,$47,$4E,$47,$4E ; $5612
        db      $47,$4E,$1D,$55,$47,$4E,$47,$4E,$47,$4E,$47,$4E,$8F,$54,$47,$4E ; $5622
        db      $8F,$54,$47,$4E,$B9,$4D,$47,$4E,$47,$4E,$47,$4E,$93,$53,$09,$52 ; $5632
        db      $B9,$4D,$09,$52,$D1,$4F,$09,$52,$B9,$4D,$09,$52,$93,$53,$93,$53 ; $5642
        db      $D1,$4F,$93,$53,$09,$52,$D1,$4F,$09,$52,$B9,$4D,$B9,$4D,$8F,$54 ; $5652
        db      $09,$52,$B9,$4D,$93,$53,$47,$4E,$93,$53,$B9,$4D,$09,$52,$8F,$54 ; $5662
        db      $8F,$54,$D1,$4F,$8F,$54,$93,$53,$D1,$4F,$93,$53,$47,$4E,$47,$4E ; $5672
        db      $B9,$4D,$09,$52,$B9,$4D,$09,$52,$B9,$4D,$09,$52,$B9,$4D,$09,$52 ; $5682
        db      $B9,$4D,$22,$55,$2C,$55,$36,$55,$1F,$68,$6F,$77,$20,$6D,$61,$6E ; $5692
        db      $79,$20,$72,$65,$64,$20,$63,$69,$72,$63,$6C,$65,$73,$20,$61,$72 ; $56A2
        db      $65,$20,$74,$68,$65,$72,$65,$20,$24,$68,$6F,$77,$20,$6D,$61,$6E ; $56B2
        db      $79,$20,$79,$65,$6C,$6C,$6F,$77,$20,$63,$69,$72,$63,$6C,$65,$73 ; $56C2
        db      $20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$20,$3F,$20,$22,$68,$6F ; $56D2
        db      $77,$20,$6D,$61,$6E,$79,$20,$62,$6C,$75,$65,$20,$63,$69,$72,$63 ; $56E2
        db      $6C,$65,$73,$20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$20,$3F,$20 ; $56F2
        db      $EA,$55,$50,$56,$72,$56,$A6,$55,$C8,$55,$2E,$56,$0C,$56,$84,$55 ; $5702
        db      $84,$55,$A6,$55,$C8,$55,$EA,$55,$0C,$56,$2E,$56,$50,$56,$72,$56 ; $5712
        db      $0C,$56,$2E,$56,$72,$56,$84,$55,$50,$56,$C8,$55,$EA,$55,$A6,$55 ; $5722
        db      $F4,$40,$94,$41,$34,$42,$D4,$42,$74,$43,$14,$44,$B4,$44,$54,$45 ; $5732
        db      $94,$41,$F4,$40,$74,$43,$34,$42,$14,$44,$54,$45,$54,$45,$B4,$44 ; $5742
        db      $34,$42,$D4,$42,$D4,$42,$14,$44,$B4,$44,$74,$43,$74,$43,$14,$44 ; $5752
        db      $9A,$56,$BA,$56,$DF,$56,$02,$57,$12,$57,$22,$57                 ; $5762 preserved bytes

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
        db      $04                                                             ; $5875 action count
        dw      CIRCLE_COUNT_SETUP_ACTION                                       ; $5876 setup action
        dw      CIRCLE_COUNT_CORRECT_ACTION                                     ; $5878 correct answer
        dw      CIRCLE_COUNT_SECOND_ACTION                                      ; $587A second answer
        dw      CIRCLE_COUNT_REMAINING_ACTION                                   ; $587C remaining answer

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
        db      $00,$00,$90,$9C,$FF,$B5,$FF,$00,$00                             ; $58D5
        db      $00,$00,$00,$90,$00,$00,$B5,$FF,$00,$00,$00,$00,$00,$90,$64,$00 ; $58DE
        db      $B5,$FF,$00,$00,$00,$D5,$58,$DF,$58,$E9,$58,$0F,$0F,$0B,$01,$00 ; $58EE
        db      $0F,$00,$0F,$00,$0D,$02,$01,$0F,$0E,$01,$06,$00,$09,$00,$09,$09 ; $58FE
        db      $0F,$00,$09,$C9,$FF,$EC,$FF,$00,$00,$23,$00,$B5,$FF,$55,$00,$B5 ; $590E
        db      $FF,$32,$00,$23,$00,$A1,$FF,$A1,$FF,$46,$00,$46,$00,$24,$00,$9D ; $591E
        db      $FF,$CB,$FF,$D0,$FF,$12,$00,$08,$00,$03,$00,$EE,$FF,$D4,$FF,$00 ; $592E
        db      $00,$D0,$FF,$03,$00,$C6,$FF,$C6,$FF,$03,$00,$CA,$FF,$FE,$FF,$00 ; $593E
        db      $00,$01,$00,$03,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $594E
        db      $02,$00,$00,$00,$00,$03,$00,$02,$00,$00,$00,$00,$00,$02,$00,$00 ; $595E
        db      $03,$00,$02,$00,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; $596E
        db      $00,$00,$08,$07,$01,$00,$00,$00,$00,$01,$00,$01,$00,$02,$00,$00 ; $597E
        db      $00,$00,$03,$00,$02,$00,$00,$00,$00,$00,$00,$00,$08,$00,$00,$07 ; $598E
        db      $06,$00,$00,$05,$00,$00,$00,$00,$04,$03,$00,$01,$00,$00,$02,$03 ; $599E
        db      $00,$01,$00,$00,$00,$00,$00,$00,$01,$02,$00,$00,$00,$00,$00,$03 ; $59AE
        db      $04,$05,$00,$08,$00,$00,$00,$02,$00,$01,$00,$00,$02,$00,$01,$00 ; $59BE
        db      $02,$00,$00,$00,$00,$00,$01,$00,$00,$04,$05,$00,$00,$08,$07,$06 ; $59CE
        db      $00,$01,$02,$00,$00,$01,$00,$02,$00,$03,$00,$02,$00,$01,$03,$00 ; $59DE
        db      $00,$00,$00,$00,$08,$00,$01,$00,$00,$00,$01,$02,$07,$00,$00,$00 ; $59EE
        db      $00,$06,$00,$00,$08,$00,$07,$00,$06,$03,$00,$00,$00,$00,$00,$08 ; $59FE
        db      $01,$02,$00,$00,$01,$00,$00,$00,$03,$01,$02,$03,$00,$00,$00,$00 ; $5A0E
        db      $00,$00,$00,$01,$00,$03,$04,$05,$00,$00,$00,$01,$00,$00,$06,$07 ; $5A1E
        db      $01,$02,$03,$00,$00,$00,$00,$01,$02,$03,$00,$00,$00,$00,$00,$4D ; $5A2E
        db      $59,$5C,$59,$6B,$59,$7A,$59,$89,$59,$98,$59,$A7,$59,$B6,$59,$C5 ; $5A3E
        db      $59,$D4,$59,$E3,$59,$F2,$59,$01,$5A,$10,$5A,$1F,$5A,$2E,$5A,$F4 ; $5A4E
        db      $40,$94,$41,$34,$42,$34,$42,$D4,$42,$D4,$42,$74,$43,$74,$43,$14 ; $5A5E
        db      $44,$14,$44,$B4,$44,$B4,$44,$B4,$44,$54,$45,$54,$45,$54,$45,$94 ; $5A6E
        db      $41,$94,$41,$D4,$42,$34,$42,$34,$42,$D4,$42,$D4,$42,$74,$43,$D4 ; $5A7E
        db      $42,$B4,$44,$74,$43,$74,$43,$14,$44,$D4,$42,$14,$44,$74,$43,$A2 ; $5A8E
        db      $40,$F4,$40,$74,$43,$D4,$42,$74,$43,$94,$41,$14,$44,$14,$44,$74 ; $5A9E
        db      $43,$54,$45,$14,$44,$54,$45,$54,$45,$B4,$44,$B4,$44,$B4,$44,$34 ; $5AAE
        db      $42,$34,$42,$94,$41,$74,$43,$14,$44,$34,$42,$34,$42,$B4,$44,$34 ; $5ABE
        db      $42,$74,$43,$D4,$42,$14,$44,$74,$43,$14,$44,$74,$43,$14,$44     ; $5ACE preserved bytes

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

        db      $21,$68,$6F,$77,$20                                             ; $5B29 preserved bytes
        db      $6D,$61,$6E,$79,$20,$69,$6E,$74,$65,$72,$73,$65,$63,$74,$69,$6F ; $5B2E
        db      $6E,$73,$20,$61,$72,$65,$20,$74,$68,$65,$72,$65,$3F,$19,$68,$6F ; $5B3E
        db      $77,$20,$6D,$61,$6E,$79,$20,$6C,$69,$6E,$65,$73,$20,$61,$72,$65 ; $5B4E
        db      $20,$74,$68,$65,$72,$65,$3F,$29,$5B,$4B,$5B                     ; $5B5E preserved bytes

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
        db      $04                                                             ; $5C31 action count
        dw      LINE_COUNT_SETUP_ACTION                                         ; $5C32 setup action
        dw      LINE_COUNT_CORRECT_ACTION                                       ; $5C34 correct answer
        dw      LINE_COUNT_SECOND_ACTION                                        ; $5C36 second answer
        dw      LINE_COUNT_REMAINING_ACTION                                     ; $5C38 remaining answer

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

        db      $11                                                             ; $5EC1 preserved bytes
        db      $13,$09,$14,$00,$00,$00,$05,$40,$00,$00,$00,$00,$00,$00,$00,$15 ; $5EC2
        db      $54,$00,$00,$00,$00,$00,$00,$00,$15,$D4,$00,$00,$00,$00,$00,$00 ; $5ED2
        db      $00,$57,$F4,$00,$00,$00,$00,$00,$00,$00,$53,$C5,$00,$00,$00,$00 ; $5EE2
        db      $00,$00,$00,$5F,$F5,$00,$00,$00,$00,$00,$00,$01,$5D,$75,$40,$00 ; $5EF2
        db      $00,$00,$00,$00,$00,$57,$D5,$00,$00,$00,$00,$00,$00,$01,$57,$D5 ; $5F02
        db      $40,$00,$00,$00,$00,$00,$05,$5F,$FD,$40,$00,$00,$00,$00,$00,$01 ; $5F12
        db      $FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FB,$FB,$C0,$00,$00,$00,$00 ; $5F22
        db      $00,$03,$EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00 ; $5F32
        db      $A0,$00,$00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C ; $5F42
        db      $00,$55,$40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF ; $5F52
        db      $7F,$D5,$5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF ; $5F62
        db      $FE,$AA,$AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40 ; $5F72
        db      $00,$00,$00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00 ; $5F82
        db      $15,$D4,$00,$00,$00,$00,$00,$00,$00,$57,$F4,$00,$00,$00,$00,$00 ; $5F92
        db      $00,$00,$5F,$F5,$00,$00,$00,$00,$00,$00,$00,$5F,$F5,$00,$00,$00 ; $5FA2
        db      $00,$00,$00,$01,$5D,$75,$40,$00,$00,$00,$00,$00,$00,$57,$D5,$00 ; $5FB2
        db      $00,$00,$00,$00,$00,$01,$57,$D5,$40,$00,$00,$00,$00,$00,$05,$5F ; $5FC2
        db      $FD,$40,$00,$00,$00,$00,$00,$01,$FF,$FF,$C0,$00,$00,$00,$00,$00 ; $5FD2
        db      $00,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03,$EA,$EA,$F0,$00,$00,$00 ; $5FE2
        db      $00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00,$00,$0F,$0A,$A8,$3C,$00 ; $5FF2
        db      $19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55,$40,$00,$00,$03,$C2,$A0 ; $6002
        db      $F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5,$5F,$55,$70,$FF,$F5,$55 ; $6012
        db      $5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA,$AA,$AB,$FF,$FF,$F0,$11 ; $6022
        db      $11,$09,$12,$00,$00,$00,$05,$50,$00,$00,$00,$00,$00,$00,$00,$15 ; $6032
        db      $54,$00,$00,$00,$00,$00,$00,$00,$15,$55,$00,$00,$00,$00,$00,$00 ; $6042
        db      $00,$55,$55,$00,$00,$00,$00,$00,$00,$00,$55,$F5,$40,$00,$00,$00 ; $6052
        db      $00,$00,$01,$57,$F5,$10,$00,$00,$00,$00,$00,$00,$57,$D5,$40,$00 ; $6062
        db      $00,$00,$00,$00,$05,$5F,$F5,$50,$00,$00,$00,$00,$00,$05,$DF,$DD ; $6072
        db      $C0,$00,$00,$00,$00,$00,$01,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03 ; $6082
        db      $EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00 ; $6092
        db      $00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55 ; $60A2
        db      $40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5 ; $60B2
        db      $5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA ; $60C2
        db      $AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00 ; $60D2
        db      $00,$00,$00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00,$00,$15,$54 ; $60E2
        db      $00,$00,$00,$00,$00,$00,$00,$55,$70,$00,$00,$00,$00,$00,$00,$00 ; $60F2
        db      $54,$C0,$00,$00,$00,$00,$00,$00,$00,$5F,$F0,$00,$00,$00,$00,$00 ; $6102
        db      $00,$01,$5F,$74,$00,$00,$00,$00,$00,$00,$00,$57,$D4,$00,$00,$00 ; $6112
        db      $00,$00,$00,$01,$57,$D5,$00,$00,$00,$00,$00,$00,$05,$5F,$F7,$00 ; $6122
        db      $00,$00,$00,$00,$00,$01,$FF,$FF,$C0,$00,$00,$00,$00,$00,$00,$FB ; $6132
        db      $FB,$C0,$00,$00,$00,$00,$00,$03,$EA,$EA,$F0,$00,$00,$00,$00,$00 ; $6142
        db      $03,$EA,$AA,$F0,$00,$00,$A0,$00,$00,$0F,$0A,$A8,$3C,$00,$19,$00 ; $6152
        db      $00,$00,$0F,$0A,$A8,$3C,$00,$55,$40,$00,$00,$03,$C2,$A0,$F0,$00 ; $6162
        db      $55,$40,$FF,$F5,$55,$FF,$7F,$D5,$5F,$55,$70,$FF,$F5,$55,$5F,$7D ; $6172
        db      $55,$5F,$D5,$F0,$FF,$FF,$FE,$AA,$AA,$AB,$FF,$FF,$F0,$11,$13,$09 ; $6182
        db      $14,$00,$00,$00,$05,$50,$00,$00,$00,$00,$00,$00,$00,$05,$54,$00 ; $6192
        db      $00,$00,$00,$00,$00,$00,$17,$54,$00,$00,$00,$00,$00,$00,$00,$0F ; $61A2
        db      $D5,$00,$00,$00,$00,$00,$00,$00,$03,$15,$00,$00,$00,$00,$00,$00 ; $61B2
        db      $00,$0F,$F5,$00,$00,$00,$00,$00,$00,$00,$1D,$F5,$40,$00,$00,$00 ; $61C2
        db      $00,$00,$00,$17,$D5,$00,$00,$00,$00,$00,$00,$00,$57,$D5,$40,$00 ; $61D2
        db      $00,$00,$00,$00,$00,$5F,$FD,$40,$00,$00,$00,$00,$00,$00,$FF,$FF ; $61E2
        db      $C0,$00,$00,$00,$00,$00,$00,$FB,$FB,$C0,$00,$00,$00,$00,$00,$03 ; $61F2
        db      $EA,$EA,$F0,$00,$00,$00,$00,$00,$03,$EA,$AA,$F0,$00,$00,$A0,$00 ; $6202
        db      $00,$0F,$0A,$A8,$3C,$00,$19,$00,$00,$00,$0F,$0A,$A8,$3C,$00,$55 ; $6212
        db      $40,$00,$00,$03,$C2,$A0,$F0,$00,$55,$40,$FF,$F5,$55,$FF,$7F,$D5 ; $6222
        db      $5F,$55,$70,$FF,$F5,$55,$5F,$7D,$55,$5F,$D5,$F0,$FF,$FF,$FE,$AA ; $6232
        db      $AA,$AB,$FF,$FF,$F0,$11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00 ; $6242
        db      $00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$15,$D4 ; $6252
        db      $00,$00,$00,$00,$00,$00,$00,$57,$F4,$00,$02,$00,$00,$00,$00,$00 ; $6262
        db      $53,$C5,$00,$02,$00,$00,$00,$00,$00,$5F,$F5,$00,$02,$00,$00,$00 ; $6272
        db      $00,$01,$5D,$75,$40,$02,$00,$00,$00,$00,$00,$57,$D5,$00,$02,$00 ; $6282
        db      $00,$00,$00,$01,$57,$D5,$40,$02,$00,$00,$00,$00,$05,$5F,$FD,$40 ; $6292
        db      $02,$00,$00,$00,$00,$01,$FF,$FF,$C0,$03,$C0,$00,$00,$00,$00,$FB ; $62A2
        db      $FB,$F0,$0F,$C0,$00,$00,$00,$03,$EA,$EA,$FC,$3E,$00,$00,$00,$00 ; $62B2
        db      $03,$EA,$AA,$3F,$F2,$00,$A0,$00,$00,$0F,$0A,$A8,$0F,$C2,$19,$00 ; $62C2
        db      $00,$00,$0F,$0A,$A8,$03,$00,$55,$40,$00,$00,$03,$C2,$A0,$00,$00 ; $62D2
        db      $55,$40,$FF,$F5,$55,$FF,$55,$55,$5F,$55,$70,$FF,$F5,$55,$5F,$55 ; $62E2
        db      $55,$5F,$D5,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0             ; $62F2 preserved bytes
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 20 rows; 180 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_01:
        db      $11,$13,$09,$14                                                 ; $62FF X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$05,$40,$00,$00,$00,$00                             ; $6303 row 00: ..............111...................
        db      $00,$00,$00,$15,$54,$00,$00,$00,$00                             ; $630C row 01: .............111111.................
        db      $00,$00,$00,$15,$D4,$00,$00,$00,$00                             ; $6315 row 02: .............111311.................
        db      $00,$00,$00,$57,$F4,$00,$00,$00,$00                             ; $631E row 03: ............1113331.................
        db      $00,$00,$00,$53,$C5,$00,$00,$00,$00                             ; $6327 row 04: ............11.33.11................
        db      $00,$00,$00,$5F,$F5,$00,$00,$00,$20                             ; $6330 row 05: ............11333311.............2..
        db      $00,$00,$01,$5D,$75,$40,$00,$00,$80                             ; $6339 row 06: ...........1113113111...........2...
        db      $00,$00,$00,$57,$D5,$00,$00,$02,$00                             ; $6342 row 07: ............11133111...........2....
        db      $00,$00,$01,$57,$D5,$40,$00,$08,$00                             ; $634B row 08: ...........1111331111.........2.....
        db      $00,$00,$05,$5F,$FD,$40,$00,$20,$00                             ; $6354 row 09: ..........11113333311........2......
        db      $00,$00,$01,$FF,$FF,$C0,$03,$C0,$00                             ; $635D row 10: ...........1333333333......33.......
        db      $00,$00,$00,$FB,$FB,$F0,$0F,$C0,$00                             ; $6366 row 11: ............3323332333....333.......
        db      $00,$00,$03,$EA,$EA,$FC,$3E,$00,$00                             ; $636F row 12: ...........332223222333..332........
        db      $00,$00,$03,$EA,$AA,$3F,$F0,$00,$A0                             ; $6378 row 13: ...........332222222.33333......22..
        db      $00,$00,$0F,$0A,$A8,$0F,$C0,$19,$00                             ; $6381 row 14: ..........33..22222...333....121....
        db      $00,$00,$0F,$0A,$A8,$03,$00,$55,$40                             ; $638A row 15: ..........33..22222....3....11111...
        db      $00,$00,$03,$C2,$A0,$00,$00,$55,$40                             ; $6393 row 16: ...........33..222..........11111...
        db      $FF,$F5,$55,$FF,$55,$55,$5F,$55,$70                             ; $639C row 17: 3333331111113333111111111133111113..
        db      $FF,$F5,$55,$5F,$55,$55,$5F,$D5,$F0                             ; $63A5 row 18: 3333331111111133111111111133311133..
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0                             ; $63AE row 19: 3333333333333333333333333333333333..
        db      $11,$13,$09,$14,$00,$00,$00,$05,$40,$00,$00                     ; $63B7 preserved bytes
        db      $00,$00,$00,$00,$00,$15,$54,$00,$00,$00,$00,$00,$00,$00,$15,$D4 ; $63C2
        db      $00,$00,$00,$00,$00,$20,$00,$57,$F4,$00,$00,$00,$00,$00,$20,$00 ; $63D2
        db      $53,$C5,$00,$00,$00,$00,$00,$20,$00,$5F,$F5,$00,$00,$00,$00,$00 ; $63E2
        db      $20,$01,$5D,$75,$40,$00,$00,$00,$00,$20,$00,$57,$D5,$00,$00,$00 ; $63F2
        db      $00,$00,$20,$01,$57,$D5,$40,$00,$00,$00,$00,$20,$05,$5F,$FD,$40 ; $6402
        db      $00,$00,$00,$00,$F0,$01,$FF,$FF,$C0,$00,$00,$00,$00,$FC,$03,$FB ; $6412
        db      $FB,$C0,$00,$00,$00,$00,$2F,$0F,$EA,$EA,$F0,$00,$00,$00,$00,$23 ; $6422
        db      $FF,$2A,$AA,$F0,$00,$00,$A0,$00,$20,$FC,$0A,$A8,$3C,$00,$19,$00 ; $6432
        db      $00,$00,$30,$0A,$A8,$3C,$00,$55,$40,$00,$00,$00,$02,$A0,$F0,$00 ; $6442
        db      $55,$40,$FF,$F5,$55,$55,$7F,$D5,$5F,$55,$70,$FF,$F5,$55,$55,$7D ; $6452
        db      $55,$5F,$D5,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0             ; $6462 preserved bytes
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 9 bytes/row = 36 pixels, 20 rows; 180 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_02:
        db      $12,$13,$09,$14                                                 ; $646F X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$01,$50,$00,$00,$00,$00                             ; $6473 row 00: ...............111..................
        db      $00,$00,$00,$05,$55,$00,$00,$00,$00                             ; $647C row 01: ..............111111................
        db      $00,$00,$00,$05,$75,$00,$00,$00,$00                             ; $6485 row 02: ..............111311................
        db      $00,$00,$00,$15,$FD,$00,$00,$00,$00                             ; $648E row 03: .............1113331................
        db      $00,$00,$00,$14,$F1,$40,$00,$00,$00                             ; $6497 row 04: .............11.33.11...............
        db      $80,$00,$00,$17,$FD,$40,$00,$00,$00                             ; $64A0 row 05: 2............11333311...............
        db      $20,$00,$00,$57,$5D,$50,$00,$00,$00                             ; $64A9 row 06: .2..........1113113111..............
        db      $08,$00,$00,$15,$F5,$40,$00,$00,$00                             ; $64B2 row 07: ..2..........11133111...............
        db      $02,$00,$00,$55,$F5,$50,$00,$00,$00                             ; $64BB row 08: ...2........1111331111..............
        db      $00,$80,$01,$57,$FF,$50,$00,$00,$00                             ; $64C4 row 09: ....2......11113333311..............
        db      $00,$3C,$00,$7F,$FF,$F0,$00,$00,$00                             ; $64CD row 10: .....33.....1333333333..............
        db      $00,$3F,$00,$FE,$FE,$F0,$00,$00,$00                             ; $64D6 row 11: .....333....3332333233..............
        db      $00,$0B,$C3,$FA,$BA,$BC,$00,$00,$00                             ; $64DF row 12: ......233..333222322233.............
        db      $00,$00,$FF,$CA,$AA,$BC,$00,$00,$28                             ; $64E8 row 13: ........33333.222222233..........22.
        db      $00,$00,$3F,$02,$AA,$0F,$00,$06,$40                             ; $64F1 row 14: .........333...22222..33......121...
        db      $00,$00,$0C,$02,$AA,$0F,$00,$15,$50                             ; $64FA row 15: ..........3....22222..33.....11111..
        db      $00,$00,$00,$00,$A8,$3C,$00,$15,$50                             ; $6503 row 16: ................222..33......11111..
        db      $3F,$FD,$55,$55,$5F,$F5,$57,$D5,$5C                             ; $650C row 17: .3333331111111111133331111133111113.
        db      $3F,$FD,$55,$55,$5F,$55,$57,$F5,$7C                             ; $6515 row 18: .3333331111111111133111111133311133.
        db      $3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC                             ; $651E row 19: .3333333333333333333333333333333333.
; -----------------------------------------------------------------------------
; FIGURE_MIRROR_MATCH native 2-bpp image
; 8 bytes/row = 32 pixels, 14 rows; 112 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
FIGURE_MIRROR_IMG_03:
        db      $10,$FF,$08,$0E                                                 ; $6527 X reference, Y reference, source-byte width, height
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $652B row 00: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6533 row 01: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $653B row 02: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6543 row 03: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $654B row 04: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6553 row 05: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $655B row 06: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6563 row 07: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $656B row 08: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6573 row 09: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $657B row 10: 11111111111111111111111111111111
        db      $55,$55,$55,$55,$55,$55,$55,$55                                 ; $6583 row 11: 11111111111111111111111111111111
        db      $50,$00,$00,$00,$00,$00,$00,$05                                 ; $658B row 12: 11............................11
        db      $50,$00,$00,$00,$00,$00,$00,$05                                 ; $6593 row 13: 11............................11
        db      $00,$00,$90,$B0,$FF,$BA,$FF                                     ; $659B preserved bytes
        db      $00,$00,$00,$00,$00,$90,$00,$00,$BA,$FF,$00,$00,$00,$00,$00,$90 ; $65A2
        db      $50,$00,$BA,$FF,$00,$00,$00,$0D,$00,$00,$00,$00,$0C,$0D,$07,$07 ; $65B2
        db      $9B,$65,$A5,$65,$AF,$65,$1B,$77,$68,$69,$63,$68,$20,$69,$73,$20 ; $65C2
        db      $68,$65,$72,$20,$6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65 ; $65D2
        db      $20,$3F,$13,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20 ; $65E2
        db      $73,$61,$6D,$65,$20,$3F,$0E,$00,$81,$05,$C1,$5E,$06,$B7,$63,$08 ; $65F2
        db      $6F,$64,$06,$B7,$63,$08,$6F,$64,$05,$C1,$5E,$06,$79,$5F,$05,$C1 ; $6602
        db      $5E,$06,$79,$5F,$05,$C1,$5E,$06,$47,$62,$08,$FF,$62,$06,$47,$62 ; $6612
        db      $08,$FF,$62,$00,$FB,$65,$04,$00,$81,$08,$C1,$5E,$08,$D7,$60,$08 ; $6622
        db      $C1,$5E,$08,$8F,$61,$00,$2B,$66,$02,$00,$81,$08,$C1,$5E,$08,$31 ; $6632
        db      $60,$00,$3D,$66,$C8,$65,$E4,$65                                 ; $6642 preserved bytes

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
        db      $04                                                             ; $67A5 action count
        dw      FIGURE_MIRROR_SETUP_ACTION                                      ; $67A6 setup action
        dw      FIGURE_MIRROR_CORRECT_ACTION                                    ; $67A8 correct answer
        dw      FIGURE_MIRROR_SECOND_ACTION                                     ; $67AA second answer
        dw      FIGURE_MIRROR_REMAINING_ACTION                                  ; $67AC remaining answer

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
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_02:
        db      $16,$FF,$0B,$27                                                 ; $67C0 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$00,$00,$30,$00,$00,$00,$00                     ; $67C4 row 00: .........................3..................
        db      $00,$00,$00,$00,$C0,$00,$0C,$00,$00,$00,$00                     ; $67CF row 01: ................3.........3.................
        db      $00,$00,$00,$03,$3C,$00,$C3,$00,$00,$00,$00                     ; $67DA row 02: ...............3.33.....3..3................
        db      $00,$00,$00,$03,$C1,$55,$3F,$00,$00,$00,$00                     ; $67E5 row 03: ...............33..11111.333................
        db      $00,$00,$00,$03,$05,$55,$CF,$00,$00,$00,$00                     ; $67F0 row 04: ...............3..1111113.33................
        db      $00,$00,$00,$0C,$1F,$FC,$03,$C0,$00,$00,$00                     ; $67FB row 05: ..............3..133333....33...............
        db      $00,$00,$00,$0C,$40,$F0,$13,$C0,$00,$00,$00                     ; $6806 row 06: ..............3.1...33...1.33...............
        db      $00,$00,$00,$30,$DF,$0F,$73,$C0,$00,$00,$00                     ; $6811 row 07: .............3..3133..3313.33...............
        db      $00,$00,$00,$7C,$DA,$0A,$73,$D0,$00,$00,$00                     ; $681C row 08: ............133.3122..2213.331..............
        db      $00,$00,$00,$7C,$D8,$52,$73,$D0,$00,$00,$00                     ; $6827 row 09: ............133.312.11.213.331..............
        db      $00,$00,$05,$70,$5F,$FF,$50,$D5,$00,$00,$00                     ; $6832 row 10: ..........1113..1133333311..3111............
        db      $00,$00,$15,$40,$F0,$F0,$F0,$05,$40,$00,$00                     ; $683D row 11: .........1111...33..33..33....111...........
        db      $00,$00,$54,$03,$FC,$F3,$FC,$01,$50,$00,$00                     ; $6848 row 12: ........111....3333.33.3333....111..........
        db      $00,$01,$50,$43,$3F,$FF,$CC,$10,$55,$00,$00                     ; $6853 row 13: .......111..1..3.33333333.3..1..1111........
        db      $00,$15,$41,$53,$C3,$FC,$3C,$54,$15,$40,$00                     ; $685E row 14: .....1111..111.33..3333..33.111..1111.......
        db      $00,$55,$05,$54,$F4,$01,$F1,$55,$05,$50,$00                     ; $6869 row 15: ....1111..11111.331....133.11111..1111......
        db      $01,$54,$10,$14,$3D,$57,$C1,$50,$01,$55,$00                     ; $6874 row 16: ...1111..1...11..33111133..111.....11111....
        db      $04,$00,$45,$05,$00,$00,$05,$41,$40,$05,$40                     ; $687F row 17: ..1.....1.11..11..........111..11.....111...
        db      $10,$54,$00,$45,$FF,$5F,$F5,$04,$01,$41,$50                     ; $688A row 18: .1..111.....1.11333311333311..1....11..111..
        db      $41,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$54                     ; $6895 row 19: 1..11111......11111133111111.1....1111..111.
        db      $41,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$15                     ; $68A0 row 20: 1..111111....1133333333333311....111111..111
        db      $41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$55                     ; $68AB row 21: 1..111111....1333333333333331....11111..1111
        db      $45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55                     ; $68B6 row 22: 1.11111111..133333333333333331.1111111..1111
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$51,$54                     ; $68C1 row 23: ..1.1111..1.133333333333333331.1111111.1111.
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$50                     ; $68CC row 24: ....1111..1.13333333333333333...11111...11..
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00                     ; $68D7 row 25: ....11111.1.1.333333..333333..1.11111.......
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00                     ; $68E2 row 26: .....1111.111.33333331333333.11.1111........
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00                     ; $68ED row 27: .....1111..111..3333333333...1.1111.........
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00                     ; $68F8 row 28: .......11.111111...3333.....1..111..........
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00                     ; $6903 row 29: .......11.1111111.......11111.1111..........
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00                     ; $690E row 30: .......11...1111.1111111.1111.111...........
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00                     ; $6919 row 31: ........11....11111...111111..111...........
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00                     ; $6924 row 32: .........1....................11............
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00                     ; $692F row 33: .........11..................111............
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00                     ; $693A row 34: .........111................111.............
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00                     ; $6945 row 35: ..........111.............3131311...........
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00                     ; $6950 row 36: .........313.33.........333333333...........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $695B row 37: .......33.3.3..3.......3...3.3.3.3..........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $6966 row 38: .......33.3.3..3.......3...3.3.3.3..........
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 36 rows; 396 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_03:
        db      $17,$FC,$0B,$24                                                 ; $6971 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$00,$01,$55,$40,$00,$00,$00,$00                     ; $6975 row 00: ...................111111...................
        db      $00,$00,$00,$00,$05,$55,$50,$00,$00,$00,$00                     ; $6980 row 01: ..................11111111..................
        db      $00,$00,$00,$00,$17,$FF,$D4,$00,$00,$00,$00                     ; $698B row 02: .................1133333311.................
        db      $00,$00,$00,$00,$10,$3C,$04,$00,$00,$00,$00                     ; $6996 row 03: .................1...33...1.................
        db      $00,$00,$00,$0F,$77,$C3,$DD,$F0,$00,$00,$00                     ; $69A1 row 04: ..............3313133..3313133..............
        db      $00,$00,$00,$3C,$76,$82,$9D,$3C,$00,$00,$00                     ; $69AC row 05: .............33.13122..22131.33.............
        db      $00,$00,$00,$0C,$76,$40,$9D,$30,$00,$00,$00                     ; $69B7 row 06: ..............3.13121...2131.3..............
        db      $00,$00,$00,$0F,$50,$00,$00,$F1,$50,$00,$00                     ; $69C2 row 07: ..............3311..........33.111..........
        db      $00,$00,$01,$40,$C0,$FC,$30,$01,$55,$00,$00                     ; $69CD row 08: ...........11...3...333..3.....11111........
        db      $00,$00,$15,$54,$33,$00,$C3,$01,$55,$00,$00                     ; $69D8 row 09: .........111111..3.3....3..3...11111........
        db      $00,$01,$55,$54,$0F,$FF,$0C,$01,$55,$40,$00                     ; $69E3 row 10: .......11111111...333333..3....111111.......
        db      $00,$15,$55,$50,$7D,$FC,$F0,$C0,$55,$54,$00                     ; $69EE row 11: .....111111111..1331333.33..3...1111111.....
        db      $00,$15,$55,$01,$55,$FF,$03,$00,$14,$14,$00                     ; $69F9 row 12: .....1111111...111113333...3.....11..11.....
        db      $01,$40,$00,$55,$55,$5F,$FC,$10,$00,$01,$00                     ; $6A04 row 13: ...11.......111111111133333..1.........1....
        db      $05,$55,$55,$55,$45,$FF,$00,$15,$50,$40,$40                     ; $6A0F row 14: ..111111111111111.113333.....11111..1...1...
        db      $55,$55,$55,$54,$00,$00,$0F,$55,$51,$54,$54                     ; $6A1A row 15: 111111111111111...........33111111.1111.111.
        db      $55,$55,$55,$00,$15,$40,$D5,$15,$41,$54,$14                     ; $6A25 row 16: 111111111111.....1111...3111.1111..1111..11.
        db      $55,$55,$40,$00,$FF,$F0,$00,$00,$05,$55,$15                     ; $6A30 row 17: 111111111.......333333............111111.111
        db      $15,$54,$00,$43,$FF,$FF,$3F,$00,$05,$54,$15                     ; $6A3B row 18: .111111.....1..333333333.333......11111..111
        db      $00,$00,$15,$4F,$FF,$FF,$FF,$F0,$55,$54,$15                     ; $6A46 row 19: .........1111.3333333333333333..1111111..111
        db      $00,$00,$55,$0F,$FF,$FF,$FF,$F0,$55,$54,$55                     ; $6A51 row 20: ........1111..3333333333333333..1111111.1111
        db      $00,$00,$55,$0F,$FF,$FF,$FF,$F0,$15,$50,$04                     ; $6A5C row 21: ........1111..3333333333333333...11111....1.
        db      $00,$00,$55,$03,$FF,$C3,$FF,$C0,$15,$50,$00                     ; $6A67 row 22: ........1111...333333..333333....11111......
        db      $00,$00,$55,$13,$FF,$F7,$FF,$C5,$15,$40,$00                     ; $6A72 row 23: ........1111.1.33333331333333.11.1111.......
        db      $00,$00,$55,$14,$3F,$FF,$FC,$04,$55,$00,$00                     ; $6A7D row 24: ........1111.11..3333333333...1.1111........
        db      $00,$00,$55,$15,$40,$FF,$00,$10,$54,$00,$00                     ; $6A88 row 25: ........1111.1111...3333.....1..111.........
        db      $00,$00,$15,$15,$50,$00,$15,$51,$54,$00,$00                     ; $6A93 row 26: .........111.11111.......11111.1111.........
        db      $00,$00,$05,$15,$45,$55,$45,$51,$50,$00,$00                     ; $6A9E row 27: ..........11.1111.1111111.1111.111..........
        db      $00,$00,$05,$01,$55,$01,$55,$41,$50,$00,$00                     ; $6AA9 row 28: ..........11...11111...111111..111..........
        db      $00,$00,$05,$40,$00,$00,$00,$01,$40,$00,$00                     ; $6AB4 row 29: ..........111..................11...........
        db      $00,$00,$05,$40,$00,$00,$00,$05,$40,$00,$00                     ; $6ABF row 30: ..........111.................111...........
        db      $00,$00,$05,$50,$00,$00,$00,$15,$00,$00,$00                     ; $6ACA row 31: ..........1111...............111............
        db      $00,$00,$01,$50,$00,$00,$03,$77,$50,$00,$00                     ; $6AD5 row 32: ...........111.............3131311..........
        db      $00,$00,$0D,$CF,$00,$00,$3F,$FF,$F0,$00,$00                     ; $6AE0 row 33: ..........313.33.........333333333..........
        db      $00,$00,$F3,$30,$C0,$00,$C0,$CC,$CC,$00,$00                     ; $6AEB row 34: ........33.3.3..3.......3...3.3.3.3.........
        db      $00,$00,$F3,$30,$C0,$00,$C0,$CC,$CC,$00,$00                     ; $6AF6 row 35: ........33.3.3..3.......3...3.3.3.3.........
; -----------------------------------------------------------------------------
; PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 39 rows; 429 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PICTURE_COUNT_IMG_04:
        db      $16,$FF,$0B,$27                                                 ; $6B01 X reference, Y reference, source-byte width, height
        db      $00,$00,$00,$15,$50,$00,$00,$00,$00,$00,$00                     ; $6B05 row 00: .............11111..........................
        db      $00,$00,$00,$55,$7D,$00,$00,$55,$00,$00,$00                     ; $6B10 row 01: ............11111331........1111............
        db      $00,$00,$01,$50,$FF,$C0,$01,$51,$40,$00,$00                     ; $6B1B row 02: ...........111..33333......111.11...........
        db      $00,$00,$05,$40,$FF,$F0,$05,$50,$50,$00,$00                     ; $6B26 row 03: ..........111...333333....1111..11..........
        db      $00,$00,$15,$00,$3F,$FF,$45,$14,$54,$00,$00                     ; $6B31 row 04: .........111.....33333331.11.11.111.........
        db      $00,$00,$54,$00,$3F,$F3,$1D,$C4,$15,$00,$00                     ; $6B3C row 05: ........111......33333.3.1313.1..111........
        db      $00,$01,$54,$00,$3F,$30,$35,$F0,$05,$40,$00                     ; $6B47 row 06: .......1111......333.3...31133....111.......
        db      $00,$05,$50,$3D,$33,$33,$FF,$C0,$01,$50,$00                     ; $6B52 row 07: ......1111...331.3.3.3.333333......111......
        db      $00,$15,$40,$F1,$33,$0F,$FF,$F0,$01,$54,$00                     ; $6B5D row 08: .....1111...33.1.3.3..33333333.....1111.....
        db      $00,$55,$00,$31,$33,$3C,$F3,$00,$00,$55,$00                     ; $6B68 row 09: ....1111.....3.1.3.3.33.33.3........1111....
        db      $01,$54,$00,$3C,$C3,$33,$33,$F0,$00,$15,$40                     ; $6B73 row 10: ...1111......33.3..3.3.3.3.333.......1111...
        db      $05,$50,$00,$00,$0C,$33,$30,$00,$00,$15,$50                     ; $6B7E row 11: ..1111............3..3.3.3...........11111..
        db      $15,$54,$00,$13,$C0,$33,$3F,$00,$00,$05,$54                     ; $6B89 row 12: .111111......1.33....3.3.333..........11111.
        db      $55,$55,$55,$53,$3F,$33,$00,$55,$00,$00,$55                     ; $6B94 row 13: 11111111111111.3.333.3.3....1111........1111
        db      $55,$55,$55,$53,$C3,$33,$CC,$55,$55,$14,$55                     ; $6B9F row 14: 11111111111111.33..3.3.33.3.11111111.11.1111
        db      $50,$55,$55,$54,$F4,$00,$01,$55,$55,$55,$50                     ; $6BAA row 15: 11..11111111111.331........111111111111111..
        db      $00,$01,$50,$04,$3D,$57,$C1,$40,$15,$55,$55                     ; $6BB5 row 16: .......111....1..33111133..11....11111111111
        db      $00,$00,$05,$45,$00,$00,$05,$45,$50,$00,$00                     ; $6BC0 row 17: ..........111.11..........111.1111..........
        db      $01,$54,$00,$45,$FF,$5F,$F5,$04,$05,$50,$00                     ; $6BCB row 18: ...1111.....1.11333311333311..1...1111......
        db      $01,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$00                     ; $6BD6 row 19: ...11111......11111133111111.1....1111......
        db      $01,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$00                     ; $6BE1 row 20: ...111111....1133333333333311....111111.....
        db      $05,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$00                     ; $6BEC row 21: ..1111111....1333333333333331....11111......
        db      $05,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$00                     ; $6BF7 row 22: ..11111111..133333333333333331.1111111......
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$50,$00                     ; $6C02 row 23: ..1.1111..1.133333333333333331.1111111......
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$00                     ; $6C0D row 24: ....1111..1.13333333333333333...11111.......
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00                     ; $6C18 row 25: ....11111.1.1.333333..333333..1.11111.......
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00                     ; $6C23 row 26: .....1111.111.33333331333333.11.1111........
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00                     ; $6C2E row 27: .....1111..111..3333333333...1.1111.........
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00                     ; $6C39 row 28: .......11.111111...3333.....1..111..........
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00                     ; $6C44 row 29: .......11.1111111.......11111.1111..........
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00                     ; $6C4F row 30: .......11...1111.1111111.1111.111...........
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00                     ; $6C5A row 31: ........11....11111...111111..111...........
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00                     ; $6C65 row 32: .........1....................11............
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00                     ; $6C70 row 33: .........11..................111............
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00                     ; $6C7B row 34: .........111................111.............
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00                     ; $6C86 row 35: ..........111.............3131311...........
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00                     ; $6C91 row 36: .........313.33.........333333333...........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $6C9C row 37: .......33.3.3..3.......3...3.3.3.3..........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $6CA7 row 38: .......33.3.3..3.......3...3.3.3.3..........
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH, PICTURE_COUNT_MEMORY native 2-bpp image
; 11 bytes/row = 44 pixels, 40 rows; 440 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
PPQ2_SHARED_IMG_10:
        db      $16,$00,$0B,$28                                                 ; $6CB2 X reference, Y reference, source-byte width, height
        db      $30,$CC,$00,$00,$00,$00,$00,$00,$00,$00,$3F                     ; $6CB6 row 00: .3..3.3..................................333
        db      $F0,$CC,$00,$00,$00,$00,$00,$00,$00,$00,$03                     ; $6CC1 row 01: 33..3.3....................................3
        db      $F0,$00,$00,$00,$00,$00,$00,$00,$00,$30,$F3                     ; $6CCC row 02: 33...................................3..33.3
        db      $FF,$FC,$03,$00,$00,$00,$00,$00,$03,$CC,$0F                     ; $6CD7 row 03: 3333333....3.......................33.3...33
        db      $3F,$FF,$FF,$00,$05,$55,$40,$00,$03,$FF,$FF                     ; $6CE2 row 04: .33333333333......1111111..........333333333
        db      $15,$7F,$00,$00,$15,$55,$50,$00,$0F,$FF,$F0                     ; $6CED row 05: .1111333.........111111111........33333333..
        db      $01,$5D,$00,$00,$1F,$FF,$D0,$00,$0F,$D5,$40                     ; $6CF8 row 06: ...11131.........133333331........3331111...
        db      $00,$55,$00,$00,$40,$F0,$14,$00,$03,$54,$00                     ; $6D03 row 07: ....1111........1...33...11........3111.....
        db      $00,$55,$00,$0D,$DF,$0F,$77,$00,$00,$54,$00                     ; $6D0E row 08: ....1111......313133..331313........111.....
        db      $01,$54,$00,$31,$DA,$0A,$74,$C0,$00,$55,$00                     ; $6D19 row 09: ...1111......3.13122..22131.3.......1111....
        db      $00,$54,$00,$0D,$D8,$52,$77,$00,$00,$55,$00                     ; $6D24 row 10: ....111.......31312.11.21313........1111....
        db      $01,$54,$00,$0C,$5F,$FF,$53,$00,$00,$55,$00                     ; $6D2F row 11: ...1111.......3.1133333311.3........1111....
        db      $01,$50,$00,$00,$F0,$F0,$F0,$00,$00,$55,$00                     ; $6D3A row 12: ...111..........33..33..33..........1111....
        db      $05,$50,$00,$03,$FC,$F3,$FC,$00,$00,$15,$00                     ; $6D45 row 13: ..1111.........3333.33.3333..........111....
        db      $05,$50,$00,$43,$3F,$FF,$CC,$10,$00,$15,$40                     ; $6D50 row 14: ..1111......1..3.33333333.3..1.......1111...
        db      $05,$50,$01,$53,$C3,$FC,$3C,$54,$00,$15,$40                     ; $6D5B row 15: ..1111.....111.33..3333..33.111......1111...
        db      $15,$50,$05,$54,$F4,$01,$F1,$55,$00,$15,$50                     ; $6D66 row 16: .11111....11111.331....133.11111.....11111..
        db      $15,$50,$10,$14,$3D,$57,$C1,$50,$00,$15,$50                     ; $6D71 row 17: .11111...1...11..33111133..111.......11111..
        db      $14,$00,$45,$05,$00,$00,$05,$41,$40,$05,$50                     ; $6D7C row 18: .11.....1.11..11..........111..11.....1111..
        db      $10,$54,$00,$45,$FF,$5F,$F5,$04,$01,$41,$54                     ; $6D87 row 19: .1..111.....1.11333311333311..1....11..1111.
        db      $41,$55,$00,$05,$55,$F5,$55,$10,$05,$50,$54                     ; $6D92 row 20: 1..11111......11111133111111.1....1111..111.
        db      $41,$55,$40,$17,$FF,$FF,$FD,$40,$15,$54,$15                     ; $6D9D row 21: 1..111111....1133333333333311....111111..111
        db      $41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50,$55                     ; $6DA8 row 22: 1..111111....1333333333333331....11111..1111
        db      $45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55                     ; $6DB3 row 23: 1.11111111..133333333333333331.1111111..1111
        db      $04,$55,$04,$7F,$FF,$FF,$FF,$D1,$55,$51,$54                     ; $6DBE row 24: ..1.1111..1.133333333333333331.1111111.1111.
        db      $00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55,$40,$50                     ; $6DC9 row 25: ....1111..1.13333333333333333...11111...11..
        db      $00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00                     ; $6DD4 row 26: ....11111.1.1.333333..333333..1.11111.......
        db      $00,$15,$45,$4F,$FF,$DF,$FF,$14,$55,$00,$00                     ; $6DDF row 27: .....1111.111.33333331333333.11.1111........
        db      $00,$15,$41,$50,$FF,$FF,$F0,$11,$54,$00,$00                     ; $6DEA row 28: .....1111..111..3333333333...1.1111.........
        db      $00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00                     ; $6DF5 row 29: .......11.111111...3333.....1..111..........
        db      $00,$01,$45,$55,$40,$00,$55,$45,$50,$00,$00                     ; $6E00 row 30: .......11.1111111.......11111.1111..........
        db      $00,$01,$40,$55,$15,$55,$15,$45,$40,$00,$00                     ; $6E0B row 31: .......11...1111.1111111.1111.111...........
        db      $00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00                     ; $6E16 row 32: ........11....11111...111111..111...........
        db      $00,$00,$10,$00,$00,$00,$00,$05,$00,$00,$00                     ; $6E21 row 33: .........1....................11............
        db      $00,$00,$14,$00,$00,$00,$00,$15,$00,$00,$00                     ; $6E2C row 34: .........11..................111............
        db      $00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00                     ; $6E37 row 35: .........111................111.............
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00                     ; $6E42 row 36: ..........111.............3131311...........
        db      $00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00,$00                     ; $6E4D row 37: .........313.33.........333333333...........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $6E58 row 38: .......33.3.3..3.......3...3.3.3.3..........
        db      $00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                     ; $6E63 row 39: .......33.3.3..3.......3...3.3.3.3..........
        db      $16,$00,$0B,$28,$00,$00,$03,$FF,$C0,$00,$00,$00,$00,$00,$3F,$00 ; $6E6E
        db      $00,$0F,$FC,$3C,$00,$00,$00,$00,$00,$03,$00,$01,$FF,$FF,$0F,$00 ; $6E7E
        db      $00,$00,$00,$30,$F3,$00,$15,$FF,$F3,$00,$00,$00,$00,$03,$CC,$0F ; $6E8E
        db      $00,$17,$7F,$33,$00,$00,$55,$00,$03,$FF,$FF,$00,$55,$C3,$33,$00 ; $6E9E
        db      $05,$75,$50,$0F,$FF,$F0,$00,$55,$0F,$30,$03,$D4,$0F,$54,$0F,$D5 ; $6EAE
        db      $40,$00,$55,$00,$00,$0C,$34,$0F,$D4,$03,$54,$00,$00,$55,$00,$00 ; $6EBE
        db      $0F,$5B,$CF,$F5,$00,$54,$00,$01,$54,$00,$00,$01,$48,$C0,$0D,$00 ; $6ECE
        db      $55,$00,$00,$54,$00,$00,$0F,$C0,$3F,$05,$00,$55,$00,$01,$54,$00 ; $6EDE
        db      $00,$3F,$FD,$03,$04,$00,$55,$00,$01,$50,$00,$00,$F3,$0F,$0A,$54 ; $6EEE
        db      $00,$55,$00,$05,$50,$00,$00,$F3,$CF,$C1,$DC,$00,$15,$00,$05,$50 ; $6EFE
        db      $00,$54,$F3,$F0,$F5,$4C,$00,$15,$40,$05,$50,$01,$54,$F4,$FC,$F7 ; $6F0E
        db      $F0,$00,$15,$40,$15,$50,$05,$54,$34,$0F,$F0,$01,$00,$15,$50,$15 ; $6F1E
        db      $50,$10,$14,$35,$40,$C1,$50,$00,$15,$50,$14,$00,$45,$05,$01,$7F ; $6F2E
        db      $05,$41,$40,$05,$50,$10,$54,$00,$45,$40,$00,$35,$04,$01,$41,$54 ; $6F3E
        db      $41,$55,$00,$05,$55,$05,$55,$10,$05,$50,$54,$41,$55,$40,$17,$FF ; $6F4E
        db      $FF,$FD,$40,$15,$54,$15,$41,$55,$40,$1F,$FF,$FF,$FF,$40,$15,$50 ; $6F5E
        db      $55,$45,$55,$50,$7F,$FF,$FF,$FF,$D1,$55,$50,$55,$04,$55,$04,$7F ; $6F6E
        db      $FF,$FF,$FF,$D1,$55,$51,$54,$00,$55,$04,$7F,$FF,$FF,$FF,$C0,$55 ; $6F7E
        db      $40,$50,$00,$55,$44,$4F,$FF,$0F,$FF,$04,$55,$40,$00,$00,$15,$45 ; $6F8E
        db      $4F,$FF,$DF,$FF,$14,$55,$00,$00,$00,$15,$41,$50,$FF,$FF,$F0,$11 ; $6F9E
        db      $54,$00,$00,$00,$01,$45,$55,$03,$FC,$00,$41,$50,$00,$00,$00,$01 ; $6FAE
        db      $45,$55,$40,$00,$55,$45,$50,$00,$00,$00,$01,$40,$55,$15,$55,$15 ; $6FBE
        db      $45,$40,$00,$00,$00,$00,$50,$05,$54,$05,$55,$05,$40,$00,$00,$00 ; $6FCE
        db      $00,$10,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$14,$00,$00,$00 ; $6FDE
        db      $00,$15,$00,$00,$00,$00,$00,$15,$00,$00,$00,$00,$54,$00,$00,$00 ; $6FEE
        db      $00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00,$00,$00,$00,$37,$3C,$00 ; $6FFE
        db      $00,$FF,$FF,$C0,$00,$00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00 ; $700E
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00,$00                 ; $701E preserved bytes
; -----------------------------------------------------------------------------
; IMAGE_MIRROR_MATCH native 2-bpp image
; 11 bytes/row = 44 pixels, 40 rows; 440 packed pixel bytes
; Pixels are MSB-first pairs: . = 0, 1 = 1, 2 = 2, 3 = 3.
; X/Y reference bytes position the image relative to the current object.
; -----------------------------------------------------------------------------
IMAGE_MIRROR_IMG_01:
        db      $16,$00,$0B,$28                                                 ; $702A X reference, Y reference, source-byte width, height
        db      $FC,$00,$00,$00,$00,$00,$00,$00,$00,$33,$0C                     ; $702E row 00: 333..................................3.3..3.
        db      $C0,$00,$00,$00,$00,$00,$00,$00,$00,$33,$0F                     ; $7039 row 01: 3....................................3.3..33
        db      $CF,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$0F                     ; $7044 row 02: 3.33..3...................................33
        db      $F0,$33,$C0,$00,$00,$00,$00,$00,$C0,$3F,$FF                     ; $704F row 03: 33...3.33.......................3....3333333
        db      $FF,$FF,$C0,$00,$01,$55,$50,$00,$FF,$FF,$FC                     ; $705A row 04: 333333333..........1111111......33333333333.
        db      $0F,$FF,$F0,$00,$05,$55,$54,$00,$00,$FD,$54                     ; $7065 row 05: ..33333333........111111111.........3331111.
        db      $01,$57,$F0,$00,$07,$FF,$F4,$00,$00,$75,$40                     ; $7070 row 06: ...1111333........133333331.........13111...
        db      $00,$15,$C0,$00,$14,$0F,$01,$00,$00,$55,$00                     ; $707B row 07: .....1113........11...33...1........1111....
        db      $00,$15,$00,$00,$DD,$F0,$F7,$70,$00,$55,$00                     ; $7086 row 08: .....111........313133..331313......1111....
        db      $00,$55,$00,$03,$1D,$A0,$A7,$4C,$00,$15,$40                     ; $7091 row 09: ....1111.......3.13122..22131.3......1111...
        db      $00,$55,$00,$00,$DD,$85,$27,$70,$00,$15,$00                     ; $709C row 10: ....1111........31312.11.21313.......111....
        db      $00,$55,$00,$00,$C5,$FF,$F5,$30,$00,$15,$40                     ; $70A7 row 11: ....1111........3.1133333311.3.......1111...
        db      $00,$55,$00,$00,$0F,$0F,$0F,$00,$00,$05,$40                     ; $70B2 row 12: ....1111..........33..33..33..........111...
        db      $00,$54,$00,$00,$3F,$CF,$3F,$C0,$00,$05,$50                     ; $70BD row 13: ....111..........3333.33.3333.........1111..
        db      $01,$54,$00,$04,$33,$FF,$FC,$C1,$00,$05,$50                     ; $70C8 row 14: ...1111.......1..3.33333333.3..1......1111..
        db      $01,$54,$00,$15,$3C,$3F,$C3,$C5,$40,$05,$50                     ; $70D3 row 15: ...1111......111.33..3333..33.111.....1111..
        db      $05,$54,$00,$55,$4F,$40,$1F,$15,$50,$05,$54                     ; $70DE row 16: ..11111.....11111.331....133.11111....11111.
        db      $05,$54,$00,$05,$43,$D5,$7C,$14,$04,$05,$54                     ; $70E9 row 17: ..11111.......111..33111133..11...1...11111.
        db      $05,$50,$01,$41,$50,$00,$00,$50,$51,$00,$14                     ; $70F4 row 18: ..1111.....11..111..........11..11.1.....11.
        db      $15,$41,$40,$10,$5F,$F5,$FF,$51,$00,$15,$04                     ; $70FF row 19: .1111..11....1..11333311333311.1.....111..1.
        db      $15,$05,$50,$04,$55,$5F,$55,$50,$00,$55,$41                     ; $710A row 20: .111..1111....1.11111133111111......11111..1
        db      $54,$15,$54,$01,$7F,$FF,$FF,$D4,$01,$55,$41                     ; $7115 row 21: 111..111111....1133333333333311....111111..1
        db      $55,$05,$54,$01,$FF,$FF,$FF,$F4,$01,$55,$41                     ; $7120 row 22: 1111..11111....1333333333333331....111111..1
        db      $55,$05,$55,$47,$FF,$FF,$FF,$FD,$05,$55,$51                     ; $712B row 23: 1111..1111111.133333333333333331..11111111.1
        db      $15,$45,$55,$47,$FF,$FF,$FF,$FD,$10,$55,$10                     ; $7136 row 24: .1111.1111111.133333333333333331.1..1111.1..
        db      $05,$01,$55,$03,$FF,$FF,$FF,$FD,$10,$55,$00                     ; $7141 row 25: ..11...11111...33333333333333331.1..1111....
        db      $00,$01,$55,$10,$FF,$F0,$FF,$F1,$11,$55,$00                     ; $714C row 26: .......11111.1..333333..333333.1.1.11111....
        db      $00,$00,$55,$14,$FF,$F7,$FF,$F1,$51,$54,$00                     ; $7157 row 27: ........1111.11.33333313333333.111.1111.....
        db      $00,$00,$15,$44,$0F,$FF,$FF,$05,$41,$54,$00                     ; $7162 row 28: .........1111.1...3333333333..111..1111.....
        db      $00,$00,$05,$41,$00,$3F,$C0,$55,$51,$40,$00                     ; $716D row 29: ..........111..1.....3333...111111.11.......
        db      $00,$00,$05,$51,$55,$00,$01,$55,$51,$40,$00                     ; $7178 row 30: ..........1111.11111.......1111111.11.......
        db      $00,$00,$01,$51,$54,$55,$54,$55,$01,$40,$00                     ; $7183 row 31: ...........111.1111.1111111.1111...11.......
        db      $00,$00,$01,$50,$55,$50,$15,$50,$05,$00,$00                     ; $718E row 32: ...........111..111111...11111....11........
        db      $00,$00,$00,$50,$00,$00,$00,$00,$04,$00,$00                     ; $7199 row 33: ............11....................1.........
        db      $00,$00,$00,$54,$00,$00,$00,$00,$14,$00,$00                     ; $71A4 row 34: ............111..................11.........
        db      $00,$00,$00,$15,$00,$00,$00,$00,$54,$00,$00                     ; $71AF row 35: .............111................111.........
        db      $00,$00,$00,$05,$40,$00,$00,$0D,$DD,$40,$00                     ; $71BA row 36: ..............111.............3131311.......
        db      $00,$00,$00,$37,$3C,$00,$00,$FF,$FF,$C0,$00                     ; $71C5 row 37: .............313.33.........333333333.......
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00                     ; $71D0 row 38: ...........33.3.3..3.......3...3.3.3.3......
        db      $00,$00,$03,$CC,$C3,$00,$03,$03,$33,$30,$00                     ; $71DB row 39: ...........33.3.3..3.......3...3.3.3.3......
        db      $40,$20,$38,$30,$CF,$2A,$01,$09                                 ; $71E6 preserved bytes
        db      $01,$6D,$FD,$EF,$2B,$09,$01,$88,$00,$35,$2B,$12,$01,$0F,$12,$01 ; $71EE
        db      $00,$2E,$2B,$09,$01,$D1,$4F,$F2,$2A,$09,$01,$80,$00,$12,$01,$40 ; $71FE
        db      $12,$01,$60,$71,$2B,$12,$01,$08,$A8,$2B,$12,$01,$00,$12,$01,$00 ; $720E
        db      $2E,$2B,$12,$01,$02,$A8,$2B,$09,$01,$F8,$F2,$36,$01,$53,$01,$36 ; $721E
        db      $01,$12,$01,$03,$1C,$02,$EA,$03,$42,$72,$43,$01,$3F,$05,$2A,$01 ; $722E
        db      $E2,$03,$46,$72,$46,$01,$49,$05,$1A,$01,$E6,$71,$53,$01,$F2,$2A ; $723E
        db      $12,$01,$0F,$12,$01,$00,$2E,$2B,$12,$01,$10,$A8,$2B,$8C,$2B,$FD ; $724E
        db      $00,$CF,$2A,$01,$09,$01,$3D,$FD,$EF,$2B,$12,$01,$00,$12,$01,$00 ; $725E
        db      $2E,$2B,$12,$01,$03,$A8,$2B,$09,$01,$88,$00,$35,$2B,$12,$01,$0F ; $726E
        db      $12,$01,$00,$2E,$2B,$09,$01,$D1,$4F,$F2,$2A,$09,$01,$80,$00,$12 ; $727E
        db      $01,$40,$12,$01,$60,$71,$2B,$12,$01,$08,$A8,$2B,$12,$01,$00,$12 ; $728E
        db      $01,$00,$2E,$2B,$12,$01,$02,$A8,$2B,$09,$01,$F8,$F2,$36,$01,$53 ; $729E
        db      $01,$36,$01,$12,$01,$03,$1C,$02,$EA,$03,$C4,$72,$43,$01,$3F,$05 ; $72AE
        db      $2A,$01,$E2,$03,$C8,$72,$46,$01,$49,$05,$1A,$01,$E6,$71,$53,$01 ; $72BE
        db      $F2,$2A,$12,$01,$0F,$12,$01,$00,$2E,$2B,$12,$01,$10,$A8,$2B,$8C ; $72CE
        db      $2B,$FD,$00,$CF,$EA,$71,$5F,$72,$FD,$00                         ; $72DE preserved bytes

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

        db      $00,$00,$90,$A6                                                 ; $74DA preserved bytes
        db      $FF,$CE,$FF,$40,$03,$00,$00,$00,$00,$00,$B3,$FF,$00,$00,$18,$FC ; $74DE
        db      $00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00 ; $74EE
        db      $EF,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$00,$00,$CE,$FF,$40,$03 ; $74FE
        db      $00,$00,$00,$00,$00,$B3,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00 ; $750E
        db      $12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18 ; $751E
        db      $FC,$00,$00,$00,$90,$5A,$00,$CE,$FF,$40,$03,$00,$00,$00,$00,$00 ; $752E
        db      $B3,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$12,$00,$00,$00,$E8 ; $753E
        db      $03,$00,$00,$00,$00,$00,$EF,$FF,$00,$00,$18,$FC,$00,$DA,$74,$05 ; $754E
        db      $75,$30,$75,$04,$00,$81,$09,$01,$6B,$09,$C0,$67,$09,$B2,$6C,$09 ; $755E
        db      $71,$69,$00,$64,$75,$04,$00,$89,$00,$05,$01,$6B,$00,$07,$6E,$6E ; $756E
        db      $00,$07,$B2,$6C,$40,$07,$6E,$6E,$00,$00,$76,$75,$0A,$02,$02,$00 ; $757E
        db      $06,$09,$0D,$08,$05,$06,$B0,$FF,$00,$00,$50,$00,$B0,$FF,$00,$00 ; $758E
        db      $50,$00,$23,$00,$23,$00,$23,$00,$CC,$FF,$CC,$FF,$CC,$FF,$08,$A6 ; $759E
        db      $FF,$DD,$FF,$23,$00,$5A,$00,$A6,$FF,$DD,$FF,$23,$00,$5A,$00,$23 ; $75AE
        db      $00,$23,$00,$23,$00,$23,$00,$CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$0A ; $75BE
        db      $88,$FF,$C4,$FF,$00,$00,$3C,$00,$78,$00,$88,$FF,$C4,$FF,$00,$00 ; $75CE
        db      $3C,$00,$78,$00,$23,$00,$23,$00,$23,$00,$23,$00,$23,$00,$CC,$FF ; $75DE
        db      $CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$0C,$88,$FF,$C4,$FF,$00,$00,$3C ; $75EE
        db      $00,$78,$00,$78,$00,$88,$FF,$88,$FF,$C4,$FF,$00,$00,$3C,$00,$78 ; $75FE
        db      $00,$23,$00,$23,$00,$23,$00,$23,$00,$23,$00,$F5,$FF,$F5,$FF,$CC ; $760E
        db      $FF,$CC,$FF,$CC,$FF,$CC,$FF,$CC,$FF,$01,$6B,$B2,$6C,$C0,$67,$71 ; $761E
        db      $69,$71,$69,$01,$6B,$B2,$6C,$B2,$6C,$C0,$67,$B2,$6C,$B2,$6C,$C0 ; $762E
        db      $67,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$71,$69,$C0,$67,$01,$6B,$71 ; $763E
        db      $69,$01,$6B,$71,$69,$C0,$67,$C0,$67,$01,$6B,$B2,$6C,$C0,$67,$01 ; $764E
        db      $6B,$01,$6B,$C0,$67,$B2,$6C,$01,$6B,$B2,$6C,$B2,$6C,$71,$69,$01 ; $765E
        db      $6B,$71,$69,$B2,$6C,$01,$6B,$71,$69,$B2,$6C,$B2,$6C,$01,$6B,$71 ; $766E
        db      $69,$C0,$67,$0E,$68,$6F,$77,$20,$6D,$61,$6E,$79,$20,$77,$65,$72 ; $767E
        db      $65,$20,$12,$73,$74,$75,$64,$79,$20,$74,$68,$69,$73,$20,$70,$69 ; $768E
        db      $63,$74,$75,$72,$65,$93,$75,$93,$75,$93,$75,$93,$75,$93,$75,$93 ; $769E
        db      $75,$93,$75,$93,$75,$AC,$75,$AC,$75,$AC,$75,$AC,$75,$AC,$75,$AC ; $76AE
        db      $75,$AC,$75,$AC,$75,$CD,$75,$CD,$75,$CD,$75,$CD,$75,$CD,$75,$CD ; $76BE
        db      $75,$CD,$75,$CD,$75,$F6,$75,$F6,$75,$F6,$75,$F6,$75,$F6,$75,$F6 ; $76CE
        db      $75,$F6,$75,$F6,$75,$A0,$75,$A0,$75,$A0,$75,$A0,$75,$A0,$75,$A0 ; $76DE
        db      $75,$A0,$75,$A0,$75,$BD,$75,$BD,$75,$BD,$75,$BD,$75,$BD,$75,$BD ; $76EE
        db      $75,$BD,$75,$BD,$75,$E2,$75,$E2,$75,$E2,$75,$E2,$75,$E2,$75,$E2 ; $76FE
        db      $75,$E2,$75,$E2,$75,$0F,$76,$0F,$76,$0F,$76,$0F,$76,$0F,$76,$0F ; $770E
        db      $76,$0F,$76,$0F,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B ; $771E
        db      $76,$3B,$76,$3B,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B ; $772E
        db      $76,$3B,$76,$3B,$76,$27,$76,$27,$76,$27,$76,$27,$76,$3B,$76,$3B ; $773E
        db      $76,$3B,$76,$3B,$76,$4F,$76,$4F,$76,$4F,$76,$4F,$76,$67,$76,$67 ; $774E
        db      $76,$67,$76,$67,$76,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0 ; $775E
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0 ; $776E
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0 ; $777E
        db      $67,$71,$69,$B2,$6C,$01,$6B,$C0,$67,$71,$69,$B2,$6C,$01,$6B,$C0 ; $778E
        db      $67,$71,$69,$B2,$6C,$F4,$40,$A2,$40,$F4,$40,$A2,$40,$A2,$40,$F4 ; $779E
        db      $40,$A2,$40,$F4,$40,$F4,$40,$A2,$40,$F4,$40,$94,$41,$A2,$40,$94 ; $77AE
        db      $41,$F4,$40,$F4,$40,$F4,$40,$F4,$40,$F4,$40,$34,$42,$F4,$40,$94 ; $77BE
        db      $41,$94,$41,$F4,$40,$D4,$42,$34,$42,$A2,$40,$F4,$40,$94,$41,$A2 ; $77CE
        db      $40,$34,$42,$D4,$42,$94,$41,$94,$41,$94,$41,$D4,$42,$F4,$40,$34 ; $77DE
        db      $42,$02,$40,$94,$41,$D4,$42,$74,$43,$94,$41,$B4,$44,$34,$42,$34 ; $77EE
        db      $42,$A2,$40,$74,$43,$94,$41,$34,$42,$02,$40,$D4,$42,$34,$42,$A2 ; $77FE
        db      $40,$74,$43,$34,$42,$14,$44,$F4,$40,$02,$40,$94,$41,$D4,$42,$02 ; $780E
        db      $40,$F4,$40,$14,$44,$74,$43,$02,$40,$34,$42,$02,$40,$94,$41,$74 ; $781E
        db      $43,$D4,$42,$A2,$40,$A2,$40,$02,$40,$D4,$42,$F4,$40,$02,$40,$A2 ; $782E
        db      $40,$34,$42,$A2,$40,$D4,$42,$74,$43,$94,$41,$F4,$40,$A2,$40,$34 ; $783E
        db      $42,$D4,$42,$94,$41,$74,$43,$74,$43,$94,$41,$02,$40,$34,$42,$94 ; $784E
        db      $41,$D4,$42,$74,$43,$CF,$99,$15,$A8,$1E,$34,$8B,$09,$01,$61,$75 ; $785E
        db      $B4,$1C,$12,$01,$23,$DF,$1B,$E9,$19,$F3,$1D,$02,$23,$54,$22,$FD ; $786E
        db      $00,$01,$63,$78,$CF,$4C,$01,$09,$01,$F7,$F2,$53,$01,$A6,$01,$5A ; $787E
        db      $01,$4C,$01,$FD,$00,$CF,$A8,$1E,$F7,$2C,$25,$01,$A3,$76,$4C,$01 ; $788E
        db      $53,$01,$09,$01,$F7,$F2,$32,$05,$09,$01,$F7,$F2,$44,$05,$F7,$2C ; $789E
        db      $25,$01,$A3,$76,$4C,$01,$95,$01,$09,$01,$F7,$F2,$53,$01,$A6,$01 ; $78AE
        db      $5A,$01,$4C,$01,$24,$1D,$F7,$2C,$25,$01,$E3,$76,$82,$78,$3C,$1D ; $78BE
        db      $E1,$72,$09,$01,$7F,$78,$BB,$22,$F7,$15,$F7,$2C,$25,$01,$23,$77 ; $78CE
        db      $82,$78,$F2,$2C,$09,$01,$F7,$F2,$53,$01,$DE,$01,$EA,$03,$A6,$78 ; $78DE
        db      $37,$23,$FD,$00                                                 ; $78EE preserved bytes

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
        db      $04                                                             ; $7A1E action count
        dw      PICTURE_COUNT_SETUP_ACTION                                      ; $7A1F setup action
        dw      PICTURE_COUNT_CORRECT_ACTION                                    ; $7A21 correct answer
        dw      PICTURE_COUNT_SECOND_ACTION                                     ; $7A23 second answer
        dw      PICTURE_COUNT_REMAINING_ACTION                                  ; $7A25 remaining answer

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
        db      $00,$00,$90,$2D,$00,$14,$00,$00,$02                             ; $7A7E
        db      $00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$40,$00,$00 ; $7A87
        db      $DB,$FF,$00,$00,$18,$FC,$00,$00,$00,$90,$5F,$00,$EE,$FF,$00,$01 ; $7A97
        db      $00,$00,$80,$6A,$FF,$00,$00,$18,$FC,$00,$00,$00,$00,$00,$90,$2D ; $7AA7
        db      $00,$CC,$FF,$00,$02,$00,$00,$80,$9C,$FF,$00,$00,$18,$FC,$00,$00 ; $7AB7
        db      $00,$00,$C0,$00,$00,$23,$00,$E8,$03,$00,$00,$00,$00,$00,$90,$D3 ; $7AC7
        db      $FF,$EC,$FF,$40,$03,$00,$00,$00,$00,$00,$AE,$FF,$00,$00,$18,$FC ; $7AD7
        db      $00,$00,$00,$00,$00,$12,$00,$00,$00,$E8,$03,$00,$00,$00,$00,$00 ; $7AE7
        db      $EF,$FF,$00,$00,$18,$FC,$00,$7E,$7A,$9E,$7A,$B3,$7A,$1B,$77,$68 ; $7AF7
        db      $69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$6D,$69,$72,$72,$6F ; $7B07
        db      $72,$20,$69,$6D,$61,$67,$65,$20,$3F,$18,$77,$68,$69,$63,$68,$20 ; $7B17
        db      $74,$77,$6F,$20,$61,$72,$65,$20,$74,$68,$65,$20,$73,$61,$6D,$65 ; $7B27
        db      $20,$3F,$0A,$02,$02,$00,$06,$09,$0D,$08,$05,$02,$00,$81,$03,$B2 ; $7B37
        db      $6C,$03,$C0,$67,$00,$45,$7B,$0C,$00,$89,$00,$0A,$71,$69,$00,$0A ; $7B47
        db      $C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00,$0A,$71,$69,$00,$0A ; $7B57
        db      $C0,$67,$00,$0A,$01,$6B,$00,$0A,$B2,$6C,$00,$0A,$01,$6B,$00,$0A ; $7B67
        db      $6E,$6E,$00,$0A,$B2,$6C,$40,$0A,$6E,$6E,$00,$00,$51,$7B,$04,$7B ; $7B77
        db      $20,$7B,$04,$7B,$20,$7B,$00,$40,$40,$00                         ; $7B87 preserved bytes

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
        db      $04                                                             ; $7CA6 action count
        dw      IMAGE_MIRROR_SETUP_ACTION                                       ; $7CA7 setup action
        dw      IMAGE_MIRROR_CORRECT_ACTION                                     ; $7CA9 correct answer
        dw      IMAGE_MIRROR_SECOND_ACTION                                      ; $7CAB second answer
        dw      IMAGE_MIRROR_REMAINING_ACTION                                   ; $7CAD remaining answer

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
        db      $03                                                             ; $7CC1 initializer count
        dw      LINE_COUNT_V0_1_T0_INIT                                         ; $7CC2 entry 0
        dw      FIGURE_MIRROR_V0_1_T0_3_INIT                                    ; $7CC4 entry 1
        dw      CIRCLE_COUNT_V0_1_T0_INIT                                       ; $7CC6 entry 2

; Root tier slot 1.
QUESTION_TIER_1_BUCKET:
        db      $03                                                             ; $7CC8 initializer count
        dw      LINE_COUNT_V2_4_T1_INIT                                         ; $7CC9 entry 0
        dw      CIRCLE_COUNT_V2_3_T1_INIT                                       ; $7CCB entry 1
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT                                   ; $7CCD entry 2

; Root tier slot 2.
QUESTION_TIER_2_BUCKET:
        db      $02                                                             ; $7CCF initializer count
        dw      LINE_COUNT_V5_7_T2_INIT                                         ; $7CD0 entry 0
        dw      PICTURE_COUNT_V0_7_T2_INIT                                      ; $7CD2 entry 1

; Root tier slot 3.
QUESTION_TIER_3_BUCKET:
        db      $04                                                             ; $7CD4 initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT                                    ; $7CD5 entry 0
        dw      FIGURE_MIRROR_V0_1_T0_3_INIT                                    ; $7CD7 entry 1
        dw      CIRCLE_COUNT_V4_5_T3_INIT                                       ; $7CD9 entry 2
        dw      PICTURE_COUNT_V8_15_T3_INIT                                     ; $7CDB entry 3

; Root tier slot 4.
QUESTION_TIER_4_BUCKET:
        db      $02                                                             ; $7CDD initializer count
        dw      LINE_COUNT_V8_11_T4_INIT                                        ; $7CDE entry 0
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT                                   ; $7CE0 entry 1

; Root tier slot 5.
QUESTION_TIER_5_BUCKET:
        db      $03                                                             ; $7CE2 initializer count
        dw      LINE_COUNT_V12_15_T5_INIT                                       ; $7CE3 entry 0
        dw      CIRCLE_COUNT_V6_7_T5_7_INIT                                     ; $7CE5 entry 1
        dw      PICTURE_COUNT_V16_23_T5_INIT                                    ; $7CE7 entry 2

; Root tier slot 6.
QUESTION_TIER_6_BUCKET:
        db      $03                                                             ; $7CE9 initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT                                    ; $7CEA entry 0
        dw      IMAGE_MIRROR_V0_3_T1_4_6_INIT                                   ; $7CEC entry 1
        dw      PICTURE_COUNT_V24_31_T6_7_INIT                                  ; $7CEE entry 2

; Root tier slot 7.
QUESTION_TIER_7_BUCKET:
        db      $03                                                             ; $7CF0 initializer count
        dw      LINE_COUNT_V4_15_T3_6_7_INIT                                    ; $7CF1 entry 0
        dw      CIRCLE_COUNT_V6_7_T5_7_INIT                                     ; $7CF3 entry 1
        dw      PICTURE_COUNT_V24_31_T6_7_INIT                                  ; $7CF5 entry 2

; Eight little-endian bucket pointers indexed by the fixed selector.
QUESTION_ROOT_DIRECTORY:
        dw      QUESTION_TIER_0_BUCKET                                          ; $7CF7 tier 0
        dw      QUESTION_TIER_1_BUCKET                                          ; $7CF9 tier 1
        dw      QUESTION_TIER_2_BUCKET                                          ; $7CFB tier 2
        dw      QUESTION_TIER_3_BUCKET                                          ; $7CFD tier 3
        dw      QUESTION_TIER_4_BUCKET                                          ; $7CFF tier 4
        dw      QUESTION_TIER_5_BUCKET                                          ; $7D01 tier 5
        dw      QUESTION_TIER_6_BUCKET                                          ; $7D03 tier 6
        dw      QUESTION_TIER_7_BUCKET                                          ; $7D05 tier 7
        db      $06,$A4,$79,$04,$6F,$7B,$00,$07,$7D,$0F,$07,$00,$08,$08,$08,$00 ; $7D07
        db      $00,$00,$1A,$77,$68,$69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20 ; $7D17
        db      $6D,$69,$72,$72,$6F,$72,$20,$69,$6D,$61,$67,$65,$3F,$15,$77,$68 ; $7D27
        db      $69,$63,$68,$20,$69,$73,$20,$74,$68,$65,$20,$73,$61,$6D,$65,$20 ; $7D37
        db      $61,$73,$3F,$19,$7D,$34,$7D,$19,$7D,$34,$7D,$00,$40,$40,$00,$CF ; $7D47
        db      $99,$15,$09,$01,$B0,$FF,$12,$01,$17,$F7,$2C,$25,$01,$4A,$7D,$4C ; $7D57
        db      $01,$09,$01,$FE,$7C,$09,$01,$10,$7D,$17,$8C,$F7,$2C,$1A,$01,$52 ; $7D67
        db      $7D,$53,$01,$03,$1F,$A8,$1E,$12,$01,$5C,$09,$01,$F3,$FF,$54,$1D ; $7D77
        db      $09,$01,$04,$7D,$B4,$1C,$12,$01,$02,$2F,$1F,$12,$01,$28,$DF,$1B ; $7D87
        db      $E9,$19,$02,$23,$F7,$15,$30,$8C,$FD,$00,$CF,$99,$15,$2F,$8B,$09 ; $7D97
        db      $01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12,$01,$02,$08,$02,$EA ; $7DA7
        db      $03,$BC,$7D,$CF,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3 ; $7DB7
        db      $1D,$37,$23,$E0,$1D,$12,$01,$14,$DF,$1B,$2C,$1A,$09,$01,$04,$7D ; $7DC7
        db      $B4,$1C,$12,$01,$28,$DF,$1B,$E9,$19,$12,$01,$0F,$DF,$1B,$2C,$1A ; $7DD7
        db      $30,$8C,$FD,$00,$CF,$99,$15,$5B,$8B,$09,$01,$C9,$FF,$12,$01,$05 ; $7DE7
        db      $41,$8C,$F7,$2C,$30,$01,$1C,$02,$EA,$03,$09,$7E,$E9,$1E,$E2,$03 ; $7DF7
        db      $0B,$7E,$C2,$1E,$09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D ; $7E07
        db      $12,$01,$3C,$09,$01,$D8,$FF,$54,$1D,$0C,$1E,$30,$8C,$FD,$00,$CF ; $7E17
        db      $99,$15,$F2,$8B,$09,$01,$C9,$FF,$12,$01,$05,$41,$8C,$F7,$2C,$12 ; $7E27
        db      $01,$02,$08,$02,$EA,$03,$45,$7E,$E9,$1E,$E2,$03,$47,$7E,$C2,$1E ; $7E37
        db      $09,$01,$A4,$79,$F2,$2C,$02,$23,$F7,$15,$F3,$1D,$12,$01,$3C,$09 ; $7E47
        db      $01,$D8,$FF,$54,$1D,$0C,$1E,$12,$01,$0F,$DF,$1B,$2C,$1A,$30,$8C ; $7E57
        db      $FD,$00,$04,$56,$7D,$A1,$7D,$EB,$7D,$26,$7E,$CF,$12,$01,$04,$32 ; $7E67
        db      $1B,$0B,$8B,$09,$01,$69,$7E,$FD,$00,$02,$9E,$6E,$72,$7E,$02,$B7 ; $7E77
        db      $6E,$9D,$79,$03,$D5,$6E,$6A,$54,$72,$7E,$03,$F3,$6E,$7C,$54,$29 ; $7E87
        db      $68,$03,$11,$6F,$93,$54,$9D,$79,$02,$2F,$6F,$29,$68,$02,$4D,$6F ; $7E97
        db      $29,$68,$02,$6B,$6F,$29,$68,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EA7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EB7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EC7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7ED7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EE7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7EF7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F07
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F17
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F27
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F37
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F47
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F57
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F67
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F77
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F87
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7F97
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FA7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FB7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FC7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FD7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; $7FE7
        db      $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF                             ; $7FF7
