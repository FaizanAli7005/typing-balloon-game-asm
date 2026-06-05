[org 0x0100]
jmp main_program

splash_line1 db ' _____ __  __ ____  ___ _   _  ____   ____    _    _     _      ___   ___  _   _ ', 0
splash_line2 db '|_   _|\ \/ /|  _ \|_ _| \ | |/ ___| | __ )  / \  | |   | |    / _ \ / _ \| \ | |', 0
splash_line3 db '  | |   \  / | |_) || ||  \| | |  _  |  _ \ / _ \ | |   | |   | | | | | | |  \| |', 0
splash_line4 db '  | |    \/  |  __/ | || |\  | |_| | | |_) / ___ \| |___| |__ | |_| | |_| | |\  |', 0
splash_line5 db '  |_|    |_| |_|   |___|_| \_|\____| |____/_/   \_\_____|_____ \___/ \___/|_| \_|', 0
splash_line6 db '  ____    _    __  __ _____ ', 0
splash_line7 db ' / ___|  / \  |  \/  | ____|', 0
splash_line8 db '| |  _  / _ \ | |\/| |  _|  ', 0
splash_line9 db '| |_| |/ ___ \| |  | | |___ ', 0
splash_line10 db ' \____/_/   \_\_|  |_|_____|', 0

title_line1 db ' _     _____ ____ ____   ____  ___  _ ', 0
title_line2 db '| |   | ____/ ___/ ___| / ___|/ _ \| |', 0
title_line3 db '| |   |  _| \___ \___ \| |  _| | | | |', 0
title_line4 db '| |___| |___ ___) |__) | |_| | |_| |_|', 0
title_line5 db '|_____|_____|____/____/ \____|\___/(_)', 0

pause_line1 db '  ____ __  __  ___   _    _   _', 0
pause_line2 db ' / ___|  \/  |/ _ \\| \\ | | | |', 0
pause_line3 db '| |   | |\\/|| | || |  \\| | | |', 0
pause_line4 db '| |___| |  | | |_|| |\\  |_| | |', 0
pause_line5 db ' \\___|_|  |_|\\___/|_| \\_| (_)', 0

endgame_line1 db ' _____ _   _ _____   _____ _    _ ____  _ ', 0
endgame_line2 db '|_   _| | | | ____| | ____| \\ | |  _ \| |', 0
endgame_line3 db '  | | | |_| |  _|   |  _| |  \\| | | | | |', 0
endgame_line4 db '  | | |  _  | |___  | |___| |\\  | |_| |_|', 0
endgame_line5 db '  |_| |_| |_|_____| |_____|_| \\_|____/(_)', 0

exit_line1 db ' ____  _____ _____      ___   ', 0
exit_line2 db '| __ )/ ___// ___/     |__  \  ', 0
exit_line3 db '|  _ \\___ \\___          / /  ', 0
exit_line4 db '| |_)| ___) |__) |       |_|   ', 0
exit_line5 db '|____/|____/____/        (_)   ', 0

menu1 db '  1. START GAME  ', 0
menu2 db '  2. INSTRUCTIONS', 0
menu3 db '  3. EXIT        ', 0

prompt db 'Enter your choice (1-3): ', 0

diff_title db '=== SELECT DIFFICULTY ===', 0
diff1 db '  1. EASY  ', 0
diff2 db '  2. HARD  ', 0
diff_prompt db 'Choose difficulty (1-2): ', 0

mode_title db '=== SELECT MODE ===', 0
mode1 db '  1. LIGHT MODE  ', 0
mode2 db '  2. DARK MODE   ', 0
mode_prompt db 'Choose mode (1-2): ', 0

inst_title db '   === GAME INSTRUCTIONS ===    ', 0
inst1 db '* Balloons float up automatically', 0
inst2 db '* Type the letter to pop balloon', 0
inst3 db '* Red: -5 pts (no combo)', 0
inst4 db '* Green: +10 pts (with combo)', 0
inst5 db '* Yellow: +20 pts (with combo)', 0
inst6 db '* Combo streak multiplies score!', 0
inst7 db '* ESC to Pause, 9 for Music', 0

back_msg db 'Press any key to go back...', 0

score_label db 'SCORE:', 0
score_text db '00000', 0
timer_label db 'TIME:', 0
timer_text db '02:00', 0
combo_label db 'COMBO:x', 0
combo_text db '0', 0

final_score_msg db 'FINAL SCORE: ', 0

b_line1 db ' / \', 0
b_line2 db '| X |', 0
b_line3 db ' \_/', 0
b_line4 db '  |  ', 0
b_line5 db '  |  ', 0
blank_b db '     ', 0

cloud1 db '  ___  ', 0
cloud2 db ' (   ) ', 0
cloud3 db '(_____)', 0

music_on db 0
music_on_msg db '[MUSIC:ON] ', 0
music_off_msg db '[MUSIC:OFF]', 0

points dw 0                 ; Stores the player's current score
seed dw 0                   ; Initial seed used for pseudo-random values
last_tick dw 0              ; Last system clock tick used for timing synchronization
spawn_timer db 0            ; Controls balloon spawn frequency
move_timer db 0             ; Controls upward balloon movement speed
time_remaining dw 120       ; Remaining game time in seconds
tick_counter db 0           ; Counts BIOS ticks, approximately 18.2 per second
difficulty db 1             ; Difficulty setting: 1 = Easy, 2 = Hard
combo_count db 0            
last_hit_time dw 0          
cloud_pos dw 10, 40, 70     ; Horizontal positions for the three clouds
cloud_counter db 0          ; Counter used to control cloud movement speed
cloud_index db 0            ; Loop index used while drawing clouds
dark_mode db 0              
sky_color db 3Bh           
red_color db 3Ch            
green_color db 3Ah          
yellow_color db 3Eh         
cloud_color db 3Fh           

