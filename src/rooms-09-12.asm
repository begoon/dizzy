;=============================================================================
; Комнаты 9-12, 2100-2CFF. Формат - в rooms-13-16.asm.
;=============================================================================

; --- Комната 9: ЛЕСНАЯ ИЛЛЮЗИЯ ---
                    org     2100h
room_9:             db      9
                    db      ' lesnaq ill`ziq  ', 0FEh, 0FFh  ; ЛЕСНАЯ ИЛЛЮЗИЯ
;  0 |
                    db      88h, 0FFh, 4Dh, 0
;  1 |                                   . $@@%
                    db      88h, 0FFh, 22h, 0, 2Eh, 0, '$@@%', 0FFh, 25h, 0
;  2 |                                 $,@@$@%%@@
                    db      88h, 0FFh, 20h, 0, '$,@@$@%%@@', 0FFh, 23h, 0
;  3 |             ▄ ▖                $@@$@$@@@@@@             .
                    db      88h, 0FFh, 0Bh, 0, 84h, 14h, 0, 10h, 84h, 88h, 0FFh, 0Eh, 0
                    db      '$@@$@$', 0FFh, 06h, 40h, 0FFh, 0Dh, 0, 2Eh, 0FFh, 14h, 0
;  4 |            ▐█▙█                 "$"$&$$""
                    db      88h, 0FFh, 0Ah, 0, 84h, 06h, 17h, 15h, 17h, 84h, 88h, 0FFh
                    db      0Fh, 0, '"$"$&$$""', 0FFh, 24h, 0
;  5 |            ▗███▌
                    db      88h, 0FFh, 0Ah, 0, 84h, 04h, 17h, 17h, 17h, 11h, 84h, 88h
                    db      0FFh, 3Bh, 0
;  6 |           ▗█ ▛▛           .
                    db      88h, 0FFh, 0Ah, 0, 04h, 17h, 84h, 13h, 13h, 84h, 88h, 0FFh
                    db      09h, 0, 2Eh, 0FFh, 32h, 0
;  7 |          ▗█▘
                    db      88h, 0FFh, 09h, 0, 04h, 17h, 01h, 81h, 88h, 0FFh, 3Fh, 0
;  8 |         ▟█▘
                    db      88h, 0FFh, 08h, 0, 16h, 17h, 01h, 81h, 88h, 0FFh, 40h, 0
;  9 |         ▛
                    db      88h, 0FFh, 08h, 0, 13h, 81h, 88h, 88h, 0FFh, 41h, 0
; 10 |          O
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 88h, 0FFh, 41h, 0
; 11 |          O                  .                    .
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 88h, 0FFh, 10h, 0, 2Eh, 0FFh, 14h
                    db      0, 2Eh, 0FFh, 1Bh, 0
; 12 |    ▜▖    O
                    db      88h, 0, 0, 81h, 07h, 10h, 0FFh, 04h, 0, 4Fh, 84h, 88h, 0FFh
                    db      41h, 0
; 13 |     ▜▙   O                           .
                    db      88h, 0, 0, 0, 81h, 07h, 15h, 0, 0, 0, 4Fh, 84h, 88h, 0FFh
                    db      19h, 0, 2Eh, 0FFh, 27h, 0
; 14 |  ▗   █   O
                    db      8Dh, 0, 04h, 0, 0, 81h, 17h, 0, 0, 0, 4Fh, 84h, 88h, 0FFh
                    db      41h, 0
; 15 | ▗▜▚      O                                              .
                    db      8Dh, 04h, 07h, 05h, 0FFh, 06h, 0, 4Fh, 84h, 88h, 0FFh, 2Ch, 0
                    db      2Eh, 0FFh, 14h, 0
; 16 | ▜▜▜▘     O
                    db      8Dh, 07h, 07h, 07h, 01h, 0FFh, 05h, 0, 4Fh, 84h, 88h, 0FFh
                    db      41h, 0
; 17 |  ▜▘      O
                    db      8Dh, 0, 07h, 01h, 0FFh, 06h, 0, 4Fh, 84h, 88h, 0FFh, 41h, 0
