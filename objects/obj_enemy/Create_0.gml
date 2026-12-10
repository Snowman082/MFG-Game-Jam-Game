knockback_x = 0;
knockback_y = 0;

collision = [obj_player, obj_wall];

function take_damage(_knockback){
    var _direction = point_direction(obj_player.x, obj_player.y, x, y);
    knockback_x += sign(lengthdir_x(_knockback, _direction)) * _knockback;
    knockback_y += sign(lengthdir_y(_knockback, _direction)) * _knockback;
}

function collide() {
    // X Collision
        var _subpixel = 0.5;
        if (place_meeting(x + x_velocity, y, collision)){
            var _pixel_check = _subpixel * sign(xspd);
            
            // Move closer to wall until collision
            while (!place_meeting(x + _pixel_check, y, collision)){
                x += _pixel_check;
            }
            
            // Stop movement
            x_velocity = 0;
            
        }
        
        // Y collision
        if (place_meeting(x, y + y_velocity, collision)){
            var _pixel_check = _subpixel * sign(yspd);
            
            // Move closer to wall until collision
            while (!place_meeting(x, y + _pixel_check, collision)){
                y += _pixel_check;
            }
            
            // Stop movement
            y_velocity = 0;
            
        }
}