max_balloons equ 5          ; Maximum active gameplay balloons on screen
balloons db 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0 ; 5 balloons, 5 bytes each

max_deco_balloons equ 6     ; Maximum decorative balloons
deco_balloons db 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0 ; Decorative balloon data: state, x, y, letter, color
deco_spawn_timer db 0       ; Controls decorative balloon spawn timing
deco_move_timer db 0        ; Controls decorative balloon movement speed
deco_last_tick dw 0         ; Synchronizes decorative timers with the system clock

star_positions db 10,2, 20,3, 35,2, 50,4, 65,3, 15,4, 40,2, 55,3, 70,4, 25,2, 45,3, 60,2, 5,3, 30,4, 75,2 ; Star X/Y positions used in dark mode

resume1_msg db '  R - RESUME ', 0
resume2_msg db '  E - EXIT    ', 0
restart1_msg db '  R - RESTART ', 0
restart2_msg db '  E - EXIT    ', 0
bg_music_notes dw 523, 523, 784, 784, 880, 880, 784, 698, 698, 659, 659, 587, 587, 523, 784, 784, 698, 698, 659, 659, 587, 784, 784, 698, 698, 659, 659, 587, 523, 523, 784, 784, 880, 880, 784, 698, 698, 659, 659, 587, 587, 523
bg_music_durations dw 130, 130, 130, 130, 130, 130, 260, 130, 130, 130, 130, 130, 130, 260, 130, 130, 130, 130, 130, 130, 260, 130, 130, 130, 130, 130, 130, 260, 130, 130, 130, 130, 130, 130, 260, 130, 130, 130, 130, 130, 130, 260
bg_music_index db 0

main_program:
    mov ah, 00h
    int 1Ah
    mov [seed], dx
    
    call show_splash_screen
    jmp start_menu

show_splash_screen:
    push ax
    push bx
    push cx
    push dx
    
    call clear_screen
    mov byte [sky_color], 3Bh
    mov byte [dark_mode], 0
    call draw_splash_bg
    call display_splash
    
    mov cx, 18
splash_delay:
    push cx
    mov ah, 00h
    int 1Ah ; Load the current BIOS clock tick into DX
    mov bx, dx
splash_wait:
    mov ah, 00h
    int 1Ah ; Wait for one BIOS clock tick
    sub dx, bx
    cmp dx, 1
    jl splash_wait
    pop cx
    loop splash_delay ; Wait for roughly one second across 18 ticks
    
    call fade_splash
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_splash_bg:
    push ax
    push bx
    push cx
    push dx
    
    mov dh, 0
    mov cx, 25
splash_bg_loop:
    mov dl, 0
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, 3Bh
    push cx
    mov cx, 80
    int 10h ; Fill the row with a cyan-blue background using BIOS video service 09h
    pop cx
    inc dh
    loop splash_bg_loop
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

display_splash:
    push ax
    push dx
    
    mov dh, 5
    mov dl, 0
    call set_cursor
    mov dx, splash_line1 ; Print text at the cursor position
    call print_string
    
    mov dh, 6
    mov dl, 0
    call set_cursor
    mov dx, splash_line2
    call print_string
    
    mov dh, 7
    mov dl, 0
    call set_cursor
    mov dx, splash_line3
    call print_string
    
    mov dh, 8
    mov dl, 0
    call set_cursor
    mov dx, splash_line4
    call print_string
    
    mov dh, 9
    mov dl, 0
    call set_cursor
    mov dx, splash_line5
    call print_string
    
    mov dh, 12
    mov dl, 26
    call set_cursor
    mov dx, splash_line6
    call print_string
    
    mov dh, 13
    mov dl, 26
    call set_cursor
    mov dx, splash_line7
    call print_string
    
    mov dh, 14
    mov dl, 26
    call set_cursor
    mov dx, splash_line8
    call print_string
    
    mov dh, 15
    mov dl, 26
    call set_cursor
    mov dx, splash_line9
    call print_string
    
    mov dh, 16
    mov dl, 26
    call set_cursor
    mov dx, splash_line10
    call print_string
    
    pop dx
    pop ax
    ret

fade_splash:
    push ax
    push bx
    push cx
    push dx
    
    mov cx, 3
fade_loop:
    push cx
    
    mov dh, 0
fade_row_loop:
    cmp dh, 25
    jge fade_done_row
    
    mov dl, 0
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, 30h
    push cx
    mov cx, 80
    int 10h ; Fill rows with spaces and black background for a simple fade effect
    pop cx
    
    inc dh
    jmp fade_row_loop
    
fade_done_row:
    mov ah, 00h
    int 1Ah
    mov bx, dx
fade_wait_tick:
    mov ah, 00h
    int 1Ah
    sub dx, bx
    cmp dx, 1 ; Use a one-tick delay to smooth the fade effect
    jl fade_wait_tick
    
    pop cx
    loop fade_loop
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

init_deco_balloons:
    push ax
    push bx
    push cx
    
    mov cx, max_deco_balloons
    mov bx, 0