; 18 | OOOOOOOOO OOOOOOOOO          .                          OOOOO
                    db      84h, 0FFh, 09h, 4Fh, 84h, 0FFh, 09h, 4Fh, 84h, 88h, 0FFh, 08h
                    db      0, 2Eh, 0FFh, 19h, 0, 84h, 0FFh, 05h, 4Fh, 0FFh, 10h, 0
; 19 | .   ▜▙   О                                         OOOOO█
                    db      88h, 2Eh, 0, 0, 81h, 07h, 15h, 0, 0, 0, 6Fh, 84h, 88h, 0FFh
                    db      26h, 0, 84h, 0FFh, 05h, 4Fh, 17h, 88h, 0FFh, 13h, 0
; 20 |                                               OOOOO     ▝▙
                    db      88h, 0FFh, 2Dh, 0, 84h, 0FFh, 05h, 4Fh, 0, 88h, 0, 0, 81h, 02h
                    db      15h, 0FFh, 13h, 0
; 21 |                                          OOOOO           ▝▙
                    db      88h, 0FFh, 28h, 0, 84h, 0FFh, 05h, 4Fh, 0, 88h, 0FFh, 08h, 0
                    db      81h, 02h, 15h, 0FFh, 12h, 0
; 22 |                                     OOOOO   .             ▝▙
                    db      88h, 0FFh, 23h, 0, 84h, 0FFh, 05h, 4Fh, 0, 88h, 0, 2Eh, 0FFh
                    db      0Ch, 0, 81h, 02h, 15h, 0FFh, 11h, 0
; 23 |                 .                                          ▝
                    db      88h, 0FFh, 10h, 0, 2Eh, 0FFh, 29h, 0, 81h, 02h, 0FFh, 0B1h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      84h, 0FFh, 06h, 4Fh, 0, 0FFh, 08h, 4Fh
                    db      6Fh, 0FFh, 0Ah, 4Fh, 84h, 88h, 0FFh, 0Dh
                    db      0, 2Eh, 0FFh, 20h, 0, 88h, 0FFh, 09h
                    db      0, 6Fh, 84h, 88h, 0FFh, 0E1h, 0, 0FEh

; --- Комната 10: ДОМИК СНОГЛОВ ---
                    org     2400h
room_10:            db      10
                    db      ' domik snoglow   ', 0FEh, 0FFh  ; ДОМИК СНОГЛОВ
;  0 |         OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 07h, 0, 84h, 0FFh, 2Eh, 4Fh, 0FFh, 17h, 0
;  1 |                            O
                    db      88h, 0FFh, 1Bh, 0, 4Fh, 0FFh, 31h, 0
;  2 |                            O
                    db      88h, 0FFh, 1Bh, 0, 4Fh, 0FFh, 31h, 0
;  3 |    ▜▖                      O              ▜▄      .
                    db      88h, 0, 0, 81h, 07h, 10h, 0FFh, 16h, 0, 4Fh, 0FFh, 0Dh, 0, 81h
                    db      07h, 14h, 0FFh, 06h, 0, 2Eh, 0FFh, 1Ah, 0
;  4 |     ▜█       ▄▄       .    O               ▜
                    db      88h, 0, 0, 0, 81h, 07h, 17h, 0FFh, 06h, 0, 81h, 14h, 14h, 81h
                    db      88h, 0FFh, 05h, 0, 2Eh, 0FFh, 04h, 0, 4Fh, 0FFh, 0Eh, 0, 81h
                    db      07h, 0FFh, 21h, 0
;  5 |      ▜     ▄▀XX▀▄          O  .
                    db      88h, 0FFh, 04h, 0, 81h, 07h, 0FFh, 04h, 0, 81h, 14h, 03h, 58h
                    db      58h, 03h, 14h, 81h, 88h, 0FFh, 08h, 0, 4Fh, 0, 0, 2Eh, 0FFh
                    db      2Eh, 0
;  6 |  .       ▄▀XXXXXX▀▄        O
                    db      88h, 0, 2Eh, 0FFh, 07h, 0, 14h, 03h, 0FFh, 06h, 58h, 03h, 14h
                    db      81h, 88h, 0FFh, 06h, 0, 4Fh, 0FFh, 31h, 0
