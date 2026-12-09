if (state == 0){
    if (fade < fade_time){
        fade++;
    }
    
    if (fade >= fade_time){
        obj_player.x = target_x;
        obj_player.y = target_y;
        obj_player.face = target_face;
        room_goto(target_rm);
        fade = fade_time;
        state = 1;
    }
} else {
    if (fade > 0){
        fade--;
    }
    
    if (fade <= 0){
        instance_destroy();
        exit;
    }
}
u_alpha = fade / fade_time;