clear_deco_loop:
    mov byte [deco_balloons + bx], 0 ; Mark each decorative balloon as inactive
    add bx, 5
    loop clear_deco_loop
    
    mov byte [deco_spawn_timer], 0
    mov byte [deco_move_timer], 0 ; Reset movement timer
    
    mov ah, 00h
    int 1Ah
    mov [deco_last_tick], dx ; Store current system tick for timer synchronization
    
    pop cx
    pop bx
    pop ax
    ret

spawn_deco_balloon:
    push ax
    push bx
    push cx
    push dx
    
    mov cx, max_deco_balloons
    mov bx, 0
find_deco_slot:
    cmp byte [deco_balloons + bx], 0 
    je deco_slot_found
    add bx, 5
    loop find_deco_slot ; Search for an inactive decorative balloon slot
    jmp deco_spawn_exit ; Exit if no inactive slot is available

deco_slot_found:
    mov byte [deco_balloons + bx], 1 ; Mark slot as active
    mov byte [deco_balloons + bx + 2], 22 ; Start above the grass line
    
    call get_random ; Generate X position
    and al, 0Fh
    cmp al, 8
    jl left_side
    add al, 60
    jmp set_deco_x
left_side:
    add al, 3
set_deco_x:
    cmp al, 75
    jl deco_x_ok
    mov al, 74
deco_x_ok:
    mov byte [deco_balloons + bx + 1], al
    
    call get_random
    xor ah, ah
    mov cl, 26
    div cl
    add ah, 'A'
    mov byte [deco_balloons + bx + 3], ah
    
    call get_random ; Generate random letter
    xor ah, ah
    mov cl, 3
    div cl
    mov al, ah
    inc al
    mov byte [deco_balloons + bx + 4], al

deco_spawn_exit:
    pop dx
    pop cx
    pop bx
    pop ax
    ret

move_deco_balloons:
    push ax
    push bx
    push cx
    
    mov cx, max_deco_balloons
    mov bx, 0
deco_move_loop:
    cmp byte [deco_balloons + bx], 1
    jne next_deco_move
    
    push bx
    call clear_deco_balloon ; Erase previous position before movement
    pop bx
    
    dec byte [deco_balloons + bx + 2] ; Decrease Y coordinate to move upward
    
    cmp byte [deco_balloons + bx + 2], 1
    jg redraw_deco ; Redraw if still visible
    
    mov byte [deco_balloons + bx], 0
    jmp next_deco_move

redraw_deco:
    push bx
    call draw_deco_balloon
    pop bx

next_deco_move:
    add bx, 5
    loop deco_move_loop
    
    pop cx
    pop bx
    pop ax
    ret

draw_deco_balloon:
    push ax
    push dx
    push si
    push di
    push bx
	; Load x, y, color, and letter from the balloon array before drawing
    
    mov dl, [deco_balloons + bx + 1] ; X coordinate
    mov dh, [deco_balloons + bx + 2] ; Y coordinate
    
    cmp dh, 22
    jge deco_too_high
    
    mov al, [deco_balloons + bx + 3] ; Random letter
    mov di, b_line2
    mov [di+2], al
    
    mov al, [deco_balloons + bx + 4]
    
    cmp al, 1
    je draw_deco_red
    cmp al, 2
    je draw_deco_green
    cmp al, 3 ; Select color variant
    je draw_deco_yellow
    jmp deco_draw_done

draw_deco_red:
    call set_cursor
    mov si, b_line1
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [red_color]
    call print_colored
    jmp deco_draw_done

draw_deco_green:
    call set_cursor
    mov si, b_line1
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [green_color]
    call print_colored
    jmp deco_draw_done

draw_deco_yellow:
    call set_cursor
    mov si, b_line1
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge deco_draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [yellow_color]
    call print_colored

deco_too_high:
deco_draw_done:
    pop bx
    pop di
    pop si
    pop dx
    pop ax
    ret

clear_deco_balloon:
    push ax
    push dx
    push cx
    push bx
	; Replace all five balloon rows with spaces using the current sky attribute
    
    mov dl, [deco_balloons + bx + 1]
    mov dh, [deco_balloons + bx + 2]
    
    cmp dh, 22
    jge skip_deco_clear
    
    mov cx, 5
clear_deco_loop_b:
    push cx
    push dx
    
    cmp dh, 22
    jge skip_deco_line
    
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 5
    int 10h
    pop cx
    
skip_deco_line:
    pop dx
    inc dh
    pop cx
    loop clear_deco_loop_b
    
skip_deco_clear:
    pop bx
    pop cx
    pop dx
    pop ax
    ret

update_deco_balloons:
    push ax
    push dx
    
    mov ah, 00h
    int 1Ah
    cmp dx, [deco_last_tick]; Update decorative animation only when the BIOS tick changes
    je deco_update_done
    
    mov [deco_last_tick], dx
    
    inc byte [deco_spawn_timer]
    cmp byte [deco_spawn_timer], 15 ; Spawn a new decorative balloon after 15 ticks
    jl check_deco_move
    mov byte [deco_spawn_timer], 0
    call spawn_deco_balloon

check_deco_move:
    inc byte [deco_move_timer]
    cmp byte [deco_move_timer], 4; Move decorative balloons once every 4 ticks
    jl deco_update_done
    mov byte [deco_move_timer], 0
    call move_deco_balloons

deco_update_done:
    pop dx
    pop ax
    ret

start_menu:
    call clear_screen
    call draw_background
    call init_deco_balloons
    call display_title
    call display_menu
    call draw_music_status
    
    mov dh, 20
    mov dl, 27
    call set_cursor
    mov dx, prompt
    call print_string