;  7 |        ▄▀XXX▛▀▀▜XXX▀▄     ▀█▀                           ▛▀▜▀▀
                    db      88h, 0FFh, 07h, 0, 14h, 03h, 'XXX', 13h, 03h, 03h, 07h, 'XXX'
                    db      03h, 14h, 81h, 88h, 0, 0, 8Bh, 03h, 17h, 03h, 89h, 88h, 0FFh
                    db      18h, 0, 85h, 13h, 03h, 07h, 03h, 03h, 0FFh, 10h, 0
;  8 |      █▀XXXXX▙▄▄▟XXXXX▀▄                            ▛▀▜▀▀▌▗▘▚
                    db      88h, 0FFh, 04h, 0, 81h, 17h, 03h, 0FFh, 05h, 58h, 15h, 14h
                    db      14h, 16h, 0FFh, 05h, 58h, 03h, 14h, 81h, 88h, 0FFh, 19h, 0
                    db      85h, 13h, 03h, 07h, 03h, 03h, 11h, 04h, 01h, 05h, 0FFh, 11h, 0
;  9 |    ▄▀XXXXXXXXXXXXXXXXXX▜▖                     ▛▀▜▀▀▌▗▘▚ ▙▘  ▚
                    db      88h, 0, 0, 81h, 14h, 03h, 0FFh, 12h, 58h, 07h, 10h, 81h, 88h
                    db      0FFh, 12h, 0, 85h, 13h, 03h, 07h, 03h, 03h, 11h, 04h, 01h, 05h
                    db      0, 15h, 01h, 0, 0, 05h, 0FFh, 10h, 0
; 10 |    OOOOOOOOOOOOOOOOOOOOO ▗               ▛▀▜▀▀▌▗▘▚ ▌▘   OOOOO
                    db      88h, 81h, 0, 8Dh, 0FFh, 15h, 4Fh, 0, 04h, 88h, 0FFh, 0Dh, 0
                    db      85h, 13h, 03h, 07h, 03h, 03h, 11h, 04h, 01h, 05h, 0, 11h, 01h
                    db      0, 0, 84h, 0FFh, 05h, 4Fh, 0FFh, 10h, 0
; 11 |    О▌XXXXXXXXXXXXXXXXX▐О▗▜▙              ▌▗▘▚ ▌▘   OOOOOO
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 11h, 58h, 06h, 6Fh, 04h, 07h
                    db      15h, 0FFh, 0Dh, 0, 85h, 11h, 04h, 01h, 05h, 85h, 11h, 01h, 85h
                    db      0, 84h, 0FFh, 06h, 4Fh, 0FFh, 14h, 0
; 12 |    О▌XXXX▛▀▛▜XXXXXXXXX▐О▘ ▜▘             ▙▘   OOOOOO
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 04h, 58h, 13h, 03h, 13h, 07h
                    db      0FFh, 09h, 58h, 06h, 6Fh, 01h, 0, 07h, 01h, 0FFh, 0Ch, 0, 85h
                    db      15h, 01h, 85h, 85h, 84h, 0FFh, 06h, 4Fh, 0FFh, 19h, 0
; 13 |    О▌XXXX▙▄▙▟XXXX▛▀▀▜X▐О                 OOOOOO
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 04h, 58h, 15h, 14h, 15h, 16h
                    db      0FFh, 04h, 58h, 13h, 03h, 03h, 07h, 58h, 06h, 6Fh, 0FFh, 10h
                    db      0, 84h, 0FFh, 06h, 4Fh, 0FFh, 1Eh, 0
; 14 |    О▌XXXX▌ ▌▐XXXX▌  ▐X▐О                                .
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 04h, 58h, 11h, 0, 11h, 06h, 0FFh
                    db      04h, 58h, 11h, 0, 0, 06h, 58h, 06h, 6Fh, 0FFh, 20h, 0, 2Eh
                    db      0FFh, 14h, 0
; 15 |    О▌XXXX▙▄▙▟XXXX▌ >▐X▐О   .
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 04h, 58h, 15h, 14h, 15h, 16h
                    db      0FFh, 04h, 58h, 11h, 0, 3Eh, 06h, 58h, 06h, 6Fh, 0, 0, 0, 2Eh
                    db      0FFh, 31h, 0
