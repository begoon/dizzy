;=============================================================================
; Комнаты 13-16, 0100-0CFF. Нижний ряд карты.
;
; Формат: номер, имя (18 байтов до 0FEh, выравнивание 0FFh), картинка.
; Картинка упакована (см. unpack в lib.asm) и ложится на теневой экран со строки
; 10, столбца 8. Комментарий над байтами показывает строку, которая в них
; начинается. Коды от 0C0h - препятствия, 80h-8Fh - цвет.
;=============================================================================

; --- Комната 13: ПЯТНИЦА 13 ---
                    org     0100h
room_13:            db      13
                    db      '   pqtnica 13    ', 0FEh, 0FFh  ; ПЯТНИЦА 13
;  0 |
                    db      88h, 0FFh, 4Dh, 0
;  1 |                                  .
                    db      88h, 0FFh, 21h, 0, 2Eh, 0FFh, 2Bh, 0
;  2 |          ▗▟▘    .
                    db      88h, 0FFh, 09h, 0, 04h, 16h, 01h, 81h, 88h, 0, 0, 2Eh, 0FFh
                    db      3Ch, 0
;  3 |         ▟▛▘                                             .
                    db      88h, 0FFh, 08h, 0, 16h, 13h, 01h, 81h, 88h, 0FFh, 2Bh, 0, 2Eh
                    db      0FFh, 14h, 0
;  4 |         ▛
                    db      88h, 0FFh, 08h, 0, 13h, 81h, 88h, 0FFh, 42h, 0
;  5 |
                    db      88h, 0FFh, 4Dh, 0
;  6 | ▝▖                    .
                    db      81h, 0C2h, 10h, 0FFh, 14h, 0, 2Eh, 0FFh, 36h, 0
;  7 | O▌
                    db      81h, 4Fh, 0D1h, 0FFh, 4Bh, 0
;  8 | O▝▖                           .            ▟▄▄▄▄▄▄▄▄▄▟▖
                    db      81h, 4Fh, 02h, 0D0h, 0FFh, 1Bh, 0, 2Eh, 0FFh, 0Ch, 0, 16h
                    db      0FFh, 09h, 14h, 16h, 10h, 0FFh, 16h, 0
;  9 | OO█                                        ▐  ▗  ▄▄  ▐
                    db      81h, 4Fh, 4Fh, 0D7h, 0FFh, 28h, 0, 06h, 8Ah, 8Ah, 04h, 8Ah
                    db      8Ah, 14h, 14h, 8Ah, 88h, 06h, 0FFh, 17h, 0
; 10 | OOO▙                                       ▐ ▗▜ ▝ ▗▘ ▐
                    db      81h, 'OOO', 0D5h, 0FFh, 27h, 0, 06h, 8Ah, 04h, 07h, 8Ah, 02h
                    db      0, 04h, 01h, 88h, 06h, 0FFh, 17h, 0
; 11 | OOOO▙▄▖      .                       .     ▐ ▘▐   ▀▖ ▐
                    db      81h, 0FFh, 04h, 4Fh, 0D5h, 14h, 10h, 0FFh, 06h, 0, 2Eh, 0FFh
                    db      17h, 0, 2Eh, 0FFh, 05h, 0, 06h, 8Ah, 01h, 06h, 8Ah, 8Ah, 8Ah
                    db      03h, 10h, 88h, 06h, 0FFh, 17h, 0
; 12 | OOOOOO▀██▄                                 ▐  ▐ ▝▄▄▘ ▐
                    db      81h, 0FFh, 06h, 4Fh, 0C3h, 0D7h, 17h, 0D4h, 81h, 88h, 0FFh
                    db      1Fh, 0, 06h, 8Ah, 8Ah, 06h, 8Ah, 02h, 14h, 14h, 01h, 88h, 06h
                    db      0FFh, 17h, 0
; 13 | ▀▚OOOOOOO█▖                                ▟▄▄▄▄▄▄▄▄▄▟▖ .
                    db      81h, 03h, 05h, 0FFh, 07h, 4Fh, 0D7h, 10h, 81h, 88h, 0FFh, 1Eh
                    db      0, 16h, 0FFh, 09h, 14h, 16h, 10h, 0, 2Eh, 0FFh, 14h, 0
; 14 | OO▚OOOOOO▐▌       .                        ▝   ▝▜▀   ▝
                    db      81h, 4Fh, 4Fh, 05h, 0FFh, 06h, 4Fh, 0C6h, 11h, 81h, 88h, 0FFh
                    db      05h, 0, 2Eh, 0FFh, 18h, 0, 02h, 0, 0, 8Dh, 02h, 07h, 03h, 8Dh
                    db      88h, 0, 02h, 0FFh, 17h, 0
