if (sprite_index == spr_back_diag_slash || sprite_index == spr_left_diag_slash || sprite_index == spr_front_diag_slash){
    current_state = PlayerState.Idle;
    invincible = false;
    image_xscale = 1;
}