; 16 |    О▌XXXXXXXXXXXX▌  ▐X▐О
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 0Ch, 58h, 11h, 0, 0, 06h, 58h
                    db      06h, 6Fh, 0FFh, 35h, 0
; 17 |    О▌XXXXXXXXXXXX▙▄▄▟X▐О
                    db      88h, 0, 0, 0, 6Fh, 11h, 0FFh, 0Ch, 58h, 15h, 14h, 14h, 16h
                    db      58h, 06h, 6Fh, 0FFh, 35h, 0
; 18 | OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO                   .
                    db      84h, 0FFh, 1Fh, 4Fh, 84h, 88h, 0FFh, 11h, 0, 2Eh, 0FFh, 1Ah, 0
; 19 |
                    db      88h, 0FFh, 4Dh, 0
; 20 | .              .                                             ▛
                    db      88h, 2Eh, 0FFh, 0Eh, 0, 2Eh, 0FFh, 18h, 0, 85h, 0FFh, 14h, 0
                    db      13h, 0FFh, 0Fh, 0
; 21 |                                                              ▌
                    db      88h, 0FFh, 28h, 0, 85h, 0FFh, 04h, 0, 85h, 0FFh, 0Fh, 0, 11h
                    db      0FFh, 0Fh, 0
; 22 |                                .                             ▙
                    db      88h, 0FFh, 1Fh, 0, 2Eh, 0FFh, 08h, 0, 85h, 0, 0, 85h, 85h, 0
                    db      0, 0, 85h, 0FFh, 0Ch, 0, 15h, 0FFh, 0Fh, 0
; 23 |                     .                                        O
                    db      88h, 0FFh, 14h, 0, 2Eh, 0FFh, 13h, 0, 84h, 0FFh, 14h, 0, 4Fh
                    db      0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 84h
                    db      0FFh, 1Fh, 4Fh, 0, 84h, 88h, 0FFh, 10h
                    db      0, 2Eh, 0FFh, 1Ah, 0, 88h, 0FFh, 1Fh
                    db      0, 40h, 40h, 0FFh, 2Ch, 0, 88h, 2Eh
                    db      0FFh, 0Eh, 0, 2Eh, 0FFh, 11h, 0, 40h
                    db      40h, 0FFh, 05h, 0, 85h, 0FFh, 14h, 0
                    db      13h, 0FFh, 0Fh, 0, 88h, 0FFh, 23h, 0
                    db      40h, 40h, 0, 0, 0, 85h, 0FFh, 04h
                    db      0, 85h, 0FFh, 0Fh, 0, 11h, 0FFh, 0Fh
                    db      0, 88h, 0FFh, 1Fh, 0, 2Eh, 0FFh, 05h
                    db      0, 40h, 40h, 0, 85h, 0, 0, 85h
                    db      85h, 0, 0, 0, 85h, 0FFh, 0Ch, 0
                    db      15h, 0FFh, 0Fh, 0, 88h, 0FFh, 14h, 0
                    db      2Eh, 0FFh, 11h, 0, 84h, 0FFh, 16h, 0
                    db      4Fh, 0FFh, 0AFh, 0, 0FEh

; --- Комната 11: СМЕРТЕЛЬНАЯ ЗОНА ---
                    org     2700h
room_11:            db      11
                    db      ' smertelxnaq zona', 0FEh, 0FFh  ; СМЕРТЕЛЬНАЯ ЗОНА
;  0 |   .                OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0, 0, 2Eh, 0FFh, 0Fh, 0, 8Dh, 0FFh, 25h, 4Fh, 8Dh, 88h
                    db      0FFh, 13h, 0
;  1 |                .    O            .                    O
                    db      88h, 0FFh, 0Fh, 0, 2Eh, 0FFh, 04h, 0, 4Fh, 8Ch, 88h, 0FFh, 0Ah
                    db      0, 2Eh, 0FFh, 14h, 0, 4Fh, 8Ch, 88h, 0FFh, 14h, 0
;  2 |                     O                                 O
                    db      88h, 0FFh, 14h, 0, 4Fh, 8Ch, 88h, 0FFh, 1Fh, 0, 4Fh, 8Ch, 88h
                    db      0FFh, 14h, 0
