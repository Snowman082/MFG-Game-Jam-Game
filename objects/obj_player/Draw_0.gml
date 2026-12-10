if (invincible){
    shader_set(shd_flash);
    draw_self();
    shader_reset();
} else {
    draw_self();
}

