;=============================================================================
; Главный цикл и движение, 1100-1451
;=============================================================================

                    org     1100h

game:               jmp     new_game

; --- Переменные. Значения остались от последнего запуска автора. ---
dizzy_cell:         dw      screen + 31*width + 33  ; адрес левого верхнего угла Dizzy на экране
dizzy_y:            db      02h                 ; строка снизу, 1-18
dizzy_x:            db      1Ah                 ; столбец, 1-55
mode_time:          dw      0002h               ; кадров в этом режиме
                    dw      0100h               ; не используется
jump_up_step:       dw      -width              ; смещение на экране при подъёме
jump_down_step:     dw      width               ; и при спуске
room:               dw      room_14             ; адрес текущей комнаты
mode:               db      03h                 ; 0 стоит, 1 ждёт, 2 влево, 3 вправо, 4-6 прыжок, 7 падает
phase:              db      02h                 ; фаза движения, 80h - спуск в прыжке
move_timer:         db      1Ah                 ; до следующего движения
jump_top:           db      07h                 ; высота прыжка
flame_timer:        db      01h
flame_phase:        db      01h                 ; 1-3
                    ds      4                   ; не используется
bag_left:           dw      obj_start_key + obj_flag  ; первый предмет в сумке, адрес флага
bag_right:          dw      obj_cloak + obj_flag  ; второй
safe_room:          dw      room_14             ; куда вернуться после гибели
safe_y:             db      02h
safe_x:             db      19h
safe_cell:          dw      screen + 31*width + 32
sprite_front:       db      01h                 ; 0FFh - рисовать поверх фона, 1 - за ним
sprite_size:        dw      0906h               ; ширина и высота для erase_trail
health_cell:        dw      screen + 6*width + 67  ; конец полосы здоровья на экране
health_timer:       db      12h
health_change:      db      80h                 ; шагов урона; разряд 7 - лечение
dead:               db      0                   ; 0FFh - здоровье кончилось
life_cell:          dw      screen + 6*width + 55  ; последняя жизнь на панели
immortal:           db      0                   ; 0FFh - черепом куплено бессмертие
jump_delay:         db      0Fh                 ; время кадра прыжка
dizzy_height:       db      05h                 ; размер Dizzy для overlap
dizzy_width:        db      08h
frame_delay:        dw      0050h               ; пауза главного цикла
cave_open:          db      0                   ; комната 4: ход выкопан
wall_blown:         db      0                   ; комната 4: стена взорвана
castle_open:        db      0                   ; комната 2: дверь отперта
denzil_met:         db      0                   ; комната 3: Дензил всё рассказал
denzil_gifts:       db      0                   ; комната 3: отдано трость и книга
lift_timer:         db      0                   ; комната 1: 0 - подъёмник стоит
spider_c_timer:     db      0                   ; комната 10: 80h - паук мёртв
skull_passage:      db      0                   ; комната 6: проход открыт
spider_b_timer:     db      0                   ; комната 6: 80h - паук мёртв
machine_parts:      db      0                   ; комната 8: частей в машине
cloak_open:         db      0                   ; комната 18: стены нет
keeper_met:         db      0                   ; комната 18: разговор был
                    db      0
keeper_keys:        db      0                   ; комната 18: отдано ключей
                    db      0
flag_timer:         db      0                   ; комната 19
                    ds      16                  ; запас
key_mask:           db      1Fh                 ; разрешённые клавиши
no_remember:        db      0                   ; всегда 0: не запоминать место
bag_count:          db      0                   ; предметов в сумке, до двух
sink_timer:         db      08h                 ; до проваливания сквозь облако

poll_keys:          jmp     v_keys

; Новая игра: предметы и яблоки по местам, панель, пять жизней.
new_game:           call    v_clear_screen
                    call    v_video_init
                    call    v_draw_plain
                    lxi     h, objects + obj_home  ; вернуть предметы по местам
                    mvi     b, 10h
                    call    v_reset_objects
                    lxi     h, panel_top
                    lxi     d, screen + 2*width + 8
                    call    v_unpack
                    lxi     h, panel_line
                    lxi     d, shadow + 8*width + 8
                    call    v_unpack
                    mvi     a, 1                ; таймеры
                    sta     move_timer
                    sta     health_timer
                    sta     flame_timer
                    sta     flame_phase
                    sta     sink_timer
                    xra     a
                    sta     mode                ; стоим, живы, ничего не несём
                    sta     dead
                    sta     immortal
                    sta     no_remember
                    sta     bag_count
                    mvi     a, 1Fh
                    sta     key_mask
                    mvi     a, 92h              ; полоса здоровья начинает расти
                    sta     health_change
                    mvi     b, 0
                    call    v_set_mode
                    lxi     h, cave_open
                    lxi     b, 2000h
                    call    v_fill_row
                    lxi     h, screen + 6*width + 59  ; здоровье пусто
                    shld    health_cell
                    lxi     h, screen + 6*width + 55  ; последняя жизнь на панели
                    shld    life_cell
                    lxi     h, screen + 19*width + 32  ; место Dizzy на экране
                    shld    dizzy_cell
                    lxi     h, 25*256 + 14      ; x = 25, y = 14
                    shld    dizzy_y
                    lhld    room_exits + 13*8 + 4  ; комната 14: её нижний выход ведёт в неё же
                    shld    room
                    jmp     enter_room