;  3 |                     O                   .             O
                    db      88h, 0FFh, 14h, 0, 4Fh, 8Ch, 88h, 0FFh, 11h, 0, 2Eh, 0FFh, 0Dh
                    db      0, 4Fh, 8Ch, 88h, 0FFh, 14h, 0
;  4 |       .             O                                 O
                    db      88h, 0FFh, 06h, 0, 2Eh, 0FFh, 0Dh, 0, 4Fh, 8Ch, 88h, 0FFh, 1Fh
                    db      0, 4Fh, 8Ch, 88h, 0FFh, 14h, 0
;  5 |                     O                                 O
                    db      88h, 0FFh, 14h, 0, 4Fh, 8Ch, 85h, 0FFh, 1Eh, 0, 85h, 4Fh, 8Ch
                    db      88h, 0FFh, 14h, 0
;  6 |               OOOOOOO                                 O
                    db      88h, 0FFh, 0Dh, 0, 84h, 0FFh, 07h, 4Fh, 8Ch, 85h, 0FFh, 18h, 0
                    db      85h, 0FFh, 04h, 0, 85h, 85h, 4Fh, 8Ch, 88h, 0FFh, 14h, 0
;  7 |             OO      O                                 O
                    db      88h, 0FFh, 0Bh, 0, 8Ch, 4Fh, 4Fh, 8Ch, 88h, 0FFh, 04h, 0, 4Fh
                    db      8Ch, 85h, 0FFh, 16h, 0, 85h, 85h, 0, 0, 0, 85h, 85h, 0, 85h
                    db      4Fh, 8Ch, 88h, 0FFh, 14h, 0
;  8 |           OO       @@@@@@@@@@@@@@@@@@@@@OOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 09h, 0, 8Ch, 4Fh, 4Fh, 8Ch, 88h, 0FFh, 04h, 0, 8Dh
                    db      0FFh, 15h, 40h, 0FFh, 10h, 4Fh, 8Dh, 88h, 0FFh, 13h, 0
;  9 |         OO                         О      О
                    db      88h, 0FFh, 07h, 0, 8Ch, 4Fh, 4Fh, 8Ch, 88h, 0FFh, 17h, 0, 6Fh
                    db      0FFh, 06h, 0, 6Fh, 0FFh, 22h, 0
; 10 | OOOOOOOOO       .                   О    О            ▄    .
                    db      84h, 0FFh, 09h, 4Fh, 84h, 88h, 0FFh, 05h, 0, 2Eh, 0FFh, 13h, 0
                    db      6Fh, 0FFh, 04h, 0, 6Fh, 0FFh, 0Bh, 0, 84h, 14h, 0, 88h, 0, 0
                    db      2Eh, 0FFh, 11h, 0
; 11 |                                      О  О            ▟█▟▙
                    db      88h, 0FFh, 25h, 0, 6Fh, 0, 0, 6Fh, 0FFh, 0Bh, 0, 84h, 16h, 17h
                    db      16h, 15h, 0, 88h, 0FFh, 12h, 0
; 12 |                                  ▐▀▀▀▀▀▀▀▀▀▀▌        ▝▛██▌
                    db      88h, 0FFh, 21h, 0, 06h, 0FFh, 0Ah, 03h, 11h, 0FFh, 07h, 0, 84h
                    db      02h, 13h, 17h, 17h, 11h, 84h, 88h, 0FFh, 11h, 0
; 13 |                               .  ▐  DENGER  ▌       ▗▛ ▘▛
                    db      88h, 0FFh, 1Eh, 0, 2Eh, 0, 0, 06h, 88h, 84h, 'DENGER', 84h
                    db      88h, 11h, 0FFh, 07h, 0, 04h, 13h, 84h, 01h, 13h, 0, 88h, 0FFh
                    db      12h, 0
; 14 |                                  ▐   ZОNE   ▌      ▗█▄
                    db      88h, 0FFh, 21h, 0, 06h, 88h, 85h, 85h, 'ZoNE', 85h, 88h, 88h
                    db      11h, 0FFh, 06h, 0, 04h, 17h, 14h, 0, 88h, 0FFh, 15h, 0
