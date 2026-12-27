;=============================================================================
; Клавиатура и события комнат 13-16, 0D00-0F01
;
; На каждую комнату четыре обработчика (таблица room_handlers в tables.asm):
;   _enter  вход: дорисовать картинку на теневом экране
;   _frame  каждый кадр: движение, опасности
;   _solid  A = знак; CF = 1, если он препятствие
;   _item   отдан предмет C, HL = его флаг; C = 0 - разговор
;=============================================================================

                    org     0D00h
                    ds      16 (1)

; Опрос управления. A = набор разрядов, BC не меняется:
; 1 - пробел, 2 - влево, 4 - вправо, 8 - вверх, 10h - вниз,
; Z = вверх и влево, X = вверх и вправо.
joystick:           push    b
                    call    joystick_code
                    mov     a, b
                    pop     b
                    ret

joystick_code:      call    mon_key
                    mvi     b, 1
                    cpi     20h
                    rz
                    mvi     b, 2
                    cpi     8
                    rz
                    mvi     b, 4
                    cpi     18h
                    rz
                    mvi     b, 8
                    cpi     19h
                    rz
                    mvi     b, 0Ah
                    cpi     5Ah
                    rz
                    mvi     b, 0Ch
                    cpi     58h
                    rz
                    mvi     b, 10h
                    cpi     1Ah
                    rz
                    mvi     b, 0
                    ret
                    ds      32 (1)

; Копия таблицы обработчиков комнат 13-16. Программа её не читает.
handlers_16_stale:  dw      0D9Bh, 0DA4h, 0DFFh, 0E05h
                    dw      0E16h, 0E2Fh, 0E30h, 0E3Ah
                    dw      0E3Bh, 0E62h, 0E8Dh, 0E93h
                    dw      0E94h, 0E95h, 0DFFh, 0ECEh

drop_cell:          db      16h, 65h, 11h, 2Eh, 12h

; Нанести урон 4, если прежний урон или лечение уже закончились.
hurt_d:             lda     health_change
                    ani     7Fh
                    rnz
                    mvi     a, 4
                    sta     health_change
                    ret

; Облако: A кусков подряд вправо от HL.
cloud_d:            lxi     d, sprite_cloud
                    lxi     b, 5
                    call    v_repeat_sprite
                    ret

; --- Комната 13, «Пятница 13» ---
friday_enter:       lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    ret

; Черепа падают сверху: в столбец над Dizzy, если он в середине комнаты.
friday_frame:       lxi     h, drop_cell + 4
                    dcr     m
                    rnz
                    mvi     m, 20h
                    lxi     h, drop_cell + 2
                    dcr     m
                    jp      @skip3
                    mvi     m, 13h
                    lda     dizzy_x             ; столбец Dizzy
                    cpi     10h
                    jc      @skip
                    cpi     33h
                    jc      @skip2
@skip:              mvi     a, 20h
@skip2:             sta     drop_cell + 3
                    mvi     d, 0
                    mov     e, a
                    lxi     h, screen + 13*width + 8
                    dad     d
                    shld    drop_cell
                    mvi     a, 0D0h             ; пауза перед следующим
                    sta     drop_cell + 4
@skip3:             lxi     h, 0503h
                    shld    sprite_size
                    lhld    drop_cell
                    lxi     d, width
                    dad     d
                    shld    drop_cell
                    lxi     d, sprite_skull
                    call    v_sprite
                    lxi     h, 0906h            ; вернуть размер спрайта Dizzy
                    shld    sprite_size
                    lhld    drop_cell + 2
                    xchg
                    lxi     b, 4*256 + 2
                    call    v_near
                    jnc     hurt_d
                    ret

; Можно ли пройти сквозь знак A? CF = 1 - нельзя. Общий для комнат 13 и 16.
friday_solid:       cpi     'O'
                    stc
                    rz
                    cmc
                    ret