; 15 | OO▝▚OOOO▗▜█                                     ▐
                    db      81h, 4Fh, 4Fh, 02h, 05h, 0FFh, 04h, 4Fh, 04h, 0C7h, 17h, 81h
                    db      88h, 0FFh, 22h, 0, 8Dh, 06h, 8Dh, 88h, 0FFh, 1Ah, 0
; 16 | OOOO▚O▗▄▘O█                                     ▐
                    db      81h, 0FFh, 04h, 4Fh, 05h, 4Fh, 04h, 14h, 01h, 4Fh, 0D7h, 81h
                    db      88h, 0FFh, 22h, 0, 8Dh, 06h, 8Dh, 88h, 0FFh, 1Ah, 0
; 17 | OOOOO▛▘OOOO▌                                    ▐
                    db      81h, 0FFh, 05h, 4Fh, 13h, 01h, 0FFh, 04h, 4Fh, 11h, 81h, 88h
                    db      0FFh, 21h, 0, 8Dh, 06h, 8Dh, 88h, 0FFh, 1Ah, 0
; 18 | OOOOO▌OOOO▟▌                        ▞▖          ▐
                    db      81h, 0FFh, 05h, 4Fh, 11h, 0FFh, 04h, 4Fh, 0D6h, 11h, 81h, 88h
                    db      0FFh, 14h, 0, 84h, 0, 12h, 10h, 84h, 88h, 0FFh, 07h, 0, 8Dh
                    db      06h, 8Dh, 88h, 0FFh, 1Ah, 0
; 19 | OOOOO▌OOO▟▀▌                     ▞▚▐▖           ▟▖        ▞
                    db      81h, 0FFh, 05h, 4Fh, 11h, 'OOO', 16h, 0C3h, 11h, 81h, 88h
                    db      0FFh, 12h, 0, 84h, 12h, 05h, 06h, 10h, 84h, 88h, 0FFh, 08h, 0
                    db      8Dh, 16h, 10h, 8Dh, 88h, 0FFh, 04h, 0, 84h, 0, 12h, 0, 84h
                    db      88h, 0FFh, 0Fh, 0
; 20 | OOOOO▌OOO▛O▜▚▖    ▄▟█▄ ▗▄█▀█▙▖     ▜▝      ▟█▙ ▟██▖    ▞▚▐▖
                    db      81h, 0FFh, 05h, 4Fh, 11h, 'OOO', 13h, 4Fh, 0C7h, 0C5h, 10h
                    db      0FFh, 04h, 0, 14h, 0D6h, 0D7h, 0D4h, 0, 0C4h, 0D4h, 17h, 0C3h
                    db      0D7h, 0D5h, 10h, 0, 0, 84h, 0, 0, 07h, 02h, 84h, 81h, 0FFh
                    db      04h, 0, 0D6h, 0D7h, 0D5h, 0, 0D6h, 17h, 17h, 10h, 0, 0, 81h
                    db      84h, 12h, 05h, 06h, 10h, 84h, 88h, 0FFh, 10h, 0
; 21 | OOOO▞OOO▄▘OOO▝▀▄█▛OOO▜██▛OOOO▝▀▀▚▄███▀▜█▚▄█▘OO▀&&&█▄     ▜▝
                    db      81h, 0FFh, 04h, 4Fh, 12h, 'OOO', 14h, 01h, 'OOO', 0C2h, 0C3h
                    db      0D4h, 17h, 0D3h, 'OOO', 07h, 0D7h, 17h, 13h, 0FFh, 04h, 4Fh
                    db      0C2h, 0C3h, 0C3h, 0C5h, 0D4h, 0D7h, 0D7h, 0D7h, 03h, 0C7h
                    db      0D7h, 0C5h, 0D4h, 0D7h, 01h, 4Fh, 4Fh, 03h, '&&&', 0D7h, 0D4h
                    db      0, 81h, 84h, 84h, 84h, 07h, 02h, 84h, 81h, 0FFh, 10h, 0
; 22 | OOO▞OOO▐OOOOOOOOOOOOOO&&&&&&&&OOOOOOOOOOOOOO&&&&%%%▜█▙▟▀▞▀▜▖
                    db      81h, 'OOO', 12h, 'OOO', 06h, 0FFh, 0Eh, 4Fh, 0FFh, 08h, 26h
                    db      0FFh, 0Eh, 4Fh, 0FFh, 04h, '&%%%', 0C7h, 0D7h, 0D5h, 0D6h
                    db      0C3h, 0D2h, 0C3h, 0C7h, 10h, 0FFh, 11h, 0
