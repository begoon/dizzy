;=============================================================================
; Комнаты 5-8, 3000-3BFF. Формат - в rooms-13-16.asm.
;=============================================================================

; --- Комната 5: ДЕРЕВО ЛЕСНИКА ---
                    org     3000h
room_5:             db      5
                    db      0, 'derewo lesnika', 0, 0, 0FEh, 0FFh  ; ДЕРЕВО ЛЕСНИКА
;  0 |                  @$$@&@@$$""@$$@@@
                    db      88h, 0FFh, 11h, 0, '@$$@&@@$$""@$$@@@', 0FFh, 2Bh, 0
;  1 |                   %$@@$$"  "$@@@"
                    db      88h, 0FFh, 12h, 0, '%$@@$$"', 0, 0, '"$@@@"', 0FFh, 2Ch, 0
;  2 |                    """"
                    db      88h, 0FFh, 13h, 0, 0FFh, 04h, 22h, 0FFh, 36h, 0
;  3 |                                        .                .
                    db      88h, 0FFh, 27h, 0, 2Eh, 0FFh, 10h, 0, 2Eh, 0FFh, 14h, 0
;  4 |          ▗█▄
                    db      88h, 0FFh, 09h, 0, 04h, 17h, 14h, 81h, 88h, 0FFh, 3Fh, 0
;  5 |          ▛
                    db      88h, 0FFh, 09h, 0, 13h, 81h, 88h, 0FFh, 41h, 0
;  6 |                           .                  .
                    db      88h, 0FFh, 1Ah, 0, 2Eh, 0FFh, 12h, 0, 2Eh, 0FFh, 1Fh, 0
;  7 | ▗▟▗           .                 .$@@@.@@$.
                    db      84h, 04h, 16h, 04h, 0FFh, 0Bh, 0, 2Eh, 0FFh, 11h, 0
                    db      '.$@@@.@@$.', 0FFh, 23h, 0
;  8 | ███                           ,$@@&@@@@$@@$$
                    db      84h, 17h, 17h, 17h, 0FFh, 1Bh, 0, ',$@@&', 0FFh, 04h, '@$@@$$'
                    db      0FFh, 21h, 0
;  9 | ▝▌▘▚                         $@$@@@$@$$%@@@@@
                    db      84h, 02h, 11h, 01h, 05h, 0FFh, 19h, 0, '$@$@@@$@$$%', 0FFh
                    db      05h, 40h, 0FFh, 20h, 0
; 10 |     ▜▟                        $$@@@" "@@""
                    db      88h, 0, 0, 0, 81h, 07h, 16h, 0FFh, 18h, 0, '$$@@@"', 0
                    db      '"@@""', 0FFh, 23h, 0
; 11 |      ▜                      .                        .
                    db      88h, 0FFh, 04h, 0, 81h, 07h, 0FFh, 16h, 0, 2Eh, 0FFh, 18h, 0
                    db      2Eh, 0FFh, 17h, 0
; 12 |
                    db      88h, 0FFh, 4Dh, 0
; 13 |          O                               .
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 88h, 0FFh, 1Dh, 0, 2Eh, 0FFh, 23h
                    db      0
; 14 |          O     ▗▄▖                                     OOOOOOO
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 84h, 0, 84h, 0, 04h, 14h, 10h, 0
                    db      0, 88h, 0FFh, 21h, 0, 84h, 0FFh, 07h, 4Fh, 0FFh, 0Fh, 0
; 15 |          O    ▗▟█▙▖ ▖                                OO
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 84h, 0, 84h, 04h, 16h, 17h, 15h
                    db      10h, 0, 10h, 8Ch, 88h, 0FFh, 1Dh, 0, 89h, 4Fh, 4Fh, 8Dh, 88h
                    db      0FFh, 14h, 0
; 16 |          O    ▗███▖ ▌                              OO
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 84h, 0, 85h, 04h, 17h, 17h, 17h
                    db      10h, 0, 11h, 8Dh, 88h, 0FFh, 1Bh, 0, 89h, 4Fh, 4Fh, 8Dh, 88h
                    db      0FFh, 16h, 0
; 17 |          O  ▄ █$█$█ ▌           .                OO    .
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 85h, 14h, 85h, 17h, 24h, 17h, 24h
                    db      17h, 0, 11h, 8Dh, 88h, 0FFh, 09h, 0, 2Eh, 0FFh, 0Fh, 0, 89h
                    db      4Fh, 4Fh, 8Dh, 88h, 0, 0, 2Eh, 0FFh, 15h, 0
; 18 |    ▜▖    O  ▜▌█▜█▛█▐▙                          OO
                    db      88h, 0, 81h, 0, 07h, 10h, 0FFh, 04h, 0, 4Fh, 84h, 85h, 07h
                    db      11h, 17h, 07h, 7Fh, 13h, 17h, 06h, 15h, 85h, 88h, 0FFh, 17h, 0
                    db      89h, 4Fh, 4Fh, 8Dh, 88h, 0FFh, 1Ah, 0
; 19 | .   ▜▙   O    ▜▖ ▗▛ ▌                        OO
                    db      88h, 2Eh, 0, 0, 81h, 07h, 15h, 0, 0, 0, 4Fh, 84h, 84h, 0
                    db      85h, 07h, 10h, 85h, 04h, 13h, 0, 11h, 8Dh, 88h, 0FFh, 15h, 0
                    db      89h, 4Fh, 4Fh, 8Dh, 88h, 0FFh, 1Ch, 0
; 20 |          O     ▝▀▘  ▌                      OO
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 84h, 0, 0, 85h, 02h, 03h, 01h, 0
                    db      0, 11h, 8Dh, 88h, 0FFh, 13h, 0, 89h, 4Fh, 4Fh, 8Dh, 88h, 0FFh
                    db      1Eh, 0
; 21 |          O    ▟█ █▙ ▌                    OO
                    db      88h, 0FFh, 09h, 0, 4Fh, 84h, 84h, 0, 81h, 16h, 17h, 0, 17h
                    db      15h, 0, 11h, 8Dh, 88h, 0FFh, 11h, 0, 89h, 4Fh, 4Fh, 8Dh, 88h
                    db      0FFh, 23h, 0
; 22 |    OOOOOO OOOOOOOOОOOOOOOOOOOOOOOOOOOOOOO
                    db      8Ch, 0FFh, 06h, 4Fh, 8Ch, 0FFh, 08h, 4Fh, 6Fh, 0FFh, 16h, 4Fh
                    db      8Ch, 88h, 0FFh, 22h, 0
; 23 |          О                                        OOOOOOOOOOOO
                    db      88h, 0FFh, 09h, 0, 6Fh, 84h, 88h, 0FFh, 25h, 0, 8Dh, 0FFh, 0Ch
                    db      4Fh, 0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 6: ОПАСНОЕ МЕСТО ---
                    org     3300h
room_6:             db      6
                    db      'opasnoe mesto ', 0, 0, 0, 0FEh, 0FFh  ; ОПАСНОЕ МЕСТО
;  0 |                                  ██▞▞▞▞▞▞▞▞)
                    db      88h, 0FFh, 20h, 0, 8Dh, 7Fh, 7Fh, 0FFh, 08h, 12h, 29h, 81h
                    db      0FFh, 20h, 0
;  1 |                                                   ▄
                    db      88h, 0FFh, 31h, 0, 84h, 14h, 0, 88h, 0FFh, 18h, 0
;  2 |    ▜▖                 .                 .        ▟█▟▙
                    db      88h, 0, 0, 81h, 07h, 10h, 0FFh, 11h, 0, 2Eh, 0FFh, 11h, 0, 2Eh
                    db      0FFh, 07h, 0, 84h, 16h, 17h, 16h, 15h, 0, 88h, 0FFh, 16h, 0
;  3 |     ▜█                                           ▝▛██▌  .
                    db      88h, 0, 0, 0, 81h, 07h, 17h, 0FFh, 2Ah, 0, 84h, 02h, 13h, 17h
                    db      17h, 11h, 0, 88h, 2Eh, 0FFh, 14h, 0
;  4 |      ▜                                          ▗▛ ▘▛
                    db      88h, 0FFh, 04h, 0, 81h, 07h, 0FFh, 2Ah, 0, 04h, 13h, 84h, 01h
                    db      13h, 0, 88h, 0FFh, 16h, 0
;  5 |                                                ▗█▄
                    db      88h, 0FFh, 2Fh, 0, 04h, 17h, 14h, 0, 88h, 0FFh, 19h, 0
;  6 |         ▀       .                              ▛         .
                    db      88h, 0FFh, 08h, 0, 03h, 0FFh, 07h, 0, 2Eh, 0FFh, 1Eh, 0, 13h
                    db      81h, 88h, 0FFh, 07h, 0, 2Eh, 0FFh, 13h, 0
;  7 |        ▛                                          .
                    db      88h, 0FFh, 07h, 0, 13h, 81h, 0FFh, 29h, 0, 2Eh, 0FFh, 1Ah, 0
;  8 |        ▀▄               .
                    db      88h, 0FFh, 07h, 0, 03h, 14h, 0FFh, 0Fh, 0, 2Eh, 0FFh, 34h, 0
;  9 |
                    db      88h, 0FFh, 4Dh, 0
; 10 |
                    db      88h, 0FFh, 4Eh, 0
; 11 |
                    db      85h, 0FFh, 10h, 0, 85h, 88h, 0FFh, 15h, 0, 85h, 0FFh, 25h, 0
; 12 |                 ▛▀▜▀▀▌
                    db      85h, 0FFh, 04h, 0, 85h, 0FFh, 04h, 0, 85h, 0FFh, 05h, 0, 13h
                    db      03h, 07h, 03h, 03h, 11h, 85h, 88h, 0FFh, 10h, 0, 85h, 0FFh
                    db      04h, 0, 85h, 0FFh, 20h, 0
; 13 |                 ▌▗▘▚ ▛▀▜▀▀▌  .
                    db      85h, 0, 0, 0, 85h, 0, 0, 0, 85h, 85h, 0FFh, 06h, 0, 11h
                    db      04h, 01h, 05h, 0, 13h, 03h, 07h, 03h, 03h, 11h, 85h, 88h, 2Eh
                    db      0FFh, 0Ah, 0, 85h, 0, 0, 85h, 85h, 0, 0, 0, 85h, 85h, 0FFh
                    db      1Bh, 0
; 14 | O                ▘  ▚▌▗▘▚ ▌              @@@@@@@@@@
                    db      84h, 4Fh, 0FFh, 10h, 0, 01h, 85h, 0, 05h, 11h, 04h, 01h, 05h
                    db      0, 11h, 85h, 88h, 0FFh, 0Bh, 0, 84h, 0FFh, 0Ah, 40h, 0FFh, 1Ah
                    db      0
; 15 |           O     OOOOOO▘  ▚▌                          O
                    db      88h, 0FFh, 0Ah, 0, 4Fh, 88h, 0, 0, 0, 84h, 0FFh, 06h, 4Fh, 01h
                    db      85h, 0, 05h, 11h, 85h, 88h, 0FFh, 18h, 0, 4Fh, 0FFh, 17h, 0
; 16 |            О▗▄▄   O  O@@@@@            .          .  O
                    db      88h, 0FFh, 0Bh, 0, 6Fh, 04h, 14h, 14h, 0, 0, 0, 4Fh, 0, 84h
                    db      4Fh, 0FFh, 05h, 40h, 84h, 88h, 0FFh, 0Ah, 0, 2Eh, 0FFh, 0Ah, 0
                    db      2Eh, 0, 0, 4Fh, 0FFh, 17h, 0
; 17 | .           ▚▟▄▘ О                                   O
                    db      88h, 2Eh, 0FFh, 0Bh, 0, 05h, 16h, 14h, 01h, 0, 6Fh, 0FFh, 23h
                    db      0, 4Fh, 0FFh, 17h, 0
; 18 |              ▙▌ОО                                  ▗ O ▖
                    db      88h, 0FFh, 0Dh, 0, 15h, 11h, 6Fh, 6Fh, 0FFh, 22h, 0, 04h, 0
                    db      4Fh, 0, 10h, 0FFh, 15h, 0
; 19 |                                                    ▀▙O▟▀
                    db      88h, 0FFh, 33h, 0, 03h, 15h, 4Fh, 16h, 03h, 0FFh, 15h, 0
; 20 | ▀▀                               ▗▄▖                ▐█▘    .
                    db      85h, 03h, 03h, 0FFh, 1Dh, 0, 85h, 84h, 04h, 14h, 10h, 84h, 85h
                    db      0FFh, 0Ah, 0, 85h, 88h, 0, 0, 06h, 17h, 01h, 0FFh, 04h, 0, 2Eh
                    db      0FFh, 11h, 0
; 21 | ▚                                ▀█▀               ▗▛▝▙
                    db      85h, 05h, 85h, 0FFh, 04h, 0, 85h, 0FFh, 18h, 0, 85h, 84h, 0C3h
                    db      0D7h, 0C3h, 84h, 85h, 0FFh, 0Ah, 0, 85h, 88h, 0, 04h, 13h, 02h
                    db      15h, 0FFh, 16h, 0
; 22 |  ▚                                █                ▜  ▐▘
                    db      85h, 0, 05h, 0, 0, 85h, 85h, 0, 0, 0, 85h, 85h, 0FFh, 14h
                    db      0, 85h, 84h, 84h, 0D7h, 84h, 84h, 85h, 0FFh, 06h, 0, 85h, 85h
                    db      0, 0, 85h, 88h, 0, 07h, 0, 0, 06h, 01h, 0FFh, 15h, 0
; 23 | OO
                    db      84h, 4Fh, 4Fh, 0FFh, 2Eh, 0, 84h, 88h, 0FFh, 0BBh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0, 0, 0, 0, 85h
                    db      88h, 0, 07h, 0, 0, 06h, 01h, 0FFh
                    db      15h, 0, 88h, 0, 84h, 0FFh, 2Eh, 0
                    db      84h, 88h, 0FFh, 0Ah, 0, 4Fh, 4Fh, 0FFh
                    db      0AFh, 0, 0FEh

; --- Комната 7: ДОМИК В ЛЕСУ ---
                    org     3600h
room_7:             db      7
                    db      'domik w lesu     ', 0FEh, 0FFh  ; ДОМИК В ЛЕСУ
;  0 |                                               ▄
                    db      88h, 0FFh, 2Dh, 0, 81h, 14h, 0FFh, 1Eh, 0
;  1 |                                            .  ▝█      ▄
                    db      88h, 0FFh, 2Bh, 0, 2Eh, 0, 81h, 02h, 17h, 0FFh, 05h, 0, 84h
                    db      14h, 0, 88h, 0FFh, 14h, 0
;  2 |          .                                           ▟█▟▙
                    db      88h, 0FFh, 09h, 0, 2Eh, 0FFh, 2Ah, 0, 84h, 16h, 17h, 16h, 15h
                    db      0, 88h, 0FFh, 12h, 0
;  3 |                                                      ▝▛██▌
                    db      88h, 0FFh, 34h, 0, 84h, 02h, 13h, 17h, 17h, 11h, 0, 88h, 0FFh
                    db      11h, 0
;  4 |                         .       ▗▞▀▚▖  ▐█▛▌         ▗▛ ▘▛
                    db      88h, 0FFh, 18h, 0, 2Eh, 0FFh, 06h, 0, 81h, 04h, 12h, 03h, 05h
                    db      10h, 0, 0, 06h, 17h, 13h, 11h, 0FFh, 09h, 0, 04h, 13h, 84h
                    db      01h, 13h, 0, 88h, 0FFh, 12h, 0
;  5 |                               ▄▀▘XXX▝▀▄▐▛█▌        ▗█▄
                    db      88h, 0FFh, 1Dh, 0, 81h, 14h, 03h, 01h, 'XXX', 02h, 03h, 14h
                    db      06h, 13h, 17h, 11h, 0FFh, 08h, 0, 04h, 17h, 14h, 0, 88h, 0FFh
                    db      15h, 0
;  6 |                            ▗▄▀XX▛▀▀▀▜XX▀█▙▌        ▛
                    db      88h, 0FFh, 1Ah, 0, 81h, 04h, 14h, 03h, 58h, 58h, 13h, 03h, 03h
                    db      03h, 07h, 58h, 58h, 03h, 17h, 15h, 11h, 0FFh, 08h, 0, 13h, 81h
                    db      88h, 0FFh, 17h, 0
;  7 |                  .       ▗▞▘XXXX▌   ▐XXXX▝▚▖
                    db      88h, 0FFh, 11h, 0, 2Eh, 0FFh, 06h, 0, 81h, 04h, 12h, 01h, 0FFh
                    db      04h, 58h, 11h, 81h, 0, 0, 06h, 0FFh, 04h, 58h, 02h, 05h, 10h
                    db      0FFh, 21h, 0
;  8 |                         █OOOOOOO▀▀▀▀▀OOOOOOO█           .
                    db      88h, 0FFh, 16h, 0, 81h, 81h, 7Fh, 0FFh, 07h, 4Fh, 0FFh, 05h
                    db      03h, 0FFh, 07h, 4Fh, 7Fh, 0FFh, 0Bh, 0, 2Eh, 0FFh, 14h, 0
;  9 |       .                 О▛▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▜О
                    db      88h, 0FFh, 06h, 0, 2Eh, 0FFh, 0Fh, 0, 81h, 81h, 6Fh, 13h, 0FFh
                    db      11h, 03h, 07h, 6Fh, 0FFh, 20h, 0
; 10 |                         О▌Х▛▀▛▜ХХ▛▀▛▜ХХХХХХ▐О               .
                    db      88h, 0FFh, 16h, 0, 81h, 81h, 6Fh, 11h, 68h, 13h, 03h, 13h, 07h
                    db      68h, 68h, 13h, 03h, 13h, 07h, 0FFh, 06h, 68h, 06h, 6Fh, 0FFh
                    db      0Fh, 0, 2Eh, 0FFh, 10h, 0
; 11 |                         О▌Х▙▄▙▟ХХ▙▄▙▟ХХ▛▀▀▜▐О      0
                    db      88h, 0FFh, 16h, 0, 81h, 81h, 6Fh, 11h, 68h, 15h, 14h, 15h, 16h
                    db      68h, 68h, 15h, 14h, 15h, 16h, 68h, 68h, 13h, 03h, 03h, 07h
                    db      06h, 6Fh, 0FFh, 06h, 0, 30h, 8Dh, 88h, 0FFh, 17h, 0
; 12 |                         О▌Х▌ ▌▐ХХ▌ ▌▐ХХ▌  ▐▐О     O OOOO
                    db      88h, 0FFh, 16h, 0, 81h, 81h, 6Fh, 11h, 68h, 11h, 0, 11h, 06h
                    db      68h, 68h, 11h, 0, 11h, 06h, 68h, 68h, 11h, 0, 0, 06h, 06h, 6Fh
                    db      0FFh, 05h, 0, 4Fh, 8Dh, 0FFh, 04h, 4Fh, 8Dh, 88h, 0FFh, 13h, 0
; 13 |                .        О▌Х▙▄▙▟ХХ▙▄▙▟ХХ▌ (▐▐О      O
                    db      88h, 0FFh, 0Fh, 0, 2Eh, 0FFh, 06h, 0, 81h, 81h, 6Fh, 11h, 68h
                    db      15h, 14h, 15h, 16h, 68h, 68h, 15h, 14h, 15h, 16h, 68h, 68h
                    db      11h, 0, 28h, 06h, 06h, 6Fh, 0FFh, 06h, 0, 4Fh, 8Dh, 88h, 0FFh
                    db      17h, 0
; 14 |ОO                       О▌ХХХХХХХХХХХХХ▌  ▐▐О      O
                    db      6Fh, 4Fh, 0FFh, 15h, 0, 81h, 81h, 6Fh, 11h, 0FFh, 0Dh, 68h
                    db      11h, 0, 0, 06h, 06h, 6Fh, 0FFh, 06h, 0, 4Fh, 8Dh, 88h, 0FFh
                    db      07h, 0, 88h, 0FFh, 0Fh, 0
; 15 |  OO                     О▌ХХХХХХХХХХХХХ▙▄▄▟▐О      O
                    db      88h, 0, 4Fh, 4Fh, 0FFh, 13h, 0, 81h, 81h, 6Fh, 11h, 0FFh, 0Dh
                    db      68h, 15h, 14h, 14h, 16h, 06h, 6Fh, 0FFh, 06h, 0, 4Fh, 8Dh, 88h
                    db      0FFh, 17h, 0
; 16 |    OO               ОООOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0, 0, 0, 4Fh, 4Fh, 0FFh, 0Eh, 0, 84h, 'ooo', 0FFh, 1Dh
                    db      4Fh, 84h, 88h, 0FFh, 17h, 0
; 17 |      OO             О      .              O            .
                    db      88h, 0FFh, 05h, 0, 4Fh, 4Fh, 0FFh, 0Dh, 0, 6Fh, 8Dh, 88h, 0FFh
                    db      04h, 0, 2Eh, 0FFh, 0Eh, 0, 4Fh, 8Dh, 0FFh, 0Bh, 0, 2Eh, 0FFh
                    db      15h, 0
; 18 |        OO           О                 .   O  ▗▖
                    db      88h, 0FFh, 07h, 0, 4Fh, 4Fh, 0FFh, 0Bh, 0, 6Fh, 8Dh, 88h, 0FFh
                    db      0Fh, 0, 2Eh, 0, 0, 0, 4Fh, 8Dh, 81h, 04h, 10h, 0FFh, 1Eh, 0
; 19 |          ОО         О                     O   ▜▙
                    db      88h, 0FFh, 09h, 0, 6Fh, 6Fh, 0FFh, 09h, 0, 6Fh, 8Dh, 88h, 0FFh
                    db      13h, 0, 4Fh, 8Dh, 0, 81h, 07h, 15h, 0FFh, 1Dh, 0
; 20 |    .       ОО       О  ▝▛▀▜▀▀▛▀▜▀▀▛▀▜▀▀▛  O    ▜
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 07h, 0, 6Fh, 6Fh, 0FFh, 07h, 0, 6Fh
                    db      8Dh, 85h, 02h, 13h, 03h, 07h, 03h, 03h, 13h, 03h, 07h, 03h
                    db      03h, 13h, 03h, 07h, 03h, 03h, 13h, 85h, 88h, 4Fh, 8Dh, 0, 0
                    db      81h, 07h, 0FFh, 1Dh, 0
; 21 |              ОО     О   ▌▗▘▚ ▌▗▘▚ ▌▗▘▚ ▌  O
                    db      88h, 0FFh, 0Dh, 0, 6Fh, 6Fh, 0FFh, 05h, 0, 6Fh, 8Dh, 85h, 0
                    db      11h, 04h, 01h, 05h, 0, 11h, 04h, 01h, 05h, 0, 11h, 04h, 01h
                    db      05h, 0, 11h, 85h, 88h, 4Fh, 8Dh, 0FFh, 21h, 0
; 22 |                ОО   О   ▙▘  ▚▙▘  ▚▙▘  ▚▌  O
                    db      88h, 0FFh, 0Fh, 0, 6Fh, 6Fh, 0, 0, 0, 6Fh, 8Dh, 85h, 0, 15h
                    db      01h, 0, 0, 05h, 15h, 01h, 0, 0, 05h, 15h, 01h, 0, 0, 05h
                    db      11h, 85h, 88h, 4Fh, 8Dh, 0FFh, 21h, 0
; 23 |            .     OOOOOOOOOOOOOOOOOOOOOOOOOOOO@@@@@OOOOOO
                    db      88h, 0FFh, 0Bh, 0, 2Eh, 0FFh, 04h, 0, 84h, 0FFh, 1Ch, 4Fh
                    db      0FFh, 05h, 40h, 0FFh, 06h, 4Fh, 0FFh, 0B5h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 8: СМЕРТЕЛЬНАЯ ЗОНА ---
                    org     3900h
room_8:             db      8
                    db      'smertelxnaq zona', 0, 0FEh, 0FFh  ; СМЕРТЕЛЬНАЯ ЗОНА
;  0 |                                   ▗▀OOOOOOO▟OOOOOOOOOOOOOOOOO▝
                    db      88h, 0FFh, 21h, 0, 81h, 0C4h, 03h, 0FFh, 07h, 4Fh, 16h, 0FFh
                    db      11h, 4Fh, 02h, 0FFh, 0Fh, 0
;  1 |             .             ▝▜▖     ▐OOOOOO▄▞▌OOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 0Ch, 0, 85h, 02h, 07h, 10h, 0
                    db      88h, 0, 0, 81h, 0C6h, 0FFh, 06h, 4Fh, 14h, 12h, 11h, 0FFh, 11h
                    db      4Fh, 0FFh, 10h, 0
;  2 |                             █      ▜▗▄O▄▞OO▐OOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 19h, 0, 85h, 0, 0, 17h, 0, 88h, 0, 0, 0, 81h
                    db      07h, 04h, 14h, 4Fh, 14h, 12h, 4Fh, 4Fh, 06h, 0FFh, 11h, 4Fh
                    db      0FFh, 10h, 0
;  3 |       .                    ▗▛      ▐OO▀OOOO▝▖O▄OOOO▄▟▚▛▟▚OOOO
                    db      88h, 0FFh, 06h, 0, 2Eh, 0FFh, 12h, 0, 85h, 0, 04h, 13h, 0, 88h
                    db      0, 0, 0, 81h, 0C6h, 4Fh, 4Fh, 03h, 0FFh, 04h, 4Fh, 02h, 10h
                    db      4Fh, 14h, 0FFh, 04h, 4Fh, 14h, 16h, 05h, 13h, 16h, 05h, 0FFh
                    db      04h, 4Fh, 0FFh, 10h, 0
;  4 |                   .       ▝▀        ▌OOOOOOO▜▀O▀▚▞▀▘OOOOO▀▖OO
                    db      88h, 0FFh, 12h, 0, 2Eh, 0FFh, 06h, 0, 85h, 02h, 03h, 0, 0, 88h
                    db      0FFh, 04h, 0, 81h, 0D1h, 0FFh, 07h, 4Fh, 07h, 03h, 4Fh, 03h
                    db      05h, 12h, 03h, 01h, 0FFh, 05h, 4Fh, 03h, 10h, 4Fh, 4Fh, 0FFh
                    db      10h, 0
;  5 |                                     ▐OOOOOOO▗▘OOOOOOOOOOOO▀▖O
                    db      88h, 0FFh, 23h, 0, 81h, 0C6h, 0FFh, 07h, 4Fh, 04h, 01h, 0FFh
                    db      0Ch, 4Fh, 03h, 10h, 4Fh, 0FFh, 10h, 0
;  6 |                                 .   ▐OOOOOOO▐OOOOOOOOOOOOOO▀▀▄
                    db      88h, 0FFh, 20h, 0, 2Eh, 0, 0, 81h, 0C6h, 0FFh, 07h, 4Fh, 06h
                    db      0FFh, 0Eh, 4Fh, 03h, 03h, 14h, 0FFh, 0Fh, 0
;  7 |                                      ▀▌OOOOO▝▀▜▖OOOOOOOOOOOO▞
                    db      88h, 0FFh, 24h, 0, 81h, 0C3h, 11h, 0FFh, 05h, 4Fh, 02h, 03h
                    db      07h, 10h, 0FFh, 0Ch, 4Fh, 12h, 0FFh, 10h, 0
;  8 |                                       ▜████▛▀▀▘▝▄OOOOOOOOOO▞O
                    db      88h, 0FFh, 25h, 0, 81h, 0C7h, 0FFh, 04h, 17h, 13h, 0C3h, 03h
                    db      0C1h, 0C2h, 14h, 0FFh, 0Ah, 4Fh, 12h, 4Fh, 0FFh, 10h, 0
;  9 |                             .         ▝▀▀▀▀▘     ▀▀▀▀▀▚▞▀▖▞OO
                    db      88h, 0FFh, 1Ch, 0, 2Eh, 0FFh, 08h, 0, 84h, 0C2h, 0FFh, 04h
                    db      0C3h, 0C1h, 0, 81h, 0, 81h, 0C0h, 03h, 0C3h, 03h, 03h, 0C3h
                    db      05h, 0D2h, 03h, 0D0h, 12h, 4Fh, 4Fh, 0FFh, 10h, 0
; 10 |                                               █ SPACE █  ▐OOO
                    db      88h, 0FFh, 2Dh, 0, 87h, 7Fh, 0, 'SPACE', 0, 7Fh, 0, 81h, 0C6h
                    db      'OOO', 0FFh, 10h, 0
; 11 |                                                ▐▚   ▗▜█  ▐▙OO
                    db      88h, 0FFh, 2Eh, 0, 9Dh, 06h, 05h, 0, 0, 0, 04h, 07h, 7Fh, 0
                    db      81h, 0C6h, 15h, 4Fh, 4Fh, 0FFh, 10h, 0
; 12 |                                                ▐ ▚ ▗▘▐█   ▀▌O
                    db      88h, 0FFh, 2Eh, 0, 9Dh, 06h, 0, 05h, 0, 04h, 01h, 06h, 7Fh, 0
                    db      81h, 0, 03h, 11h, 4Fh, 0FFh, 10h, 0
; 13 |          @@%@@%      .                         ▐  ▚▘ ▐█   ▗▘O
                    db      88h, 0FFh, 09h, 0, '@@%@@%', 0FFh, 06h, 0, 2Eh, 0FFh, 18h, 0
                    db      9Dh, 06h, 0, 0, 05h, 01h, 0, 06h, 7Fh, 0, 81h, 0, 04h, 01h
                    db      4Fh, 0FFh, 10h, 0
; 14 |        @%@@$@%%@@,                             ▐ ▗▘▚ ▐█  ▟▘OO
                    db      88h, 0FFh, 07h, 0, '@%@@$@%%@@,', 0FFh, 1Ch, 0, 9Dh, 06h, 0
                    db      04h, 01h, 05h, 0, 06h, 7Fh, 0, 81h, 0D6h, 01h, 4Fh, 4Fh, 0FFh
                    db      10h, 0
; 15 |       @@@$@$@@@@@@@                            ▐▗▘  ▚▐█  ▚OOO
                    db      88h, 0FFh, 06h, 0, '@@@$@$', 0FFh, 07h, 40h, 0FFh, 1Bh, 0, 9Dh
                    db      06h, 04h, 01h, 0, 0, 05h, 06h, 7Fh, 0, 81h, 0C5h, 'OOO', 0FFh
                    db      10h, 0
; 16 |         $@@@$"@@@"                             ▟▙▄▄▄▄█▖  ▛OOO
                    db      88h, 0FFh, 08h, 0, '$@@@$"@@@"', 0FFh, 1Ch, 0, 9Dh, 16h, 15h
                    db      0FFh, 04h, 14h, 17h, 10h, 0, 81h, 0D3h, 'OOO', 0FFh, 10h, 0
; 17 |                        .              ▗▄▄▄▄▖  █▀▀▀▀▀▀▀█▗ ▘OOO
                    db      88h, 0FFh, 17h, 0, 2Eh, 0FFh, 0Dh, 0, 84h, 0C4h, 0FFh, 04h
                    db      0D4h, 0D0h, 0, 88h, 0D7h, 0FFh, 07h, 0C3h, 0D7h, 0C4h, 81h
                    db      0C1h, 'OOO', 0FFh, 10h, 0
; 18 |                                      ▗█████▙███▟▀▝▜▄  ▀▛OOOOO
                    db      88h, 0FFh, 22h, 0, 81h, 0, 0, 0C4h, 0FFh, 05h, 17h, 15h, 0D7h
                    db      0D7h, 17h, 16h, 03h, 02h, 0C7h, 0D4h, 0C0h, 0, 0C3h, 0D3h
                    db      0FFh, 05h, 4Fh, 0FFh, 10h, 0
; 19 |                                    ▄▀▘OO▝▘O▀███▛OOO▝▌▗█▘OOOOO
                    db      88h, 0FFh, 22h, 0, 81h, 0D4h, 0C3h, 01h, 4Fh, 4Fh, 02h, 01h
                    db      4Fh, 03h, 17h, 17h, 17h, 13h, 'OOO', 02h, 0D1h, 0C4h, 17h, 01h
                    db      0FFh, 05h, 4Fh, 0FFh, 10h, 0
; 20 |                      . $@@%      ▗▀▘OOOOOOOOO▜█▀OOOO▀▀▐OOOOOO
                    db      88h, 0FFh, 15h, 0, 2Eh, 0, '$@@%', 0FFh, 05h, 0, 81h, 0C4h
                    db      0C3h, 0C1h, 0FFh, 09h, 4Fh, 07h, 17h, 03h, 0FFh, 04h, 4Fh, 03h
                    db      03h, 06h, 0FFh, 06h, 4Fh, 0FFh, 10h, 0
; 21 |             .      $,@@$@%%@@    ▐OOOOOOOOOOOOOOOOOOOO▝▀▌OOOO
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 06h, 0, '$,@@$@%%@@', 0, 0, 0
                    db      81h, 0C6h, 0FFh, 14h, 4Fh, 02h, 03h, 11h, 0FFh, 04h, 4Fh, 0FFh
                    db      10h, 0
; 22 |    .              $@@$@$@@@@@@    ▜▙OOOOOOOOOOOOOOOOOOOO▝▄▖OO
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 0Eh, 0, '$@@$@$', 0FFh, 06h, 40h, 0
                    db      0, 81h, 0, 07h, 0D5h, 0FFh, 14h, 4Fh, 02h, 14h, 10h, 4Fh, 4Fh
                    db      0FFh, 10h, 0
; 23 |                    "$"$&$$""       ▐OOOOOOOOOOOOOOOOOOOOOO▜OO
                    db      88h, 0FFh, 13h, 0, '"$"$&$$""', 0FFh, 06h, 0, 81h, 0C6h, 0FFh
                    db      16h, 4Fh, 07h, 4Fh, 4Fh, 0FFh, 0B0h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 10h, 0, 88h, 0FFh, 1Ah, 0
                    db      2Eh, 0FFh, 07h, 0, 81h, 0C6h, 0FFh, 16h
                    db      4Fh, 07h, 4Fh, 4Fh, 0FFh, 0B0h, 0, 0FEh
                    db      0, 0, 8Ch
