;=============================================================================
; Комнаты 17-19, 4000-49FF. Формат - в rooms-13-16.asm.
;=============================================================================

; --- Комната 17: АДСКАЯ ПЕЩЕРА ---
                    org     4000h
room_17:            db      17
                    db      ' adskaq pe}era   ', 0FEh, 0FFh  ; АДСКАЯ ПЕЩЕРА
;  0 | OOOOOOOOOOOOOOOOOOO▝▙            ▟OOOOOOOOOOOO▗▙▖OOOOOOOOOOOO
                    db      81h, 0FFh, 13h, 4Fh, 02h, 0D5h, 0FFh, 0Ch, 0, 0D6h, 0FFh, 0Ch
                    db      4Fh, 04h, 15h, 10h, 0FFh, 0Ch, 4Fh, 0FFh, 10h, 0
;  1 | OOOOOOOOOOO▌OOOOOOOO▐            ▌OOOOOOOOOOOO▞O▝▖OOOOOOOOOOO
                    db      81h, 0FFh, 0Bh, 4Fh, 11h, 0FFh, 08h, 4Fh, 06h, 0FFh, 0Ch, 0
                    db      0D1h, 0FFh, 0Ch, 4Fh, 12h, 4Fh, 02h, 10h, 0FFh, 0Bh, 4Fh, 0FFh
                    db      10h, 0
;  2 | OOOOOOOO▄▞▀▘OOOOOOOO▝▖           ▜▟▙OOOOOOO▗▄▀OOO▝▀▄OOOOOOOOO
                    db      81h, 0FFh, 08h, 4Fh, 14h, 12h, 03h, 01h, 0FFh, 08h, 4Fh, 0C2h
                    db      10h, 0FFh, 0Bh, 0, 07h, 0D6h, 15h, 0FFh, 07h, 4Fh, 04h, 14h
                    db      03h, 'OOO', 02h, 03h, 14h, 0FFh, 09h, 4Fh, 0FFh, 10h, 0
;  3 | ▖OOOOO▗▀OOOOOOOOOOOOO▌             ▝▖OOOO▄▀▘OOOOOOOO▙▖OOOOOOO ▘
                    db      81h, 10h, 0FFh, 05h, 4Fh, 04h, 03h, 0FFh, 0Dh, 4Fh, 0D1h, 0FFh
                    db      0Dh, 0, 02h, 0D0h, 0FFh, 04h, 4Fh, 14h, 03h, 01h, 0FFh, 08h
                    db      4Fh, 15h, 10h, 0FFh, 07h, 4Fh, 0, 01h, 0FFh, 0Eh, 0
;  4 | ▚O▄▗▄▟▌OOOOOOOOOOOOO▗▘              ▀▙▖O▐OOOOOOOOOOOO▛▀▄▄▄OOO
                    db      81h, 05h, 4Fh, 14h, 04h, 14h, 16h, 11h, 0FFh, 0Dh, 4Fh, 0C4h
                    db      01h, 0FFh, 0Eh, 0, 0C3h, 15h, 0D0h, 4Fh, 06h, 0FFh, 0Ch, 4Fh
                    db      13h, 03h, 14h, 14h, 14h, 'OOO', 0FFh, 10h, 0
;  5 | O▀O▘OO▝▚O▗▄▞▖OO▗▄▖O▐▌                 ▝▀▟▄▞▀▖OOO▗▖O▄▟OOOOO▀▄▖
                    db      81h, 4Fh, 03h, 4Fh, 01h, 4Fh, 4Fh, 02h, 05h, 4Fh, 04h, 0D4h
                    db      12h, 10h, 4Fh, 4Fh, 0C4h, 0D4h, 0D0h, 4Fh, 0C6h, 11h, 0FFh
                    db      11h, 0, 02h, 03h, 16h, 0D4h, 12h, 03h, 10h, 'OOO', 04h, 10h
                    db      4Fh, 14h, 16h, 0FFh, 05h, 4Fh, 03h, 14h, 10h, 0FFh, 10h, 0