; 23 | OO▐OOOO▟OOOOOOO&&&&&O&OO&&OOOOOO&&OOO&&&&OOOOOOO&&OOO&OOOOO▀
                    db      81h, 4Fh, 4Fh, 06h, 0FFh, 04h, 4Fh, 16h, 0FFh, 07h, 4Fh, 0FFh
                    db      05h, '&O&OO&&', 0FFh, 06h, 'O&&OOO', 0FFh, 04h, 26h, 0FFh, 07h
                    db      'O&&OOO&', 0FFh, 05h, 4Fh, 0C3h, 0FFh, 0B1h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      4Fh, 03h, 0FFh, 0B1h, 0, 0FEh, 0, 0
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      06h, 4Fh, 26h, 26h, 4Fh, 4Fh, 4Fh, 0FFh
                    db      04h, 26h, 0FFh, 07h, 4Fh, 0FFh, 06h, 26h
                    db      0FFh, 05h, 4Fh, 03h, 0FFh, 0B1h, 0, 0FEh

; --- Комната 14: САМОЕ НАЧАЛО ---
                    org     0400h
room_14:            db      14
                    db      ' samoe na~alo    ', 0FEh, 0FFh  ; САМОЕ НАЧАЛО
;  0 |
                    db      88h, 0, 0, 0, 81h, 0FFh, 49h, 0
;  1 |
                    db      88h, 0FFh, 4Dh, 0
;  2 |                                   .                   .
                    db      88h, 0FFh, 22h, 0, 2Eh, 0FFh, 13h, 0, 2Eh, 0FFh, 16h, 0
;  3 |           ▟▘       .                     ▗▖
                    db      88h, 0FFh, 0Ah, 0, 16h, 01h, 81h, 88h, 0FFh, 05h, 0, 2Eh, 0FFh
                    db      14h, 0, 81h, 04h, 10h, 0FFh, 22h, 0
;  4 |          ▟▙                               ▜█
                    db      88h, 0FFh, 09h, 0, 16h, 15h, 81h, 88h, 0FFh, 1Ch, 0, 81h, 07h
                    db      17h, 0FFh, 21h, 0
;  5 |         █▘                                 ▜
                    db      81h, 0FFh, 08h, 0, 17h, 01h, 81h, 88h, 0FFh, 1Eh, 0, 81h, 07h
                    db      0FFh, 21h, 0
;  6 |     ▖   ▘
                    db      81h, 81h, 0, 0, 0, 10h, 0, 0, 0, 01h, 81h, 88h, 0FFh, 42h
                    db      0
;  7 |     ▜▙                       .
                    db      81h, 81h, 0, 0, 0, 07h, 15h, 0FFh, 17h, 0, 2Eh, 0FFh, 2Fh, 0
;  8 |      ▜
                    db      88h, 0FFh, 04h, 0, 81h, 07h, 0FFh, 47h, 0
;  9 |                                                    OOO
                    db      88h, 0FFh, 32h, 0, 8Dh, 'OOO', 8Dh, 88h, 0FFh, 17h, 0
; 10 |                                                     O
                    db      85h, 0FFh, 11h, 0, 88h, 0FFh, 1Fh, 0, 8Dh, 4Fh, 8Dh, 88h, 0FFh
                    db      18h, 0
; 11 |                                                     O
                    db      85h, 0FFh, 10h, 0, 85h, 88h, 0FFh, 1Fh, 0, 8Dh, 4Fh, 8Dh, 88h
                    db      0FFh, 18h, 0
; 12 |                                                     O
                    db      85h, 0, 0, 85h, 85h, 0, 0, 0, 85h, 85h, 0FFh, 07h, 0, 85h
                    db      88h, 0FFh, 1Fh, 0, 8Dh, 4Fh, 8Dh, 88h, 0FFh, 16h, 0
; 13 |   OOOOOOOOOOOOOOOOOO              OOOOOOOOOOOOOOOOOOO
                    db      88h, 0, 84h, 0FFh, 12h, 4Fh, 84h, 88h, 0FFh, 0Bh, 0, 84h, 0FFh
                    db      13h, 4Fh, 84h, 88h, 0FFh, 16h, 0
; 14 |                           .                       ▗
                    db      88h, 0FFh, 1Ah, 0, 2Eh, 0FFh, 16h, 0, 84h, 04h, 84h, 88h, 0FFh
                    db      18h, 0
; 15 |                                                  ▟█▟
                    db      88h, 0FFh, 30h, 0, 84h, 16h, 17h, 16h, 84h, 88h, 0FFh, 17h, 0
; 16 |   .                                              ▟▜▜▘
                    db      88h, 0, 0, 2Eh, 0FFh, 2Dh, 0, 84h, 16h, 07h, 07h, 01h, 84h
                    db      88h, 0FFh, 16h, 0
