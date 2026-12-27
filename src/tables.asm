;=============================================================================
; Панель, спрайты, карта комнат, таблица обработчиков, кадры Dizzy, 6B00-7392
;=============================================================================

                    org     6B00h

; Панель: рамка, имя игры, жизни, здоровье, счёт яблок
;  0 | @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
panel_top:          db      85h, 0FFh, 3Ch, 40h, 85h, 0FFh, 10h, 0
;  1 | @    ▗███▖    ▄▄▖ ▗▄▄ ▗▄▄▖▗▄▄▖▗  ▗  @@@@@@@@@@@@@@@@@@@@@@@@
                    db      85h, 40h, 0, 88h, 0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0, 0
                    db      81h, 14h, 14h, 10h, 0, 04h, 14h, 14h, 0, 04h, 14h, 14h, 10h
                    db      04h, 14h, 14h, 10h, 04h, 0, 0, 04h, 0, 85h, 0FFh, 18h, 40h
                    db      85h, 0FFh, 10h, 0
;  2 | @    █.█.█ ▄  ▌ ▝▖ ▐    ▞   ▞  ▚▗▘  @                      @
                    db      85h, 40h, 0, 88h, 0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 14h, 0
                    db      81h, 11h, 0, 02h, 10h, 0, 06h, 0FFh, 04h, 0, 12h, 0, 0, 0
                    db      12h, 0, 0, 05h, 04h, 01h, 0, 0, 40h, 85h, 86h, 0FFh, 13h, 0
                    db      85h, 40h, 85h, 0FFh, 10h, 0
;  3 | @  ▟▌▛███▜▐▛  ▌ ▗▘ ▐   ▞   ▞    ▌   @@@@@@@@@@@@@@@@@@@@@@@@
                    db      85h, 40h, 0, 88h, 16h, 11h, 13h, 17h, 7Fh, 17h, 07h, 06h, 13h
                    db      0, 81h, 11h, 0, 04h, 01h, 0, 06h, 0, 0, 0, 12h, 0, 0
                    db      0, 12h, 0FFh, 04h, 0, 11h, 0, 0, 85h, 0FFh, 18h, 40h, 85h
                    db      0FFh, 10h, 0
;  4 | @  ▀ ▜▖ ▗▛    ▀▀▘ ▝▀▀ ▝▀▀ ▝▀▀▘  ▘   @  00  ▐▐▐▐            @
                    db      85h, 40h, 0, 88h, 03h, 0, 07h, 10h, 0, 04h, 13h, 0, 0, 0
                    db      81h, 03h, 03h, 01h, 0, 02h, 03h, 03h, 0, 02h, 03h, 03h, 0, 02h
                    db      03h, 03h, 01h, 0, 0, 01h, 0, 0, 0, 40h, 85h, 8Ch, 30h, 30h
                    db      0, 84h, 0FFh, 04h, 06h, 0, 0, 81h, 0FFh, 09h, 0, 40h, 85h
                    db      0FFh, 10h, 0
;  5 | @@@@  ▝▀▘  @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
                    db      85h, 0FFh, 04h, 40h, 0, 88h, 02h, 03h, 01h, 0, 85h, 0FFh, 31h
                    db      40h, 85h, 0FEh
                    ds      7 (0FEh)

; Строка под панелью
;  0 | ЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖ       THEDARK DESIGN      ЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖ
panel_line:         db      8Dh, 0FFh, 10h, 76h, 0, 84h, 0FFh, 03h, 0, '  THEDARK DESIGN '
                    db      0FFh, 04h, 0, 8Dh, 0FFh, 12h, 76h, 0FFh, 11h, 0
;  1 | ЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖЖ
                    db      0FFh, 3Dh, 76h, 0FEh
                    ds      8

text_ladder:        db      0Dh
                    db      09h, 04h, 'lestnica ne velaet', 0Dh  ; ЛЕСТНИЦА НЕ ЖЕЛАЕТ
                    db      0Dh
                    db      09h, 04h, 'zdesx ostawatxsq !', 0Ah  ; ЗДЕСЬ ОСТАВАТЬСЯ !
                    ds      4 (0FEh)

