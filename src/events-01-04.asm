;=============================================================================
; События комнат 1-4, 5C00-5F3F. Обозначения - в events-13-16.asm.
;=============================================================================

                    org     5C00h

; Копия таблицы обработчиков комнат 1-4. Программа её не читает.
handlers_4_stale:   dw      5D2Eh, 5D37h, 5D72h, 5D80h
                    dw      5D94h, 5DABh, 5DC7h, 5DCDh
                    dw      5DF5h, 5E1Ch, 5D72h, 5E47h
                    dw      5EA6h, 5ECDh, 5ECEh, 5ED8h

bridge_lift:        db      07h, 0FFh

; Подъёмник комнаты 1. «─» с пустыми строками стирает свой след.
sprite_lift:        db      0, 85h, 1Ch, 1Ch, 1Ch, 1Ch, 1Ch, 1Ch, 1Ch, 1Ch, 0, 88h  ; |  ────────   |
                    db      0
                    db      0FEh

text_cave:          db      0Dh
                    db      0Dh
                    db      84h, '  hod w tajnu` pe}eru ...', 0Ah  ; ХОД В ТАЙНУЮ ПЕЩЕРУ ...
                    db      0FEh

text_denzil:        db      '    priwet , DIZZY !', 0Dh  ; ПРИВЕТ , DIZZY !
                    db      8Ch, 'ty menq pomni{x?', 0Dh  ; ТЫ МЕНЯ ПОМНИШЬ?
                    db      ' menq zowut DENZIL', 0Dh  ; МЕНЯ ЗОВУТ DENZIL
                    db      8Ch, 'q zna` ~to slu~ilosx !', 0Dh  ; Я ЗНАЮ ЧТО СЛУЧИЛОСЬ !
                    db      ' najdi knigu zaklqtij', 0Dh  ; НАЙДИ КНИГУ ЗАКЛЯТИЙ
                    db      8Ch, 'i wol{ebnu` trostx.', 0Ah  ; И ВОЛШЕБНУЮ ТРОСТЬ.
                    db      0FEh

text_player:        db      '   w |toj knige skazano', 0Dh  ; В ЭТОЙ КНИГЕ СКАЗАНО
                    db      8Ch, '  ~to nam pomovet ', 0Dh  ; ЧТО НАМ ПОМОЖЕТ
                    db      '   moj STEREOPLAYER ', 0Dh  ; МОЙ STEREOPLAYER
                    db      8Ch, '  wozxmi ego !', 0Ah  ; ВОЗЬМИ ЕГО !
                    db      0FEh

hurt_a:             mvi     a, 4
                    sta     health_change
                    ret

cloud_a:            lxi     d, sprite_cloud
                    lxi     b, 5
                    call    v_repeat_sprite
                    ret

; --- Комната 1, «Опасный мостик» ---
bridge_enter:       lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    ret

; Подъёмник ездит вбок между 0 и 14h, если его включили ключом.
bridge_frame:       lxi     h, lift_timer
                    mov     a, m
                    dcr     a
                    rm
                    mov     m, a
                    rnz
                    mvi     m, 22h
                    call    v_draw_plain
                    lxi     h, bridge_lift + 1
                    lda     bridge_lift
                    add     m
                    sta     bridge_lift
                    jnz     @skip
                    mvi     m, 1
@skip:              cpi     14h
                    jnz     @skip2
                    mvi     m, 0FFh
@skip2:             mov     c, a
                    mvi     b, 0
                    lxi     h, screen + 24*width + 26
                    dad     b
                    lxi     d, sprite_lift
                    call    v_sprite
                    lxi     b, shadow - screen
                    dad     b
                    call    v_sprite
                    call    v_draw_behind
                    ret

; Общий для комнат 1 и 3.
bridge_solid:       cpi     'O'
                    stc
                    rz
                    cpi     '@'
                    stc
                    rz
                    cpi     1Ch
                    stc
                    rz
                    cmc
                    ret

; Ещё один ключ (7) включает подъёмник и остаётся целым.
bridge_item:        mov     a, c
                    cpi     7
                    rnz
                    lxi     d, 2*256 + 8
                    lxi     b, 5*256 + 1
                    call    v_near
                    rc
                    mvi     a, 22h
                    sta     lift_timer
                    ret

