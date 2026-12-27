;=============================================================================
; Комнаты 1-4, 5000-5BFF. Формат - в rooms-13-16.asm.
;=============================================================================

; --- Комната 1: ОПАСНЫЙ МОСТИК ---
                    org     5000h
room_1:             db      1
                    db      0, 'opasnyj', 0, 'mostik', 0, 0, 0FEh, 0FFh  ; ОПАСНЫЙ МОСТИК
;  0 | OOO         ▄                 @@. $@@&&&
                    db      84h, 'OOO', 0FFh, 08h, 0, 84h, 14h, 0, 88h, 0FFh, 0Fh, 0
                    db      '@@.', 0, '$@@&&&', 0FFh, 25h, 0
;  1 | O          ▟█▟▙             @@@$$$@@@@&&@@@
                    db      84h, 4Fh, 0FFh, 09h, 0, 84h, 16h, 17h, 16h, 15h, 0, 88h, 0FFh
                    db      0Bh, 0, '@@@$$$', 0FFh, 04h, '@&&@@@', 0FFh, 22h, 0
;  2 | O          ▝▛██▌           @$@@$@@$@$$@@@@@@
                    db      84h, 4Fh, 0FFh, 09h, 0, 84h, 02h, 13h, 17h, 17h, 11h, 0, 88h
                    db      0FFh, 09h, 0, '@$@@$@@$@$$', 0FFh, 06h, 40h, 0FFh, 21h, 0
;  3 | O         ▗▛ ▘▛              $@@@$$ "@@""@@             .
                    db      84h, 4Fh, 0FFh, 09h, 0, 04h, 13h, 84h, 01h, 13h, 0, 88h, 0FFh
                    db      0Ch, 0, '$@@@$$', 0, '"@@""@@', 0FFh, 0Dh, 0, 2Eh, 0FFh, 14h
                    db      0
;  4 | O        ▗█▄
                    db      84h, 4Fh, 0FFh, 08h, 0, 04h, 17h, 14h, 0, 88h, 0FFh, 3Fh, 0
;  5 | O        ▛
                    db      84h, 4Fh, 0FFh, 08h, 0, 13h, 81h, 88h, 0FFh, 41h, 0
;  6 | O     ▟▚                  .
                    db      84h, 4Fh, 0FFh, 05h, 0, 16h, 05h, 0FFh, 12h, 0, 2Eh, 0FFh, 32h
                    db      0
;  7 | O     ▛▐      .
                    db      84h, 4Fh, 0FFh, 05h, 0, 13h, 06h, 0FFh, 06h, 0, 2Eh, 0FFh, 3Eh
                    db      0
;  8 | O     ▌▐
                    db      84h, 4Fh, 0FFh, 05h, 0, 11h, 06h, 0FFh, 45h, 0
;  9 | O  ▚  ▜▛                                    .
                    db      84h, 4Fh, 0, 81h, 05h, 0, 0, 07h, 13h, 0FFh, 24h, 0, 2Eh, 0FFh
                    db      20h, 0
; 10 | O   ▜
                    db      84h, 4Fh, 0, 0, 81h, 07h, 0FFh, 48h, 0
; 11 | O                           .
                    db      84h, 4Fh, 0FFh, 1Bh, 0, 2Eh, 0FFh, 30h, 0
; 12 | O
                    db      84h, 4Fh, 0FFh, 4Ch, 0
; 13 | O
                    db      84h, 4Fh, 0FFh, 4Ch, 0
; 14 | O                                                     OOOOOOOO
                    db      84h, 4Fh, 0FFh, 34h, 0, 84h, 0FFh, 08h, 4Fh, 0FFh, 0Fh, 0
; 15 | O   ▐▛▀▀▀█
                    db      84h, 4Fh, 0, 0, 81h, 06h, 13h, 03h, 03h, 03h, 17h, 81h, 88h
                    db      0FFh, 41h, 0
