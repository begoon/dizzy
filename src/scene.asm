;=============================================================================
; Комната на экране, сумка, здоровье, сообщения, 1600-19EF
;
; Сначала таблица переходов: другие части программы вызывают только её.
;=============================================================================

                    org     1600h

v_flame:            jmp     flame

v_draw_room:        jmp     draw_room

v_health:           jmp     health

v_repeat_sprite:    jmp     repeat_sprite

v_pause_keys:       jmp     pause_keys

v_wait_press:       jmp     wait_press

v_bag:              jmp     bag

v_idle:             jmp     idle

v_monitor:          jmp     mon_start

v_check_floor:      jmp     check_floor

v_message:          jmp     show_message

v_trunk:            jmp     trunk

v_clear_box:        jmp     clear_box

v_jump_up:          jmp     jump_up

v_jump_left:        jmp     jump_left

v_jump_right:       jmp     jump_right

; Ещё один вектор прежней версии: jmp 1925h.
stale_vector:       db      0C3h, 25h, 19h

; Кадры огня. NZ - рано; Z - пора рисовать, DE = кадр 1-3.
flame:              lxi     h, flame_timer
                    dcr     m
                    rnz
                    mvi     m, 30h
                    call    v_draw_plain
                    lxi     h, flame_phase
                    mov     a, m
                    inr     m
                    cpi     3
                    jnz     @skip
                    mvi     m, 1
@skip:              lxi     h, flame_frames - 10
                    lxi     d, 000Ah
@loop:              dad     d
                    dcr     a
                    jnz     @loop
                    xchg
                    ret

; Распаковать комнату в теневой экран и показать.
draw_room:          call    v_draw_plain
                    lhld    room                ; +1: имя комнаты
                    inx     h
                    xchg
                    lxi     h, screen + 4*width + 49
                    call    v_sprite
                    xchg
                    lxi     d, 0013h            ; +14h: картинка
                    dad     d
                    lxi     d, shadow + 10*width + 8
                    call    v_unpack
                    mvi     a, 1
                    sta     sprite_front
                    mvi     b, 1                ; событие 1: вход в комнату
                    call    v_event
                    lxi     h, objects + obj_apple
                    mvi     b, 10h
                    call    v_draw_objects
                    lxi     h, shadow + 8*width + 8
                    lxi     d, shadow + 35*width + 74
                    lxi     b, screen + 8*width + 8
                    call    v_show
                    lhld    dizzy_cell
                    lxi     d, sprite_stand
                    call    v_sprite
                    call    v_draw_behind
                    ret

; Полоса здоровья. health_change: младшие семь разрядов - сколько ещё шагов,
; разряд 7 - лечение, иначе урон.
health:             lxi     h, health_timer
                    dcr     m
                    rnz
                    mvi     m, 15h
                    lxi     h, health_change
                    mov     a, m
                    ani     7Fh
                    rz
                    dcr     m
                    lxi     d, 0017h            ; лечение: рисовать блок и идти вправо
                    mvi     b, 1
                    jm      @skip
                    lxi     d, 1700h            ; урон: стирать и идти влево
                    mvi     b, 0FFh
@skip:              lhld    health_cell
                    mov     a, m
                    cmp     d
                    jz      @skip2
                    mov     m, e
                    mov     a, l
                    add     b
                    mov     l, a
                    cpi     18h                 ; полная полоса
                    rz
                    cpi     0Eh                 ; пустая
                    jnz     @skip3
                    mvi     a, 0FFh
                    sta     dead
                    ret
@skip2:             mvi     m, 11h
@skip3:             shld    health_cell
                    mov     a, l
                    adi     33h                 ; чем меньше здоровья, тем выше звук
                    mov     b, a
                    mvi     c, 8
                    call    v_sound
                    ret

; D кадров паузы. NZ - нажата клавиша.
pause_keys:         push    h
                    push    d
                    push    b
                    mvi     b, 2
                    call    v_event
                    lxi     b, 0080h
                    call    v_delay
                    call    v_draw_behind
                    pop     b
                    pop     d
                    pop     h
                    call    v_keys
                    rnz
                    dcr     d
                    jnz     pause_keys
                    ret

wait_press:         call    v_keys
                    jz      wait_press
                    push    b
                    lxi     b, 6000h
                    call    v_delay
                    pop     b
                    ret

; Подобрать предмет, съесть яблоко или открыть сумку.
bag:                lxi     h, objects + obj_apple
                    mvi     b, 10h
                    call    v_find_object
                    jc      @skip
                    mov     a, l
                    ani     0Fh                 ; флаг яблока лежит по смещению 1Bh, предмета - 1Fh
                    cpi     0Bh
                    jz      eat_apple
                    lda     bag_count           ; несём уже два?
                    cpi     2
                    jnc     @skip
                    inr     a
                    sta     bag_count
                    mov     a, m
                    ori     80h                 ; предмет в сумке
                    mov     m, a