; 17 |                                               █▄▛▘       .
                    db      88h, 0FFh, 2Eh, 0, 17h, 14h, 13h, 01h, 81h, 88h, 0FFh, 05h, 0
                    db      2Eh, 0FFh, 13h, 0
; 18 |               .                               ▜▘
                    db      88h, 0FFh, 0Eh, 0, 2Eh, 0FFh, 1Fh, 0, 07h, 01h, 81h, 88h, 0FFh
                    db      1Bh, 0
; 19 |
                    db      88h, 0FFh, 4Dh, 0
; 20 |
                    db      88h, 0FFh, 4Dh, 0
; 21 |       ▟▙                                     ▗▙
                    db      88h, 0FFh, 06h, 0, 16h, 15h, 0FFh, 25h, 0, 04h, 15h, 0FFh, 1Eh
                    db      0
; 22 | ▗▄▄ ▄█&&██▖     ▄▄▖    ▄  ▗▄▄▄▄   ▗▖     ▗▟█▙█▀█▖ ▗▄▄▄▀▀▚  ▄▄▙
                    db      81h, 0C4h, 0D4h, 14h, 0C0h, 14h, 0D7h, 26h, 26h, 0D7h, 0D7h
                    db      10h, 0FFh, 05h, 0, 14h, 0D4h, 0D0h, 0FFh, 04h, 0, 14h, 0, 0
                    db      0C4h, 14h, 0D4h, 14h, 0D4h, 0, 0, 0, 04h, 0D0h, 0FFh, 05h, 0
                    db      04h, 16h, 0D7h, 0D5h, 17h, 0C3h, 0D7h, 10h, 0C0h, 0C4h, 14h
                    db      0D4h, 14h, 0C3h, 0C3h, 0C5h, 0, 0C0h, 14h, 14h, 0D5h, 0FFh
                    db      0Fh, 0
; 23 | ▀▀▜▛▛&&&&▀█▙▄▄▄▞&&&▀▄▞▀ ▚▀▘&&&&▀▚▄▘&▀▄▄▟█▛%%%%%%▀▀▀&&&&&&▀▀
                    db      81h, 03h, 03h, 07h, 13h, 13h, 0FFh, 04h, 26h, 03h, 0D7h, 15h
                    db      0D4h, 0D4h, 0D4h, 12h, 0E6h, 26h, 26h, 0C3h, 0D4h, 12h, 0C3h
                    db      0, 0C5h, 03h, 01h, 0FFh, 04h, 26h, 0C3h, 0C5h, 14h, 01h, 26h
                    db      0C3h, 14h, 0D4h, 0D6h, 17h, 0D3h, 0FFh, 06h, 25h, 03h, 03h
                    db      03h, 0FFh, 06h, 26h, 03h, 0C3h, 0, 0C0h, 0FFh, 0B0h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 15: ВРАТА АДА ---
                    org     0700h
room_15:            db      15
                    db      '   wrata ada     ', 0FEh, 0FFh  ; ВРАТА АДА
;  0 |
                    db      88h, 0FFh, 4Dh, 0
;  1 |                                  .
                    db      88h, 0FFh, 21h, 0, 2Eh, 0FFh, 2Bh, 0
;  2 |                        .                   ██▖
                    db      88h, 0FFh, 17h, 0, 2Eh, 0FFh, 13h, 0, 17h, 17h, 10h, 0FFh, 1Fh
                    db      0
;  3 |                                            О ▜
                    db      88h, 0FFh, 2Ah, 0, 85h, 6Fh, 0, 07h, 0FFh, 1Fh, 0
;  4 |                            ▖               О  ▜█
                    db      88h, 0FFh, 1Bh, 0, 10h, 0FFh, 0Eh, 0, 85h, 6Fh, 0, 81h, 07h
                    db      17h, 0FFh, 1Dh, 0
;  5 |                           ▞▝▖              О   ▝
                    db      88h, 0FFh, 1Ah, 0, 12h, 02h, 10h, 0FFh, 0Dh, 0, 85h, 6Fh, 0, 0
                    db      81h, 02h, 0FFh, 1Dh, 0
;  6 |  .           .        ▝▀▀▛▀▀▀▛▀▀           О
                    db      88h, 0, 2Eh, 0FFh, 0Bh, 0, 2Eh, 0FFh, 08h, 0, 02h, 03h, 03h
                    db      13h, 03h, 03h, 03h, 13h, 03h, 03h, 0FFh, 0Ah, 0, 85h, 6Fh
                    db      0FFh, 21h, 0
;  7 |                         ▞   .▝▖            ▐
                    db      88h, 0FFh, 18h, 0, 12h, 0, 0, 0, 2Eh, 02h, 10h, 0FFh, 0Bh, 0
                    db      85h, 06h, 0FFh, 21h, 0