; --- Комната 2, «Магический замок» ---
castle_enter:       lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    lda     castle_open
                    ora     a
                    rz
                    lxi     h, shadow + 30*width + 35  ; открытая дверь
                    lxi     d, 3*256 + 6
                    call    v_clear_box
                    ret

castle_frame:       call    v_flame
                    jnz     @skip
                    lxi     h, screen + 18*width + 31
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 25*256 + 14
                    lxi     b, 2*256 + 3
                    call    v_near
                    jnc     hurt_a
                    ret

castle_solid:       cpi     'O'
                    stc
                    rz
                    cmc
                    ret

; Ключ от замка (5) отпирает дверь.
; Лестницу (1) можно поставить во дворе.
castle_item:        mov     a, c
                    cpi     5
                    jnz     castle_ladder
                    lxi     d, 26*256 + 2
                    lxi     b, 2*256 + 4
                    call    v_near
                    jc      castle_ladder
                    mvi     a, 0FFh
                    sta     castle_open
                    ret

castle_ladder:      cpi     1
                    rnz
                    lxi     d, 25*256 + 2
                    lxi     b, 29*256 + 4
                    call    v_near
                    rc
                    mvi     m, 0
                    ret

; --- Комната 3, «Главный зал» ---
hall_enter:         lxi     d, sprite_torch
                    lxi     h, shadow + 23*width + 20
                    call    v_sprite
                    lxi     h, shadow + 23*width + 35
                    call    v_sprite
                    lxi     b, 0688h
                    lxi     h, shadow + 23*width + 24
                    call    v_fill_column
                    lxi     h, shadow + 23*width + 39
                    call    v_fill_column
                    lxi     h, shadow + 29*width + 55
                    mvi     a, 3
                    call    cloud_a
                    ret

hall_frame:         call    v_flame
                    jnz     @skip
                    lxi     h, screen + 20*width + 21
                    call    v_sprite
                    lxi     h, screen + 20*width + 36
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 14*256 + 13
                    lxi     b, 1*256 + 3
                    call    v_near
                    jnc     hurt_a
                    lxi     d, 28*256 + 13
                    call    v_near
                    jnc     hurt_a
                    ret

; Дензил: трость (10h) и книга (11h), взамен стереоплеер.
hall_item:          mov     a, c
                    lxi     d, 18*256 + 2
                    lxi     b, 9*256 + 4
                    ora     a
                    jnz     hall_wand
                    call    v_near
                    rc
                    lda     denzil_met
                    ora     a
                    rnz
                    lxi     d, text_denzil
                    call    v_message
                    mvi     a, 0FFh
                    sta     denzil_met
                    ret

hall_wand:          cpi     10h
                    jnz     hall_book
                    call    v_near
                    rc
                    mvi     m, 7Fh
                    jmp     hall_gift

hall_book:          cpi     11h
                    jnz     hall_ladder
                    call    v_near
                    rc
                    mvi     m, 7Fh
                    jmp     hall_gift

hall_ladder:        cpi     1
                    rnz
                    lxi     d, 1*256 + 4
                    lxi     b, 40*256 + 6
                    call    v_near
                    rc
                    mvi     m, 0
                    ret

hall_gift:          lxi     h, denzil_gifts
                    inr     m
                    mov     a, m
                    cpi     2
                    rnz
                    xra     a
                    sta     obj_player + obj_flag  ; плеер теперь лежит в комнате
                    lxi     d, text_player
                    call    v_message
                    ret

; --- Комната 4, «Большой балкон» ---
balcony_enter:      lxi     h, shadow + 29*width + 9
                    mvi     a, 7
                    call    cloud_a
                    lda     cave_open
                    ora     a
                    jz      @skip
                    lxi     h, shadow + 23*width + 54
                    lxi     d, 16*256 + 8
                    call    v_clear_box
@skip:              lda     wall_blown
                    ora     a
                    rz
                    lxi     h, shadow + 29*width + 20
                    lxi     d, 18*256 + 4
                    call    v_clear_box
                    ret

balcony_frame:      ret

balcony_solid:      cpi     'O'
                    stc
                    rz
                    cpi     'o'
                    stc
                    rz
                    cmc
                    ret