; Dizzy сдвинулся. Дошёл до края - перейти в соседнюю комнату.
after_move:         call    v_check_floor
                    lhld    dizzy_y
                    call    v_edge
                    jnz     main_loop
                    shld    dizzy_y
                    lhld    dizzy_cell          ; на другой край экрана
                    dad     d
                    shld    dizzy_cell
                    lxi     h, room_exits - 10
                    call    v_room_word
                    shld    room

enter_room:         call    v_sound_init
                    call    v_draw_room
                    jmp     after_move

; Главный цикл: событие «кадр», отрисовка, здоровье, пауза, управление.
main_loop:          mvi     b, 2                ; событие 2: кадр комнаты
                    call    v_event
                    call    v_draw_behind
                    call    v_health
                    lhld    frame_delay
                    mov     b, h
                    mov     c, l
                    call    v_delay
                    lda     mode                ; режим движения
                    cpi     7
                    jz      falling
                    jnc     walk_control
                    cpi     4
                    jnc     jumping

walk_control:       lda     dead
                    ora     a
                    jnz     death
                    call    poll_keys
                    rar
                    jc      key_action
                    rar
                    jc      key_left
                    rar
                    jc      key_right
                    rar
                    jc      key_up
                    rar
                    cc      menu
                    call    v_idle
                    jmp     main_loop

; Пробел: сначала «разговор» (событие 4 с предметом 0), потом сумка.
key_action:         lxi     b, 1800h
                    call    v_delay
                    call    v_draw_plain
                    mvi     c, 0                ; предмет 0 - разговор
                    mvi     b, 4
                    call    v_event
                    call    v_bag
                    mvi     b, 0
                    call    v_set_mode
                    lxi     b, 1F00h
                    call    v_delay
                    jmp     main_loop

key_left:           rar
                    rar
                    jc      key_jump_left
                    call    v_timer
                    jnz     main_loop
                    mvi     m, 16h
                    mvi     b, 2
                    call    v_set_mode
                    call    v_check_move        ; можно ли шагнуть
                    jc      @skip
                    call    v_remember
                    lxi     h, dizzy_x
                    dcr     m
                    lhld    dizzy_cell
                    dcx     h
                    shld    dizzy_cell
@skip:              lxi     h, walk_left - frame_size  ; кадры «влево»

; Следующая фаза шага, 1-3. HL = кадры ходьбы.
step:               lda     phase
                    ani     3
                    call    v_frame
                    inr     a
                    cpi     4
                    jnz     @skip
                    mvi     a, 1
@skip:              sta     phase
                    xchg
                    lhld    dizzy_cell
                    call    v_sprite
                    jmp     after_move

key_right:          rar
                    jc      key_jump_right
                    call    v_timer
                    jnz     main_loop
                    mvi     m, 16h
                    mvi     b, 3
                    call    v_set_mode
                    call    v_check_move
                    jc      @skip
                    call    v_remember
                    lxi     h, dizzy_x
                    inr     m
                    lhld    dizzy_cell
                    inx     h
                    shld    dizzy_cell
@skip:              lxi     h, walk_right - frame_size
                    jmp     step

key_up:             mvi     a, 7
                    call    v_jump_up
                    call    v_remember
                    jmp     main_loop

key_jump_left:      lda     mode
                    cpi     2
                    call    v_jump_height       ; выше, если шли влево
                    call    v_jump_left
                    call    v_remember
                    jmp     main_loop

key_jump_right:     lda     mode
                    cpi     3
                    call    v_jump_height
                    call    v_jump_right
                    call    v_remember
                    jmp     main_loop