;  8 |                  ██▙▄▄▄▟▄▄▄▄▄▄▟▄▄▄▄▟██    ▝▜▀         ▄    .
                    db      88h, 0FFh, 11h, 0, 17h, 17h, 15h, 14h, 14h, 14h, 16h, 0FFh
                    db      06h, 14h, 16h, 0FFh, 04h, 14h, 16h, 17h, 17h, 0, 0, 0, 85h
                    db      02h, 07h, 03h, 0FFh, 08h, 0, 84h, 14h, 0, 88h, 0, 0, 2Eh, 0FFh
                    db      11h, 0
;  9 |               ▄  ▝▛                 ▜▘  ▄  ▝         ▟█▟▙
                    db      88h, 0FFh, 0Dh, 0, 88h, 14h, 88h, 88h, 02h, 13h, 0FFh, 11h, 0
                    db      07h, 01h, 0, 0, 14h, 0, 85h, 02h, 0FFh, 08h, 0, 84h, 16h, 17h
                    db      16h, 15h, 0, 88h, 0FFh, 12h, 0
; 10 |              ▝█▀▀▀▌    ВРАТА АДА    ▐▀▀▀█▘           ▝▛██▌
                    db      88h, 0FFh, 0Ch, 0, 88h, 02h, 17h, 03h, 03h, 03h, 11h, 0, 0, 0
                    db      85h, 'wrata', 0, 'ada', 0, 0, 0, 88h, 06h, 03h, 03h, 03h, 17h
                    db      01h, 0FFh, 0Ah, 0, 84h, 02h, 13h, 17h, 17h, 11h, 84h, 88h
                    db      0FFh, 11h, 0
; 11 |               О   ▌                 ▐   О           ▗▛ ▘▛
                    db      88h, 0FFh, 0Dh, 0, 88h, 6Fh, 88h, 88h, 88h, 11h, 0FFh, 11h, 0
                    db      06h, 0, 0, 0, 6Fh, 0FFh, 0Bh, 0, 04h, 13h, 84h, 01h, 13h, 0
                    db      88h, 0FFh, 12h, 0
; 12 |               О  ▝█▛▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▜█▘  О          ▗█▄
                    db      88h, 0FFh, 0Eh, 0, 6Fh, 0, 0, 02h, 17h, 13h, 0FFh, 0Fh, 03h
                    db      07h, 17h, 01h, 0, 0, 6Fh, 0FFh, 0Ah, 0, 04h, 17h, 14h, 0, 88h
                    db      0FFh, 15h, 0
; 13 |           .   О   █     .           █   О          ▛
                    db      88h, 0FFh, 0Ah, 0, 2Eh, 0, 0, 0, 6Fh, 0, 0, 0, 17h, 0FFh
                    db      05h, 0, 2Eh, 0FFh, 0Bh, 0, 17h, 0, 0, 0, 6Fh, 0FFh, 0Ah, 0
                    db      13h, 81h, 88h, 0FFh, 17h, 0
; 14 |               О   █▗          .    ▖█   О
                    db      88h, 0FFh, 0Eh, 0, 6Fh, 0, 0, 0, 17h, 04h, 0FFh, 0Ah, 0, 2Eh
                    db      0FFh, 04h, 0, 10h, 17h, 0, 0, 0, 6Fh, 0FFh, 24h, 0
; 15 |               ▌   █▘▘             ▝▝█   ▐               .
                    db      88h, 0FFh, 0Eh, 0, 11h, 0, 0, 0, 17h, 01h, 01h, 0FFh, 0Dh, 0
                    db      02h, 02h, 17h, 0, 0, 0, 06h, 0FFh, 0Fh, 0, 2Eh, 0FFh, 14h, 0
; 16 |              ▀▛▘  █                 █  ▝▜▀
                    db      88h, 0FFh, 0Dh, 0, 03h, 13h, 01h, 0, 0, 17h, 0FFh, 11h, 0, 17h
                    db      0, 0, 02h, 07h, 03h, 0FFh, 23h, 0
; 17 |               ▘   █                 █   ▝
                    db      88h, 0FFh, 0Eh, 0, 01h, 0, 0, 0, 17h, 0FFh, 11h, 0, 17h, 0
                    db      0, 0, 02h, 0FFh, 24h, 0
; 18 |                   █                 █     .
                    db      88h, 0FFh, 12h, 0, 17h, 0FFh, 11h, 0, 17h, 0FFh, 05h, 0, 2Eh
                    db      0FFh, 22h, 0
; 19 |      .            █  .              █
                    db      88h, 0FFh, 05h, 0, 2Eh, 0FFh, 0Ch, 0, 17h, 0, 0, 2Eh, 0FFh
                    db      0Eh, 0, 17h, 0FFh, 28h, 0
