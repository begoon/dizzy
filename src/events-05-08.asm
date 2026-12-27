;=============================================================================
; События комнат 5-8, 3C00-3FBC. Обозначения - в events-13-16.asm.
;=============================================================================

                    org     3C00h

; Копия таблицы обработчиков комнат 5-8. Программа её не читает.
handlers_8_stale:   dw      3D60h, 3D69h, 3D6Ah, 3D74h
                    dw      3D8Fh, 3DE3h, 3E84h, 3E92h
                    dw      3EA6h, 3EC9h, 3EE5h, 3EF3h
                    dw      3EF4h, 3EF9h, 3D6Ah, 3F3Bh
                    dw      0000h, 0000h, 0000h, 0000h
                    dw      0000h, 0000h, 0000h, 0000h

spider_b:           db      01h, 0Ah, 0F4h, 0FCh, 0

text_thanks:        db      09h, 07h, 'spasibo, DIZZY', 0Dh  ; СПАСИБО, DIZZY
                    db      0Dh
                    db      09h, 07h, 'za |tu wetku !', 0Dh  ; ЗА ЭТУ ВЕТКУ !
                    db      0Dh
                    db      09h, 03h, 'q dar` tebe lestnicu !', 0Ah  ; Я ДАРЮ ТЕБЕ ЛЕСТНИЦУ !
                    db      0FEh

text_parts:         db      'zap~asti ot nego prigodqtxsq', 0Ah  ; ЗАПЧАСТИ ОТ НЕГО ПРИГОДЯТЬСЯ
                    db      0FEh

text_fuel:          db      '  prostranstwennoe topliwo', 0Dh  ; ПРОСТРАНСТВЕННОЕ ТОПЛИВО
                    db      0Dh
                    db      09h, 0Ah, 'zalito', 0Ah  ; ЗАЛИТО
                    db      0FEh

text_key:           db      'kl`~ na start,ma{ina rabotaet', 0Ah  ; КЛЮЧ НА СТАРТ,МАШИНА РАБОТАЕТ
                    db      0FEh

text_apples:        db      0Dh
                    db      ' nuvno sobratx 16 qblok !', 0Ah  ; НУЖНО СОБРАТЬ 16 ЯБЛОК !
                    db      0FEh

text_final:         db      84h, ' o dalxnej{ih prikl`~eniqh', 0Dh  ; О ДАЛЬНЕЙШИХ ПРИКЛЮЧЕНИЯХ
                    db      0Dh
                    db      85h, ' wy movete uznatx iz igry', 0Dh  ; ВЫ МОЖЕТЕ УЗНАТЬ ИЗ ИГРЫ
                    db      0Dh
                    db      8Ch, 'kotoraq nazywaetsq "DIZZY 7"', 0Ah  ; КОТОРАЯ НАЗЫВАЕТСЯ "DIZZY 7"
                    db      0FEh

hurt_b:             lda     health_change
                    ani     7Fh
                    rnz
                    mvi     a, 4
                    sta     health_change
                    ret

cloud_b:            lxi     d, sprite_cloud
                    lxi     b, 5
                    call    v_repeat_sprite
                    ret

; --- Комната 5, «Дерево лесника» ---
forester_enter:     lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    ret

forester_frame:     ret

; Общий для комнат 5 и 8.
forester_solid:     cpi     'O'
                    stc
                    rz
                    cpi     '@'
                    stc
                    rz
                    cmc
                    ret

; Сухая ветка (2) - леснику, взамен появляется лестница.
forester_item:      mov     a, c
                    cpi     2
                    rnz
                    lxi     d, 9*256 + 2
                    lxi     b, 18*256 + 4
                    call    v_near
                    rc
                    mvi     m, 7Fh
                    xra     a
                    sta     obj_ladder + obj_flag  ; лестница теперь лежит здесь
                    lxi     d, text_thanks
                    call    v_message
                    ret