;  6 | OOOOOOOO▛▀OO▝▀▄▘ ▝▄█                        ▝▀▞О▘▝▀▄▖OOOOOOOO
                    db      81h, 0FFh, 08h, 4Fh, 13h, 03h, 4Fh, 4Fh, 0C2h, 03h, 14h, 01h
                    db      0, 02h, 14h, 17h, 0FFh, 18h, 0, 02h, 0C3h, 12h, 6Fh, 0C1h, 02h
                    db      0C3h, 14h, 0D0h, 0FFh, 08h, 4Fh, 0FFh, 10h, 0
;  7 | OOOOOOO▗▘OO        O                                ▝▖OOOOOOO
                    db      81h, 0FFh, 07h, 4Fh, 0C4h, 01h, 4Fh, 4Fh, 88h, 81h, 0FFh, 05h
                    db      0, 88h, 4Fh, 88h, 81h, 0FFh, 1Eh, 0, 02h, 0D0h, 0FFh, 07h, 4Fh
                    db      0FFh, 10h, 0
;  8 | OOOOOOO▌   O▗▄▄   O                                  ▝▚OOOOOO
                    db      81h, 0FFh, 07h, 4Fh, 0D1h, 0, 0, 88h, 4Fh, 04h, 14h, 14h, 0, 0
                    db      0, 4Fh, 88h, 81h, 0FFh, 20h, 0, 02h, 05h, 0FFh, 06h, 4Fh, 0FFh
                    db      10h, 0
;  9 | OOOOOO▞     ▚▟▄▘ O                                    ▝▞▌OOOO
                    db      81h, 0FFh, 06h, 4Fh, 0D2h, 0, 0, 0, 88h, 0, 05h, 16h, 14h, 01h
                    db      0, 4Fh, 88h, 81h, 0FFh, 22h, 0, 0C2h, 12h, 11h, 0FFh, 04h, 4Fh
                    db      0FFh, 10h, 0
; 10 | OOOO▐▀▘      ▙▌OO                                      ▌▝▀▄OO
                    db      81h, 0FFh, 04h, 4Fh, 06h, 03h, 01h, 0, 0, 0, 88h, 0, 0, 15h
                    db      11h, 4Fh, 4Fh, 88h, 81h, 0FFh, 24h, 0, 0D1h, 02h, 03h, 14h
                    db      4Fh, 4Fh, 0FFh, 10h, 0
; 11 | OOO▛▘                                      ▖ ▖▚  ▞     ▞OOO▀▚▖
                    db      81h, 'OOO', 13h, 01h, 0FFh, 25h, 0, 85h, 10h, 0, 10h, 05h, 0
                    db      0, 12h, 0, 81h, 0, 0, 0, 12h, 'OOO', 03h, 05h, 10h, 0FFh, 0Fh
                    db      0
; 12 | OOO▌                                       ▙▙▌▐▜█▖    ▟OOOOOO
                    db      81h, 'OOO', 0D1h, 0FFh, 26h, 0, 85h, 15h, 15h, 11h, 06h, 07h
                    db      17h, 10h, 0, 81h, 0, 0, 0D6h, 0FFh, 06h, 4Fh, 0FFh, 10h, 0
; 13 | OOO▌O                                      ▝▛ ▜██▀   ▟OOOOOOO
                    db      81h, 'OOO', 11h, 4Fh, 0FFh, 25h, 0, 85h, 02h, 13h, 0, 07h, 17h
                    db      17h, 03h, 0, 81h, 0, 16h, 0FFh, 07h, 4Fh, 0FFh, 10h, 0
; 14 | OOO▐OO                                      ▛▖▗█▙  ▄ ▌ OOOOOO
                    db      81h, 'OOO', 06h, 4Fh, 4Fh, 0FFh, 25h, 0, 85h, 13h, 10h, 04h
                    db      17h, 15h, 0, 0, 14h, 0, 0D1h, 81h, 0FFh, 06h, 4Fh, 0FFh, 10h
                    db      0
