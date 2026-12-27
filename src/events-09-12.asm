;=============================================================================
; События комнат 9-12, 2D00-2EDF. Обозначения - в events-13-16.asm.
;=============================================================================

                    org     2D00h

; Таблица обработчиков комнат 1-12 в момент, когда писались комнаты 9-12.
; Программа её не читает. Адреса комнат 5-8 здесь на 0Fh-13h больше нынешних:
; потом этот код стал короче.
handlers_12_stale:  dw      5D2Eh, 5D37h, 5D72h, 5D80h
                    dw      5D94h, 5DABh, 5DC7h, 5DCDh
                    dw      5DF5h, 5E1Ch, 5D72h, 5E47h
                    dw      5EA6h, 5ECDh, 5ECEh, 5ED8h
                    dw      3D73h, 3D7Ch, 3D7Dh, 3D87h
                    dw      3DA2h, 3DF6h, 3E97h, 3EA5h
                    dw      3EB9h, 3EDCh, 3EF8h, 3F02h
                    dw      3F03h, 3F08h, 3D7Dh, 3F4Ah
                    dw      2DB6h, 2DBFh, 2DC0h, 2DCAh
                    dw      2DCBh, 2E01h, 2E76h, 2E7Ch
                    dw      2E7Dh, 2EB0h, 2ECCh, 2ED6h
                    dw      2ED7h, 2ED8h, 2ECCh, 2ED9h

; Обрывок речи Дензила из src/events-01-04.asm.
stale_denzil:       db      20h, 21h, 0Dh       ; !
                    db      8Ch, 'ty menq pomni{x?', 0Dh  ; ТЫ МЕНЯ ПОМНИШЬ?
                    db      ' menq zowut'       ; МЕНЯ ЗОВУТ

spider_c:           db      01h, 10h, 20h, 0FBh

text_spider:        db      0Dh
                    db      '  pauk wredil wam nedolgo', 0Ah  ; ПАУК ВРЕДИЛ ВАМ НЕДОЛГО
                    db      0FEh

hurt_c:             lda     health_change
                    ani     7Fh
                    rnz
                    mvi     a, 4
                    sta     health_change
                    ret

cloud_c:            lxi     d, sprite_cloud
                    lxi     b, 5
                    call    v_repeat_sprite
                    ret

; --- Комната 9, «Лесная иллюзия» ---
illusion_enter:     lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    ret

illusion_frame:     ret

illusion_solid:     cpi     'O'
                    stc
                    rz
                    cpi     'o'
                    stc
                    rz
                    cmc
                    ret

illusion_item:      ret

; --- Комната 10, «Домик Сноглов» ---
snoglov_enter:      lxi     h, shadow + 33*width + 50
                    mvi     a, 4
                    call    cloud_c
                    lxi     h, shadow + 10*width + 13
                    mvi     e, 18h
                    call    v_trunk
                    lxi     h, shadow + 10*width + 51
                    mvi     e, 18h
                    call    v_trunk
                    lhld    spider_c + 2        ; паутина до паука
                    lxi     d, shadow + 30*width + 45
                    dad     d
                    lda     spider_c + 1
                    mov     b, a
                    mvi     a, 13h
                    sub     b
                    inr     a
                    mov     b, a
                    mvi     c, 3Ah
                    call    v_fill_column
                    lda     spider_c_timer
                    ani     81h
                    sta     spider_c_timer
                    ret

snoglov_frame:      call    spider_c_move
                    call    v_draw_behind
                    ret

; Паук ходит вверх и вниз на 13h строк и ранит. С ядом в сумке - погибает.
spider_c_move:      lxi     h, spider_c_timer
                    mov     a, m
                    ora     a
                    rm                          ; мёртв
                    dcr     m
                    rp
                    mvi     m, 40h
                    call    v_draw_plain
                    lxi     h, spider_c
                    lda     spider_c + 1
                    ora     a
                    jnz     @skip
                    mvi     m, 1
@skip:              cpi     13h
                    jnz     @skip2
                    mvi     m, 0FFh
@skip2:             add     m
                    sta     spider_c + 1
                    lxi     d, width
                    inr     m
                    jz      @skip3
                    lxi     d, -width
@skip3:             dcr     m
                    lhld    spider_c + 2
                    dad     d
                    shld    spider_c + 2
                    lxi     b, screen + 34*width + 42
                    dad     b
                    lxi     d, sprite_spider
                    call    v_sprite
                    lxi     b, shadow - screen
                    dad     b
                    call    v_sprite
                    mvi     d, 24h
                    mov     e, a
                    lxi     b, 5*256 + 2
                    call    v_near
                    rc
                    lda     obj_poison + obj_flag  ; флаг яда: разряд 7 - в сумке
                    ral
                    jnc     @skip4
                    mvi     a, 80h              ; паука больше нет
                    sta     spider_c_timer
                    lxi     d, text_spider
                    call    v_message
                    call    v_draw_room
@skip4:             lxi     h, spider_c
                    mvi     m, 1
                    jmp     hurt_c

snoglov_solid:      cpi     'O'
                    stc
                    rz
                    cmc
                    ret

snoglov_item:       ret

