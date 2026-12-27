;=============================================================================
; Экран, звук, спрайты, столкновения, предметы, 1B00-204D
;
; Сначала таблица переходов: другие части программы вызывают только её.
;=============================================================================

                    org     1B00h

v_clear_screen:     jmp     clear_screen

v_clear_range:      jmp     clear_range

v_sound_init:       jmp     sound_init

v_delay:            jmp     delay

v_sound:            jmp     sound

v_cmp_hl_de:        jmp     cmp_hl_de

v_fill_row:         jmp     fill_row

v_fill_column:      jmp     fill_column

v_show:             jmp     show

v_video_init:       jmp     video_init

v_sprite:           jmp     sprite

v_draw_plain:       jmp     draw_plain

v_draw_behind:      jmp     draw_behind

v_unpack:           jmp     unpack

v_edge:             jmp     edge

v_overlap:          jmp     overlap

v_scan_shifted:     jmp     scan_shifted

v_scan:             jmp     scan

v_event:            jmp     event

v_check_move:       jmp     check_move

v_keys:             jmp     keys

v_set_mode:         jmp     set_mode

v_near:             jmp     near

v_exit:             jmp     exit_game

v_remember:         jmp     remember

v_frame:            jmp     frame

v_jump_height:      jmp     jump_height

v_timer:            jmp     timer

v_window:           jmp     window

v_slots:            jmp     slots

v_mono:             jmp     mono

v_here:             jmp     here

v_place:            jmp     place

v_reset_objects:    jmp     reset_objects

v_draw_objects:     jmp     draw_objects

v_find_object:      jmp     find_object

v_room_word:        jmp     room_word

v_list_bag:         jmp     list_bag

v_dma_stop:         jmp     dma_stop

clear_screen:       lxi     h, screen
                    lxi     d, screen + 0AFFh

clear_range:        mvi     m, 0
                    inx     h
                    call    cmp_hl_de
                    jnz     clear_range
                    ret

; Таймер ВИ53: канал 0 - тон, канал 1 - постоянный делитель, канал 2 -
; длительность. Начальные режимы.
sound_init:         push    h
                    lxi     h, timer_mode
                    mvi     m, 26h
                    mvi     m, 66h
                    mvi     m, 90h
                    dcx     h
                    dcx     h
                    mvi     m, 45h
                    pop     h
                    ret

; Звук: B = делитель (старший байт), C = длительность. Программа не ждёт.
sound:              mov     a, b
                    sta     timer_0
                    mov     a, c
                    sta     timer_2
                    ret

delay:              push    b
@loop:              dcx     b
                    mov     a, b
                    ora     c
                    jnz     @loop
                    pop     b
                    ret

cmp_hl_de:          mov     a, h
                    cmp     d
                    rnz
                    mov     a, l
                    cmp     e
                    ret

; B раз C вправо от HL.
fill_row:           push    h
                    push    b
@loop:              mov     m, c
                    inx     h
                    dcr     b
                    jnz     @loop
                    pop     b
                    pop     h
                    ret

; B раз C вверх от HL.
fill_column:        push    h
                    push    b
                    push    d
                    lxi     d, -width
@loop:              mov     m, c
                    dad     d
                    dcr     b
                    jnz     @loop
                    pop     d
                    pop     b
                    pop     h
                    ret

; Скопировать HL..DE в BC, превращая знаки препятствий (0C0h и больше)
; в обычные.
show:               mov     a, m
                    cpi     0C0h
                    jc      @skip
                    sui     0C0h
@skip:              stax    b
                    call    cmp_hl_de
                    rz
                    inx     h
                    inx     b
                    jmp     show

dma_stop:           push    psw
                    mvi     a, 80h
                    sta     dma_alias
                    pop     psw
                    ret

; ВГ75 и ВТ57: 78 x 35 знаков, экран с 6000h, видимые атрибуты цвета.
video_init:         push    h
                    lxi     h, crt_command
                    mvi     m, 0
                    dcx     h
                    mvi     m, 4Dh              ; 78 знаков в строке
                    mvi     m, 22h              ; 35 строк
                    mvi     m, 77h
                    mvi     m, 53h              ; F = 1: атрибут занимает клетку
                    inx     h
                    mvi     m, 27h
                    mov     a, m
