scr_game_setup();
//global.restart = false;

global.fonts = {
    main_font : font_add_sprite(spr_main_font, 32, true, 2),
    small_font : font_add_sprite(spr_small_font, 32, true, 1)
}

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

a_number = 3;