; --- Комната 6, «Опасное место» ---
danger_enter:       lxi     h, shadow + 33*width + 16
                    mvi     a, 8
                    call    cloud_b
                    lxi     h, shadow + 24*width + 10
                    mvi     a, 3
                    call    cloud_b
                    lxi     h, shadow + 24*width + 50
                    mvi     a, 4
                    call    cloud_b
                    lxi     h, shadow + 10*width + 13
                    mvi     e, 14h
                    call    v_trunk
                    lxi     h, shadow + 10*width + 51
                    mvi     e, 18h
                    call    v_trunk
                    lhld    spider_b + 2
                    lxi     d, shadow + 21*width + 43
                    dad     d
                    lda     spider_b + 1
                    mov     b, a
                    mvi     a, 0Ah
                    sub     b
                    inr     a
                    mov     b, a
                    mvi     c, 3Ah
                    call    v_fill_column
                    lda     spider_b_timer
                    ani     81h
                    sta     spider_b_timer
                    lda     skull_passage
                    ora     a
                    rz
                    lxi     h, shadow + 29*width + 20  ; проход, открытый черепом
                    lxi     d, 8*256 + 4
                    call    v_clear_box
                    ret

; Второй грибок: прыжок на высоту 0Eh.
danger_frame:       call    spider_b_move
                    lda     dead
                    ora     a
                    rnz
                    lxi     h, 0501h
                    shld    dizzy_height
                    lhld    dizzy_y
                    inr     h
                    inr     h
                    lxi     d, 35*256 + 2
                    lxi     b, 3*256 + 1
                    call    v_overlap
                    lxi     h, 0805h
                    shld    dizzy_height
                    rc
                    call    jump_kind_b
                    mvi     a, 0Eh
                    pchl

; Лишний ret: место бывшей команды.
stale_ret_b:        db      0C9h

jump_kind_b:        call    v_keys
                    rar
                    rar
                    lxi     h, v_jump_left
                    rc
                    rar
                    lxi     h, v_jump_right
                    rc
                    lxi     h, v_jump_up
                    ret

spider_b_move:      lxi     h, spider_b_timer
                    mov     a, m
                    ora     a
                    rm
                    dcr     m
                    rp
                    mvi     m, 40h
                    call    v_draw_plain
                    lxi     h, spider_b
                    lda     spider_b + 1
                    ora     a
                    jnz     @skip
                    mvi     m, 1
@skip:              cpi     0Ah
                    jnz     @skip2
                    mvi     m, 0FFh
@skip2:             add     m
                    sta     spider_b + 1
                    lxi     d, width
                    inr     m
                    jz      @skip3
                    lxi     d, -width
@skip3:             dcr     m
                    lhld    spider_b + 2
                    dad     d
                    shld    spider_b + 2
                    lxi     b, screen + 25*width + 40
                    dad     b
                    lxi     d, sprite_spider
                    call    v_sprite
                    lxi     b, shadow - screen
                    dad     b
                    call    v_sprite
                    mvi     d, 22h
                    adi     7
                    mov     e, a
                    lxi     b, 3*256 + 2
                    call    v_near
                    rc
                    lxi     h, spider_b
                    mvi     m, 1
                    lda     obj_poison + obj_flag
                    ral
                    jnc     hurt_b
                    mvi     a, 80h
                    sta     spider_b_timer
                    ret

danger_solid:       cpi     'O'
                    stc
                    rz
                    cpi     'o'
                    stc
                    rz
                    cpi     '@'
                    stc
                    rz
                    cmc
                    ret

; Череп (17h), положенный справа внизу, открывает проход.
danger_item:        mov     a, c
                    cpi     17h
                    rnz
                    lxi     d, 23*256 + 2
                    lxi     b, 1*256 + 1
                    call    v_near
                    rc
                    mvi     a, 0FFh
                    sta     skull_passage
                    ret