; Лопата (12h) открывает подземный ход, динамит (9) взрывает стену.
balcony_item:       mov     a, c
                    cpi     12h
                    jnz     balcony_dynamite
                    lxi     d, 49*256 + 13
                    lxi     b, 4*256 + 4
                    call    v_near
                    rc
                    lxi     h, cave_open
                    mov     a, m
                    ora     a
                    rnz
                    mvi     m, 0FFh
                    lxi     d, text_cave
                    call    v_message
                    ret

balcony_dynamite:   mov     a, c
                    cpi     9
                    rnz
                    lxi     d, 16*256 + 4
                    lxi     b, 5*256 + 9
                    call    v_near
                    rc
                    mvi     m, 7Fh
                    mvi     a, 0FFh
                    sta     wall_blown
                    ret

; Конец обработчика и спрайт перил из прежней версии.
stale_a:            db      0D8h, 36h, 7Fh, 3Eh, 0FFh, 32h, 36h, 11h
                    db      0C9h, 06h, 0, 12h, 2Dh, 0Eh, 0, 0Eh
                    db      0Eh, 0Ah, 0, 6Fh, 6Fh, 6Fh, 6Fh, 6Fh
                    db      0Dh, 15h, 01h, 0, 0, 05h, 0Dh, 11h
                    db      04h, 01h, 05h, 0, 0Dh, 13h, 03h, 07h
                    db      03h, 03h, 0Dh, 0, 0, 0, 0, 0
                    db      0FEh, 0FEh, 0FEh

; Старые копии трёх предметов: тогда они лежали в других местах, а лестница
; была предметом 17h. Программа их не читает.
stale_objects:
; ТОПЛИВО
                    db      '    topliwo     ', 0FEh, 0FEh
                    db      15h, 0FFh           ; номер предмета
                    db      16, 27, 11, 0       ; исходное место: y, x, комната, флаг
                    db      12, 16, 15, 0       ; яблоко
                    db      16, 27, 11, 0       ; предмет сейчас
                    db      17h, 14h, 14h, 14h, 17h, 0Dh  ; |█▄▄▄█|
                    db      11h, 'NNN', 06h, 0Dh  ; |▌NNN▐|
                    db      17h, 03h, 03h, 03h, 17h, 0Dh  ; |█▀▀▀█|
                    db      0, 0, 06h, 17h, 0, 0Dh  ; |  ▐█ |
                    db      0, 0, 0, 0, 0
                    db      0FEh, 0FEh, 0FEh

; ЗАЩИТНЫЙ ПЛАЩ
                    db      ' za}itnyj pla}  ', 0FEh, 0FEh
                    db      16h, 0FFh           ; номер предмета
                    db      13, 55, 4, 0        ; исходное место: y, x, комната, флаг
                    db      3, 5, 5, 0          ; яблоко
                    db      13, 55, 4, 0        ; предмет сейчас
                    db      0, 0, 02h, 01h, 0, 0Dh  ; |  ▝▘ |
                    db      0, 02h, 17h, 17h, 0, 0Dh  ; | ▝██ |
                    db      0, 07h, 17h, 17h, 01h, 0Dh  ; | ▜██▘|
                    db      0, 12h, 03h, 03h, 10h, 0Dh  ; | ▞▀▀▖|
                    db      0, 0, 3Fh, 0, 0     ; |  ?  |
                    db      0FEh, 0FEh, 0FEh

; ВРЕДНАЯ ЛЕСТНИЦА
                    db      'wrednaq lestnica', 0FEh, 0FEh
                    db      17h, 0FFh           ; номер предмета
                    db      2, 24, 5, 0         ; исходное место: y, x, комната, флаг
                    db      6, 7, 6, 80h        ; яблоко
                    db      7, 35, 3, 0         ; предмет сейчас
                    db      0, 13h, 03h, 03h, 11h, 0Dh  ; | ▛▀▀▌|
                    db      0, 13h, 03h, 03h, 11h, 0Dh  ; | ▛▀▀▌|
                    db      0, 13h, 03h, 03h, 11h, 0Dh  ; | ▛▀▀▌|
                    db      0, 0D0h, 0C0h, 0C0h, 0D0h, 0Dh  ; | ▖  ▖|
                    db      0, 0, 0, 0, 0
                    db      0FEh, 0FEh, 0FEh