menu_wait_input:
    call update_deco_balloons
    
    mov ah, 01h
    int 16h
    jz menu_wait_input
    
    mov ah, 00h
    int 16h ; Capture keyboard input
    
	; Check the selected menu input
    cmp al, '9'
    je toggle_music_menu
    cmp al, '1'
    je select_difficulty
    cmp al, '2'
    je instructions
    cmp al, '3'
    je exit_game
    jmp menu_wait_input

toggle_music_menu:
    mov al, [music_on]
    xor al, 1
    mov [music_on], al
    call draw_music_status
    jmp toggle_done

toggle_done:
    mov dh, 20
    mov dl, 27
    call set_cursor
    mov dx, prompt
    call print_string
    jmp menu_wait_input

select_difficulty:
    call clear_screen
    call draw_background
    
    mov dh, 4
    mov dl, 25
    call set_cursor
    mov dx, diff_title
    mov bl, 70h
    call print_button_text
    
    mov dh, 10
    mov dl, 32
    call set_cursor
    mov dx, diff1
    mov bl, 0Ah
    call print_button_text
    
    mov dh, 13
    mov dl, 32
    call set_cursor
    mov dx, diff2
    mov bl, 0Ch
    call print_button_text
    
    mov dh, 16
    mov dl, 23
    call set_cursor
    mov dx, diff_prompt
    call print_string
    
    mov ah, 00h
    int 16h
    
    cmp al, '1'
    je set_easy
    cmp al, '2'
    je set_hard
    jmp select_difficulty

set_easy:
    mov byte [difficulty], 1
    jmp select_mode

set_hard:
    mov byte [difficulty], 2
    jmp select_mode

select_mode:
    call clear_screen
    call draw_background
    
    mov dh, 4
    mov dl, 27
    call set_cursor
    mov dx, mode_title
    mov bl, 70h
    call print_button_text
    
    mov dh, 10
    mov dl, 30
    call set_cursor
    mov dx, mode1
    mov bl, 3Bh
    call print_button_text
    
    mov dh, 13
    mov dl, 30
    call set_cursor
    mov dx, mode2
    mov bl, 0Fh
    call print_button_text
    
    mov dh, 16
    mov dl, 25
    call set_cursor
    mov dx, mode_prompt
    call print_string
    
    mov ah, 00h
    int 16h
    
    cmp al, '1'
    je set_light_mode
    cmp al, '2'
    je set_dark_mode
    jmp select_mode

set_light_mode:
    mov byte [dark_mode], 0
    mov byte [sky_color], 3Bh
    mov byte [red_color], 3Ch
    mov byte [green_color], 3Ah
    mov byte [yellow_color], 3Eh
    mov byte [cloud_color], 3Fh
    jmp init_game

set_dark_mode:
    mov byte [dark_mode], 1
    mov byte [sky_color], 0Fh
    mov byte [red_color], 0Ch
    mov byte [green_color], 0Ah
    mov byte [yellow_color], 0Eh
    mov byte [cloud_color], 0Fh
    jmp init_game

instructions:
    call clear_screen
    call draw_background
    call display_instructions
    mov ah, 00h
    int 16h
    jmp start_menu

exit_game:
    call clear_screen
    call stop_sound
    call draw_background
    call init_deco_balloons
    call display_exit

exit_wait_input:
    call update_deco_balloons
    
    mov ah, 01h
    int 16h
    jz exit_wait_input
    
    mov ah, 00h
    int 16h
    mov ah, 4Ch
    int 21h

display_title:
    push ax
    push dx
    push si
    
    mov dh, 3
    mov dl, 21
    call set_cursor
    mov dx, title_line1
    call print_string
    
    mov dh, 4
    mov dl, 21
    call set_cursor
    mov dx, title_line2
    call print_string
    
    mov dh, 5
    mov dl, 21
    call set_cursor
    mov dx, title_line3
    call print_string
    
    mov dh, 6
    mov dl, 21
    call set_cursor
    mov dx, title_line4
    call print_string
    
    mov dh, 7
    mov dl, 21
    call set_cursor
    mov dx, title_line5
    call print_string
    
    pop si
    pop dx
    pop ax
    ret

display_exit:
    push ax
    push dx
    push si
    
    mov dh, 9
    mov dl, 24
    call set_cursor
    mov dx, exit_line1
    call print_string
    
    mov dh, 10
    mov dl, 24
    call set_cursor
    mov dx, exit_line2
    call print_string
    
    mov dh, 11
    mov dl, 24
    call set_cursor
    mov dx, exit_line3
    call print_string
    
    mov dh, 12
    mov dl, 24
    call set_cursor
    mov dx, exit_line4
    call print_string
    
    mov dh, 13
    mov dl, 24
    call set_cursor
    mov dx, exit_line5
    call print_string
    
    pop si
    pop dx
    pop ax
    ret

display_endgame:
    push ax
    push dx
    push si
    
    mov dh, 5
    mov dl, 19
    call set_cursor
    mov dx, endgame_line1
    call print_string
    
    mov dh, 6
    mov dl, 19
    call set_cursor
    mov dx, endgame_line2
    call print_string
    
    mov dh, 7
    mov dl, 19
    call set_cursor
    mov dx, endgame_line3
    call print_string
    
    mov dh, 8
    mov dl, 19
    call set_cursor
    mov dx, endgame_line4
    call print_string
    
    mov dh, 9
    mov dl, 19
    call set_cursor
    mov dx, endgame_line5
    call print_string
    
    pop si
    pop dx
    pop ax
    ret

