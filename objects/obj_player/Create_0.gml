walk_spd = 2;
run_spd = 3;
move_spd = walk_spd;
window_set_size(960, 720)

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
}

function spawn_hitbox(){
    _direction = (round(facing / 45) * 45) % 360;
    
    _offset = 15;
    _voffset = 20;
    
    if (_direction == 90 || _direction == 270){
        _offset = _voffset;
    }
    
    var _hitbox_x = x + lengthdir_x(_offset, _direction);
    var _hitbox_y = (y - sprite_height / 2) + lengthdir_y(_offset, _direction);
    
    var _inst = instance_create_layer(_hitbox_x, _hitbox_y, layer, obj_player_attack);
    _inst.image_angle = _direction;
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
facing = 0;
moving = false;
running = false;