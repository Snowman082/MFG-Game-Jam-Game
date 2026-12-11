depth = -bbox_bottom;

if (global.hitstop > 0 || global.game_over){
    
    if (alarm[2] > 0) alarm[2]++;
        if (alarm[3] > 0) alarm[3]++;
    image_speed = 0;
    exit;
}
image_speed = 1;

if (global.pause){
    moving = false;
    sprite_index = sprite[moving, face];
    exit;
}

if (combo > 0){
    if (alarm[3] == -1) alarm[3] = combo_time;
}

get_keybinds();

switch (current_state) {
	case PlayerState.Idle:
        
        moving = false;
        sprite_index = sprite[moving, face];
        
        get_movement_direction();
        if (xspd != 0 || yspd != 0){
            current_state = PlayerState.Moving;
            break;
        }
        
        if (confirm_press && !attack_on_cooldown && global.in_combat){
            current_state = PlayerState.Attack;
            break;
        }
        
        if (shift && global.in_combat && can_freeze || invincible){
            freeze();
            break;
        }
        break;
    case PlayerState.Moving:
        
        // Movement //
        
        // Check if running
        running = cancel ? true : false;
        
        // Setting move_spd
        move_spd = running ? run_spd : walk_spd;
        image_speed = running ? 1.4 : 1;
        get_movement_direction();
        
        // Checking if not moving
        if (xspd == 0 && yspd == 0) {
            current_state = PlayerState.Idle;
            break;
        }
        facing = point_direction(0, 0, xspd, yspd);
        
        // Get the direction the player is facing
        face = (xspd > 0) ? RIGHT : (
       (xspd < 0) ? LEFT : (
       (yspd > 0) ? DOWN : (
       (yspd < 0) ? UP : face)));
        
        moving = true;
        sprite_index = sprite[moving, face];
        
        // Collision // 
        
        collide();
        
        // Actual Movement //
        
        x += xspd;
        y += yspd;
        
        if (confirm_press && !attack_on_cooldown && global.in_combat){
            current_state = PlayerState.Attack;
            break;
        }
        
        if (shift && global.in_combat && can_freeze){
            freeze();
            exit;
        }
        break;
    case PlayerState.Attack:
        
        xspd = approach(xspd, lengthdir_x(move_spd * 1.25, facing), 5);
        yspd = approach(yspd, lengthdir_y(move_spd * 1.25, facing), 5);
        
        if (face == RIGHT) {
            sprite_index = spr_left_diag_slash;
            image_xscale = 1;
        } else if (face == LEFT) {
            sprite_index = spr_left_diag_slash;
            image_xscale = -1;
        } else if (face == UP){
            sprite_index = spr_back_diag_slash
        } else if (face == DOWN){
            sprite_index = spr_front_diag_slash;
        }
        
        if (combo >= 3) {
            image_speed = 0.5;
        }
          
        xspd = approach(xspd, 0.0, acceleration * 4);
        yspd = approach(yspd, 0.0, acceleration * 4);
        
        collide();
        
        x += xspd;
        y += yspd;
        
        
        break;
    case PlayerState.Freeze:
        global.player_freeze = true;
        // Movement //
        
        // Check if running
        running = cancel ? true : false;
        
        if (!shift || global.player_freeze = false || !invincible){
            can_freeze = false;
            global.player_freeze = false;
            can_freeze = false;
            alarm[4] = freeze_cooldown;
            current_state = PlayerState.Idle;
            xspd = 0;
            yspd = 0;
            move_spd = walk_spd;
            exit;
        }
        
        // Setting move_spd
        move_spd = running ? run_spd * 2 : walk_spd * 2;
        image_speed = running ? 1.4 : 1;
        get_movement_direction();
        
        moving = (xspd != 0 || yspd != 0);
        if (moving) facing = point_direction(0, 0, xspd, yspd);
        
        // Get the direction the player is facing
        face = (xspd > 0) ? RIGHT : (
       (xspd < 0) ? LEFT : (
       (yspd > 0) ? DOWN : (
       (yspd < 0) ? UP : face)));
        
        sprite_index = sprite[moving, face];
        
        var _max = !flash ? global.player_stats.freeze_distance : 30;
        var _new_x = x + xspd;
        var _new_y = y + yspd;
        
        if (point_distance(freeze_start_x, freeze_start_y, _new_x, _new_y) > _max){
            var _direction = point_direction(freeze_start_x, freeze_start_y, _new_x, _new_y);
            xspd = freeze_start_x + lengthdir_x(_max, _direction) - x;
            yspd = freeze_start_y + lengthdir_y(_max, _direction) - y;
        }
        
        // Collision // 
        
        collide();
        
        // Actual Movement //
        
        x += xspd;
        y += yspd;
}