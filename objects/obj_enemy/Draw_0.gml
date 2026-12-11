if (global.player_freeze) {
    shader_set(shd_greyscale);
    draw_self();
    shader_reset();
    exit;
}

if (dying){
    shader_set(shd_flash);
    shd_flash_alpha(alarm[1] / death_time);
}
draw_self();
shader_reset();