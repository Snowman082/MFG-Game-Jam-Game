display_set_gui_size(640, 480);

// Fullscreen toggle
if (keyboard_check_pressed(vk_f4)) {
    window_set_fullscreen(!window_get_fullscreen());
}

global.keybinds = {
    right_key :         keyboard_check(vk_right),
    left_key :          keyboard_check(vk_left),
    up_key :            keyboard_check(vk_up),
    down_key :          keyboard_check(vk_down),
    
    right_key_press :   keyboard_check_pressed(vk_right),
    left_key_press :    keyboard_check_pressed(vk_left),
    up_key_press :      keyboard_check_pressed(vk_up),
    down_key_press :    keyboard_check_pressed(vk_down),
    
    confirm :           keyboard_check(ord("Z")),
    cancel :            keyboard_check(ord("X")),
    menu :              keyboard_check(ord("C")),
    
    confirm_press :     keyboard_check_pressed(ord("Z")),
    cancel_press :      keyboard_check_pressed(ord("X")),
    menu_press :        keyboard_check_pressed(ord("C")),
    
    esc :               keyboard_check(vk_escape),
    alt :               keyboard_check(vk_alt),
    
    shift:              keyboard_check(vk_shift),
}

if (global.hitstop > 0){
    if (alarm[0] = -1){
        alarm[0] = global.hitstop;
    }
}

if (!instance_exists(obj_enemy)){
    global.in_combat = false;
}


if (global.player_stats.hp <= 0) {
    global.game_over = true;
    global.restart = true;
    if (alarm[1] == -1) alarm[1] = 60;
}

if (!global.reduce_rank) {
    alarm[2] = -1;
} else {
    if (alarm[2] == -1){
        if (global.rank < 5) {
            alarm[2] = 30;
        } else {
            alarm[2] = 5;
        }
    } 
        
    if (global.damage < 0) {
        if (global.rank > 0) {
            global.rank--;
            global.damage = max(1, ceil(a_number * sqr(global.rank))) - 1;
        } else {
            
            global.damage = 0;
        }
        
    }
}

global.damage_needed = max(1, ceil(a_number * sqr(global.rank)));

if (global.damage >= global.damage_needed) {
    global.rank++;
    global.damage = 0;
    global.damage_needed = max(1, ceil(a_number * sqr(global.rank)));
    alarm[2] = 30;
}

if (global.rank > 0) {
    global.player_stats.freeze_distance = 15 * global.rank;
    global.player_stats.weapon.damage = 3 * global.rank;
}
