if (global.player_freeze){
    shader_set(shd_outline);
    shader_outline(texture_get_texel_width(sprite_get_texture(sprite_index, image_index)), [1.0, 0.0, 1.0, 1.0]);
    draw_self();
    shader_reset();
    exit;
}

if (flash){
    shader_set(shd_flash);
    shd_flash_alpha(1.0);
    draw_self();
    shader_reset();
    
    if (alarm[0] == -1){
        alarm[0] = flash_duration;
    }
} else {
    draw_self();
}

if (global.hitstop > 0){
    shader_set(shd_flash);
    draw_self();
    shader_reset();
}