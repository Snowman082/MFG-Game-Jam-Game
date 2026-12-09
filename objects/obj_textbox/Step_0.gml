// INPUTS //

if (input_delay <= 0){
    confirm_key = global.keybinds.confirm_press;
}

// CLOSING //
if (closing){
    if (close_delay > 0){
        close_delay--;
    } else {
        instance_destroy();
    }
    exit;
}

// TEXT //
var _error_happened = false;

try {
    text = dialogue[page].text;
}
catch (_text_error) {
    show_debug_message($"Error happened when reading text variable, check if it was assigned properly. Here is the error | {_text_error.message}")
    _error_happened = true;
}

if (_error_happened){
    instance_destroy();
    exit;
}

text_length = string_length(text);

if (input_delay <= 0) {
    if (waiting_for_input) {
        if (page_end || options_exist) {
            text_progress = text_length;
        }
        if (confirm_key) {
            waiting_for_input = false;
            
            if (page_end) {
                next_page();
            } else if (dialogue_end) {
                end_dialogue();
            } else if (text_pause) {
                paused_index = -1;
            } else if (options_exist) {
                in_options = true;
            }
        }
    }
    else {
        if (confirm_key) {
            skip_text();
        }
    }
}

// Type out the text
if (!waiting_for_input){
    if (text_delay_timer > 0){
        text_delay_timer--;
    } else {
        if (pause){
            text_delay = 2;
            pause = false;
        }
        text_progress++;
        text_delay_timer = text_delay;
    }
}

if (input_delay){
    input_delay--;
    exit;
}

text_progress = clamp(text_progress, 0, text_length);