@loop:              mov     a, m
                    ani     20h
                    jz      @loop
                    lxi     h, dma_mode
                    mvi     m, 80h
                    mvi     l, 4
                    mvi     m, 0
                    mvi     m, 60h
                    inx     h
                    mvi     m, 0A9h
                    mvi     m, 4Ah              ; длина 0AAAh = 78 * 35, чтение памяти
                    mvi     l, 8
                    mvi     m, 0A4h
                    pop     h
                    ret

; Спрайт DE в место HL. 0Dh - новая строка, 0FEh - конец.
; В режиме draw_behind спрайт заслоняется всем, что стоит перед ним в теневом
; экране, а старый след вокруг него стирается.
sprite:             push    h
                    push    d
                    push    b
                    push    psw

sprite_row:         push    h

sprite_cell:        ldax    d
                    cpi     0Dh
                    jz      sprite_next_row
                    cpi     0FEh
                    jz      sprite_end
                    push    h
sprite_shadow:      lxi     b, shadow - screen  ; команду меняют draw_plain и draw_behind
                    dad     b
                    lda     sprite_front
                    mov     b, a
                    mov     a, m
                    cpi     0C0h                ; препятствия рисуются как обычные знаки
                    jc      @skip
                    sui     0C0h
@skip:              cpi     '.'                 ; звёзды («.») не заслоняют
                    jz      sprite_put
                    cmp     b
sprite_rule:        nop                         ; nop или mov a, m
                    jnc     sprite_store

sprite_put:         ldax    d                   ; иначе остаётся A - знак фона

sprite_store:       pop     h
                    mov     m, a
                    inx     h
                    inx     d
                    jmp     sprite_cell

sprite_next_row:    pop     h
                    lxi     b, -width
                    dad     b
                    inx     d
                    jmp     sprite_row

sprite_end:         pop     h
sprite_trail:       call    erase_trail         ; call erase_trail или три nop
                    pop     psw
                    pop     b
                    pop     d
                    pop     h
                    ret

; Обвести спрайт рамкой фона: стирает след при движении на одну клетку.
; Начинает из угла под спрайтом: вверх, влево, вниз, вправо.
erase_trail:        lxi     d, -width - 1
                    dad     d
                    push    h
                    lxi     b, shadow - screen
                    dad     b
                    xchg
                    lhld    sprite_size
                    mov     b, h
                    mov     c, l
                    inr     b
                    inr     c
                    pop     h
                    push    b
                    mov     a, c
                    lxi     b, width
                    call    copy_line
                    pop     b
                    push    b
                    mov     a, b
                    lxi     b, 1
                    call    copy_line
                    pop     b
                    push    b
                    mov     a, c
                    lxi     b, -width
                    call    copy_line
                    pop     b
                    mov     a, b
                    lxi     b, -1
                    call    copy_line
                    ret

copy_line:          push    psw
                    ldax    d
                    cpi     0C0h
                    jc      @skip
                    sui     0C0h
@skip:              mov     m, a
                    dad     b
                    xchg
                    dad     b
                    xchg
                    pop     psw
                    dcr     a
                    rz
                    jmp     copy_line

; Дальше sprite рисует как есть. Подпрограмма правит команды в sprite.
draw_plain:         mvi     a, 0FFh
                    sta     sprite_front
                    xra     a
                    sta     sprite_trail
                    mvi     a, 7Eh
                    sta     sprite_rule
                    push    h
                    lxi     h, 0
                    shld    sprite_shadow + 1
                    shld    sprite_trail + 1
                    pop     h
                    ret

; Дальше sprite учитывает фон и стирает след.
draw_behind:        mvi     a, 1
                    sta     sprite_front
                    push    h
                    xra     a
                    sta     sprite_rule
                    lxi     h, shadow - screen
                    shld    sprite_shadow + 1
                    mvi     a, 0CDh
                    sta     sprite_trail
                    lxi     h, erase_trail
                    shld    sprite_trail + 1
                    pop     h
                    ret

; Распаковка HL в DE. 0FFh n b - байт b n раз, 0FEh - конец. Цикл пишет
; n - 1 байтов, а последний - основной ход: HL остаётся на байте b.
unpack:             mov     a, m
                    cpi     0FEh
                    rz
                    cpi     0FFh
                    jz      @skip
                    stax    d
                    inx     h
                    inx     d
                    jmp     unpack