; 15 | OO▗▀▖OO      ▗▖   ▗▖              ▗▖   ▗▖   ▌▝▜██ ▞ ▘▌ OOOOOO
                    db      81h, 4Fh, 4Fh, 04h, 03h, 10h, 4Fh, 4Fh, 0FFh, 06h, 0, 04h, 10h
                    db      0, 0, 0, 04h, 10h, 0FFh, 0Eh, 0, 04h, 10h, 0, 0, 0, 04h
                    db      10h, 0, 0, 85h, 11h, 02h, 07h, 17h, 17h, 0, 12h, 0, 01h, 11h
                    db      81h, 0FFh, 06h, 4Fh, 0FFh, 10h, 0
; 16 | OO▐O▌OO     ▗▐█████▌▖            ▗▐█████▌▖  ▌ ▗██▀   OOOOOOOO
                    db      81h, 4Fh, 4Fh, 06h, 4Fh, 0D1h, 4Fh, 4Fh, 0FFh, 05h, 0, 04h
                    db      06h, 0FFh, 05h, 17h, 11h, 10h, 0FFh, 0Ch, 0, 04h, 06h, 0FFh
                    db      05h, 17h, 11h, 10h, 0, 85h, 11h, 0, 04h, 17h, 17h, 03h, 0, 0
                    db      81h, 0FFh, 08h, 4Fh, 0FFh, 10h, 0
; 17 | O▛▀O▚OOO     ▌█████▐              ▌█████▐   ▌ ▟▘▜▌   ▚OOOOOOO
                    db      81h, 4Fh, 13h, 03h, 4Fh, 05h, 'OOO', 0FFh, 05h, 0, 11h, 0FFh
                    db      05h, 17h, 06h, 0FFh, 0Eh, 0, 11h, 0FFh, 05h, 17h, 06h, 0, 0
                    db      85h, 11h, 0, 16h, 01h, 07h, 11h, 0, 0, 81h, 0C5h, 0FFh, 07h
                    db      4Fh, 0FFh, 10h, 0
; 18 | ▞▘OO▐OOOO    ▌▝▀▀▀▘▐      ▄▟█▄▖   ▌▝▀▀▀▘▐   ▌▗█ ▐▙  O▞OOOOOOO
                    db      81h, 12h, 01h, 4Fh, 4Fh, 06h, 0FFh, 04h, 4Fh, 0FFh, 04h, 0
                    db      11h, 02h, 03h, 03h, 03h, 01h, 06h, 0FFh, 06h, 0, 0D4h, 0D6h
                    db      0D7h, 0D4h, 10h, 0, 0, 0, 11h, 02h, 03h, 03h, 03h, 01h, 06h, 0
                    db      0, 85h, 11h, 04h, 17h, 0, 06h, 15h, 0, 81h, 4Fh, 12h, 0FFh
                    db      07h, 4Fh, 0FFh, 10h, 0
; 19 | OOOO▝▖OOOO   ▌     ▐    ▗▟▛OOO▜   ▌     ▐  O▗OO▞▚▞▚▄▞OOOOOOOO
                    db      81h, 0FFh, 04h, 4Fh, 02h, 10h, 0FFh, 04h, 4Fh, 0, 0, 0, 11h
                    db      0FFh, 05h, 0, 06h, 0FFh, 04h, 0, 04h, 0D6h, 13h, 'OOO', 0C7h
                    db      0, 0, 0, 11h, 0FFh, 05h, 0, 06h, 0, 0, 4Fh, 04h, 4Fh, 4Fh
                    db      0D2h, 05h, 0D2h, 05h, 0D4h, 0D2h, 0FFh, 08h, 4Fh, 0FFh, 10h, 0
