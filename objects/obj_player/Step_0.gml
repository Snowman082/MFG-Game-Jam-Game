depth = -bbox_bottom;
if (global.pause){
    moving = false;
    sprite_index = sprite[moving, face];
    exit;
}

get_keybinds();

if (invincible % 4 == 0){
    u_color[3] = 0.0;
}

switch (current_state) {
	case PlayerState.Idle:
        moving = false;
        sprite_index = sprite[moving, face];
        
        get_movement_direction();
        if (xspd != 0 || yspd != 0){
            current_state = PlayerState.Moving;
            break;
        }
        
        if (confirm_press){
            current_state = PlayerState.Attack;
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
        
        if (confirm_press){
            current_state = PlayerState.Attack;
            break;
        }
        break;
    case PlayerState.Attack:
        attack_timer--;
        if (attack_timer <= 0){
            current_state = PlayerState.Idle;
            attack_timer = attack_time;
            break;
        }
        
        xspd = approach(xspd, 0.0, acceleration);
        yspd = approach(yspd, 0.0, acceleration);
        
        spawn_hitbox();
        break;
}

/*if (global.pause){
    moving = false;
    sprite_index = sprite[moving, face];
    exit;
}

get_keybinds();

#region // MOVEMENT //

// Input //

// Check run
running = global.keybinds.cancel ? true : false;

move_spd = running ? run_spd : walk_spd;

// Get movement direction
xspd = ((right_key - left_key)* 1 / sqrt(2)) * move_spd;
yspd = ((down_key - up_key)* 1 / sqrt(2)) * move_spd;

// Animation
moving = (xspd != 0 || yspd != 0) ? true : false;

face = (xspd > 0) ? RIGHT : (
       (xspd < 0) ? LEFT : (
       (yspd > 0) ? DOWN : (
       (yspd < 0) ? UP : face)));

if (xspd != 0 || yspd != 0){
    facing = point_direction(0, 0, xspd, yspd);
}


sprite_index = sprite[moving, face];
image_speed = running ? 1.4 : 1;

// Collision //

// X Collision
var _subpixel = 0.5;
if (place_meeting(x + xspd, y, obj_wall)){
    var _pixel_check = _subpixel * sign(xspd);
    
    // Move closer to wall until collision
    while (!place_meeting(x + _pixel_check, y, obj_wall)){
        x += _pixel_check;
    }
    
    // Stop movement
    xspd = 0;
    
}

if (place_meeting(x, y + yspd, obj_wall)){
    var _pixel_check = _subpixel * sign(yspd);
    
    // Move closer to wall until collision
    while (!place_meeting(x, y + _pixel_check, obj_wall)){
        y += _pixel_check;
    }
    
    // Stop movement
    yspd = 0;
    
}

// Actual Movement //

x += xspd;
y += yspd;

if (instance_exists(obj_player_attack)){
    obj_player_attack.x = x + lengthdir_x(_offset, _direction);
    obj_player_attack.y = (y - sprite_height / 2) + lengthdir_y(_offset, _direction);
}
#endregion

if (confirm_press){
    spawn_hitbox();
}