@skip:              inx     h
                    mov     c, m
                    dcr     c
                    inx     h
                    mov     b, m
@loop:              mov     a, b
                    stax    d
                    inx     d
                    dcr     c
                    jnz     @loop
                    jmp     unpack

; HL = y, x. На краю экрана: Z, B = сторона (1 верх, 2 право, 3 низ, 4 лево),
; HL = место в новой комнате, DE = сдвиг на экране. Иначе NZ.
edge:               mov     a, h
                    ora     a
                    jnz     edge_right
                    mvi     h, 37h
                    lxi     d, 0037h
                    mvi     b, 4
                    ret

edge_right:         cpi     38h
                    jnz     edge_bottom
                    mvi     h, 1
                    lxi     d, -55
                    mvi     b, 2
                    ret

edge_bottom:        mov     a, l
                    ora     a
                    jnz     edge_top
                    mvi     l, 12h
                    lxi     d, -18*width
                    mvi     b, 3
                    ret

edge_top:           cpi     13h
                    rnz
                    mvi     l, 1
                    lxi     d, 18*width
                    mvi     b, 1
                    ret

; Dizzy касается прямоугольника DE (x, y) размером BC? CF = 0 - да.
near:               push    h
                    lhld    dizzy_y
                    call    overlap
                    pop     h
                    ret

; То же для прямоугольника HL размером dizzy_height, dizzy_width.
overlap:            mov     a, d
                    add     b
                    cmp     h
                    rc
                    lda     dizzy_width
                    add     h
                    cmp     d
                    rc
                    mov     a, e
                    add     c
                    cmp     l
                    rc
                    lda     dizzy_height
                    add     l
                    cmp     e
                    ret

; scan для адреса обычного экрана.
scan_shifted:       push    d
                    lxi     d, shadow - screen
                    dad     d
                    pop     d

; Осмотреть B клеток теневого экрана от HL с шагом DE. CF = 1 - препятствие,
; A - его знак. Препятствие - код от 0C0h или то, что назовёт комната
; (событие 3).
scan:               mvi     c, 0
@loop:              mov     a, m
                    cpi     0C0h
                    jc      @skip
                    mov     c, a
@skip:              push    b
                    mvi     b, 3
                    call    event
                    pop     b
                    jnc     @skip2
                    mov     c, a
@skip2:             dad     d
                    dcr     b
                    jnz     @loop
                    mov     a, c
                    ora     a
                    stc
                    rnz
                    cmc
                    ret

; Событие B текущей комнаты: 1 вход, 2 кадр, 3 знак A - препятствие?, 4 отдан
; предмет C (0 - разговор).
; xthl и ret передают управление обработчику, сохранив HL.
event:              push    h
                    lxi     h, room_handlers - 10
                    call    room_word
                    xthl
                    ret

; HL = слово B строки «номер комнаты» таблицы HL: 4 слова на комнату.
room_word:          push    d
                    push    psw
                    push    h
                    lhld    room
                    mov     a, m
                    pop     h
                    lxi     d, 8
@loop:              dad     d
                    dcr     a
                    jnz     @loop
                    mov     e, b
                    mvi     d, 0
                    dad     d
                    dad     d
                    mov     e, m
                    inx     h
                    mov     d, m
                    xchg
                    pop     psw
                    pop     d
                    ret

; Мешает ли что-нибудь движению? Зависит от режима. CF = 1 - мешает.
check_move:         lhld    dizzy_cell
                    lxi     d, -6*width
                    dad     d
                    lda     mode
                    cpi     2
                    jnz     check_right

check_step:         lxi     d, width
                    dad     d
                    mvi     b, 5                ; вперёд, выше ступеньки
                    call    scan_shifted
                    rc
                    lhld    dizzy_cell
                    inx     h
                    lda     mode
                    cpi     2
                    jz      @skip
                    lxi     d, 6
                    dad     d
@skip:              mvi     b, 1                ; сама ступенька
                    call    scan_shifted
                    rnc
                    lhld    dizzy_cell
                    lxi     d, -6*width
                    dad     d
                    mvi     b, 7
                    lxi     d, 1
                    call    scan_shifted
                    rc
                    lhld    dizzy_cell          ; подняться на ступеньку
                    lxi     d, -width
                    dad     d
                    shld    dizzy_cell
                    lxi     h, dizzy_y
                    inr     m
                    stc
                    cmc
                    ret

