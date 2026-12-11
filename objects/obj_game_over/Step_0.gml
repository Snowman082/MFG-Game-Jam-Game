if (fade_timer < fade_time) {
    fade_timer++;
} else {
    delay--;
    if (delay > 0) exit;
    if (text_fade_timer < text_fade_time) {
        text_fade_timer++;
    }
}

if (global.keybinds.down_key_press) {
    selected_option++;
} else if (global.keybinds.up_key_press) {
    selected_option--;
}
selected_option = clamp(selected_option, 0, array_length(options) - 1);

if (global.keybinds.confirm_press) {
    if (selected_option == 0) {
        instance_destroy();
        game_restart();
        exit;
    } else {
        game_end();
    }
}