; 20 |                   █                 █         ▗██▄▟▙
                    db      88h, 0FFh, 12h, 0, 17h, 0FFh, 11h, 0, 17h, 0FFh, 08h, 0, 81h
                    db      04h, 17h, 17h, 14h, 16h, 15h, 81h, 88h, 0FFh, 17h, 0
; 21 |  ▗▗         ▗▟█▄▞██▄              ▗▟█▛▄     ▄▟█▀▝▘&██▄▄
                    db      81h, 0, 04h, 04h, 0FFh, 09h, 0, 04h, 0D6h, 0D7h, 0D4h, 12h
                    db      0D7h, 0D7h, 0D4h, 81h, 88h, 0FFh, 0Bh, 0, 81h, 0C4h, 0D6h
                    db      0D7h, 0D3h, 0D4h, 0FFh, 05h, 0, 0D4h, 0D6h, 0D7h, 0C3h, 02h
                    db      0C1h, 26h, 0D7h, 0D7h, 0D4h, 14h, 0FFh, 16h, 0
; 22 | ▀▜█▛▚▖    ▗▄▙&&&▜▛&▀▙            ▗█&▀▛&▜▙▄▄█▛▘&&%%%&&& ▙▄▟█▛█▙
                    db      81h, 0C3h, 07h, 0D7h, 0D3h, 0C5h, 10h, 0FFh, 04h, 0, 04h, 0D4h
                    db      0D5h, '&&&', 07h, 13h, 26h, 03h, 0D5h, 0, 88h, 0FFh, 09h, 0
                    db      81h, 0C4h, 17h, 26h, 03h, 13h, 26h, 0C7h, 0D5h, 0D4h, 0D4h
                    db      0D7h, 13h, 01h, '&&%%%&&&', 0C0h, 0D5h, 0D4h, 16h, 0D7h, 0D3h
                    db      0D7h, 0D5h, 0FFh, 0Fh, 0
; 23 | &&%%&▐▄▛▄█▛&&&&%%%&&@▌     .     ▐▛&&%&&6666&&&&%%%&&%%&▝▘&&&O
                    db      81h, '&&%%&', 0C6h, 0D4h, 0D3h, 0D4h, 0D7h, 0D3h, 0FFh, 04h
                    db      '&%%%&&@', 0D1h, 81h, 0, 88h, 0, 0, 2Eh, 0FFh, 04h, 0, 81h
                    db      0C6h, 13h, '&&%&&', 0FFh, 04h, 36h, 0FFh, 04h, '&%%%&&%%&'
                    db      02h, 01h, '&&&O', 0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 16: ТАЙНЫЙ ГРОТ ---
                    org     0A00h
room_16:            db      16
                    db      '  tajnyj grot    ', 0FEh, 0FFh  ; ТАЙНЫЙ ГРОТ
;  0 |                                 ▝█OOOOOOOOOOOOOOOOOOOOO▐OOOOOO
                    db      88h, 0FFh, 1Eh, 0, 0C0h, 81h, 0C2h, 0D7h, 0FFh, 15h, 4Fh, 06h
                    db      0FFh, 06h, 4Fh, 0FFh, 0Fh, 0
;  1 |              .                    ▀▙OOOOO▄▞▌OOOOOOOOOOO▞OOOOOO
                    db      88h, 0FFh, 0Dh, 0, 2Eh, 0FFh, 13h, 0, 81h, 0C3h, 0D5h, 0FFh
                    db      05h, 4Fh, 14h, 12h, 11h, 0FFh, 0Bh, 4Fh, 12h, 0FFh, 06h, 4Fh
                    db      0FFh, 0Fh, 0
;  2 |                         @@@@        ▜OO▄▞OO▐OOOOOOOOO▐▀OOOOOOO
                    db      88h, 0FFh, 18h, 0, 0FFh, 04h, 40h, 0FFh, 07h, 0, 81h, 0C7h
                    db      4Fh, 4Fh, 14h, 12h, 4Fh, 4Fh, 06h, 0FFh, 09h, 4Fh, 06h, 03h
                    db      0FFh, 07h, 4Fh, 0FFh, 0Fh, 0
;  3 |                       %@@$@%%@@,    ▐▟▀OOOO▝▖O▄OOOO▄▟▜▛▟▚OOOOO
                    db      88h, 0FFh, 16h, 0, '%@@$@%%@@,', 0, 0, 81h, 0, 06h, 0D6h, 03h
                    db      0FFh, 04h, 4Fh, 02h, 10h, 4Fh, 14h, 0FFh, 04h, 4Fh, 14h, 16h
                    db      07h, 13h, 16h, 05h, 0FFh, 05h, 4Fh, 0FFh, 0Fh, 0