; 15 |                       .          ▝▀▀▀▀▀▀▀▀▀▀▘      ▛
                    db      88h, 0FFh, 16h, 0, 2Eh, 0FFh, 0Ah, 0, 02h, 0FFh, 0Ah, 03h, 01h
                    db      0FFh, 06h, 0, 13h, 81h, 88h, 0FFh, 17h, 0
; 16 |          .
                    db      88h, 0FFh, 09h, 0, 2Eh, 0FFh, 43h, 0
; 17 |                                           .
                    db      88h, 0FFh, 2Ah, 0, 2Eh, 0FFh, 22h, 0
; 18 |
                    db      88h, 0FFh, 4Dh, 0
; 19 |
                    db      88h, 0FFh, 4Dh, 0
; 20 |
                    db      85h, 0FFh, 15h, 0, 85h, 88h, 0FFh, 0Ah, 0, 85h, 0FFh, 2Bh, 0
; 21 |
                    db      85h, 0FFh, 15h, 0, 85h, 88h, 0FFh, 0Ah, 0, 85h, 0FFh, 0Eh, 0
                    db      85h, 0FFh, 04h, 0, 85h, 0FFh, 17h, 0
; 22 |                              .
                    db      85h, 0FFh, 15h, 0, 85h, 88h, 0FFh, 06h, 0, 2Eh, 0, 0, 0, 85h
                    db      0FFh, 0Ch, 0, 85h, 85h, 0, 0, 0, 85h, 85h, 0FFh, 18h, 0
; 23 |
                    db      8Dh, 0FFh, 15h, 0, 8Dh, 88h, 0FFh, 0Ah, 0, 8Dh, 0FFh, 0CBh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 12: НЕБОЛЬШОЙ УСТУП ---
                    org     2A00h
room_12:            db      12
                    db      ' nebolx{oj ustup ', 0FEh, 0FFh  ; НЕБОЛЬШОЙ УСТУП
;  0 |                                    ▐OOOOOOOOOOOOOOOOOOO▐OOOOOO
                    db      88h, 0FFh, 21h, 0, 81h, 0, 0C6h, 0FFh, 13h, 4Fh, 06h, 0FFh
                    db      06h, 4Fh, 0FFh, 0Fh, 0
;  1 |              .                     ▝▙OOOO▄▞▌OOOOOOOOOOO▞OOOOOO
                    db      88h, 0FFh, 0Dh, 0, 2Eh, 0FFh, 13h, 0, 81h, 0, 02h, 0D5h, 0FFh
                    db      04h, 4Fh, 14h, 12h, 11h, 0FFh, 0Bh, 4Fh, 12h, 0FFh, 06h, 4Fh
                    db      0FFh, 0Fh, 0
;  2 |                                     ▝OO▄▞OO▐OOOOOOOOO▐▀OOOOOOO
                    db      88h, 0FFh, 23h, 0, 81h, 0C2h, 4Fh, 4Fh, 14h, 12h, 4Fh, 4Fh
                    db      06h, 0FFh, 09h, 4Fh, 06h, 03h, 0FFh, 07h, 4Fh, 0FFh, 0Fh, 0
;  3 |                             .        ▟▀OOOO▝▖O▄OOOO▄▟▜▛▟▚OOOOO
                    db      88h, 0FFh, 1Ch, 0, 2Eh, 0FFh, 05h, 0, 81h, 0, 0, 0D6h, 03h
                    db      0FFh, 04h, 4Fh, 02h, 10h, 4Fh, 14h, 0FFh, 04h, 4Fh, 14h, 16h
                    db      07h, 13h, 16h, 05h, 0FFh, 05h, 4Fh, 0FFh, 0Fh, 0
;  4 |                                      █OOOOOO▜▀O▀▚▞▜▘OOOOO▀▖OOO
                    db      88h, 0FFh, 22h, 0, 81h, 0, 0, 0D7h, 0FFh, 06h, 4Fh, 07h, 03h
                    db      4Fh, 03h, 05h, 12h, 07h, 01h, 0FFh, 05h, 4Fh, 03h, 10h, 'OOO'
                    db      0FFh, 0Fh, 0
;  5 |                                      ▜OOOOOOOOOOOOOOOOOOOO▀▖OO
                    db      88h, 0FFh, 24h, 0, 81h, 0C7h, 0FFh, 14h, 4Fh, 03h, 10h, 4Fh
                    db      4Fh, 0FFh, 0Fh, 0