; 16 | O  ██████▐
                    db      84h, 4Fh, 84h, 8Dh, 0FFh, 06h, 17h, 06h, 81h, 88h, 0FFh, 41h
                    db      0
; 17 | OOOOOOOOOOOOO                   .                      .
                    db      84h, 0FFh, 0Dh, 4Fh, 84h, 88h, 0FFh, 11h, 0, 2Eh, 0FFh, 16h, 0
                    db      2Eh, 0FFh, 15h, 0
; 18 |   ▀▜▖
                    db      88h, 0, 81h, 03h, 07h, 10h, 0FFh, 48h, 0
; 19 | .   ▜▙
                    db      88h, 2Eh, 0, 0, 81h, 07h, 15h, 0FFh, 47h, 0
; 20 |                                                     $,@@@,
                    db      88h, 0FFh, 34h, 0, '$,@@@,', 0FFh, 13h, 0
; 21 |                         @@@@$,                $$%&,@@@$@@@@
                    db      88h, 0FFh, 18h, 0, 0FFh, 04h, '@$,', 0FFh, 10h, 0, '$$%&,@@@$'
                    db      0FFh, 04h, 40h, 0FFh, 12h, 0
; 22 |               .       @@@$$@@@$@@@          $@@$@@@@$@@@@@@@
                    db      88h, 0FFh, 0Eh, 0, 2Eh, 0FFh, 07h, 0, '@@@$$@@@$@@@', 0FFh
                    db      0Ah, 0, '$@@$', 0FFh, 04h, 40h, 24h, 0FFh, 07h, 40h, 0FFh, 11h
                    db      0
; 23 |                      @@&@@$$@$@$$@@@         $@@@@@ "@@""@$
                    db      88h, 0FFh, 15h, 0, '@@&@@$$@$@$$@@@', 0FFh, 09h, 0, 24h, 0FFh
                    db      05h, 40h, 0, '"@@""@$', 0FFh, 0B2h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
; Остаток прежней версии этой или другой комнаты, программа его не читает.
                    db      20h, 0, 0, 0, 0, 0, 0, 0
                    db      2Eh, 0FFh, 20h, 0, 88h, 0FFh, 09h, 0
                    db      6Fh, 84h, 88h, 0FFh, 0E1h, 0, 0FEh

; --- Комната 2: МАГИЧЕСКИЙ ЗАМОК ---
                    org     5300h
room_2:             db      2
                    db      'magi~eskij', 0, 'zamok', 0, 0FEh, 0FFh  ; МАГИЧЕСКИЙ ЗАМОК
;  0 |    ▝▄                   ▜████████████████████████████████████▌
                    db      88h, 0, 0, 81h, 02h, 14h, 0FFh, 13h, 0, 07h, 0FFh, 24h, 0D7h
                    db      11h, 0FFh, 0Fh, 0
;  1 |     ▝█                   ▜██▀   О     ▜█▘   О     ▜█▘    О
                    db      88h, 0, 0, 0, 81h, 02h, 17h, 0FFh, 12h, 0, 85h, 07h, 0D7h, 17h
                    db      03h, 0, 88h, 0, 6Fh, 0FFh, 04h, 0, 84h, 07h, 17h, 01h, 0, 0
                    db      88h, 6Fh, 0FFh, 04h, 0, 84h, 07h, 17h, 01h, 0, 88h, 0, 0, 6Fh
                    db      0, 0, 0, 88h, 0FFh, 0Fh, 0
;  2 |   .         ▄             █▘    О            О           О
                    db      88h, 0, 0, 2Eh, 0FFh, 08h, 0, 84h, 14h, 84h, 88h, 0FFh, 0Ah, 0
                    db      85h, 0D7h, 01h, 0, 88h, 0, 0, 6Fh, 0FFh, 0Ch, 0, 6Fh, 0FFh
                    db      0Bh, 0, 6Fh, 0FFh, 13h, 0