; 20 | OOOOO▝▀▀▚OOO▟█     █▙▄▄▗█OOOOOO▀▚▟█     █▌O▗▘▚▞O▐▄OOOOOOO▗OOO
                    db      81h, 0FFh, 05h, 4Fh, 0C2h, 03h, 0C3h, 05h, 'OOO', 0D6h, 0D7h
                    db      0FFh, 05h, 0, 0D7h, 0D5h, 0D4h, 0D4h, 0C4h, 0D7h, 0FFh, 06h
                    db      4Fh, 0C3h, 0C5h, 0D6h, 0D7h, 0FFh, 05h, 0, 0D7h, 0D1h, 4Fh
                    db      0C4h, 0C1h, 05h, 0D2h, 4Fh, 06h, 14h, 0FFh, 07h, 4Fh, 04h
                    db      'OOO', 0FFh, 10h, 0
; 21 | OOOOOOOOO▀▀▀▀O     OO▘O▀▘OOOOOOOO▀O     OO▀▘OOOOOO▀▚▄▗▄▀▄▘▚▄▖▌
                    db      81h, 0FFh, 09h, 4Fh, 0C3h, 03h, 0C3h, 03h, 4Fh, 0FFh, 05h, 0
                    db      4Fh, 4Fh, 01h, 4Fh, 03h, 01h, 0FFh, 08h, 4Fh, 03h, 4Fh, 0FFh
                    db      05h, 0, 4Fh, 4Fh, 03h, 01h, 0FFh, 06h, 4Fh, 03h, 05h, 14h, 04h
                    db      14h, 03h, 14h, 01h, 05h, 14h, 10h, 11h, 0FFh, 0Fh, 0
; 22 | OOOOOOOOOOOOOO %%% OOOOOOOOOOOOOOOO %%% OOOOOOOOOOOOO▘OOOOOO▝▙
                    db      81h, 0FFh, 0Eh, 4Fh, 0, '%%%', 0, 0FFh, 10h, 4Fh, 0, '%%%', 0
                    db      0FFh, 0Dh, 4Fh, 01h, 0FFh, 06h, 4Fh, 02h, 15h, 0FFh, 0Fh, 0
; 23 | OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
                    db      81h, 0FFh, 3Eh, 4Fh, 0FFh, 0AFh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 18: ГАРДЕРОБ ---
                    org     4400h
room_18:            db      18
                    db      '  garderob       ', 0FEh, 0FFh  ; ГАРДЕРОБ
;  0 | OO▚OOOOOOOOOOOO▀▄OOOOOO▄OOOOOOOOOOO▗▌OOOOO▀▚OOOOOOOOOOOOOOOOO
                    db      81h, 4Fh, 4Fh, 05h, 0FFh, 0Ch, 4Fh, 03h, 14h, 0FFh, 06h, 4Fh
                    db      14h, 0FFh, 0Bh, 4Fh, 04h, 11h, 0FFh, 05h, 4Fh, 03h, 05h, 0FFh
                    db      11h, 4Fh, 0FFh, 10h, 0
;  1 | OOO▌OOOOOOOO▗▄O▟▘▀▚▞▄▄▀OOOOOOOOOOO▄▘OOOOOOOO▌OOOOOOOOOOOOOOOO
                    db      81h, 'OOO', 11h, 0FFh, 08h, 4Fh, 04h, 14h, 4Fh, 0D6h, 01h, 03h
                    db      0C5h, 12h, 14h, 14h, 03h, 0FFh, 0Bh, 4Fh, 14h, 01h, 0FFh, 08h
                    db      4Fh, 11h, 0FFh, 10h, 4Fh, 0FFh, 10h, 0