; Режимы 4-6: прыжок. Фаза растёт до jump_top - подъём, потом с 81h - спуск.
; Время кадра на подъёме растёт, на спуске убывает: так получается ускорение.
jumping:            call    v_timer
                    jnz     main_loop
                    lxi     d, jump_delay
                    lda     phase
                    cpi     1
                    jnz     @skip2
                    push    psw
                    lda     jump_top
                    mov     b, a
                    mvi     a, 10h
                    sub     b
                    jp      @skip
                    mvi     a, 1
@skip:              stax    d
                    pop     psw
@skip2:             ldax    d
                    mvi     b, 0FFh
                    jm      @skip3
                    mvi     b, 2
@skip3:             add     b
                    cpi     2
                    jc      @skip4
                    cpi     30h
                    jnc     @skip4
                    stax    d
@skip4:             mov     m, a
                    call    v_check_move
                    jnc     @skip5
                    cpi     '@'                 ; облако пропускает снизу вверх
                    jnz     land
                    lda     phase
                    ral
                    jc      land
@skip5:             lda     health_change
                    ani     7Fh
                    lxi     h, phase
                    mov     a, m
                    jnz     @skip7
                    mvi     b, 10h
                    rlc
                    jnc     @skip6
                    mvi     b, 0B0h
@skip6:             rrc
                    add     b
                    mov     b, a                ; высота звука
                    mvi     c, 12h
                    call    v_sound
@skip7:             inr     m
                    jm      jump_down
                    lda     jump_top
                    cmp     m
                    jnz     @skip8
                    mvi     m, 81h              ; вершина, теперь вниз
                    mvi     a, 58h
                    sta     move_timer
                    jmp     main_loop
@skip8:             lhld    jump_up_step        ; смещение подъёма
                    lxi     b, 01B2h
                    jmp     jump_move

jump_down:          lhld    jump_down_step      ; смещение спуска
                    lxi     b, 0FF4Eh

; DE = смещение на экране, B = изменение y, C = 1B2h или 4Eh: младший байт
; смещения вверх или вниз; их разность даёт изменение x.
jump_move:          xchg
                    lxi     h, dizzy_y
                    mov     a, b
                    add     m
                    mov     m, a
                    inx     h
                    mov     a, e
                    sub     c
                    mov     c, a
                    inr     c
                    inr     c
                    add     m
                    mov     m, a
                    lhld    dizzy_cell
                    dad     d
                    shld    dizzy_cell
                    push    h
                    lxi     h, jump_frames - frame_size  ; кадры прыжка
                    mov     a, c
                    call    v_frame
                    xchg
                    pop     h
                    call    v_sprite
                    jmp     after_move

land:               mvi     b, 0
                    call    v_set_mode
                    call    v_sound_init
                    jmp     after_move

; Режим 7: падение по строке за раз.
falling:            call    v_timer
                    jnz     main_loop
                    mvi     m, 14h
                    lxi     h, dizzy_y
                    dcr     m
                    lhld    dizzy_cell
                    lxi     d, width
                    dad     d
                    shld    dizzy_cell
                    lxi     d, sprite_fall
                    call    v_sprite
                    jmp     after_move

; Здоровье кончилось. С черепом (immortal) жизнь не отнимается.
death:              lda     immortal
                    ora     a
                    jnz     respawn
@loop:              lhld    dizzy_cell
                    lxi     d, sprite_dead
                    call    v_sprite
                    mvi     d, 10h
                    call    v_pause_keys
                    call    poll_keys
                    rar
                    jnc     @loop
                    lhld    life_cell           ; погасить деление жизни
                    mvi     m, 0
                    dcx     h
                    mov     a, l
                    cpi     6                   ; жизней больше нет
                    jz      new_game
                    shld    life_cell

; Вернуться туда, где Dizzy последний раз был цел.
respawn:            xra     a
                    sta     dead
                    mvi     a, 92h
                    sta     health_change
                    mvi     b, 0
                    call    v_set_mode
                    lhld    safe_y
                    shld    dizzy_y             ; место
                    lhld    safe_cell
                    shld    dizzy_cell
                    lhld    safe_room
                    shld    room                ; комната
                    jmp     enter_room

; Хвост прежней версии подпрограммы show_message: те же команды, другие
; адреса переходов.
stale_print:        db      19h, 0CDh, 0FCh, 16h, 0F9h, 0Dh, 0C2h, 3Fh
                    db      19h, 0E1h, 01h, 4Eh, 0, 09h, 0E5h, 13h
                    db      0C3h, 24h, 19h, 0FEh, 09h, 0C2h, 4Eh, 19h
                    db      13h, 1Ah, 4Fh, 06h, 0, 09h, 13h, 0C3h
                    db      24h, 19h, 77h, 23h, 13h
