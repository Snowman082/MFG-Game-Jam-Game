if (global.hitstop > 0 || global.player_freeze || global.game_over){
    exit;
}

life_time--;

if (life_time <= 0){
    instance_destroy();
    exit;
}

xspd = lengthdir_x(move_spd, move_direction);
yspd = lengthdir_y(move_spd, move_direction);

x += xspd;
y += yspd;
depth = -bbox_bottom;

if (place_meeting(x, y, obj_player)){
    if (obj_player.invincible > 0){
        exit;
    } else {
        obj_player.take_damage(damage);
        instance_destroy();
    }
}