check_right:        cpi     3
                    jnz     check_jump_up
                    lxi     d, 8
                    dad     d
                    jmp     check_step

check_jump_up:      cpi     4
                    jnz     check_jump_left
                    lda     phase
                    ral
                    jc      @skip
                    inx     h
                    jmp     @skip2
@skip:              lhld    dizzy_cell
                    lxi     d, width + 1
                    dad     d
@skip2:             lxi     d, 1
                    mvi     b, 7
                    call    scan_shifted
                    ret

check_jump_left:    lhld    dizzy_cell
                    cpi     5
                    jnz     check_jump_right
                    lda     phase
                    ral
                    jc      @skip
                    lxi     d, -width
                    dad     d
                    lxi     d, -width
                    mvi     b, 5
                    call    scan_shifted
                    rc
                    lxi     d, 1
                    mvi     b, 7
                    call    scan
                    ret
@skip:              lxi     d, width + 6
                    dad     d
                    lxi     d, -1
                    mvi     b, 6
                    call    scan_shifted
                    rc
                    lxi     d, -width
                    mvi     b, 6
                    call    scan
                    ret

check_jump_right:   cpi     6
                    rnz
                    lda     phase
                    ral
                    jc      @skip
                    lxi     d, -width + 8
                    dad     d
                    lxi     d, -width
                    mvi     b, 5
                    call    scan_shifted
                    rc
                    lxi     d, -1
                    mvi     b, 7
                    call    scan
                    ret
@skip:              lxi     d, width + 2
                    dad     d
                    lxi     d, 1
                    mvi     b, 6
                    call    scan_shifted
                    rc
                    lxi     d, -width
                    mvi     b, 6
                    call    scan
                    ret

; A = клавиши joystick, NZ - нажаты. key_mask разрешает нужные.
keys:               call    joystick
                    nop
                    push    h
                    lxi     h, key_mask
                    ana     m
                    pop     h
                    ret

; Режим B. Тот же режим - удлинить его время, новый - начать с первой фазы.
; HL = время в режиме.
set_mode:           lhld    mode_time
                    lda     mode
                    cmp     b
                    jz      @skip
                    mvi     a, 1
                    sta     phase
                    mvi     a, 22h
                    sta     move_timer
                    mov     a, b
                    sta     mode
                    lxi     h, 1
@skip:              inx     h
                    shld    mode_time
                    ret

; Выход в Монитор через стек.
exit_game:          call    sound_init
                    lxi     h, mon_start
                    xthl
                    ret

; Запомнить место, куда вернуться после гибели, если урона сейчас нет.
remember:           lda     health_change
                    ora     a
                    jz      @skip
                    rp
@skip:              lda     no_remember
                    ora     a
                    rnz
                    lhld    room
                    shld    safe_room
                    lhld    dizzy_y
                    shld    safe_y
                    lhld    dizzy_cell
                    shld    safe_cell
                    ret

; HL = кадр A (с единицы) из таблицы HL, по FRAME_SIZE байтов.
frame:              push    psw
                    lxi     d, frame_size
@loop:              dad     d
                    dcr     a
                    jnz     @loop
                    pop     psw
                    ret

; Высота прыжка вбок: 6 с места, с разбега до 9.
jump_height:        mvi     a, 6
                    jnz     @skip2
                    lda     mode_time
                    cpi     6
                    jc      @skip
                    mvi     a, 6
@skip:              adi     3
@skip2:             sta     jump_top
                    ret

; Отсчёт времени движения. NZ - ещё рано; HL = сам счётчик.
timer:              lxi     h, move_timer
                    dcr     m
                    ret

; Окно 11 строк с рамкой.
window:             mvi     d, 0Bh
                    lxi     h, screen + 21*width + 20
@loop:              lxi     b, 2600h
                    call    fill_row
                    lxi     b, -width
                    dad     b
                    dcr     d
                    jnz     @loop
                    lxi     h, screen + 21*width + 21
                    lxi     b, 0B85h
                    call    fill_column
                    inx     h
                    lxi     b, 0B40h
                    call    fill_column
                    lxi     h, screen + 21*width + 55
                    lxi     b, 0B40h
                    call    fill_column
                    inx     h
                    lxi     b, 0B85h
                    call    fill_column
                    inx     h
                    lxi     b, 0B88h
                    call    fill_column
                    lxi     b, 2240h
                    lxi     h, screen + 21*width + 22
                    call    fill_row
                    lxi     h, screen + 11*width + 22
                    call    fill_row
                    ret