;  3 |            ▟█▟▙   .       █     О             О          О
                    db      88h, 0FFh, 0Ah, 0, 84h, 16h, 17h, 16h, 15h, 84h, 88h, 0, 2Eh
                    db      0FFh, 06h, 0, 85h, 0D7h, 85h, 88h, 0, 0, 0, 6Fh, 0FFh, 0Dh, 0
                    db      6Fh, 0FFh, 0Ah, 0, 6Fh, 0, 0, 0, 88h, 0FFh, 0Fh, 0
;  4 |            ▝▛██▌          █   █████            О       █████
                    db      88h, 0FFh, 0Ah, 0, 84h, 02h, 13h, 17h, 17h, 11h, 84h, 88h
                    db      0FFh, 07h, 0, 85h, 0D7h, 85h, 88h, 0, 0FFh, 05h, 17h, 0FFh
                    db      0Ch, 0, 6Fh, 0FFh, 07h, 0, 0FFh, 05h, 17h, 0, 88h, 0FFh, 0Fh
                    db      0
;  5 |           ▗▛ ▘▛           █   ▐▙█▟▌             О▗▄▄   ▐▙█▟▌
                    db      88h, 0FFh, 0Ah, 0, 04h, 13h, 84h, 01h, 13h, 84h, 88h, 0FFh
                    db      08h, 0, 85h, 0D7h, 85h, 88h, 0, 06h, 15h, 17h, 16h, 11h, 0FFh
                    db      0Dh, 0, 6Fh, 04h, 14h, 14h, 0, 0, 0, 06h, 15h, 17h, 16h, 11h
                    db      0FFh, 11h, 0
;  6 |          ▗█▄              █    ▜█▛               ▚▟▄▘ О ▜█▛
                    db      88h, 0FFh, 09h, 0, 04h, 17h, 14h, 81h, 88h, 0FFh, 07h, 0, 81h
                    db      0FFh, 04h, 0, 0D7h, 85h, 88h, 0, 0, 07h, 17h, 13h, 0FFh, 0Fh
                    db      0, 05h, 16h, 14h, 01h, 0, 6Fh, 0, 07h, 17h, 13h, 0, 0, 88h
                    db      0FFh, 0Fh, 0
;  7 |          ▛                █                       ▙▌ОО
                    db      88h, 0FFh, 09h, 0, 13h, 81h, 88h, 0FFh, 09h, 0, 81h, 0FFh, 04h
                    db      0, 0D7h, 85h, 88h, 0FFh, 15h, 0, 15h, 11h, 6Fh, 6Fh, 0FFh, 07h
                    db      0, 88h, 0FFh, 0Fh, 0
;  8 |   ▚▟                      █
                    db      88h, 0, 81h, 05h, 16h, 0FFh, 11h, 0, 81h, 0FFh, 04h, 0, 0D7h
                    db      85h, 88h, 0FFh, 20h, 0, 88h, 0FFh, 0Fh, 0
;  9 |    ▜▄                 ███ █
                    db      88h, 0, 0, 81h, 07h, 14h, 0FFh, 10h, 0, 8Dh, 17h, 17h, 17h, 0
                    db      0D7h, 85h, 88h, 0FFh, 20h, 0, 88h, 0FFh, 0Fh, 0
; 10 |     ▜█                 █  █
                    db      88h, 0, 0, 0, 81h, 07h, 17h, 0FFh, 10h, 0, 8Dh, 17h, 0, 85h
                    db      0D7h, 85h, 88h, 0FFh, 20h, 0, 88h, 0FFh, 0Fh, 0
; 11 |      ▜             .   ▀▀▀█
                    db      88h, 0FFh, 04h, 0, 81h, 07h, 0FFh, 0Dh, 0, 2Eh, 0, 0, 8Dh, 03h
                    db      03h, 03h, 0D7h, 85h, 88h, 0FFh, 20h, 0, 88h, 0FFh, 0Fh, 0
