if (flash){
    shader_set(shd_flash);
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