display_menu:
    mov dh, 11
    mov dl, 31
    call set_cursor
    mov dx, menu1
    mov bl, 2Eh
    call print_button_text
    
    mov dh, 14
    mov dl, 31
    call set_cursor
    mov dx, menu2
    mov bl, 6Eh
    call print_button_text
    
    mov dh, 17
    mov dl, 31
    call set_cursor
    mov dx, menu3
    mov bl, 4Eh
    call print_button_text
    ret

display_instructions:
    mov dh, 3
    mov dl, 23
    call set_cursor
    mov dx, inst_title
    call print_string
    mov dh, 5
    mov dl, 20
    call set_cursor
    mov dx, inst1
    call print_string
    mov dh, 6
    mov dl, 20
    call set_cursor
    mov dx, inst2
    call print_string
    mov dh, 7
    mov dl, 20
    call set_cursor
    mov dx, inst3
    call print_string
    mov dh, 8
    mov dl, 20
    call set_cursor
    mov dx, inst4
    call print_string
    mov dh, 9
    mov dl, 20
    call set_cursor
    mov dx, inst5
    call print_string
    mov dh, 10
    mov dl, 20
    call set_cursor
    mov dx, inst6
    call print_string
    mov dh, 11
    mov dl, 20
    call set_cursor
    mov dx, inst7
    call print_string
    mov dh, 15
    mov dl, 25
    call set_cursor
    mov dx, back_msg
    call print_string
    ret

draw_music_status:
    push ax
    push dx
    push bx
    push cx
    push si
    
    mov dh, 23
    mov dl, 0
    call set_cursor
    mov ah, 09h
    mov al, ' '
    mov bl, 2Ah
    mov cx, 12
    int 10h
    
    mov dh, 23
    mov dl, 0
    call set_cursor
    cmp byte [music_on], 1
    je .show_on
    mov dx, music_off_msg
    mov bl, 0Ch
    call print_button_text
    jmp .done
.show_on:
    mov dx, music_on_msg
    mov bl, 0Ah
    call print_button_text
.done:
    pop si
    pop cx
    pop bx
    pop dx
    pop ax
    ret

draw_stars:
    push ax
    push bx
    push cx
    push dx
    push si
    
    cmp byte [dark_mode], 0
    je skip_stars
    
    mov si, star_positions
    mov cx, 15
star_draw_loop:
    lodsb
    mov dl, al
    lodsb
    mov dh, al
    
    push si
    push cx
    
    call set_cursor
    mov ah, 09h
    mov al, '*'
    mov bl, 0Fh
    mov cx, 1
    int 10h
    
    pop cx
    pop si
    loop star_draw_loop
    
skip_stars:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

init_game:
    mov word [points], 0
    mov byte [spawn_timer], 0
    mov byte [move_timer], 0
    mov byte [tick_counter], 0
    mov word [time_remaining], 120
    mov byte [combo_count], 0
    mov word [last_hit_time], 0
    mov byte [bg_music_index], 0
    mov byte [cloud_counter], 0
    
    mov cx, max_balloons
    mov bx, 0
reset_loop:
    mov byte [balloons + bx], 0
    add bx, 5
    loop reset_loop
    
    call clear_screen
    call draw_background
    call draw_stars
    call draw_clouds
    call draw_game_ui
    call draw_music_status
    call update_timer
    call update_score
    call update_combo
    
    mov ah, 00h
    int 1Ah
    mov [last_tick], dx
    jmp game_loop

game_loop:
    mov ah, 01h
    int 16h
    jz skip_input
    
    mov ah, 00h
    int 16h
    
    cmp al, '9'
    je toggle_music_game
    cmp al, 27
    je pause_game
    
    cmp al, 'a'
    jl process_input
    cmp al, 'z'
    jg process_input
    sub al, 32

process_input:
    call check_balloon_hit
    jmp game_loop

toggle_music_game:
    mov al, [music_on]
    xor al, 1
    mov [music_on], al
    
    cmp byte [music_on], 0
    jne music_still_on
    call stop_sound
music_still_on:
    
    call draw_music_status
    jmp game_loop

skip_input:
    mov ah, 00h
    int 1Ah
    cmp dx, [last_tick]
    je game_loop
    
    mov [last_tick], dx
    
    inc byte [tick_counter]
    
    test byte [tick_counter], 1
    jnz skip_music_now
    cmp byte [music_on], 1
    jne skip_music_now
    call play_bg_music
skip_music_now:
    
    cmp byte [tick_counter], 18
    jl after_second
    
    mov byte [tick_counter], 0
    
    cmp word [time_remaining], 0
    je game_over_screen
    
    dec word [time_remaining]
    
    cmp word [time_remaining], 0
    je game_over_screen
    
    inc word [last_hit_time]
    cmp word [last_hit_time], 3
    jl after_second
    
    mov byte [combo_count], 0
    call update_combo

after_second:
    inc byte [cloud_counter]
    cmp byte [cloud_counter], 10
    jl skip_cloud_move
    mov byte [cloud_counter], 0
    call move_clouds
    
skip_cloud_move:
    inc byte [spawn_timer]
    
    mov al, 20
    cmp byte [difficulty], 2
    jne check_spawn_limit
    mov al, 18 ; Easy uses slower spawning; hard uses an 18-tick spawn interval
    
check_spawn_limit:
    cmp byte [spawn_timer], al
    jl check_move
    mov byte [spawn_timer], 0
    call spawn_balloon

check_move:
    inc byte [move_timer]
    
    mov al, 4
    cmp byte [difficulty], 2
    jne check_move_limit
    mov al, 3 ; Easy moves every 4 ticks; hard moves every 3 ticks
    