; 12 |                         ▗▄█
                    db      88h, 0FFh, 17h, 0, 85h, 04h, 14h, 0D7h, 85h, 88h, 0FFh, 20h, 0
                    db      88h, 0FFh, 0Fh, 0
; 13 |                          ▜█       ▝▀▜██▀▀
                    db      88h, 0FFh, 17h, 0, 85h, 0, 07h, 0D7h, 85h, 88h, 0FFh, 04h, 0
                    db      85h, 0C2h, 0C3h, 0C7h, 0D7h, 0D7h, 0C3h, 0C3h, 85h, 88h, 0FFh
                    db      12h, 0, 88h, 0FFh, 0Fh, 0
; 14 | OOOOOOOOOOOO            ▗██          █▌
                    db      84h, 0FFh, 0Ch, 4Fh, 84h, 88h, 0FFh, 09h, 0, 85h, 04h, 17h
                    db      0D7h, 85h, 88h, 0FFh, 07h, 0, 88h, 17h, 11h, 0FFh, 16h, 0, 88h
                    db      0FFh, 0Fh, 0
; 15 |   ▚                       ▞          █▌
                    db      88h, 0, 81h, 05h, 0FFh, 17h, 0, 0D2h, 84h, 88h, 0FFh, 07h, 0
                    db      88h, 17h, 11h, 0FFh, 16h, 0, 88h, 0FFh, 0Fh, 0
; 16 |   ▀▜▖                     ▞          █▌
                    db      88h, 0, 81h, 03h, 07h, 10h, 0FFh, 15h, 0, 0D2h, 84h, 88h, 0FFh
                    db      07h, 0, 88h, 17h, 11h, 0FFh, 16h, 0, 88h, 0FFh, 0Fh, 0
; 17 | .   ▜▙        .           ▞          █▌
                    db      88h, 2Eh, 0, 0, 81h, 07h, 15h, 0FFh, 08h, 0, 2Eh, 0FFh, 0Bh, 0
                    db      0D2h, 84h, 88h, 0FFh, 07h, 0, 88h, 17h, 11h, 0FFh, 16h, 0, 88h
                    db      0FFh, 0Fh, 0
; 18 |                           ▞          █▌
                    db      88h, 0FFh, 1Ah, 0, 0D2h, 84h, 88h, 0FFh, 07h, 0, 88h, 17h, 11h
                    db      0FFh, 16h, 0, 88h, 0FFh, 0Fh, 0
; 19 |                           ▞          █▌
                    db      88h, 0FFh, 1Ah, 0, 0D2h, 84h, 88h, 0FFh, 07h, 0, 88h, 17h, 11h
                    db      0FFh, 16h, 0, 88h, 0FFh, 0Fh, 0
; 20 |                           ▞        ▟████▖
                    db      88h, 0FFh, 1Ah, 0, 0D2h, 84h, 88h, 0FFh, 05h, 0, 85h, 16h
                    db      0FFh, 04h, 17h, 10h, 85h, 88h, 0FFh, 12h, 0, 88h, 0FFh, 0Fh, 0
; 21 |                    ▗▟████████████████████████████████████████
                    db      88h, 0FFh, 13h, 0, 04h, 0D6h, 0FFh, 28h, 0D7h, 88h, 0FFh, 0Fh
                    db      0
; 22 |                     ▀▀
                    db      88h, 0FFh, 14h, 0, 0C3h, 0C3h, 0FFh, 37h, 0
; 23 |
                    db      88h, 0FFh, 0EDh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 3: ГЛАВНЫЙ ЗАЛ ---
                    org     5600h
room_3:             db      3
                    db      0, 0, 'glawnyj', 0, 'zal', 0, 0, 0, 0, 0FEh, 0FFh  ; ГЛАВНЫЙ ЗАЛ