;  4 |                       @$@$@@@@@@@    █OOOOOO▜▀O▀▚▞▜▘OOOOO▀▖OOO
                    db      88h, 0FFh, 16h, 0, '@$@$', 0FFh, 07h, 40h, 0, 81h, 0, 0, 0D7h
                    db      0FFh, 06h, 4Fh, 07h, 03h, 4Fh, 03h, 05h, 12h, 07h, 01h, 0FFh
                    db      05h, 4Fh, 03h, 10h, 'OOO', 0FFh, 0Fh, 0
;  5 |                         @@@""@@"     ▜OOOOOOOOOOOOOOOOOOOO▀▖OO
                    db      88h, 0FFh, 18h, 0, '@@@""@@"', 0FFh, 04h, 0, 81h, 0C7h, 0FFh
                    db      14h, 4Fh, 03h, 10h, 4Fh, 4Fh, 0FFh, 0Fh, 0
;  6 |    .                            .     ▀▜▙O▗OOOOOOOOOOOOOOOO▀▀O
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 1Ch, 0, 2Eh, 0FFh, 04h, 0, 81h, 0C3h
                    db      0C7h, 15h, 4Fh, 04h, 0FFh, 10h, 4Fh, 03h, 03h, 4Fh, 0FFh, 0Fh
                    db      0
;  7 |                                         ▝▛▀▀▄▄▄▛▙OOOOOOOOOOOOO
                    db      88h, 0FFh, 27h, 0, 81h, 02h, 0D3h, 03h, 0C3h, 0D4h, 14h, 0D4h
                    db      0D3h, 0D5h, 0FFh, 0Dh, 4Fh, 0FFh, 0Fh, 0
;  8 |                                                  ▌OO▄OOOOOOOOO
                    db      88h, 0FFh, 2Fh, 0, 81h, 0, 0D1h, 4Fh, 4Fh, 14h, 0FFh, 09h, 4Fh
                    db      0FFh, 0Fh, 0
;  9 |               .                                  ▚O▞O▀▀▖OOOOOO
                    db      88h, 0FFh, 0Eh, 0, 2Eh, 0FFh, 21h, 0, 81h, 0C5h, 4Fh, 12h, 4Fh
                    db      03h, 03h, 10h, 0FFh, 06h, 4Fh, 0FFh, 0Fh, 0
; 10 |                                                   ▀█▖OO▐▖OOOOO
                    db      88h, 0FFh, 31h, 0, 81h, 0C3h, 17h, 10h, 4Fh, 4Fh, 06h, 10h
                    db      0FFh, 05h, 4Fh, 0FFh, 0Fh, 0
; 11 |                                                    ▜▘OO▗▀▚OOOO
                    db      88h, 0FFh, 32h, 0, 81h, 0C7h, 01h, 4Fh, 4Fh, 04h, 03h, 05h
                    db      0FFh, 04h, 4Fh, 0FFh, 0Fh, 0
; 12 |                                .              .    █OOO▌OO▌O▗▌
                    db      88h, 0FFh, 1Fh, 0, 2Eh, 0FFh, 0Eh, 0, 2Eh, 0, 0, 0, 81h, 0D7h
                    db      'OOO', 11h, 4Fh, 4Fh, 11h, 4Fh, 04h, 11h, 0FFh, 0Fh, 0
; 13 |                     .                             ▟█OOO▌OO▚▖▘O
                    db      88h, 0FFh, 14h, 0, 2Eh, 0FFh, 1Ch, 0, 81h, 0D6h, 17h, 'OOO'
                    db      11h, 4Fh, 4Fh, 05h, 10h, 01h, 4Fh, 0FFh, 0Fh, 0
; 14 |                                                  ▟▀OOOO▌OOO▝OO
                    db      88h, 0FFh, 30h, 0, 81h, 0D6h, 03h, 0FFh, 04h, 4Fh, 11h, 'OOO'
                    db      02h, 4Fh, 4Fh, 0FFh, 0Fh, 0
; 15 |                                   .        ▗▄▟█▄▟▛OOOO▗▘OOOOOO
                    db      88h, 0FFh, 22h, 0, 2Eh, 0FFh, 07h, 0, 81h, 04h, 0D4h, 0D6h
                    db      17h, 0D4h, 0D6h, 13h, 0FFh, 04h, 4Fh, 04h, 01h, 0FFh, 06h, 4Fh
                    db      0FFh, 0Fh, 0
; 16 |                                           ▟▀OOOOOOOOOO▌OOOOOOO
                    db      88h, 0FFh, 29h, 0, 81h, 16h, 0C3h, 0FFh, 0Ah, 4Fh, 11h, 0FFh
                    db      07h, 4Fh, 0FFh, 0Fh, 0