; Лестницу (1) можно поставить у обрыва.
friday_item:        mov     a, c
                    cpi     1
                    rnz
                    lxi     d, 16*256 + 4
                    lxi     b, 8*256 + 2
                    call    v_near
                    rc
                    mvi     m, 0
                    ret

; --- Комната 14, «Самое начало» ---
beginning_enter:    lxi     h, shadow + 23*width + 11
                    mvi     a, 3
                    call    cloud_d
                    lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    lxi     h, shadow + 10*width + 51
                    mvi     e, 18h
                    call    v_trunk
                    ret

beginning_frame:    ret

beginning_solid:    cpi     'O'
                    stc
                    rz
                    cpi     'o'
                    stc
                    rz
                    cmc
                    ret

beginning_item:     ret

; --- Комната 15, «Врата ада» ---
hell_gate_enter:    lxi     b, 0388h
                    lxi     h, shadow + 17*width + 29
                    call    v_fill_column
                    lxi     h, shadow + 17*width + 48
                    call    v_fill_column
                    lxi     b, 0381h
                    lxi     h, shadow + 17*width + 25
                    call    v_fill_column
                    lxi     h, shadow + 17*width + 44
                    call    v_fill_column
                    lxi     h, shadow + 10*width + 55
                    mvi     e, 18h
                    call    v_trunk
                    ret

; Два факела. Огонь ранит.
hell_gate_frame:    call    v_flame
                    jnz     @skip
                    lxi     h, screen + 17*width + 26
                    call    v_sprite
                    lxi     h, screen + 17*width + 45
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 19*256 + 16
                    lxi     b, 1*256 + 3
                    call    v_near
                    jnc     hurt_d
                    lxi     d, 38*256 + 16
                    call    v_near
                    jnc     hurt_d
                    ret

hell_gate_solid:    cpi     'O'
                    stc
                    rz
                    cmc
                    ret

hell_gate_item:     ret

; --- Комната 16, «Тайный грот» ---
grotto_enter:       ret

; Грибок с пружиной: наступивший на него прыгает на высоту 16h.
grotto_frame:       lda     obj_spring + obj_flag  ; флаг пружины: 7Fh - уже стоит на грибке
                    rar
                    rnc
                    lxi     h, 0501h
                    shld    dizzy_height
                    lhld    dizzy_y
                    inr     h
                    inr     h
                    lxi     d, 26*256 + 3
                    lxi     b, 3*256 + 1
                    call    v_overlap
                    lxi     h, 0805h
                    shld    dizzy_height        ; вернуть размер Dizzy
                    rc
                    call    jump_kind_d
                    mvi     a, 16h              ; высота прыжка
                    pchl

; Лишний ret: место бывшей команды.
stale_ret_d:        db      0C9h

; HL = подпрограмма прыжка по нажатым стрелкам: влево, вправо или вверх.
jump_kind_d:        call    v_keys
                    rar
                    rar
                    lxi     h, v_jump_left
                    rc
                    rar
                    lxi     h, v_jump_right
                    rc
                    lxi     h, v_jump_up
                    ret

; Пружина (6) ставится на грибок, лестница (1) - у стены.
grotto_item:        mov     a, c
                    cpi     6
                    jnz     @skip
                    lxi     d, 25*256 + 4
                    lxi     b, 4*256 + 4
                    call    v_near
                    rc
                    mvi     m, 7Fh              ; пружина израсходована
                    ret
@skip:              cpi     1
                    rnz
                    lxi     d, 36*256 + 4
                    lxi     b, 8*256 + 4
                    call    v_near
                    rc
                    mvi     m, 0
                    ret

; Обрывок прежней версии grotto_item: лестница тогда была предметом 17h,
; как и в stale_objects (events-01-04.asm).
stale_item_d:       db      0C9h, 0FEh, 17h, 0C0h, 11h, 04h, 24h, 01h
                    db      04h, 08h, 0CDh, 42h, 1Bh, 0D8h, 36h, 0
                    db      0C9h