text_apple:         db      0Dh
                    db      0Dh
                    db      09h, 04h, 'sku{aj |to qblo~ko !', 0Ah  ; СКУШАЙ ЭТО ЯБЛОЧКО !
                    db      0FEh
                    ds      6

; Надпись в сумке: «ОТДАЕТ / НЕ / НИЧЕГО»
text_give:          db      'otdaet', 0Dh       ; ОТДАЕТ
                    db      0, 0Dh
                    db      0, 0, 6Eh, 65h, 0Dh  ; НЕ
                    db      0, 0Dh
                    db      'ni~ego'            ; НИЧЕГО
                    ds      10 (0FEh)

; Огонь, три кадра по 10 байтов
flame_frames:       db      07h, 11h, 0Dh       ; |▜▌|
                    db      04h, 15h, 0Dh       ; |▗▙|
                    db      12h, 04h            ; |▞▗|
                    db      0FEh, 0FEh
                    db      07h, 11h, 0Dh       ; |▜▌|
                    db      06h, 15h, 0Dh       ; |▐▙|
                    db      01h, 10h            ; |▘▖|
                    db      0FEh, 0FEh
                    db      06h, 13h, 0Dh       ; |▐▛|
                    db      16h, 15h, 0Dh       ; |▟▙|
                    db      04h, 0              ; |▗ |
                    ds      4 (0FEh)

; Подставка факела
sprite_torch:       db      88h, 02h, 01h, 20h, 81h, 0Dh  ; | ▝▘  |
                    db      88h, 07h, 13h, 20h, 81h, 0Dh  ; | ▜▛  |
                    db      88h, 17h, 17h, 20h, 81h, 0Dh  ; | ██  |
                    db      81h, 0Dh
                    db      81h, 0Dh
                    db      81h
                    ds      9 (0FEh)

; Яблоко
sprite_apple:       db      84h, 1Eh, 1Eh, 1Eh, 1Eh, 20h, 88h, 0Dh  ; | ⌐⌐⌐⌐  |
                    db      84h, 20h, 1Eh, 1Eh, 20h, 88h  ; |  ⌐⌐  |
                    db      0FEh, 0FEh

; Паук. Пустая строка сверху и нить снизу стирают след
sprite_spider:      db      0, 0, 0, 0, 0, 0, 0, 0Dh
                    db      0, 28h, 0, 03h, 0, 29h, 0, 0Dh  ; | ( ▀ ) |
                    db      0, 0, 12h, 17h, 05h, 0, 0, 0Dh  ; |  ▞█▚  |
                    db      04h, 03h, 10h, 30h, 04h, 03h, 10h, 0Dh  ; |▗▀▖0▗▀▖|
                    db      0, 0, 0, 3Ah, 0, 0, 0  ; |   :   |
                    ds      9 (0FEh)

; Облако
sprite_cloud:       db      'OOOOOO', 0Dh       ; |OOOOOO|
                    db      15h, 01h, 0, 0, 05h, 15h, 0Dh  ; |▙▘  ▚▙|
                    db      11h, 04h, 01h, 05h, 0, 11h, 0Dh  ; |▌▗▘▚ ▌|
                    db      13h, 03h, 07h, 03h, 03h, 13h  ; |▛▀▜▀▀▛|
                    ds      5 (0FEh)

; Спрайт, на который нет ссылок
sprite_unused:      db      13h, 81h, 88h, 0, 0, 0, 0, 0, 0, 0Dh  ; |▛        |
                    db      04h, 17h, 14h, 0, 88h, 0, 0, 0, 0, 0Dh  ; |▗█▄      |
                    db      81h, 04h, 13h, 84h, 01h, 13h, 0, 88h, 0, 0Dh  ; | ▗▛ ▘▛   |
                    db      81h, 84h, 02h, 13h, 17h, 17h, 11h, 0, 88h, 0Dh  ; |  ▝▛██▌  |
                    db      81h, 84h, 16h, 17h, 16h, 15h, 0, 88h, 0, 0Dh  ; |  ▟█▟▙   |
                    db      81h, 0, 84h, 14h, 0, 88h, 0, 0, 0  ; |   ▄     |
                    ds      5 (0FEh)