;  0 | █████████████████████████████████████████████▛▘
                    db      88h, 0FFh, 2Dh, 0D7h, 13h, 01h, 0FFh, 1Fh, 0
;  1 | █▘     O     ▜█▘    ▜▘   ▜█▘    O           █    .
                    db      17h, 01h, 0FFh, 05h, 0, 4Fh, 0FFh, 04h, 0, 84h, 07h, 17h, 01h
                    db      0FFh, 04h, 0, 07h, 01h, 0, 0, 0, 07h, 17h, 01h, 0, 88h, 0
                    db      0, 4Fh, 0FFh, 0Bh, 0, 0D7h, 0FFh, 04h, 0, 2Eh, 0FFh, 1Ch, 0
;  2 | ▘      O            ▐           O           █         @%@@$@
                    db      01h, 0FFh, 06h, 0, 4Fh, 0FFh, 0Bh, 0, 84h, 06h, 0, 88h, 0FFh
                    db      09h, 0, 4Fh, 0FFh, 0Bh, 0, 0D7h, 0FFh, 09h, 0, '@%@@$@', 0FFh
                    db      11h, 0
;  3 |        O          ▗▀▜▀▚         O           █        @@@$@$@@
                    db      88h, 0FFh, 07h, 0, 4Fh, 0FFh, 09h, 0, 85h, 04h, 03h, 07h, 03h
                    db      05h, 0, 88h, 0FFh, 07h, 0, 4Fh, 0FFh, 0Bh, 0, 0D7h, 0FFh, 08h
                    db      0, '@@@$@$@@', 0FFh, 10h, 0
;  4 |      █████         ▗█▙        █████        ▟█▙         $@@@@
                    db      88h, 0FFh, 04h, 0, 8Dh, 0FFh, 05h, 17h, 0, 88h, 0FFh, 06h, 0
                    db      85h, 04h, 17h, 15h, 0, 0, 88h, 0FFh, 04h, 0, 8Dh, 0FFh, 05h
                    db      17h, 0, 88h, 0FFh, 06h, 0, 16h, 0D7h, 15h, 0FFh, 09h, 0, 24h
                    db      0FFh, 04h, 40h, 0FFh, 11h, 0
;  5 |      ▐▙█▟▌          ▝         ▐▙█▟▌         X
                    db      88h, 0FFh, 04h, 0, 8Dh, 06h, 15h, 17h, 16h, 11h, 0, 88h, 0FFh
                    db      07h, 0, 84h, 02h, 0, 88h, 0FFh, 06h, 0, 8Dh, 06h, 15h, 17h
                    db      16h, 11h, 0, 88h, 0FFh, 07h, 0, 58h, 8Ch, 88h, 0FFh, 1Eh, 0
;  6 |       ▜█▛                      ▜█▛          X              .
                    db      88h, 0FFh, 05h, 0, 8Dh, 07h, 17h, 13h, 0, 88h, 0FFh, 13h, 0
                    db      8Dh, 07h, 17h, 13h, 0, 88h, 0FFh, 08h, 0, 58h, 8Ch, 88h, 0FFh
                    db      0Ch, 0, 2Eh, 0FFh, 11h, 0
;  7 |                                             X
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0FFh, 1Eh, 0
;  8 |                                             X
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0FFh, 1Eh, 0
;  9 |                                             X     .
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0, 0, 0, 2Eh, 0FFh, 1Ah, 0
; 10 |                                             X
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0FFh, 1Eh, 0
; 11 |                                             X
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0FFh, 1Eh, 0
; 12 |                                             X          .
                    db      88h, 0FFh, 2Ch, 0, 58h, 8Ch, 88h, 0FFh, 08h, 0, 2Eh, 0FFh, 15h
                    db      0
; 13 |                                           ▝▜█▛▘
                    db      88h, 0FFh, 2Ah, 0, 0C2h, 0C7h, 0D7h, 0D3h, 0C1h, 0FFh, 1Eh, 0