; --- Комната 11, «Смертельная зона» (западная) ---
dead_west_enter:    lxi     d, sprite_torch
                    lxi     h, shadow + 26*width + 22
                    call    v_sprite
                    lxi     b, 0688h
                    lxi     h, shadow + 26*width + 26
                    call    v_fill_column
                    lxi     h, shadow + 33*width + 43
                    mvi     a, 5
                    call    cloud_c
                    lxi     h, shadow + 33*width + 9
                    mvi     a, 4
                    call    cloud_c
                    lxi     h, shadow + 18*width + 32
                    mvi     a, 6
                    call    cloud_c
                    lxi     h, shadow + 11*width + 55
                    mvi     e, 18h
                    call    v_trunk
                    ret

dead_west_frame:    call    v_flame
                    jnz     @skip
                    lxi     h, screen + 23*width + 23
                    call    v_sprite
                    call    v_draw_behind
@skip:              lxi     d, 17*256 + 10
                    lxi     b, 1*256 + 3
                    call    v_near
                    jnc     hurt_c
                    ret

; Общий для комнат 11 и 12.
dead_west_solid:    cpi     'O'
                    stc
                    rz
                    cpi     '@'
                    stc
                    rz
                    cmc
                    ret

dead_west_item:     ret

; --- Комната 12, «Небольшой уступ»: событий нет ---
ledge_enter:        ret

ledge_frame:        ret

ledge_item:         ret

stale_c:            db      0Eh, 3Ah, 0CDh, 15h, 1Bh, 3Ah, 3Dh, 11h
                    db      0E6h, 81h, 32h, 3Dh, 11h, 3Ah, 3Ch, 11h
                    db      0B7h, 0C8h, 21h, 0E6h, 7Dh, 11h, 04h, 08h
                    db      0CDh, 24h, 16h, 0C9h, 0CDh, 32h, 3Eh, 3Ah
                    db      2Ch, 11h, 0B7h, 0C0h, 21h, 01h, 05h, 22h
                    db      31h, 11h, 2Ah, 05h, 11h, 24h, 24h, 11h
                    db      02h, 23h, 01h, 01h, 03h, 0CDh, 2Dh, 1Bh
                    db      21h, 05h, 08h, 22h, 31h, 11h, 0D8h, 0CDh
                    db      20h, 3Eh, 3Eh, 0Eh, 0E9h, 0C9h, 0CDh, 3Ch
                    db      1Bh, 1Fh, 1Fh, 21h, 2Ah, 16h, 0D8h, 1Fh
                    db      21h, 2Dh, 16h, 0D8h, 21h, 27h, 16h, 0C9h
                    db      21h, 3Dh, 11h, 7Eh, 0B7h, 0F8h, 35h, 0F0h
                    db      36h, 40h, 0CDh, 21h, 1Bh, 21h, 80h, 3Ch
                    db      3Ah, 81h, 3Ch, 0B7h, 0C2h, 4Bh, 3Eh, 36h
                    db      01h, 0FEh, 0Ah, 0C2h, 52h, 3Eh, 36h, 0FFh
                    db      86h, 32h, 81h, 3Ch, 11h, 4Eh, 0, 34h
                    db      0CAh, 60h, 3Eh, 11h, 0B2h, 0FFh, 35h, 2Ah
                    db      82h, 3Ch, 19h, 22h, 82h, 3Ch, 01h, 0C6h
                    db      67h, 09h, 11h, 0D0h, 6Ch, 0CDh, 1Eh, 1Bh
                    db      01h, 0FCh, 14h, 09h, 0CDh, 1Eh, 1Bh, 16h
                    db      22h, 0C6h, 07h, 5Fh, 01h, 02h, 03h, 0CDh
                    db      42h, 1Bh, 0D8h, 21h, 80h, 3Ch, 36h, 01h
                    db      3Ah, 9Fh, 4Ch, 17h, 0D2h, 5Dh, 3Dh, 3Eh
                    db      80h, 32h, 3Dh, 11h, 0C9h, 0FEh, 4Fh, 37h
                    db      0C8h, 0FEh, 6Fh, 37h, 0C8h, 0FEh, 40h, 37h
                    db      0C8h, 3Fh, 0C9h, 79h, 0FEh, 17h, 0C0h, 11h
                    db      02h, 17h, 01h, 01h, 01h, 0CDh, 42h, 1Bh
                    db      0D8h, 3Eh, 0FFh, 32h, 3Ch, 11h, 0C9h, 11h
                    db      0A0h, 6Ch, 21h, 0C4h, 7Bh, 0CDh, 1Eh, 1Bh
                    db      01h, 88h, 06h, 21h, 0C8h, 7Bh, 0CDh, 15h
                    db      1Bh, 21h, 3Fh, 78h, 1Eh, 18h, 0CDh, 21h
                    db      16h, 21h, 2Bh, 7Fh, 3Eh, 03h, 0CDh, 69h
                    db      3Dh, 0C9h, 0CDh, 0, 16h, 0C2h, 0EBh, 3Eh
                    db      21h, 0DFh, 65h, 0CDh, 1Eh, 1Bh, 0CDh, 24h
                    db      1Bh, 11h, 0Eh, 0Eh, 01h, 03h, 01h, 0CDh
                    db      42h, 1Bh, 0D2h, 5Dh, 3Dh, 0C9h, 0FEh, 4Fh
                    db      37h, 0C8h, 0FEh, 76h, 37h, 0C8h