@skip:              call    draw_room
                    call    v_draw_plain
                    call    v_mono
                    call    v_window
                    call    v_slots
                    lxi     h, screen + 19*width + 36
                    lxi     d, text_give
                    call    v_sprite
                    lxi     h, 0
                    shld    bag_left
                    shld    bag_right
                    lxi     h, obj_ladder + obj_flag
                    mvi     b, 10h
                    call    v_list_bag
                    mvi     a, 8                ; курсор на среднем месте («ничего»)
                    jmp     bag_key

; Выбор: стрелки двигают рамку, пробел отдаёт предмет.
bag_loop:           call    v_keys
                    jz      bag_loop
                    cmp     b
                    jz      bag_loop

bag_key:            mov     b, a
                    rrc
                    jc      give
                    push    b
                    push    psw
                    call    v_slots
                    pop     psw
                    call    bag_slot
                    xchg
                    lxi     b, 0794h
                    call    v_fill_column
                    lxi     h, screen + 12*width + 24
                    mvi     m, 8Ch
                    inx     h
                    lxi     b, 1A00h
                    call    v_fill_row
                    lxi     b, 2502h
                    call    v_sound
                    lxi     b, 4000h
                    call    v_delay
                    pop     b
                    xchg
                    mov     a, h
                    ora     l
                    jz      bag_loop
                    push    h
                    lxi     d, -obj_flag
                    dad     d
                    xchg
                    lxi     h, screen + 12*width + 31
                    call    v_sprite
                    pop     h
                    jmp     bag_loop

; HL = несомый предмет или 0, DE = место рамки на экране, по стрелке в A.
bag_slot:           lhld    bag_left
                    lxi     d, screen + 20*width + 23
                    rrc
                    rc
                    lhld    bag_right
                    lxi     d, screen + 20*width + 45
                    rrc
                    rc
                    lxi     h, 0
                    lxi     d, screen + 20*width + 34
                    ret

; Отдать предмет из HL: положить его здесь и известить комнату (событие 4).
give:               mov     a, h
                    ora     l
                    jz      give_end
                    push    h
                    call    check_floor
                    pop     h
                    lda     mode
                    cpi     7
                    jz      give_end
                    call    rising_sound
                    push    h
                    mvi     m, 0
                    dcx     h                   ; комната
                    push    h
                    lhld    room
                    mov     a, m
                    pop     h
                    mov     m, a
                    dcx     h
                    xchg
                    lhld    dizzy_y
                    inr     h                   ; положить на два столбца правее
                    inr     h
                    xchg
                    mov     m, d
                    dcx     h
                    mov     m, e
                    lxi     b, -10
                    dad     b
                    mov     c, m                ; номер предмета
                    pop     h
                    mov     a, c
                    cpi     1                   ; вредная лестница
                    jnz     @skip
                    mvi     m, 0FEh             ; особый флаг: комната должна его сменить
@skip:              mvi     b, 4
                    call    v_event
                    lxi     h, bag_count
                    dcr     m
                    lda     obj_ladder + obj_flag  ; лестницу здесь не приняли
                    cpi     0FEh
                    jnz     give_end
                    mvi     a, 80h              ; обратно в сумку
                    sta     obj_ladder + obj_flag
                    inr     m
                    lxi     d, text_ladder
                    call    show_message

give_end:           call    draw_room
                    ret

rising_sound:       lxi     b, 0102h
@loop:              call    v_sound
                    push    b
                    lxi     b, 0070h
                    call    v_delay
                    pop     b
                    inr     b
                    mov     a, b
                    cpi     20h
                    jnz     @loop
                    ret

eat_apple:          mov     a, m
                    ori     80h
                    mov     m, a
                    lxi     h, screen + 6*width + 49
                    mov     a, m
                    cpi     39h
                    jnz     @skip               ; перенос в десятки
                    mvi     m, 30h
                    dcx     h
@skip:              inr     m
                    lxi     d, text_apple
                    call    show_message
                    call    draw_room
                    call    chew
                    mvi     a, 8Ah              ; вылечить 10 делений
                    sta     health_change
                    ret

chew:               mvi     b, 5
@loop:              lhld    dizzy_cell
                    lxi     d, sprite_chew
                    call    v_sprite
                    mvi     d, 40h
                    call    pause_keys
                    rnz
                    lxi     d, sprite_stand
                    call    v_sprite
                    mvi     d, 40h
                    call    pause_keys
                    rnz
                    dcr     b
                    jnz     @loop
                    ret

; Клавиш нет: Dizzy стоит, моргает, потом топает.
idle:               call    v_timer
                    rnz
                    mvi     m, 15h
                    lhld    dizzy_cell
                    lxi     d, sprite_stand
                    call    v_sprite
                    mvi     b, 1
                    call    v_set_mode
                    lxi     d, 0030h            ; простоял 30h кадров
                    call    v_cmp_hl_de
                    cz      tap_foot
                    call    check_floor
                    ret