;  6 |    .                            .     ▀▜▙OOOOOOOOOOOOOOOOOO▀▀O
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 1Ch, 0, 2Eh, 0FFh, 04h, 0, 81h, 0C3h
                    db      07h, 0D5h, 0FFh, 12h, 4Fh, 03h, 03h, 4Fh, 0FFh, 0Fh, 0
;  7 |                    .                    ▝▌OOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 13h, 0, 2Eh, 0FFh, 13h, 0, 81h, 02h, 0D1h, 0FFh
                    db      14h, 4Fh, 0FFh, 0Fh, 0
;  8 |                                         ▗▘OOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 27h, 0, 81h, 0C4h, 01h, 0FFh, 14h, 4Fh, 0FFh, 0Fh
                    db      0
;  9 |                                         ▐OOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 27h, 0, 81h, 06h, 0FFh, 15h, 4Fh, 0FFh, 0Fh, 0
; 10 |                                         ▙OOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 27h, 0, 81h, 0D5h, 0FFh, 15h, 4Fh, 0FFh, 0Fh, 0
; 11 |            @@%@@%                       ▐▖OOOOOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 0Bh, 0, '@@%@@%', 0FFh, 16h, 0, 81h, 0C6h, 10h
                    db      0FFh, 14h, 4Fh, 0FFh, 0Fh, 0
; 12 |          @%@@$@%%@@,           .         █▀▖OOOOOOOOOOOOOOOO▗▌
                    db      88h, 0FFh, 09h, 0, '@%@@$@%%@@,', 0FFh, 0Bh, 0, 2Eh, 0FFh, 08h
                    db      0, 81h, 0D7h, 03h, 10h, 0FFh, 10h, 4Fh, 04h, 11h, 0FFh, 0Fh, 0
; 13 |         @@@$@$@@@@@@@                   ▗▌O▐▖OOOOOOOOOOOO▗▟▀▘O
                    db      88h, 0FFh, 08h, 0, '@@@$@$', 0FFh, 07h, 40h, 0FFh, 12h, 0, 81h
                    db      04h, 11h, 4Fh, 06h, 10h, 0FFh, 0Ch, 4Fh, 04h, 16h, 03h, 01h
                    db      4Fh, 0FFh, 0Fh, 0
; 14 |           $@@@$"@@@"                   ▗▞OOO▝▚OOOOOOOOO▄▛▀OOOO
                    db      88h, 0FFh, 0Ah, 0, '$@@@$"@@@"', 0FFh, 12h, 0, 81h, 04h, 0D2h
                    db      'OOO', 02h, 05h, 0FFh, 09h, 4Fh, 14h, 13h, 03h, 0FFh, 04h, 4Fh
                    db      0FFh, 0Fh, 0
; 15 |                                   .    █OOOOOO▌OOOOOO▟▀▘OOOOOO
                    db      88h, 0FFh, 22h, 0, 2Eh, 0, 0, 0, 81h, 0D7h, 0FFh, 06h, 4Fh
                    db      11h, 0FFh, 06h, 4Fh, 16h, 03h, 01h, 0FFh, 06h, 4Fh, 0FFh, 0Fh
                    db      0
; 16 |                                       ▟█OOOOOO▚▖O▄▄▄▞OOOOOOOOO
                    db      88h, 0FFh, 25h, 0, 81h, 0D6h, 0D7h, 0FFh, 06h, 4Fh, 05h, 10h
                    db      4Fh, 14h, 14h, 14h, 12h, 0FFh, 09h, 4Fh, 0FFh, 0Fh, 0
; 17 |             .                        ▟▀OOOOOOOO▝▄▛OOOOOOOOOOOO
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 17h, 0, 81h, 0D6h, 03h, 0FFh
                    db      08h, 4Fh, 02h, 14h, 13h, 0FFh, 0Ch, 4Fh, 0FFh, 0Fh, 0
; 18 |                                ▗▄▟█▄▟▛OOOOOOOOOO▝▌OOOOOOOOOOOO
                    db      88h, 0FFh, 1Eh, 0, 81h, 0C4h, 0D4h, 0D6h, 0D7h, 0D4h, 0D6h
                    db      13h, 0FFh, 0Ah, 4Fh, 02h, 11h, 0FFh, 0Ch, 4Fh, 0FFh, 0Fh, 0
