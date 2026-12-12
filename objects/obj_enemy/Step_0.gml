if (global.hitstop > 0 || global.player_freeze || global.game_over){
    if (alarm[0] > 0) alarm[0]++;
    if (alarm[1] > 0) alarm[1]++;
    image_speed = 0; 
    exit;
}

if (global.rank == 11) {
    get_preset(preset_11);
}

depth = -bbox_bottom;

player_direction = point_direction(x, y, obj_player.x, obj_player.y);
player_distance = point_distance(x, y, obj_player.x, obj_player.y);

if (pause) {
    if (alarm[0] == -1){
        alarm[0] = stun_time;
    }
    x_velocity = xspd + knockback_x;
    y_velocity = yspd + knockback_y;
    
    
    
    knockback_x = lerp(knockback_x, 0, 0.2);
    knockback_y = lerp(knockback_y, 0, 0.2);
    
    if (!place_meeting(x + x_velocity, y, collision)) x += x_velocity;
    if (!place_meeting(x, y + y_velocity, collision)) y += y_velocity;
    exit;
}

if (dying) exit;

if (obj_player.x > x){
    image_xscale = -1
} else if (obj_player.x < x){
    image_xscale = 1;
}

switch (current_state) {
	case EnemyState.Idle:
        xspd = 0;
        yspd = 0;
        if (player_distance <= chase_distance){
            current_state = EnemyState.Chase;
            break;
        }
        break;
    case EnemyState.Chase:
        if (player_distance <= chase_distance){
            if (player_distance > attack_distance){
                chase_player();    
            } else {
                current_state = EnemyState.Attack;
                break;
            }
        } else {
            current_state = EnemyState.Idle;
            break;
        }
        break;
    case EnemyState.Attack:
        xspd = 0;
        yspd = 0;
        if (player_distance > attack_exit_distance){
            current_state = EnemyState.Chase;
        }
        if (bullet_delay_timer <= 0){
            bullet_pattern(self);
            bullet_delay_timer = bullet_delay_time;
        } else {
            bullet_delay_timer--;
        }
        
        break;
}

x_velocity = xspd + knockback_x;
y_velocity = yspd + knockback_y;



knockback_x = lerp(knockback_x, 0, 0.2);
knockback_y = lerp(knockback_y, 0, 0.2);

if (!place_meeting(x + x_velocity, y, collision)) x += x_velocity;
if (!place_meeting(x, y + y_velocity, collision)) y += y_velocity;