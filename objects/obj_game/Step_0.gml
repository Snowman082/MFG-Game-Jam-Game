display_set_gui_size(640, 480);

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
    if (alarm[1] ==5     -1)alarm[1] = 60;
}