; 19 |                   .           ▟▀OOOOOOOOOOOOOOOOO▝▚▄OOOOOOOOOO
                    db      88h, 0FFh, 12h, 0, 2Eh, 0FFh, 0Ah, 0, 81h, 0D6h, 03h, 0FFh
                    db      11h, 4Fh, 02h, 05h, 14h, 0FFh, 0Ah, 4Fh, 0FFh, 0Fh, 0
; 20 | ▛▀▜▀▀▌                        ▙OOOOOOOOOOOOOOOOOOOOO▀▄▖OOOOOOO
                    db      85h, 13h, 03h, 07h, 03h, 03h, 11h, 85h, 88h, 0FFh, 15h, 0, 81h
                    db      0D5h, 0FFh, 15h, 4Fh, 03h, 14h, 10h, 0FFh, 07h, 4Fh, 0FFh, 0Fh
                    db      0
; 21 | ▌▗▘▚ ▌                        ▀█OOOOOOOOOOOOOOOOOOOOOO▚OOOOOOO
                    db      85h, 11h, 04h, 01h, 05h, 0, 11h, 85h, 88h, 0FFh, 15h, 0, 81h
                    db      0C3h, 17h, 0FFh, 16h, 4Fh, 05h, 0FFh, 07h, 4Fh, 0FFh, 0Fh, 0
; 22 | ▙▘  ▚▌                   .     ▜OOOOOOOOOOOOOOOOOOOOOO▐OOOOOOO
                    db      85h, 15h, 01h, 0, 0, 05h, 11h, 85h, 88h, 0FFh, 11h, 0, 2Eh
                    db      0FFh, 04h, 0, 81h, 0C7h, 0FFh, 16h, 4Fh, 06h, 0FFh, 07h, 4Fh
                    db      0FFh, 0Fh, 0
; 23 | OOOOOO                         ▝▛OOOOOOOOOOOOOOOOOOOOO▐▖OOOOOO
                    db      84h, 0FFh, 06h, 4Fh, 84h, 88h, 0FFh, 16h, 0, 81h, 0C2h, 13h
                    db      0FFh, 15h, 4Fh, 06h, 10h, 0FFh, 06h, 4Fh, 0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0AFh, 0, 0FEh, 0, 0, 0, 0
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 05h, 0, 81h, 0C4h, 0C3h, 0C1h, 0FFh
                    db      09h, 4Fh, 07h, 17h, 03h, 0FFh, 04h, 4Fh
                    db      03h, 03h, 06h, 0FFh, 06h, 4Fh, 0FFh, 10h
                    db      0, 88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 06h
                    db      0, 24h, 2Ch, 40h, 40h, 24h, 40h, 25h
                    db      25h, 40h, 40h, 0, 0, 0, 81h, 0C6h
                    db      0FFh, 14h, 4Fh, 02h, 03h, 11h, 0FFh, 04h
                    db      4Fh, 0FFh, 10h, 0, 88h, 0, 0, 0
                    db      2Eh, 0FFh, 0Eh, 0, 24h, 40h, 40h, 24h
                    db      40h, 24h, 0FFh, 06h, 40h, 0, 0, 81h
                    db      0, 0C7h, 0D5h, 0FFh, 14h, 4Fh, 02h, 14h
                    db      10h, 4Fh, 4Fh, 0FFh, 10h, 0, 88h, 0FFh
                    db      13h, 0, 22h, 24h, 22h, 24h, 26h, 24h
                    db      24h, 22h, 22h, 0FFh, 06h, 0, 81h, 0C6h
                    db      0FFh, 16h, 4Fh, 07h, 4Fh, 4Fh, 0FFh, 0B0h
                    db      0, 0FEh, 0, 0, 0, 0, 0, 0
                    db      0, 10h, 0, 88h, 0FFh, 1Ah, 0, 2Eh
                    db      0FFh, 07h, 0, 81h, 0C6h, 0FFh, 16h, 4Fh
                    db      07h, 4Fh, 4Fh, 0FFh, 0B0h, 0, 0FEh, 0
                    db      0, 8Ch
