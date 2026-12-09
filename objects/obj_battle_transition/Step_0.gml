if (state == 0){
    if (fade_in_timer < fade_in_time){
        fade_in_timer++;
    }
    
    if (fade_in_timer >= fade_in_time){
        room_goto(rm_battle);
        fade_in_timer = fade_in_time;
        state = 1;
    }
    u_alpha = fade_in_timer / fade_in_time;
} else {
    obj_battle.enemies = enemies;
    if (fade_out_timer > 0){
        fade_out_timer--;
    }
    
    if (fade_out_timer <= 0){
        instance_destroy();
        exit;
    }
}