;  2 | OOO▐OOOOO  ▛▀ ▀    ▜██▀▀▀▀▜████████▀▀▀▀▜████████▀▀▀▀▜███▚ OOO
                    db      81h, 'OOO', 06h, 0FFh, 05h, 4Fh, 0, 0, 13h, 0C3h, 0, 0C3h, 0
                    db      0, 0, 88h, 07h, 0D7h, 17h, 0FFh, 04h, 03h, 07h, 0FFh, 08h, 17h
                    db      0FFh, 04h, 03h, 07h, 0FFh, 08h, 17h, 0FFh, 04h, 03h, 07h, 17h
                    db      17h, 17h, 0C5h, 81h, 'OOO', 0FFh, 10h, 0
;  3 | OOOO▀▄▖O▄▞▀           ▝██▛  ▐   ▐  ▝██▛         ▝██▛    ▚OOOO
                    db      81h, 0FFh, 04h, 4Fh, 03h, 14h, 10h, 4Fh, 14h, 0D2h, 03h, 0FFh
                    db      0Ah, 0, 8Fh, 02h, 17h, 17h, 13h, 0, 88h, 06h, 0, 0, 0, 06h
                    db      0, 81h, 02h, 17h, 17h, 13h, 0, 88h, 0FFh, 06h, 0, 87h, 02h
                    db      17h, 17h, 13h, 0, 88h, 0, 81h, 0C5h, 0FFh, 04h, 4Fh, 0FFh, 10h
                    db      0
;  4 | OOOOOO▝▄▘              ▝▀   ▐   ▐   ▝▀           ▝▀     ▚OOOO
                    db      81h, 0FFh, 06h, 4Fh, 02h, 0D4h, 01h, 0FFh, 0Dh, 0, 8Fh, 02h
                    db      03h, 0, 88h, 0, 06h, 0, 0, 0, 06h, 0, 0, 81h, 02h, 03h
                    db      0, 88h, 0FFh, 08h, 0, 87h, 02h, 03h, 0FFh, 04h, 0, 81h, 05h
                    db      0FFh, 04h, 4Fh, 0FFh, 10h, 0
;  5 | O▄▟▚OO▛                     ▐   ▐                       ▚OOOO
                    db      81h, 4Fh, 0D4h, 0D6h, 05h, 4Fh, 4Fh, 0D3h, 81h, 88h, 0FFh, 13h
                    db      0, 06h, 0, 0, 0, 06h, 0FFh, 16h, 0, 81h, 0C5h, 0FFh, 04h, 4Fh
                    db      0FFh, 10h, 0
;  6 | █▘  ▚▄▘                 ▐▀▀▀▀▀▀▀▀▀▀▀▀▌                  ▚OOOO
                    db      81h, 7Fh, 01h, 0, 0, 0C5h, 14h, 01h, 81h, 88h, 0FFh, 0Fh, 0
                    db      06h, 0FFh, 0Ch, 03h, 11h, 0FFh, 11h, 0, 81h, 05h, 0FFh, 04h
                    db      4Fh, 0FFh, 10h, 0
;  7 |                         ▐  ГАРДЕРОБ  ▌                  ▚OOOO
                    db      88h, 0FFh, 18h, 0, 06h, 0, 8Dh, 'garderob', 0, 88h, 11h, 0FFh
                    db      11h, 0, 81h, 0C5h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
;  8 |                         ▝▀▀▀▀▀▀▀▀▀▀▀▀▘                  ▚OOOO
                    db      88h, 0FFh, 18h, 0, 02h, 0FFh, 0Ch, 03h, 01h, 0FFh, 11h, 0, 81h
                    db      05h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
;  9 |                                                         ▚OOOO
                    db      88h, 0FFh, 37h, 0, 81h, 0C5h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
; 10 |                                               ▄▄        ▚▖▖OO
                    db      88h, 0FFh, 2Ch, 0, 81h, 0, 14h, 14h, 0FFh, 07h, 0, 81h, 05h
                    db      10h, 10h, 4Fh, 4Fh, 0FFh, 10h, 0
; 11 |                                               ██        ▚▝▝▀▄
                    db      88h, 0FFh, 2Ch, 0, 81h, 0, 17h, 17h, 0FFh, 07h, 0, 81h, 0C5h
                    db      02h, 02h, 03h, 14h, 0FFh, 10h, 0