; 14 |                                             █
                    db      88h, 0FFh, 2Ch, 0, 0D7h, 0FFh, 20h, 0
; 15 |                   ▗▟█▙▖                     █
                    db      88h, 0FFh, 10h, 0, 08h, 85h, 04h, 16h, 17h, 15h, 10h, 85h, 88h
                    db      0FFh, 13h, 0, 0D7h, 0FFh, 20h, 0
; 16 |                   █,█,█  I                  █▀
                    db      88h, 0FFh, 10h, 0, 08h, 85h, 17h, 2Ch, 17h, 2Ch, 17h, 0, 0
                    db      49h, 8Ch, 88h, 0FFh, 0Fh, 0, 85h, 0D7h, 03h, 0FFh, 1Fh, 0
; 17 |                 ▟▌█████▐▙▜                  █
                    db      88h, 0FFh, 0Eh, 0, 08h, 85h, 16h, 11h, 17h, 17h, 7Fh, 17h, 17h
                    db      06h, 15h, 07h, 8Ch, 88h, 0FFh, 0Fh, 0, 85h, 0D7h, 0FFh, 20h, 0
; 18 |                 ▀ ▜▙▄▟▛ ▀▀                  █
                    db      88h, 0FFh, 0Eh, 0, 08h, 85h, 03h, 0, 07h, 15h, 14h, 16h, 13h
                    db      0, 03h, 03h, 8Ch, 88h, 0FFh, 0Fh, 0, 85h, 0D7h, 0FFh, 20h, 0
; 19 |                    ▝▀▘                      █O
                    db      88h, 0FFh, 11h, 0, 08h, 85h, 02h, 03h, 01h, 85h, 88h, 0FFh
                    db      13h, 0, 84h, 0D7h, 4Fh, 0FFh, 1Fh, 0
; 20 |                   ▟▙ ▟▙                     █
                    db      88h, 0FFh, 10h, 0, 08h, 85h, 16h, 15h, 0, 16h, 15h, 85h, 88h
                    db      0FFh, 13h, 0, 0D7h, 0FFh, 20h, 0
; 21 | ████████████████████████████████████████████▛
                    db      88h, 0FFh, 2Ch, 0D7h, 0D3h, 0FFh, 20h, 0
; 22 |   ▝▀▀▀▀▀▀▀▀▀▘                ▀▀▀▀▀▀▀▀▀▀▀
                    db      88h, 0, 0, 02h, 0FFh, 09h, 03h, 01h, 0FFh, 10h, 0, 0FFh, 0Bh
                    db      03h, 0FFh, 25h, 0
; 23 |
                    db      88h, 0FFh, 0EDh, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh

; --- Комната 4: БОЛЬШОЙ БАЛКОН ---
                    org     5900h
room_4:             db      4
                    db      'bolx{oj', 0, 'balkon', 0, 0, 0, 0FEh, 0FFh  ; БОЛЬШОЙ БАЛКОН
;  0 |                                        ,@@,@$,             ▗▄▞
                    db      88h, 0FFh, 27h, 0, ',@@,@$,', 0FFh, 0Ch, 0, 81h, 04h, 0D4h
                    db      12h, 0FFh, 0Fh, 0
;  1 |             .             ▝▜▖         @$$@@@$@@           ▄▀O
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 0Ch, 0, 85h, 02h, 07h, 10h, 0
                    db      88h, 0FFh, 07h, 0, '@$$@@@$@@', 0FFh, 0Ah, 0, 81h, 0D4h, 0C3h
                    db      4Fh, 0FFh, 10h, 0
;  2 |                             █        @@@@$$@@@@@         ▄▘OO▗▘
                    db      88h, 0FFh, 19h, 0, 85h, 0, 0, 17h, 0, 88h, 0FFh, 06h, 0, 0FFh
                    db      04h, '@$$', 0FFh, 05h, 40h, 0FFh, 08h, 0, 81h, 0D4h, 0C1h, 4Fh
                    db      4Fh, 04h, 01h, 0FFh, 0Eh, 0
