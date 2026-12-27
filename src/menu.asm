;=============================================================================
; Заставка и меню записи, 73C0-75FF
;=============================================================================

                    org     73C0h

; Заставка. Подпрограмма рассчитана на один показ: вывела картинку, записала
; ret в свой первый байт. В опубликованном файле ret уже стоит, поэтому игра её
; не показывает: файл сохранён из памяти, когда она была на экране.
; Что тут стояло сначала, неизвестно. Одного nop мало: в title_picture лежит уже
; выведенная картинка, и копирование сдвинет её ещё на 4 строки и 8 столбцов.
show_title:         ret
                    nop

show_title_body:    call    v_dma_stop
                    mvi     c, 1Fh              ; очистить экран Монитора
                    call    mon_putc
                    lxi     h, screen
                    lxi     d, monitor_screen
                    call    v_unpack
                    call    v_clear_screen
                    lxi     h, monitor_screen
                    lxi     d, monitor_screen + 910h
                    lxi     b, screen + 4*width + 8
                    call    v_show
                    call    v_video_init
                    mvi     a, 0C9h             ; ret - больше не показывать
                    sta     show_title
                    call    v_wait_press        ; ждать клавишу
                    ret

                    org     7400h

; Меню по стрелке вниз: продолжить, загрузить, записать, выйти.
menu:               call    menu_choice
                    call    v_video_init
                    call    v_draw_room
                    ret

text_menu:          db      09h, 0Ah, 'CONTINUE ', 0Dh
                    db      ' LOADING', 09h, 0Dh
                    db      'SAVING', 0Dh
                    db      09h, 0Ch, 'EXIT', 0Dh
                    db      0Dh
                    db      0Dh
                    db      8Ch, '  FOR SELECT USE CURSOR  '
                    db      0FEh

text_fire:          db      0Dh
                    db      0Dh
                    db      '  PRESS "FIRE" FOR START'
                    db      0FEh

text_load_error:    db      0Dh
                    db      0Dh
                    db      09h, 04h, 'TAPE LOADING ERROR', 0Ah
                    db      0FEh

text_load_ok:       db      0Dh
                    db      0Dh
                    db      09h, 08h, 'LOADING OK !', 0Ah
                    db      0FEh

text_exit:          db      0Dh
                    db      0Dh
                    db      ' PRESS "FIRE" FOR GAME EXIT '
                    db      0FEh

menu_choice:        lxi     d, text_menu
                    call    v_message
                    lxi     b, 1010h
                    call    v_sound

menu_loop:          call    v_keys
                    rar
                    rc
                    rar
                    jc      load_game
                    rar
                    jc      save_game
                    rar
                    rar
                    jc      ask_exit
                    jmp     menu_loop

; Записать состояние: переменные, панель, места предметов, 100h байтов.
save_game:          call    confirm
                    rnc
                    lxi     h, dizzy_cell
                    mvi     d, 56h
                    lxi     b, save_buffer      ; буфер - на теневом экране, он будет перерисован
                    call    copy_bytes
                    lxi     h, screen + 6*width + 48
                    mvi     d, 15h
                    call    copy_bytes
                    lxi     h, objects + obj_apple
                    mvi     e, 10h
@loop:              mvi     d, 8
                    call    copy_bytes
                    push    b
                    lxi     b, 0038h
                    dad     b
                    pop     b
                    dcr     e
                    jnz     @loop
                    lxi     h, save_buffer
                    lxi     d, save_buffer + 100h
                    push    h
                    call    mon_checksum
                    pop     h
                    call    tape_header
                    call    mon_tape_write
                    mvi     c, 0
                    call    mon_tape_out
                    ret

; Ждать клавишу. CF = 1 - пробел («огонь»).
confirm:            lxi     d, text_fire
                    call    v_message
                    lxi     b, 1010h
                    call    v_sound
@loop:              call    v_keys
                    jz      @loop
                    rar
                    ret

copy_bytes:         mov     a, m
                    stax    b
                    inx     h
                    inx     b
                    dcr     d
                    jnz     copy_bytes
                    ret

; 256 нулей, синхробайт, нуль. Ошибка: load_game ждёт здесь 2, поэтому своих
; записей игра не читает (docs/INTERNALS.md).
tape_header:        push    b
                    lxi     b, 0
@loop:              call    mon_tape_out
                    dcr     b
                    jnz     @loop
                    mvi     c, 0E6h
                    call    mon_tape_out
                    mvi     c, 0
                    call    mon_tape_out
                    pop     b
                    ret

load_game:          call    confirm
                    rnc
                    mvi     a, 0FFh
                    call    mon_tape_in
                    cpi     2                   ; признак записи Dizzy; save_game пишет 0
                    rnz
                    lxi     h, 0
                    call    mon_tape_read
                    push    h
                    call    v_video_init
                    pop     h
                    push    b
                    call    mon_checksum
                    pop     d
                    mov     h, b
                    mov     l, c
                    call    v_cmp_hl_de
                    jz      load_done
                    lxi     d, text_load_error
                    call    v_message
                    ret

load_done:          lxi     d, text_load_ok
                    call    v_message
                    lxi     h, save_buffer
                    mvi     d, 56h
                    lxi     b, dizzy_cell
                    call    copy_bytes
                    mvi     d, 15h
                    lxi     b, screen + 6*width + 48
                    call    copy_bytes
                    lxi     b, objects + obj_apple
                    mvi     e, 10h
@loop:              mvi     d, 8
                    call    copy_bytes
                    push    h
                    lxi     h, 0038h
                    dad     b
                    mov     b, h
                    mov     c, l
                    pop     h
                    dcr     e
                    jnz     @loop
                    ret

ask_exit:           lxi     d, text_exit
                    call    v_message
                    lxi     b, 1010h
                    call    v_sound
@loop:              call    v_keys
                    jz      @loop
                    rar
                    jc      v_exit
                    ret

; Мусор из памяти на момент записи файла. Игре он не нужен.
stale_menu:         db      0FFh, 0, 0FFh, 0, 0BFh, 0, 0FFh, 0
                    db      0, 0, 0, 0E6h, 4Eh, 07h, 70h, 60h
                    db      43h, 0FFh, 0FFh, 0F0h, 07h, 0FFh, 0F8h, 8Fh
                    db      27h, 70h, 0, 0, 7Fh, 0FFh, 0FFh, 0FFh
                    db      0FDh, 0FCh, 0, 0, 01h, 0, 0, 0
                    db      01h, 0FFh, 0FFh, 0FFh, 0FCh, 0, 0FFh, 0FFh
                    db      0FFh, 0FFh, 0FFh, 0FFh, 0E0h, 0, 0, 0
                    db      1Fh, 0FCh, 0, 0, 0FCh, 0, 0, 0
                    db      0, 01h
                    ds      6