; Удар в комнате 8
sprite_shock:       db      83h, 0, 04h, 16h, 11h, 0Dh  ; |  ▗▟▌|
                    db      83h, 0, 02h, 10h, 10h, 0Dh  ; |  ▝▖▖|
                    db      83h, 02h, 13h, 03h, 0, 0Dh  ; | ▝▛▀ |
                    db      83h, 0, 02h, 10h, 0, 0Dh  ; |  ▝▖ |
                    db      83h, 02h, 10h, 0, 0  ; | ▝▖  |
                    db      0FEh, 0FEh, 0FEh

; Падающий череп
sprite_skull:       db      0, 0, 15h, 11h, 30h, 0Dh  ; |  ▙▌0|
                    db      0, 05h, 16h, 14h, 01h, 0Dh  ; | ▚▟▄▘|
                    db      30h, 04h, 14h, 14h, 0  ; |0▗▄▄ |
                    db      0FEh
                    ds      14

; Флаг на вершине, кадр 1
sprite_flag_1:      db      07h, 17h, 17h, 13h, 03h, 0Dh  ; |▜██▛▀|
                    db      17h, 12h, 16h, 17h, 17h, 0Dh  ; |█▞▟██|
                    db      13h, 17h, 13h, 17h, 17h, 0Dh  ; |▛█▛██|
                    db      14h, 0, 0, 16h, 17h, 0Dh  ; |▄  ▟█|
                    db      0, 0, 0, 0, 0
                    db      0FEh, 0FEh, 0FEh

; Кадр 2
sprite_flag_2:      db      13h, 0, 0, 07h, 17h, 0Dh  ; |▛  ▜█|
                    db      17h, 15h, 17h, 17h, 17h, 0Dh  ; |█▙███|
                    db      15h, 07h, 05h, 17h, 17h, 0Dh  ; |▙▜▚██|
                    db      16h, 17h, 17h, 15h, 14h, 0Dh  ; |▟██▙▄|
                    db      0, 14h, 14h, 0, 0   ; | ▄▄  |
                    db      0FEh, 0FEh, 0FEh

                    org     6E80h
; Соседи каждой комнаты: сверху, справа, снизу, слева.
room_exits:         dw      room_1, room_2, room_5, room_1  ; комната 1
                    dw      room_2, room_3, room_6, room_1  ; комната 2
                    dw      room_3, room_4, room_3, room_2  ; комната 3
                    dw      room_4, room_18, room_8, room_3  ; комната 4
                    dw      room_1, room_6, room_9, room_19  ; комната 5
                    dw      room_2, room_7, room_10, room_5  ; комната 6
                    dw      room_7, room_8, room_11, room_6  ; комната 7
                    dw      room_4, room_5, room_12, room_7  ; комната 8
                    dw      room_5, room_10, room_13, room_9  ; комната 9
                    dw      room_6, room_11, room_14, room_9  ; комната 10
                    dw      room_7, room_12, room_15, room_10  ; комната 11
                    dw      room_8, room_12, room_16, room_11  ; комната 12
                    dw      room_9, room_14, room_13, room_13  ; комната 13
                    dw      room_10, room_15, room_14, room_13  ; комната 14
                    dw      room_11, room_16, room_17, room_14  ; комната 15
                    dw      room_12, room_16, room_16, room_15  ; комната 16
                    dw      room_17, room_17, room_15, room_17  ; комната 17
                    dw      room_18, room_18, room_18, room_4  ; комната 18
                    dw      room_19, room_5, room_19, room_19  ; комната 19

                    org     6F40h
