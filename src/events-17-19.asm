;=============================================================================
; События комнат 17-19, 4A00-4BF1. Обозначения - в events-13-16.asm.
;=============================================================================

                    org     4A00h

; Копия таблицы обработчиков комнат 17-19. Программа её не читает.
handlers_19_stale:  dw      4ABEh, 4ABFh, 4AF9h, 4B08h
                    dw      4B27h, 4B36h, 4B37h, 4B41h
                    dw      4B8Ch, 4B8Dh, 4BB4h, 4BBAh
                    dw      0000h, 0000h, 0000h, 0000h

text_skull:         db      '      za |tot ~erep', 0Dh  ; ЗА ЭТОТ ЧЕРЕП
                    db      0Dh
                    db      '   da` tebe bessmertie', 0Ah  ; ДАЮ ТЕБЕ БЕССМЕРТИЕ
                    db      0FEh

text_wardrobe:      db      '  ty polu~i{x pla} esli', 0Dh  ; ТЫ ПОЛУЧИШЬ ПЛАЩ ЕСЛИ
                    db      0Dh
                    db      '    sobere{x kolekci` ', 0Ah  ; СОБЕРЕШЬ КОЛЕКЦИЮ
                    db      0FEh

text_cloak:         db      '  q obova` sobiratx kl`~i !', 0Dh  ; Я ОБОЖАЮ СОБИРАТЬ КЛЮЧИ !
                    db      0Dh
                    db      '     zabiraj |tot pla}', 0Ah  ; ЗАБИРАЙ ЭТОТ ПЛАЩ
                    db      0FEh

; Лава: урон, и жизнь последняя.
burn_e:             mvi     a, 4
                    sta     health_change
                    mvi     a, 7                ; погасла вся полоса жизней
                    sta     life_cell
                    ret

; --- Комната 17, «Адская пещера» ---
cave_enter:         ret

; Четыре огня и лава по обе стороны.
cave_frame:         call    v_flame
                    jnz     @skip
                    lxi     h, screen + 32*width + 23
                    call    v_sprite
                    lxi     h, screen + 32*width + 26
                    call    v_sprite
                    lxi     h, screen + 32*width + 44
                    call    v_sprite
                    lxi     h, screen + 32*width + 47
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 16*256 + 0
                    lxi     b, 2*256 + 3
                    call    v_near
                    jnc     burn_e
                    lxi     d, 34*256 + 0
                    lxi     b, 2*256 + 3
                    call    v_near
                    jnc     burn_e
                    ret

; Бессмертный проваливается сквозь пол из O: это единственный выход из пещеры.
cave_solid:         cpi     'O'
                    stc
                    cmc
                    rnz
                    lda     immortal
                    ora     a
                    mvi     a, 4Fh
                    stc
                    rz
                    cmc
                    ret

; Череп (17h) - дьяволу. Взамен бессмертие.
cave_item:          mov     a, c
                    cpi     17h
                    rnz
                    lxi     d, 4*256 + 11
                    lxi     b, 5*256 + 2
                    call    v_near
                    rc
                    lda     immortal
                    ora     a
                    rnz
                    lxi     d, text_skull
                    call    v_message
                    mvi     a, 0FFh
                    sta     immortal
                    ret

; --- Комната 18, «Гардероб» ---
wardrobe_enter:     lda     cloak_open
                    ora     a
                    rnz
                    lxi     h, shadow + 29*width + 50  ; стена, пока не отданы ключи
                    lxi     b, 08C5h
                    call    v_fill_column
                    ret

wardrobe_frame:     ret

wardrobe_solid:     cpi     'O'
                    stc
                    rz
                    cpi     4Eh
                    stc
                    rz
                    cmc
                    ret

; Гардеробщик: ключ от замка (5) и ещё один ключ (7) - за плащ.
wardrobe_item:      mov     a, c
                    lxi     d, 36*256 + 2
                    lxi     b, 9*256 + 4
                    ora     a
                    jnz     wardrobe_key1
                    call    v_near
                    rc
                    lda     keeper_met
                    ora     a
                    rnz
                    lxi     d, text_wardrobe
                    call    v_message
                    mvi     a, 0FFh
                    sta     keeper_met
                    ret

wardrobe_key1:      cpi     5
                    jnz     wardrobe_key2
                    call    v_near
                    rc
                    mvi     m, 7Fh
                    jmp     wardrobe_count

wardrobe_key2:      cpi     7
                    rnz
                    call    v_near
                    rc
                    mvi     m, 7Fh

wardrobe_count:     lxi     h, keeper_keys
                    inr     m
                    mov     a, m
                    cpi     2
                    rnz
                    lxi     d, text_cloak
                    call    v_message
                    mvi     a, 0FFh             ; стены больше нет
                    sta     cloak_open
                    ret

; --- Комната 19, «Пик победы» ---
peak_enter:         ret

; Развевается флаг, два кадра.
peak_frame:         call    v_draw_plain
                    lda     flag_timer
                    dcr     a
                    sta     flag_timer
                    ani     7Fh
                    rnz
                    lda     flag_timer
                    adi     7Fh
                    xri     80h
                    sta     flag_timer
                    lxi     d, sprite_flag_2
                    jm      @skip
                    lxi     d, sprite_flag_1
@skip:              lxi     h, screen + 21*width + 39
                    call    v_sprite
                    ret

peak_solid:         cpi     'O'
                    stc
                    rz
                    cmc
                    ret

peak_item:          ret

; Нули и забытая отладочная программа по адресу 4BD0. Она копирует 80h байтов
; таблицы 5C00h в room_handlers, ждёт клавишу и с кодом 0 начинает игру,
; а с другим уходит в Монитор:
;   lxi h, 5C00h / lxi d, 6F40h / mvi b, 80h / цикл копирования
;   call 0F803h / cpi 0 / jz 1100h / jmp 0F86Ch
stale_tail:         db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0, 0, 0, 0, 0
                    db      0, 0, 0, 0, 0, 21h, 0, 5Ch
                    db      11h, 40h, 6Fh, 06h, 80h, 7Eh, 12h, 23h
                    db      13h, 05h, 0C2h, 0D8h, 4Bh, 0CDh, 03h, 0F8h
                    db      0FEh, 0, 0CAh, 0, 11h, 0C3h, 6Ch, 0F8h