check_move_limit:
    cmp byte [move_timer], al
    jl update_displays
    mov byte [move_timer], 0
    call move_balloons

update_displays:
    call update_timer
    call update_score
    
    jmp game_loop

check_balloon_hit:
    push bx
    push cx
    
    mov cx, max_balloons
    mov bx, 0
    
scan_balloons:
    cmp byte [balloons + bx], 1
    jne next_scan
    
    cmp byte [balloons + bx + 3], al
    jne next_scan
    
    push bx
    call clear_single_balloon
    pop bx
    
    mov byte [balloons + bx], 0
    
    call play_pop_sound
    
    mov word [last_hit_time], 0
    
    mov al, [balloons + bx + 4]
    
    cmp al, 1
    jne not_red
    mov ax, [points]
    cmp ax, 5
    jl keep_zero
    sub word [points], 5
    call update_score
    jmp exit_hit
keep_zero:
    mov word [points], 0
    call update_score
    jmp exit_hit
not_red:
    
    cmp al, 2
    jne not_green
    inc byte [combo_count]
    cmp byte [combo_count], 9
    jle green_ok
    mov byte [combo_count], 9
green_ok:
    call update_combo
    mov ax, 10
    xor ah, ah
    xor bh, bh
    mov bl, [combo_count]
    mul bl; Apply combo multiplier
    add [points], ax
    call update_score
    jmp exit_hit
not_green:
    
    cmp al, 3
    jne not_yellow
    inc byte [combo_count]
    cmp byte [combo_count], 9
    jle yellow_ok
    mov byte [combo_count], 9
yellow_ok:
    call update_combo
    mov ax, 20
    xor ah, ah
    xor bh, bh
    mov bl, [combo_count]
    mul bl
    add [points], ax
    call update_score
    jmp exit_hit
not_yellow:
    
    jmp exit_hit

next_scan:
    add bx, 5
    dec cx
    cmp cx, 0
    jne go_scan_balloons
    jmp scan_done

go_scan_balloons:
    jmp scan_balloons

exit_hit:
    pop cx
    pop bx
    ret

scan_done:
    pop cx
    pop bx
    ret

play_pop_sound:
    push ax
    push bx
    push cx
    push dx
	; Use PIT ports 42h/43h and speaker port 61h for sound
    
    mov al, 182
    out 43h, al
    
    mov ax, 1193
    out 42h, al
    mov al, ah
    out 42h, al
    
    in al, 61h
    or al, 03h
    out 61h, al
    
    mov cx, 0FFFFh
pop_delay1:
    loop pop_delay1
    
    in al, 61h
    and al, 0FCh
    out 61h, al
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

play_bg_music:
    push ax
    push bx
    push cx
    push dx
    push si
    
    xor ah, ah
    mov al, [bg_music_index]
    cmp al, 42; Reset music index after the note sequence ends
    jl music_valid
    mov byte [bg_music_index], 0
    
music_valid:
    mov bl, 2
    mul bl
    mov si, ax
    
    mov ax, [bg_music_notes + si]
    
    push ax
    mov al, 182
    out 43h, al
    pop ax
    
    mov dx, 12h
    mov bx, ax
    mov ax, 34DCh
    div bx
    
    out 42h, al
    mov al, ah
    out 42h, al
    
    in al, 61h
    or al, 03h
    out 61h, al
    
    inc byte [bg_music_index]
    
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

stop_sound:
    push ax
    in al, 61h
    and al, 0FCh
    out 61h, al
    pop ax
    ret

spawn_balloon:
    push ax
    push bx
    push cx
    push dx
    
    mov cx, max_balloons
    mov bx, 0
find_free_slot:
    cmp byte [balloons + bx], 0
    je slot_found
    add bx, 5
    loop find_free_slot
    jmp spawn_exit

slot_found:
    mov byte [balloons + bx], 1
    mov byte [balloons + bx + 2], 21
    
    call get_random
    and al, 3Fh
    add al, 5
    mov byte [balloons + bx + 1], al
    
    call get_random
    xor ah, ah
    mov cl, 26
    div cl
    add ah, 'A'
    mov byte [balloons + bx + 3], ah
    
    call get_random
    xor ah, ah
    mov cl, 3
    div cl
    mov al, ah
    inc al
    mov byte [balloons + bx + 4], al
    
    push bx
    call draw_single_balloon
    pop bx

spawn_exit:
    pop dx
    pop cx
    pop bx
    pop ax
    ret

move_balloons:
    push bx
    push cx
    mov cx, max_balloons
    mov bx, 0
move_loop:
    cmp byte [balloons + bx], 1
    jne next_move
    
    push bx
    call clear_single_balloon
    pop bx
    
    dec byte [balloons + bx + 2]
    
    cmp byte [balloons + bx + 2], 2
    jg redraw_move
    
    mov byte [balloons + bx], 0
    jmp next_move

redraw_move:
    push bx
    call draw_single_balloon
    pop bx

next_move:
    add bx, 5
    loop move_loop
    pop cx
    pop bx
    ret

draw_single_balloon:
    push ax
    push dx
    push si
    push di
    push bx
    
    mov dl, [balloons + bx + 1]
    mov dh, [balloons + bx + 2]
    
    cmp dh, 22
    jge balloon_too_low
    
    mov al, [balloons + bx + 3]
    
    mov di, b_line2
    mov [di+2], al
    
    mov al, [balloons + bx + 4]
    
    cmp al, 1
    je draw_red
    cmp al, 2
    je draw_green
    cmp al, 3
    je draw_yellow
    jmp draw_done