; Обработчики событий каждой комнаты: _enter, _frame, _solid, _item.
room_handlers:      dw      bridge_enter, bridge_frame, bridge_solid, bridge_item  ; комната 1
                    dw      castle_enter, castle_frame, castle_solid, castle_item  ; комната 2
                    dw      hall_enter, hall_frame, bridge_solid, hall_item  ; комната 3
                    dw      balcony_enter, balcony_frame, balcony_solid, balcony_item  ; комната 4
                    dw      forester_enter, forester_frame, forester_solid, forester_item  ; комната 5
                    dw      danger_enter, danger_frame, danger_solid, danger_item  ; комната 6
                    dw      house_enter, house_frame, house_solid, house_item  ; комната 7
                    dw      dead_east_enter, dead_east_frame, forester_solid, dead_east_item  ; комната 8
                    dw      illusion_enter, illusion_frame, illusion_solid, illusion_item  ; комната 9
                    dw      snoglov_enter, snoglov_frame, snoglov_solid, snoglov_item  ; комната 10
                    dw      dead_west_enter, dead_west_frame, dead_west_solid, dead_west_item  ; комната 11
                    dw      ledge_enter, ledge_frame, dead_west_solid, ledge_item  ; комната 12
                    dw      friday_enter, friday_frame, friday_solid, friday_item  ; комната 13
                    dw      beginning_enter, beginning_frame, beginning_solid, beginning_item  ; комната 14
                    dw      hell_gate_enter, hell_gate_frame, hell_gate_solid, hell_gate_item  ; комната 15
                    dw      grotto_enter, grotto_frame, friday_solid, grotto_item  ; комната 16
                    dw      cave_enter, cave_frame, cave_solid, cave_item  ; комната 17
                    dw      wardrobe_enter, wardrobe_frame, wardrobe_solid, wardrobe_item  ; комната 18
                    dw      peak_enter, peak_frame, peak_solid, peak_item  ; комната 19

                    org     7000h
; Dizzy: 15 кадров по frame_size байтов.

; Идёт вправо, три кадра
walk_right:         db      0, 02h, 17h, 10h, 0, 02h, 17h, 01h, 0, 0Dh  ; | ▝█▖ ▝█▘ |
                    db      0, 0, 04h, 02h, 03h, 01h, 0, 14h, 0, 0Dh  ; |  ▗▝▀▘ ▄ |
                    db      03h, 01h, 06h, 17h, 17h, 14h, 10h, 0, 0, 0Dh  ; |▀▘▐██▄▖  |
                    db      04h, 14h, 06h, 17h, 13h, 17h, 17h, 0, 0, 0Dh  ; |▗▄▐█▛██  |
                    db      0, 0, 17h, 17h, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  ███.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

                    db      0, 0, 02h, 17h, 10h, 06h, 15h, 0, 0, 0Dh  ; |  ▝█▖▐▙  |
                    db      0, 0, 0, 04h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▗▀▘   |
                    db      06h, 13h, 06h, 17h, 17h, 14h, 10h, 0, 0, 0Dh  ; |▐▛▐██▄▖  |
                    db      0, 14h, 06h, 17h, 13h, 17h, 17h, 0, 0, 0Dh  ; | ▄▐█▛██  |
                    db      0, 0, 17h, 17h, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  ███.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

                    db      0, 0, 06h, 17h, 12h, 17h, 10h, 0, 0, 0Dh  ; |  ▐█▞█▖  |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      0, 17h, 01h, 17h, 17h, 14h, 10h, 0, 0, 0Dh  ; | █▘██▄▖  |
                    db      0, 04h, 10h, 17h, 13h, 17h, 17h, 0, 0, 0Dh  ; | ▗▖█▛██  |
                    db      0, 0, 17h, 17h, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  ███.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Идёт влево, три кадра
