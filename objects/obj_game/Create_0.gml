global.pause = false;

global.collision = [obj_wall, obj_enemy];

global.fonts = {
    main_font : font_add_sprite(spr_main_font, 32, true, 2)
}

global.hitstop = 0;
global.player_freeze = false;
global.in_combat = false;

function change_pause(_value, _override = false){
    if (_override){
        global.pause = _value;
        return;
    }
    
    if (_value == false && !instance_exists(obj_textbox)){
        global.pause = _value
    }
    
    global.pause = _value
}