scr_game_setup();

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