draw_red:
    call set_cursor
    mov si, b_line1
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [red_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [red_color]
    call print_colored
    jmp draw_done

draw_green:
    call set_cursor
    mov si, b_line1
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [green_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [green_color]
    call print_colored
    jmp draw_done

draw_yellow:
    call set_cursor
    mov si, b_line1
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line2
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line3
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line4
    mov bl, [yellow_color]
    call print_colored
    inc dh
    cmp dh, 22
    jge draw_done
    call set_cursor
    mov si, b_line5
    mov bl, [yellow_color]
    call print_colored

balloon_too_low:
draw_done:
    pop bx
    pop di
    pop si
    pop dx
    pop ax
    ret

print_colored:
    push ax
    push cx
p_col_loop:
    lodsb
    cmp al, 0
    je p_col_done
    mov ah, 09h
    mov cx, 1
    int 10h
    
    push dx
    mov ah, 03h
    mov bh, 0
    int 10h; Read current cursor position
    inc dl; Move to next column
    mov ah, 02h
    int 10h
    pop dx
    jmp p_col_loop
p_col_done:
    pop cx
    pop ax
    ret

print_button_text:
    push ax
    push cx
    push si
    mov si, dx
btn_loop:
    lodsb
    cmp al, 0
    je btn_done
    mov ah, 09h
    mov cx, 1
    int 10h
    
    push dx
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dl
    mov ah, 02h
    int 10h
    pop dx
    jmp btn_loop
btn_done:
    pop si
    pop cx
    pop ax
    ret

clear_single_balloon:
    push ax
    push dx
    push cx
    push bx
    push si
    
    mov dl, [balloons + bx + 1]
    mov dh, [balloons + bx + 2]
    
    cmp dh, 22
    jge skip_clear
    
    mov cx, 5
clear_loop_b:
    push cx
    push dx
    
    cmp dh, 22
    jge skip_clear_line
    
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 5
    int 10h
    pop cx
    
skip_clear_line:
    pop dx
    inc dh
    pop cx
    loop clear_loop_b
    
    call draw_stars
    call draw_clouds; Restore any clouds affected by clearing a balloon
    
skip_clear:
    pop si
    pop bx
    pop cx
    pop dx
    pop ax
    ret

draw_clouds:
    push ax
    push bx
    push cx
    push dx
    push si
    
    mov byte [cloud_index], 0
cloud_draw_loop:
    xor bh, bh
    mov bl, [cloud_index]
    shl bx, 1
    mov ax, [cloud_pos + bx]
    
    cmp ax, 73
    jge skip_this_cloud
    
    mov dl, al
    mov dh, 5
    add dh, [cloud_index]
    
    call set_cursor
    mov si, cloud1
    mov bl, [cloud_color]
    call print_colored
    
    inc dh
    call set_cursor
    mov si, cloud2
    mov bl, [cloud_color]
    call print_colored
    
    inc dh
    call set_cursor
    mov si, cloud3
    mov bl, [cloud_color]
    call print_colored
    
skip_this_cloud:
    inc byte [cloud_index]
    cmp byte [cloud_index], 3
    jl cloud_draw_loop
    
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

move_clouds:
    push ax
    push bx
    push cx
    push dx
    
    mov cx, 3
    mov bx, 0
cloud_move_loop:
    mov ax, [cloud_pos + bx]
    
    cmp ax, 80
    jge reset_cloud; Reset cloud position after it reaches the screen edge
    
    push bx
    push ax
    
    mov dl, al
    mov dh, 5
    shr bx, 1
    add dh, bl
    shl bx, 1
    
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 8
    int 10h
    pop cx
    
    inc dh
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 8
    int 10h
    pop cx
    
    inc dh
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 8
    int 10h
    pop cx
    
    pop ax
    pop bx
    
    inc ax
    mov [cloud_pos + bx], ax
    jmp next_cloud

reset_cloud:
    mov word [cloud_pos + bx], 0

next_cloud:
    add bx, 2
    loop cloud_move_loop
    
    call draw_stars
    call draw_clouds
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_background:
    push ax
    push bx
    push cx
    push dx
    
    mov dh, 0
    mov cx, 22
sky_loop:
    mov dl, 0
    call set_cursor
    mov ah, 09h
    mov al, 32
    mov bl, [sky_color]
    push cx
    mov cx, 80
    int 10h
    pop cx
    inc dh
    loop sky_loop
    
    call draw_grass_line
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_grass_line:
    push ax
    push bx
    push cx
    push dx
    
    mov dh, 22
    mov cx, 3
grass_row_loop:
    push cx
    mov dl, 0
    call set_cursor
    mov ah, 09h
    mov al, '^'
    mov bl, 2Ah
    push cx
    mov cx, 80
    int 10h
    pop cx
    inc dh
    pop cx
    loop grass_row_loop
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret

draw_game_ui:
    mov dh, 1
    mov dl, 1
    call set_cursor
    mov dx, score_label
    mov bl, 70h; Gray UI attribute for score and status labels
    call print_button_text
    
    mov dh, 1
    mov dl, 34
    call set_cursor
    mov dx, combo_label
    mov bl, 70h
    call print_button_text
    
    mov dh, 1
    mov dl, 67
    call set_cursor
    mov dx, timer_label
    mov bl, 70h
    call print_button_text
    ret

update_score:
    push ax
    push bx
    push cx
    push dx
    push si
    
    mov ax, [points]
    mov si, score_text
    add si, 4
    
    mov cx, 5; Convert the score to a 5-digit ASCII buffer from right to left
u_s_loop:
    xor dx, dx
    mov bx, 10
    div bx
    add dl, '0'
    mov [si], dl
    dec si
    loop u_s_loop
    
    mov dh, 1
    mov dl, 7
    call set_cursor
    mov dx, score_text
    mov bl, 70h
    call print_button_text
    
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

update_combo:
    push ax
    push dx
    push si
    push bx
    
    mov al, [combo_count]
    add al, '0'; Convert digit to ASCII
    mov [combo_text], al
    
    mov dh, 1
    mov dl, 42
    call set_cursor
    mov dx, combo_text
    mov bl, 70h
    call print_button_text
    
    pop bx
    pop si
    pop dx
    pop ax
    ret

update_timer:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax, [time_remaining]
    mov si, timer_text

    xor dx, dx
    mov bx, 60; Divide seconds by 60 to get minutes and remaining seconds
    div bx

    push dx
    
    xor ah, ah
    mov bl, 10
    div bl

    add al, '0'
    mov [si+0], al; Format minutes
    add ah, '0'
    mov [si+1], ah

    pop ax
    xor dx, dx
    mov cx, 10; Format seconds
    div cx

    add al, '0'
    mov [si+3], al
    mov al, dl
    add al, '0'
    mov [si+4], al

    mov dh, 1
    mov dl, 73
    call set_cursor
    push bx
    mov dx, timer_text
    mov bl, 70h
    call print_button_text
    pop bx

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

get_random:
    push dx
    push cx
    mov ax, [seed]
    mov dx, 31421
    mul dx
    add ax, 6927
    mov [seed], ax
    push ax
    mov ah, 00h
    int 1Ah
    pop ax
    xor al, dl
    pop cx
    pop dx
    ret

clear_screen:
    mov ah, 00h
    mov al, 03h; Text mode 80x25
    int 10h
    ret

set_cursor:
    mov ah, 02h; Move cursor to the specified row and column
    mov bh, 0
    int 10h
    ret

print_string:
    push ax
    push si
    mov si, dx
p_str_loop:
    lodsb
    cmp al, 0
    je p_str_done
    mov ah, 0Eh; Print each character from a null-terminated string
    int 10h
    jmp p_str_loop
p_str_done:
    pop si
    pop ax
    ret

pause_game:
    call stop_sound
    call clear_screen
    call draw_background
    
    mov dh, 7
    mov dl, 26
    call set_cursor
    mov dx, pause_line1
    call print_string
    
    mov dh, 8
    mov dl, 26
    call set_cursor
    mov dx, pause_line2
    call print_string
    
    mov dh, 9
    mov dl, 26
    call set_cursor
    mov dx, pause_line3
    call print_string
    
    mov dh, 10
    mov dl, 26
    call set_cursor
    mov dx, pause_line4
    call print_string
    
    mov dh, 11
    mov dl, 26
    call set_cursor
    mov dx, pause_line5
    call print_string
    
    mov dh, 14
    mov dl, 32
    call set_cursor
    mov dx, resume1_msg
    mov bl, 2Eh
    call print_button_text
    
    mov dh, 16
    mov dl, 32
    call set_cursor
    mov dx, resume2_msg
    mov bl, 4Eh
    call print_button_text
    
pause_input:
    mov ah, 00h
    int 16h
    
    cmp al, 'r'
    je resume_game
    cmp al, 'R'
    je resume_game
    cmp al, 'e'
    je exit_to_menu
    cmp al, 'E'
    je exit_to_menu
    jmp pause_input

resume_game:
    call clear_screen
    call draw_background
    call draw_stars
    call draw_clouds
    call draw_game_ui
    call draw_music_status
    call update_timer
    call update_score
    call update_combo
    mov cx, max_balloons
    mov bx, 0
redraw_loop:
    cmp byte [balloons + bx], 1
    jne skip_redraw
    push bx
    call draw_single_balloon
    pop bx
skip_redraw:
    add bx, 5
    loop redraw_loop
    jmp game_loop

exit_to_menu:
    jmp start_menu

game_over_screen:
    call stop_sound
    call clear_screen
    call draw_background
    call init_deco_balloons
    call display_endgame
    
    mov dh, 13
    mov dl, 31
    call set_cursor
    mov dx, final_score_msg
    mov bl, 0Eh; Attribute used while printing final score text
    call print_button_text
    
    mov ax, [points]
    mov si, score_text
    add si, 4
    
    mov cx, 5
fmt_final:; Reuse score-formatting logic for the final score
    xor dx, dx
    mov bx, 10
    div bx
    add dl, '0'
    mov [si], dl
    dec si
    loop fmt_final
    
    mov dh, 13
    mov dl, 44
    call set_cursor
    mov dx, score_text
    mov bl, 0Eh
    call print_button_text
    
    mov dh, 16
    mov dl, 33
    call set_cursor
    mov dx, restart1_msg
    mov bl, 6Eh
    call print_button_text
    
    mov dh, 18
    mov dl, 33
    call set_cursor
    mov dx, restart2_msg
    mov bl, 4Eh
    call print_button_text

go_input:
    call update_deco_balloons
    
    mov ah, 01h
    int 16h
    jz go_input
    
    mov ah, 00h
    int 16h
    cmp al, 'r'
    je select_difficulty
    cmp al, 'R'
    je select_difficulty
    cmp al, 'e'
    je start_menu
    cmp al, 'E'
    je start_menu
    jmp go_input