; 12 |                                              ▝▀▛▘       ▚OOO▝
                    db      88h, 0FFh, 2Ch, 0, 81h, 02h, 03h, 13h, 01h, 0FFh, 06h, 0, 81h
                    db      05h, 'OOO', 02h, 0FFh, 10h, 0
; 13 |                                             ▟▀▙▙▛▜▖     ▚OOOO
                    db      88h, 0FFh, 2Ch, 0, 16h, 03h, 15h, 15h, 13h, 07h, 10h, 0FFh
                    db      04h, 0, 81h, 05h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
; 14 | NNNN                               ▗█▙      ▘ ▝▛  ?     ▚OOOO
                    db      85h, 0FFh, 04h, 4Eh, 85h, 88h, 0FFh, 1Dh, 0, 04h, 17h, 15h
                    db      0FFh, 06h, 0, 01h, 0, 02h, 13h, 0, 0, 3Fh, 0FFh, 04h, 0, 81h
                    db      0C5h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
; 15 | OO  NNN                            ▝█▛         ▌▗▀▀▀▖   ▚OOOO
                    db      81h, 4Fh, 4Fh, 0, 85h, 'NNN', 85h, 88h, 0FFh, 1Ah, 0, 02h, 17h
                    db      13h, 0FFh, 09h, 0, 11h, 04h, 03h, 03h, 03h, 10h, 0, 0, 81h
                    db      05h, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
; 16 | OOOOO  NNN                   ▗▄▄▄   ▐█▖        ▌▝▜█▛▘   ▚OOO▞
                    db      81h, 0FFh, 05h, 4Fh, 0, 85h, 'NNN', 85h, 88h, 0FFh, 10h, 0
                    db      89h, 04h, 14h, 14h, 14h, 0, 88h, 0, 06h, 17h, 10h, 0FFh, 08h
                    db      0, 11h, 02h, 07h, 17h, 13h, 01h, 0, 0, 81h, 0C5h, 'OOO', 12h
                    db      0FFh, 10h, 0
; 17 | OOOOOOOO  NNN                 ▐▜   ▄▜██        ▌ ▐█▌    ▚OO▞O
                    db      81h, 0FFh, 08h, 4Fh, 0, 85h, 'NNN', 85h, 88h, 0FFh, 0Dh, 0
                    db      8Dh, 89h, 06h, 07h, 0, 88h, 0, 14h, 07h, 17h, 17h, 0FFh, 08h
                    db      0, 11h, 0, 06h, 17h, 11h, 0, 0, 0, 81h, 05h, 4Fh, 4Fh, 12h
                    db      4Fh, 0FFh, 10h, 0
; 18 | OOOOOOOOOOO  NNN              ▐▐    ▗▛▙        ▌  ▀     ▚O▐OO
                    db      81h, 0FFh, 0Bh, 4Fh, 0, 85h, 'NNN', 85h, 88h, 0FFh, 0Ah, 0
                    db      8Dh, 89h, 06h, 06h, 0, 88h, 0, 0, 04h, 13h, 15h, 0FFh, 08h, 0
                    db      11h, 0, 0, 03h, 0FFh, 04h, 0, 81h, 0C5h, 4Fh, 06h, 4Fh, 4Fh
                    db      0FFh, 10h, 0
; 19 | OOO▗▄▀▚▄▗▄▀OOO  NNN           ▐▟   ▄█ ▟▌      ▟█▖       ▚O▟OO
                    db      81h, 'OOO', 04h, 14h, 03h, 05h, 14h, 04h, 14h, 03h, 'OOO', 0
                    db      85h, 'NNN', 85h, 88h, 0FFh, 07h, 0, 8Dh, 89h, 06h, 16h, 0, 88h
                    db      0, 14h, 17h, 0, 16h, 11h, 0FFh, 06h, 0, 16h, 17h, 10h, 0FFh
                    db      06h, 0, 81h, 0C5h, 4Fh, 16h, 4Fh, 4Fh, 0FFh, 10h, 0