walk_left:          db      0, 02h, 17h, 01h, 0, 04h, 17h, 01h, 0, 0Dh  ; | ▝█▘ ▗█▘ |
                    db      0, 14h, 0, 02h, 03h, 01h, 10h, 0, 0, 0Dh  ; | ▄ ▝▀▘▖  |
                    db      0, 0, 04h, 14h, 17h, 17h, 15h, 02h, 03h, 0Dh  ; |  ▗▄██▙▝▀|
                    db      0, 0, 17h, 17h, 07h, 17h, 11h, 14h, 10h, 0Dh  ; |  ██▜█▌▄▖|
                    db      0, 0, 17h, 2Eh, 17h, 17h, 17h, 0, 0, 0Dh  ; |  █.███  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 20h, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

                    db      0, 0, 16h, 11h, 04h, 17h, 01h, 0, 0, 0Dh  ; |  ▟▌▗█▘  |
                    db      0, 0, 0, 02h, 03h, 10h, 0, 0, 0, 0Dh  ; |   ▝▀▖   |
                    db      0, 0, 04h, 14h, 17h, 17h, 11h, 07h, 11h, 0Dh  ; |  ▗▄██▌▜▌|
                    db      0, 0, 17h, 17h, 07h, 17h, 11h, 14h, 0, 0Dh  ; |  ██▜█▌▄ |
                    db      0, 0, 17h, 2Eh, 17h, 17h, 17h, 0, 0, 0Dh  ; |  █.███  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

                    db      0, 0, 04h, 17h, 05h, 17h, 11h, 0, 0, 0Dh  ; |  ▗█▚█▌  |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      0, 0, 04h, 14h, 17h, 17h, 02h, 17h, 0, 0Dh  ; |  ▗▄██▝█ |
                    db      0, 0, 17h, 17h, 07h, 17h, 04h, 10h, 0, 0Dh  ; |  ██▜█▗▖ |
                    db      0, 0, 17h, 2Eh, 17h, 17h, 17h, 0, 0, 0Dh  ; |  █.███  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Прыжок влево, вверх, вправо
jump_frames:        db      0, 0, 0, 04h, 17h, 04h, 17h, 01h, 0, 0Dh  ; |   ▗█▗█▘ |
                    db      0, 0, 0, 02h, 05h, 10h, 14h, 0, 0, 0Dh  ; |   ▝▚▖▄  |
                    db      0, 0, 04h, 14h, 17h, 17h, 11h, 07h, 11h, 0Dh  ; |  ▗▄██▌▜▌|
                    db      0, 0, 17h, 17h, 07h, 17h, 11h, 14h, 0, 0Dh  ; |  ██▜█▌▄ |
                    db      0, 0, 17h, 2Eh, 07h, 17h, 17h, 0, 0, 0Dh  ; |  █.▜██  |
                    db      0, 0, 04h, 17h, 17h, 15h, 10h, 0, 0  ; |  ▗██▙▖  |
                    db      0FEh, 0FEh

                    db      0, 04h, 17h, 01h, 0, 02h, 17h, 10h, 0, 0Dh  ; | ▗█▘ ▝█▖ |
                    db      0, 0, 04h, 02h, 03h, 01h, 10h, 0, 0, 0Dh  ; |  ▗▝▀▘▖  |
                    db      17h, 01h, 07h, 15h, 14h, 16h, 13h, 02h, 17h, 0Dh  ; |█▘▜▙▄▟▛▝█|
                    db      04h, 10h, 17h, 07h, 7Fh, 13h, 17h, 04h, 10h, 0Dh  ; |▗▖█▜█▛█▗▖|
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  █.█.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

                    db      0, 02h, 17h, 10h, 17h, 10h, 0, 0, 0, 0Dh  ; | ▝█▖█▖   |
                    db      0, 0, 14h, 04h, 12h, 01h, 0, 0, 0, 0Dh  ; |  ▄▗▞▘   |
                    db      0, 13h, 06h, 17h, 17h, 14h, 10h, 0, 0, 0Dh  ; | ▛▐██▄▖  |
                    db      0, 14h, 06h, 17h, 13h, 17h, 17h, 0, 0, 0Dh  ; | ▄▐█▛██  |
                    db      0, 0, 17h, 17h, 13h, 2Eh, 17h, 0, 0, 0Dh  ; |  ██▛.█  |
                    db      0, 0, 04h, 16h, 17h, 17h, 10h, 0, 0  ; |  ▗▟██▖  |
                    db      0FEh, 0FEh

