walk_spd = 3;
move_spd = walk_spd;
acceleration = 0.5;
xspd = 0;
yspd = 0;

invincible = false;
vulnerable = false;
flash = false;
flash_frames = 5;
flash_counter = 0;
flash_duration = 2;

distance_moved = 0;
frozen_face = 0;
face_index = 0;

combo = 0;
combo_time = 60;

attack_cooldown_time = 30;
attack_on_cooldown = false;

freeze_start_x = 0;
freeze_start_y = 0;

freeze_cooldown = 3600;
can_freeze = true;

function get_keybinds(){
    left_key = global.keybinds.left_key;
    right_key = global.keybinds.right_key;
    up_key = global.keybinds.up_key;
    down_key = global.keybinds.down_key;
    
    confirm = global.keybinds.confirm;
    cancel = global.keybinds.cancel;
    menu = global.keybinds.menu;
    
    confirm_press = global.keybinds.confirm_press;
    cancel_press = global.keybinds.cancel_press;
    menu_press = global.keybinds.menu_press;
    
    shift = global.keybinds.shift;
}

function get_movement_direction(){
    xspd = approach(xspd, (right_key - left_key) * move_spd, acceleration);
    yspd = approach(yspd, (down_key - up_key) * move_spd, acceleration);
}

function collide() {
    // X Collision
        var _subpixel = 0.5;
        if (place_meeting(x + xspd, y, global.collision)){
            var _pixel_check = _subpixel * sign(xspd);
            
            // Move closer to wall until collision
            while (!place_meeting(x + _pixel_check, y, global.collision)){
                x += _pixel_check;
            }
            
            // Stop movement
            xspd = 0;
            
        }
        
        // Y collision
        if (place_meeting(x, y + yspd, global.collision)){
            var _pixel_check = _subpixel * sign(yspd);
            
            // Move closer to wall until collision
            while (!place_meeting(x, y + _pixel_check, global.collision)){
                y += _pixel_check;
            }
            
            // Stop movement
            yspd = 0;
            
        }
}

function spawn_hitbox(_knockback, _damage, _life, _hitstop){
    _direction = facing //(round(facing / 45) * 45) % 360;
    
    _offset = 15;
    _voffset = 2;
    
    if (_direction >= 45 && _direction <= 135 || _direction >= 225 && _direction < 315){
        _offset = _voffset;
    }
    
    var _hitbox_x = x + lengthdir_x(_offset, _direction);
    var _hitbox_y = (y - sprite_height / 2) + lengthdir_y(_offset, _direction);
    
    var _inst = instance_create_depth(_hitbox_x, _hitbox_y, -999, obj_player_attack);
    _inst.image_angle = _direction;
    _inst.knockback = _knockback;
    _inst.damage = _damage;
    _inst.life = _life;
    _inst.hitstop = _hitstop;
}

function take_damage(_damage){
    if (invincible) return;
    
    invincible = true;
    flash = true;
    
    if (vulnerable) _damage *= 2;
    global.player_stats.hp -= (_damage - (global.player_stats.armor.defense * random(1.2)));
    global.player_stats.hp = clamp(global.player_stats.hp, 0, global.player_stats.max_hp);
    
    var _inst = instance_create_depth(x, y - sprite_height / 2, -999, obj_floating_text);
    _inst.text = _damage;
    _inst.font = global.fonts.small_font;
    _inst.color = c_red;
}

function freeze(){
    frozen_face = sprite_index;
    face_index = image_index;
    
    freeze_start_x = x;
    freeze_start_y = y;
    var _bullets = [];
    
    for (var _i = 0; _i < instance_number(obj_bullet); _i++){
        _bullets[_i] = instance_find(obj_bullet, _i);
    }
    
    array_foreach(_bullets, function(_bullet, _index) {
        if (point_distance(x, y, _bullet.x, _bullet.y) <= 200) {
            with (_bullet) {
                instance_destroy();
            }
        }
    })
    
    current_state = PlayerState.Freeze;
}

function reduce_freeze_coldown(_amount) {
    if (alarm[4] == -1) return;
    if (alarm[4] - _amount <= 0) alarm[4] = 1;
    else alarm[4] -= _amount;
}

sprite[0, LEFT] =   spr_player_stand_left;
sprite[0, RIGHT] =  spr_player_stand_right;
sprite[0, UP] =     spr_player_stand_back;
sprite[0, DOWN] =   spr_player_stand_front;

sprite[1, LEFT] =   spr_player_walk_left;
sprite[1, RIGHT] =  spr_player_walk_right;
sprite[1, UP] =     spr_player_walk_back;
sprite[1, DOWN] =   spr_player_walk_front;


face = DOWN;
facing = 270;
moving = false;
running = false;

enum PlayerState{
    Idle,
    Moving,
    Attack,
    DashAttack,
    Freeze,
}
current_state = PlayerState.Idle;