; 20 | OO▄▘OOOO▘O▀▟OOOOO  ▐▛▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▞▟█ OOO
                    db      81h, 4Fh, 4Fh, 14h, 01h, 0FFh, 04h, 4Fh, 01h, 4Fh, 03h, 16h
                    db      0FFh, 05h, 4Fh, 0, 85h, 0C6h, 0D3h, 0FFh, 22h, 0D2h, 0D6h
                    db      0D7h, 81h, 'OOO', 0FFh, 10h, 0
; 21 | ▗▀OOOOOOOO▗▞▚OOOOOOOOO▗▖OOOOOOOOOOOOOOO▟▀OOOOOOOOOOOOOOO▗▀OOO
                    db      81h, 04h, 03h, 0FFh, 08h, 4Fh, 04h, 12h, 05h, 0FFh, 09h, 4Fh
                    db      04h, 10h, 0FFh, 0Fh, 4Fh, 16h, 03h, 0FFh, 0Fh, 4Fh, 04h, 03h
                    db      'OOO', 0FFh, 10h, 0
; 22 | OOOOOOOOOO▞ O▀▚▄OOO▗▄▀▘OOOOOOOOOOOOOO▗▞OOOOOOOOOOOOOOOOO▐OOOO
                    db      81h, 0FFh, 0Ah, 4Fh, 12h, 0, 4Fh, 03h, 05h, 14h, 'OOO', 04h
                    db      14h, 03h, 01h, 0FFh, 0Eh, 4Fh, 04h, 12h, 0FFh, 11h, 4Fh, 06h
                    db      0FFh, 04h, 4Fh, 0FFh, 10h, 0
; 23 | OOOOOOOOO▛OOOOOO▀▀▀▀OOOOOOOOOOOOOOOO▄▌OOOOOOOOOOOOOOOOOO▘OOOO
                    db      81h, 0FFh, 09h, 4Fh, 13h, 0FFh, 06h, 4Fh, 0FFh, 04h, 03h, 0FFh
                    db      10h, 4Fh, 14h, 11h, 0FFh, 12h, 4Fh, 01h, 0FFh, 04h, 4Fh, 0FFh
                    db      0B0h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 19: ПИК ПОБЕДЫ ---
                    org     4800h
room_19:            db      19
                    db      '   pik pobedy    ', 0FEh, 0FFh  ; ПИК ПОБЕДЫ
;  0 |
                    db      88h, 0FFh, 0D5h, 0
;  1 |
;  2 |                                                          .
                    db      2Eh, 0FFh, 0FCh, 0
;  3 |
;  4 |
;  5 |
                    db      0FFh, 62h, 0
;  6 |
;  7 |                   .          ▗ ▄▄              .
                    db      2Eh, 0FFh, 09h, 0, 8Dh, 0C4h, 0, 14h, 14h, 0, 0, 8Dh, 88h
                    db      0FFh, 0Ah, 0, 2Eh, 0FFh, 3Ah, 0
;  8 |                              ▐▟██▙▄
                    db      8Dh, 0C6h, 16h, 17h, 17h, 15h, 14h, 8Dh, 88h, 0FFh, 45h, 0
;  9 |                              ▐▙▜▚██
                    db      8Dh, 0C6h, 15h, 07h, 05h, 17h, 17h, 8Dh, 88h, 0FFh, 2Bh, 0
; 10 |   .                          ▐█▙███
                    db      2Eh, 0FFh, 19h, 0, 8Dh, 0C6h, 17h, 15h, 17h, 17h, 17h, 8Dh
                    db      88h, 0FFh, 45h, 0