;  3 |       .                    ▗▛         ""&@@%%@"         ▞▘OOO
                    db      88h, 0FFh, 06h, 0, 2Eh, 0FFh, 12h, 0, 85h, 0, 04h, 13h, 0, 88h
                    db      0FFh, 07h, 0, '""&@@%%@"', 0FFh, 08h, 0, 81h, 0D2h, 01h, 'OOO'
                    db      0FFh, 10h, 0
;  4 |                   @%@@$@  ▝▀                          ▄▛ OOOO
                    db      88h, 0FFh, 12h, 0, '@%@@$@', 0, 85h, 02h, 03h, 0, 0, 88h, 0FFh
                    db      16h, 0, 81h, 0D4h, 0D3h, 0, 0FFh, 04h, 4Fh, 0FFh, 10h, 0
;  5 |                  @@@$@$@@                           ▗▛▘OOOOOO
                    db      88h, 0FFh, 11h, 0, '@@@$@$@@', 0FFh, 1Ah, 0, 81h, 04h, 0D3h
                    db      01h, 0FFh, 06h, 4Fh, 0FFh, 10h, 0
;  6 |                   "$@@@@"       .                   ▌▝▄▖OOOOO
                    db      88h, 0FFh, 12h, 0, 22h, 24h, 0FFh, 04h, 40h, 22h, 0FFh, 07h, 0
                    db      2Eh, 0FFh, 12h, 0, 81h, 0D1h, 02h, 14h, 10h, 0FFh, 05h, 4Fh
                    db      0FFh, 10h, 0
;  7 |                                                    ▐ OO▙▖OOOO
                    db      88h, 0FFh, 33h, 0, 0C6h, 81h, 4Fh, 4Fh, 15h, 10h, 0FFh, 04h
                    db      4Fh, 0FFh, 10h, 0
;  8 |              .                            .        ▐ OOO▝▜▄OO
                    db      88h, 0FFh, 0Dh, 0, 2Eh, 0FFh, 1Ch, 0, 2Eh, 0FFh, 08h, 0, 0C6h
                    db      81h, 'OOO', 02h, 07h, 14h, 4Fh, 4Fh, 0FFh, 10h, 0
;  9 |    .                        .                      ▐ OOOOO▞OO
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 18h, 0, 2Eh, 0FFh, 16h, 0, 0C6h, 81h
                    db      0FFh, 05h, 4Fh, 12h, 4Fh, 4Fh, 0FFh, 10h, 0
; 10 |                                                    ▌OOOOO▞OOO
                    db      88h, 0FFh, 32h, 0, 81h, 0D1h, 0FFh, 05h, 4Fh, 12h, 'OOO', 0FFh
                    db      10h, 0
; 11 |                                                   ▛ OOOO▐OOOO
                    db      88h, 0FFh, 31h, 0, 81h, 0D3h, 81h, 0FFh, 04h, 4Fh, 06h, 0FFh
                    db      04h, 4Fh, 0FFh, 10h, 0
; 12 |                                      .           ▄▘OOOOOO▌OOO
                    db      88h, 0FFh, 25h, 0, 2Eh, 0FFh, 0Ah, 0, 81h, 0D4h, 0C1h, 0FFh
                    db      06h, 4Fh, 11h, 'OOO', 0FFh, 10h, 0
; 13 |                      .                         ▄▀▜OOOOOOO▚O▗▄
                    db      88h, 0FFh, 15h, 0, 2Eh, 0FFh, 18h, 0, 81h, 0D4h, 0C3h, 0C7h
                    db      0FFh, 07h, 4Fh, 05h, 4Fh, 04h, 14h, 0FFh, 10h, 0
