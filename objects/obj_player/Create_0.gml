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

sprite[0, LEFT] =   spr_player_stand_left;
sprite[0, RIGHT] =  spr_player_stand_right;
sprite[0, UP] =     spr_player_stand_back;
sprite[0, DOWN] =   spr_player_stand_front;

sprite[1, LEFT] =   spr_player_walk_left;
sprite[1, RIGHT] =  spr_player_walk_right;
sprite[1, UP] =     spr_player_walk_back;
sprite[1, DOWN] =   spr_player_walk_front;


face = DOWN;
moving = false;
running = false;

// DRAWING //

u_alpha = 0.0;
u_color = [1.0, 1.0, 1.0];

//u_alpha_handle