; 11 |                              ▐▛  ▜█                  .
                    db      8Dh, 0C6h, 13h, 0, 0, 07h, 17h, 8Dh, 88h, 0FFh, 10h, 0, 2Eh
                    db      0FFh, 34h, 0
; 12 |                              ▐
                    db      8Dh, 0C6h, 0, 88h, 0FFh, 4Ah, 0
; 13 |                              ▐     .
                    db      8Dh, 0C6h, 0, 88h, 0, 0, 0, 2Eh, 0FFh, 46h, 0
; 14 |                              ▐
                    db      8Dh, 0C6h, 0, 88h, 0FFh, 4Ah, 0
; 15 |                              ▐
                    db      8Dh, 0C6h, 0, 88h, 0FFh, 14h, 0, 0FFh, 04h, 0C0h, 0FFh, 15h, 0
; 16 |                              ▐
                    db      88h, 0FFh, 1Ch, 0, 8Dh, 0C6h, 0, 88h, 0FFh, 2Dh, 0
; 17 |                             ▗▟▄
                    db      88h, 0FFh, 1Bh, 0, 81h, 04h, 0D6h, 14h, 81h, 88h, 0FFh, 2Ch, 0
; 18 |          .                ▄▄▛O▝▙           .
                    db      88h, 0FFh, 09h, 0, 2Eh, 0FFh, 0Eh, 0, 81h, 0, 14h, 0D4h, 0D3h
                    db      4Fh, 02h, 0D5h, 81h, 88h, 0FFh, 09h, 0, 2Eh, 0FFh, 21h, 0
; 19 |                        ▗▄█OOOOO▐▌
                    db      88h, 0FFh, 16h, 0, 81h, 04h, 0D4h, 0D7h, 0FFh, 05h, 4Fh, 0C6h
                    db      11h, 81h, 88h, 0FFh, 2Ah, 0
; 20 |                       ▞OOOOOOOO▝▌  ▀▀▀█▀▀▀
                    db      88h, 0FFh, 14h, 0, 81h, 0, 0D2h, 0FFh, 08h, 4Fh, 02h, 0D1h
                    db      81h, 88h, 0C3h, 0C3h, 0C3h, 0D7h, 0C3h, 0C3h, 0C3h, 88h, 88h
                    db      0FFh, 21h, 0
; 21 |                      ▞▘OOOOOOOOO█     █
                    db      88h, 0FFh, 13h, 0, 81h, 0, 0D2h, 01h, 0FFh, 09h, 4Fh, 0D7h
                    db      0FFh, 04h, 0, 85h, 17h, 85h, 88h, 0FFh, 24h, 0
; 22 |                     ▞OOOOOOOOOOOO▜▄▄  █  ▗▄  OOOOOOOOOOOOOOOOO
                    db      88h, 0FFh, 13h, 0, 81h, 0D2h, 0FFh, 0Ch, 4Fh, 0C7h, 0D4h, 14h
                    db      0C0h, 85h, 17h, 85h, 81h, 0C4h, 0D4h, 0C0h, 84h, 0FFh, 11h
                    db      4Fh, 0FFh, 0Fh, 0
; 23 |                  ▗▀▀OOOOOOOOOOOOOOOO▀▜█▄▀OO▜█▛▀▙▄▄       O
                    db      88h, 0FFh, 10h, 0, 81h, 04h, 0C3h, 0C3h, 0FFh, 10h, 4Fh, 03h
                    db      0C7h, 0D7h, 0D4h, 03h, 4Fh, 4Fh, 07h, 0D7h, 0D3h, 0C3h, 0D5h
                    db      0D4h, 0D4h, 0FFh, 06h, 0, 84h, 4Fh, 0FFh, 0B3h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      0, 0, 0, 0, 0C3h, 07h, 0D4h, 0D4h
                    db      03h, 0C3h, 0FFh, 08h, 4Fh, 03h, 0D5h, 10h
                    db      0, 0, 0, 84h, 4Fh, 0FFh, 0B3h, 0
                    db      0FEh