; --- Комната 7, «Домик в лесу» ---
house_enter:        lxi     d, sprite_torch
                    lxi     h, shadow + 22*width + 20
                    call    v_sprite
                    lxi     b, 0688h
                    lxi     h, shadow + 22*width + 24
                    call    v_fill_column
                    lxi     h, shadow + 10*width + 55
                    mvi     e, 18h
                    call    v_trunk
                    lxi     h, shadow + 33*width + 33
                    mvi     a, 3
                    call    cloud_b
                    ret

house_frame:        call    v_flame
                    jnz     @skip
                    lxi     h, screen + 19*width + 21
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 14*256 + 14
                    lxi     b, 1*256 + 3
                    call    v_near
                    jnc     hurt_b
                    ret

house_solid:        cpi     'O'
                    stc
                    rz
                    cpi     '@'
                    stc
                    rz
                    cpi     76h
                    stc
                    rz
                    cmc
                    ret

house_item:         ret

; --- Комната 8, «Смертельная зона» (восточная): здесь стоит машина ---
dead_east_enter:    xra     a
                    sta     spider_b + 4
                    ret

; Без защитного плаща в сумке справа ждут удар и большой урон.
dead_east_frame:    lxi     d, 42*256 + 8
                    lxi     b, 3*256 + 8
                    call    v_near
                    rc
                    lda     obj_cloak + obj_flag  ; флаг плаща
                    ral
                    rc
                    mvi     a, 14h
                    sta     health_change
                    lxi     h, spider_b + 4
                    mov     a, m
                    ora     a
                    rnz
                    mvi     m, 0FFh
                    lxi     h, screen + 25*width + 47
                    lxi     d, sprite_shock
                    call    v_sprite
                    lxi     h, room_1 + 0B0h    ; шум: байты комнаты 1 вместо случайных чисел
@loop:              mov     b, m
                    mvi     c, 0Ah
                    call    v_sound
                    lxi     b, 0200h
                    call    v_delay
                    dcr     l
                    jnz     @loop
                    lxi     h, screen + 25*width + 47
                    lxi     d, 5*256 + 6
                    call    v_clear_box
                    ret

; Машина Перемещения: плеер (4) и топливо (15h), затем стартовый ключ (8)
; и 16 яблок.
dead_east_item:     push    b
                    lxi     d, 56*256 + 8
                    lxi     b, 8*256 + 8
                    call    v_near
                    pop     b
                    rc
                    mov     a, c
                    lxi     d, text_parts
                    cpi     4
                    jz      accept_part
                    lxi     d, text_fuel
                    cpi     15h
                    jz      accept_part
                    cpi     8
                    rnz
                    lda     machine_parts
                    cpi     2                   ; вставлены обе части?
                    rnz
                    lhld    screen + 6*width + 48  ; счёт яблок: две цифры с панели
                    lxi     d, 3631h
                    call    v_cmp_hl_de
                    jz      finale
                    lxi     d, text_apples
                    call    v_message
                    ret

; Победа. Текст, мигание и выход в Монитор.
finale:             lxi     d, text_key
                    call    v_message
                    call    v_draw_room
                    call    v_mono
                    mvi     b, 6
@loop:              push    b
                    lxi     d, 8007h
@loop2:             mov     a, d
                    sta     screen + 10*width + 8  ; перекрасить экран
                    ani     1
                    jz      @skip
                    inr     d
                    inr     d
@skip:              inr     d
                    mov     a, e
                    ral
                    mov     b, a
                    mvi     c, 17h
                    call    v_sound
                    lxi     b, 1400h
                    call    v_delay
                    dcr     e
                    jnz     @loop2
                    pop     b
                    dcr     b
                    jnz     @loop
                    lxi     d, text_final
                    call    v_message
                    jmp     v_exit

; Ещё один лишний ret.
stale_ret_b2:       db      0C9h

accept_part:        mvi     m, 7Fh
                    call    v_message
                    lxi     h, machine_parts
                    inr     m
                    ret