tap_foot:           mvi     b, 2
                    call    v_set_mode
                    mvi     b, 2
@loop:              lhld    dizzy_cell
                    lxi     d, sprite_tap
                    call    v_sprite
                    mvi     d, 50h
                    call    pause_keys
                    rnz
                    lxi     d, sprite_stand
                    call    v_sprite
                    push    b
                    lxi     b, 4801h
                    call    v_sound
                    pop     b
                    mvi     d, 50h
                    call    pause_keys
                    rnz
                    dcr     b
                    jnz     @loop
                    ret

; Есть ли что-то под ногами? Нет - падать. В прыжке не проверяется.
check_floor:        lda     mode
                    cpi     4
                    jc      @skip
                    cpi     7
                    rc
@skip:              lhld    dizzy_cell
                    lxi     d, width + 2
                    dad     d
                    mvi     b, 5
                    lxi     d, 1
                    call    v_scan_shifted
                    mvi     b, 7
                    jnc     @skip2
                    call    cloud_sink
                    rz
                    lda     mode
                    cpi     7
                    rnz
                    mvi     b, 0
@skip2:             call    v_set_mode
                    ret

; Стоящий без движения Dizzy проваливается сквозь облако («@»).
cloud_sink:         lxi     h, sink_timer
                    dcr     m
                    rnz
                    mvi     m, 0Eh
                    cpi     '@'                 ; 40h - знак облака
                    rnz
                    lda     mode
                    cpi     1
                    rnz
                    mvi     b, 7
                    call    v_set_mode
                    mvi     a, 1
                    sta     move_timer
                    dcr     a
                    ret

; Окно с текстом DE. Знаки текста: 0Ah - ждать клавишу, 09h n - отступить
; на n, 0Dh - новая строка, 0FEh - конец.
show_message:       push    d
                    call    v_mono
                    call    v_window
                    lxi     h, screen + 19*width + 24
                    lxi     b, 0784h
                    call    v_fill_column
                    pop     d
                    lxi     h, screen + 14*width + 25
                    push    b
                    push    h

message_loop:       ldax    d
                    cpi     0Ah
                    jnz     @skip
                    call    wait_press
                    inx     d
                    jmp     message_loop
@skip:              cpi     0FEh
                    jnz     @skip2
                    pop     h
                    pop     b
                    ret
@skip2:             cpi     0Dh
                    jnz     @skip3
                    pop     h
                    lxi     b, width
                    dad     b
                    push    h
                    inx     d
                    jmp     message_loop
@skip3:             cpi     9
                    jnz     @skip4
                    inx     d
                    ldax    d
                    mov     c, a
                    mvi     b, 0
                    dad     b
                    inx     d
                    jmp     message_loop
@skip4:             mov     m, a
                    inx     d
                    inx     h
                    cpi     31h                 ; звук только на буквах
                    jc      @skip5
                    mov     b, a
                    mvi     c, 4
                    call    v_sound
@skip5:             lxi     b, 0800h
                    call    v_delay
                    jmp     message_loop

; Ствол дерева высотой E сверху от HL: Ш и Щ вперемешку, по чётности адреса.
; Рисуется только по пустым клеткам.
trunk:              push    b
@loop:              push    h
                    mvi     b, 81h
                    call    put_if_empty
                    mvi     d, 4
@loop2:             xra     l
                    mvi     b, 7Bh
                    jpo     @skip
                    mvi     b, 7Dh
@skip:              call    put_if_empty
                    dcr     d
                    jnz     @loop2
                    mvi     b, 81h
                    call    put_if_empty
                    mvi     b, 88h
                    call    put_if_empty
                    pop     h
                    lxi     b, width
                    dad     b
                    dcr     e
                    jnz     @loop
                    pop     b
                    ret

put_if_empty:       mov     a, m
                    ora     a
                    jnz     @skip
                    mov     m, b
@skip:              inx     h
                    ret

; Нарисовать спрайт DE A раз, каждый раз сдвигая HL на BC.
repeat_sprite:      call    v_sprite
                    dad     b
                    dcr     a
                    jnz     repeat_sprite
                    ret

; Стереть прямоугольник D x E вверх от HL.
clear_box:          mov     b, d
                    mvi     c, 0
                    call    v_fill_row
                    lxi     b, -width
                    dad     b
                    dcr     e
                    jnz     clear_box
                    ret

jump_up:            mvi     b, 4
                    lxi     h, -width
                    lxi     d, width
                    call    start_jump
                    ret

jump_left:          mvi     b, 5
                    lxi     h, -width - 1
                    lxi     d, width - 1
                    call    start_jump
                    ret

jump_right:         mvi     b, 6
                    lxi     h, -width + 1
                    lxi     d, width + 1
                    call    start_jump
                    ret

; A = высота, HL и DE = смещения подъёма и спуска, B = режим.
start_jump:         sta     jump_top
                    shld    jump_up_step
                    xchg
                    shld    jump_down_step
                    call    v_set_mode
                    ret