; 14 |                                            ▄▄▀▀ OO▀▚OOOOOO▀▘O
                    db      88h, 0FFh, 2Ah, 0, 81h, 0D4h, 0D4h, 0C3h, 0C3h, 0, 4Fh, 4Fh
                    db      03h, 05h, 0FFh, 06h, 4Fh, 03h, 01h, 4Fh, 0FFh, 10h, 0
; 15 |                                          ▐▀ OOOOOOOO▀▖OO▗▖OOO
                    db      88h, 0FFh, 28h, 0, 81h, 0C6h, 0C3h, 81h, 0FFh, 08h, 4Fh, 03h
                    db      10h, 4Fh, 4Fh, 04h, 10h, 'OOO', 0FFh, 10h, 0
; 16 |                                    ▛▀▜▀▜█ OOOOOOOOOOO▝▀▛▀▐OOO
                    db      85h, 0FFh, 23h, 0, 13h, 03h, 07h, 03h, 07h, 0D7h, 81h, 0FFh
                    db      0Bh, 4Fh, 02h, 03h, 13h, 03h, 06h, 'OOO', 0FFh, 10h, 0
; 17 |                                    ▌▗▘▚▐ OOOOOOOOOOOOOOOO▝▖OO
                    db      85h, 0FFh, 23h, 0, 11h, 04h, 01h, 05h, 0C6h, 81h, 0FFh, 10h
                    db      4Fh, 02h, 10h, 4Fh, 4Fh, 0FFh, 10h, 0
; 18 |                                    ▙▘  ▛ OOOOOOOOOOOOOOO▗▖▚▖O
                    db      85h, 0FFh, 23h, 0, 15h, 01h, 0, 0, 0D3h, 81h, 0FFh, 0Fh, 4Fh
                    db      04h, 10h, 05h, 10h, 4Fh, 0FFh, 10h, 0
; 19 |                                    OOOO OOOOOOOOOO▄▖▗▖▗▄▘▝▀▀▘
                    db      84h, 0FFh, 23h, 0, 0FFh, 04h, 4Fh, 81h, 0FFh, 0Ah, 4Fh, 14h
                    db      10h, 04h, 10h, 04h, 14h, 01h, 02h, 03h, 03h, 01h, 0FFh, 10h, 0
; 20 |                                       ▐OOOOOOOOOO▞O▝▘▝▘OOOOOO
                    db      88h, 0FFh, 25h, 0, 81h, 0C6h, 0FFh, 0Ah, 4Fh, 12h, 4Fh, 02h
                    db      01h, 02h, 01h, 0FFh, 06h, 4Fh, 0FFh, 10h, 0
; 21 |             .                     .   ▌OOOOOOO▞▚▟OOOOOOOOOOOO
                    db      88h, 0FFh, 0Ch, 0, 2Eh, 0FFh, 15h, 0, 2Eh, 0, 0, 81h, 0D1h
                    db      0FFh, 07h, 4Fh, 12h, 05h, 16h, 0FFh, 0Ch, 4Fh, 0FFh, 10h, 0
; 22 |    .                                 ▗▘OOOOOO▐OOOOOOOOOOOOOOO
                    db      88h, 0, 0, 0, 2Eh, 0FFh, 20h, 0, 81h, 0C4h, 01h, 0FFh, 06h
                    db      4Fh, 06h, 0FFh, 0Fh, 4Fh, 0FFh, 10h, 0
; 23 |                           .         ▗▛OOOOO▗▄▞OOOOOOOOOOOOOOO
                    db      88h, 0FFh, 1Ah, 0, 2Eh, 0FFh, 08h, 0, 81h, 04h, 0D3h, 0FFh
                    db      05h, 4Fh, 04h, 14h, 12h, 0FFh, 0Fh, 4Fh, 0FFh, 0B0h, 0
; 24 |
; 25 |
; 26 |
                    db      0FEh
