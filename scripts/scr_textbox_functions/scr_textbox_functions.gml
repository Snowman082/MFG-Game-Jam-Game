function create_textbox(_textbox_position, _dialogue){
    if (!instance_exists(obj_textbox)){
        var _inst = instance_create_depth(0, 0, -999, obj_textbox, {textbox_vertical_position : _textbox_position})
        _inst.dialogue = _dialogue;
    }
    
}

function type(_x, _y, _text, _progress, _width) {
    var _draw_x = 0;
    var _draw_y = 0;
    var _line_sep = 4;
    
    for (var _i = 1; _i <= _progress; _i++) {
        var _char = string_char_at(_text, _i);
        
        // Check for control code
        if (_char == "/") {
            var _control_code = string_char_at(_text, _i+1)
            
            switch (_control_code) {
            	case "n":
                    _draw_x = 0;
                    _draw_y += string_height("A") + _line_sep;
                    _i++;
                    break;
                case "^":
                    if (_i > paused_index) {
                        waiting_for_input = true;
                        paused_index = _i
                        _text_pause = true;
                    }
                    _draw_x += string_width("A");
                    _i++;
                    break;
                case "%":
                    if (_i > paused_index) {
                        waiting_for_input = true;
                        paused_index = _i;
                        page_end = true;
                    }
                    _i++;
                    break;
                case "&":
                    if (_i > paused_index) {
                        waiting_for_input = true;
                        paused_index = _i;
                        dialogue_end = true;
                    }
                    
                    _text = string_delete(_text, _i+1, 1);
                    break;
                case "w":
                    text_delay = real(string_char_at(_text, _i+2));
                    _i += 2;
                    break;
                case "z":
                    text_delay = 2;
                    _i++;
                    break;
                case "o":
                    if (_i > paused_index) {
                        waiting_for_input = true;
                        paused_index = _i;
                        options_exist = true
                    }
                    _i++;
            }
        } else if (_char = " ") {
            _draw_x += string_width("A");
            
            var _word_width = 0;
            for (var _ii = _i + 1; _ii <= string_length(_text); _ii++) {
                var _word_char = string_char_at(_text, _ii);
                
                if (_word_char == "/" || _word_char == " ") {
                    break;
                }
                
                _word_width += string_width(_word_char);
                if (_draw_x + _word_width > _width) {
                    _draw_x = 0;
                    _draw_y += string_height("A") + _line_sep;
                    break;
                }
            }
        } else {
            draw_text(_x + _draw_x, _y +_draw_y, _char);
            _draw_x += string_width(_char);
        }
    }
}