; Топает ногой
sprite_tap:         db      0, 0, 16h, 17h, 0, 03h, 03h, 0, 0, 0Dh  ; |  ▟█ ▀▀  |
                    db      0, 0, 0, 02h, 03h, 15h, 10h, 0, 0, 0Dh  ; |   ▝▀▙▖  |
                    db      03h, 0, 07h, 14h, 14h, 14h, 13h, 0, 0, 0Dh  ; |▀ ▜▄▄▄▛  |
                    db      16h, 11h, 17h, 17h, 7Fh, 17h, 17h, 02h, 17h, 0Dh  ; |▟▌█████▝█|
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 04h, 10h, 0Dh  ; |  █.█.█▗▖|
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Жуёт
sprite_chew:        db      0, 0, 16h, 17h, 0, 17h, 15h, 0, 0, 0Dh  ; |  ▟█ █▙  |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      03h, 0, 07h, 15h, 14h, 16h, 13h, 0, 03h, 0Dh  ; |▀ ▜▙▄▟▛ ▀|
                    db      16h, 11h, 17h, 07h, 7Fh, 13h, 17h, 06h, 15h, 0Dh  ; |▟▌█▜█▛█▐▙|
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  █.█.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Стоит
sprite_stand:       db      0, 0, 16h, 17h, 0, 17h, 15h, 0, 0, 0Dh  ; |  ▟█ █▙  |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      03h, 0, 07h, 10h, 0, 04h, 13h, 0, 03h, 0Dh  ; |▀ ▜▖ ▗▛ ▀|
                    db      16h, 11h, 13h, 17h, 7Fh, 17h, 07h, 06h, 15h, 0Dh  ; |▟▌▛███▜▐▙|
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  █.█.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Падает
sprite_fall:        db      0, 0, 16h, 17h, 0, 17h, 15h, 0, 0, 0Dh  ; |  ▟█ █▙  |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      03h, 0, 07h, 15h, 0, 16h, 13h, 0, 03h, 0Dh  ; |▀ ▜▙ ▟▛ ▀|
                    db      16h, 11h, 17h, 07h, 7Fh, 13h, 17h, 06h, 15h, 0Dh  ; |▟▌█▜█▛█▐▙|
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  █.█.█  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh

; Кадр, на который нет ссылок
sprite_unused_2:    db      0, 0, 02h, 17h, 17h, 17h, 01h, 0, 0, 0Dh  ; |  ▝███▘  |
                    db      0, 0, 17h, 2Eh, 17h, 2Eh, 17h, 0, 0, 0Dh  ; |  █.█.█  |
                    db      07h, 11h, 17h, 15h, 14h, 16h, 17h, 06h, 13h, 0Dh  ; |▜▌█▙▄▟█▐▛|
                    db      14h, 0, 16h, 07h, 17h, 13h, 15h, 0, 14h, 0Dh  ; |▄ ▟▜█▛▙ ▄|
                    db      0, 0, 0, 04h, 14h, 10h, 0, 0, 0, 0Dh  ; |   ▗▄▖   |
                    db      0, 0, 07h, 17h, 0, 17h, 13h, 0, 0  ; |  ▜█ █▛  |
                    db      0FEh, 0FEh

; Погиб
sprite_dead:        db      0, 04h, 17h, 11h, 0, 06h, 17h, 10h, 0, 0Dh  ; | ▗█▌ ▐█▖ |
                    db      0, 0, 0, 02h, 03h, 01h, 0, 0, 0, 0Dh  ; |   ▝▀▘   |
                    db      17h, 01h, 07h, 10h, 0, 04h, 13h, 02h, 17h, 0Dh  ; |█▘▜▖ ▗▛▝█|
                    db      04h, 10h, 17h, 17h, 7Fh, 17h, 17h, 04h, 10h, 0Dh  ; |▗▖█████▗▖|
                    db      0, 0, 17h, 7Fh, 17h, 7Fh, 17h, 0, 0, 0Dh  ; |  █████  |
                    db      0, 0, 04h, 17h, 17h, 17h, 10h, 0, 0  ; |  ▗███▖  |
                    db      0FEh, 0FEh