; Рамки мест сумки.
slots:              mvi     d, 4
                    lxi     h, screen + 20*width + 22
@loop:              lxi     b, 0740h
                    call    fill_column
                    inx     h
                    lxi     b, 0785h
                    call    fill_column
                    lxi     b, 000Ah
                    dad     b
                    dcr     d
                    jnz     @loop
                    lxi     h, screen + 13*width + 22
                    lxi     b, 2240h
                    call    fill_row
                    ret

; Убрать цвет с экрана под окном.
mono:               lxi     h, screen + 10*width + 8
                    lxi     d, screen + 33*width + 66
                    mvi     m, 88h
@loop:              inx     h
                    mov     a, m
                    ral
                    jnc     @skip
                    mvi     m, 0
@skip:              call    cmp_hl_de
                    jnz     @loop
                    ret

; HL = запись места: DE = координаты. CF = 1 - в другой комнате или уже
; не лежит (разряд 7 - взят, 0 - израсходован).
here:               mov     e, m
                    inx     h
                    mov     d, m
                    inx     h
                    push    h
                    lhld    room
                    mov     a, m
                    pop     h
                    cmp     m
                    inx     h
                    stc
                    rnz
                    mov     a, m
                    rlc
                    rc
                    rrc
                    rrc
                    ret

; DE (y, x) -> DE = адрес на теневом экране.
place:              push    h
                    mov     a, e
                    ani     1Fh
                    mov     e, d
                    mvi     d, 0
                    lxi     h, shadow + 34*width + 7
                    dad     d
                    lxi     d, -width
@loop:              dad     d
                    dcr     a
                    jp      @loop
                    xchg
                    pop     h
                    ret

; Вернуть B предметов по местам и вырастить съеденные яблоки.
reset_objects:      mvi     c, 4
@loop:              mov     a, m
                    push    h
                    lxi     d, 8
                    dad     d
                    mov     m, a
                    pop     h
                    inx     h
                    dcr     c
                    jnz     @loop
                    lxi     d, 3
                    dad     d
                    mov     a, m
                    ani     7Fh
                    mov     m, a
                    lxi     d, 0039h
                    dad     d
                    dcr     b
                    jnz     reset_objects
                    ret

; Нарисовать яблоки и предметы этой комнаты.
draw_objects:       call    here
                    jc      @skip
                    call    place
                    push    h
                    xchg
                    lxi     d, sprite_apple
                    call    sprite
                    pop     h
@skip:              inx     h
                    call    here
                    inx     h
                    jc      @skip2
                    call    place
                    xchg
                    call    sprite
                    xchg
@skip2:             lxi     d, 0038h
                    dad     d
                    dcr     b
                    jnz     draw_objects
                    ret

; Найти яблоко или предмет рядом с Dizzy: CF = 0, HL = его флаг.
find_object:        call    here
                    jc      @skip
                    push    b
                    lxi     b, 0301h
                    call    near
                    pop     b
                    rnc
@skip:              inx     h
                    call    here
                    jc      @skip2
                    push    b
                    lxi     b, 0404h
                    call    near
                    pop     b
                    rnc
@skip2:             lxi     d, 0039h
                    dad     d
                    dcr     b
                    jnz     find_object
                    stc
                    ret

; Имена несомых предметов в окно сумки, их записи в bag_left и bag_right.
list_bag:           mvi     c, 0
@loop:              mov     a, m
                    ral
                    jnc     @skip3
                    inr     c
                    mov     a, c
                    cpi     1
                    jnz     @skip
                    shld    bag_left
                    lxi     d, screen + 19*width + 25
                    jmp     @skip2
@skip:              shld    bag_right
                    lxi     d, screen + 19*width + 47
@skip2:             inx     h
                    xchg
                    call    sprite
                    xchg
                    dcx     h
@skip3:             lxi     d, 0040h
                    dad     d
                    dcr     b
                    jnz     @loop
                    lxi     h, screen + 13*width + 10
                    lxi     d, screen + 22*width + 76
                    lxi     b, screen + 13*width + 10
                    call    show
                    ret