; 17 |             .                             ▙OOOOOOOOOOO▌OOOOOOO
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 1Ch, 0, 81h, 0D5h, 0FFh, 0Bh
                    db      4Fh, 11h, 0FFh, 07h, 4Fh, 0FFh, 0Fh, 0
; 18 |                                          ▐▀█▜▄OOOOOOO▗▘OO▞▀▀▀▘
                    db      88h, 0FFh, 28h, 0, 81h, 0C6h, 03h, 17h, 07h, 14h, 0FFh, 07h
                    db      4Fh, 04h, 01h, 4Fh, 4Fh, 12h, 03h, 03h, 03h, 01h, 0FFh, 0Fh, 0
; 19 |        ▞▖               ▗▄▖              ▐OOOO▀▚▄OOOO▙▞▀▄▘OOOO
                    db      88h, 0FFh, 05h, 0, 84h, 0, 12h, 10h, 84h, 88h, 0FFh, 0Ch, 0
                    db      84h, 04h, 14h, 10h, 84h, 88h, 0FFh, 0Bh, 0, 81h, 0C6h, 0FFh
                    db      04h, 4Fh, 03h, 05h, 14h, 0FFh, 04h, 4Fh, 15h, 12h, 03h, 14h
                    db      01h, 0FFh, 04h, 4Fh, 0FFh, 0Fh, 0
; 20 |     ▞▚▐▖                ▀█▀             ▗▛OOOOOOO▀▚▄▞OOOOOOOOO
                    db      88h, 0, 0, 0, 84h, 12h, 05h, 06h, 10h, 84h, 88h, 0FFh, 0Dh, 0
                    db      84h, 0C3h, 0D7h, 0C3h, 84h, 88h, 0FFh, 0Ah, 0, 81h, 04h, 0D3h
                    db      0FFh, 07h, 4Fh, 03h, 05h, 14h, 12h, 0FFh, 09h, 4Fh, 0FFh, 0Fh
                    db      0
; 21 |       ▜▝                 █              ▛OOOOOOOOOOOOOOOOOOOOO
                    db      88h, 0, 0, 0, 84h, 0, 0, 07h, 02h, 84h, 88h, 0FFh, 0Eh, 0
                    db      84h, 0D7h, 84h, 88h, 0FFh, 0Ah, 0, 81h, 0, 0D3h, 0FFh, 15h
                    db      4Fh, 0FFh, 0Fh, 0
; 22 | ▐▄▖ ▄▟██▙▄      ▄▄▟███▖▄████▛▖▄▄▄▄▄▄▄▄▄▟▛OOOOOOOOOOOOOOOOOOOOO
                    db      81h, 0C6h, 0D4h, 0D0h, 0C0h, 14h, 0D6h, 0D7h, 0D7h, 0D5h, 14h
                    db      0FFh, 06h, 0, 0D4h, 0D4h, 0D6h, 17h, 0D7h, 17h, 0D0h, 14h
                    db      0FFh, 04h, 0D7h, 0D3h, 10h, 0FFh, 07h, 0D4h, 0D4h, 0D4h, 0D6h
                    db      0D3h, 0FFh, 15h, 4Fh, 0FFh, 0Fh, 0
; 23 | ▝&▝▜▀&&▀▜██▄█▄▟██▀&▀&&▀▀▀▀&&&▜██▙▄▄▀▀ OOOOOOOOOOOOOOOOOOOOOOOO
                    db      81h, 02h, 26h, 02h, 07h, 03h, 26h, 26h, 03h, 07h, 0D7h, 0D7h
                    db      0D4h, 0D7h, 0D4h, 0D6h, 0D7h, 17h, 03h, 26h, 03h, 26h, 26h
                    db      0FFh, 04h, 03h, '&&&', 0C7h, 0D7h, 0D7h, 0D5h, 0D4h, 0D4h
                    db      0C3h, 0C3h, 0, 0FFh, 18h, 4Fh, 0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0FFh, 18h, 4Fh, 0FFh, 0AFh
                    db      0, 0FEh, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0, 22h, 24h, 22h, 24h
                    db      26h, 24h, 24h, 22h, 22h, 0FFh, 06h, 0
                    db      81h, 0C6h, 0FFh, 16h, 4Fh, 07h, 4Fh, 4Fh
                    db      0FFh, 0B0h, 0, 0FEh, 0, 0, 0, 0
                    db      0, 0, 0, 10h, 0, 88h, 0FFh, 1Ah
                    db      0, 2Eh, 0FFh, 07h, 0, 81h, 0C6h, 0FFh
                    db      16h, 4Fh, 07h, 4Fh, 4Fh, 0FFh, 0B0h, 0
                    db      0FEh, 0, 0, 8Ch
