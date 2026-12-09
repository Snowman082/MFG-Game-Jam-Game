#region // INPUT //

max_input_delay = 5;
input_delay = max_input_delay;
waiting_for_input = false;
selected_option = 0;

#endregion
#region // POSITION //

// Textbox Position //

textbox_w = sprite_width;
textbox_h = sprite_height;

textbox_vertical_position ??= DOWN;

textbox_x = display_get_gui_width() / 2 - textbox_w / 2;
textbox_y = textbox_vertical_position == DOWN ? display_get_gui_height() - textbox_h - 4 : 4;

// Text Position //

text_border = 16;
text_x = textbox_x + text_border;
text_y = textbox_y + text_border;

text_width = textbox_w - text_border * 2;
#endregion
#region // Typing //

dialogue = -1;
text = -1;
page = 0;
text_progress = 0;
text_length = 0;

text_delay = 2;
text_delay_timer = text_delay;

options_exist = false;
in_options = false;

paused_index = -1;

page_end = false;
dialogue_end = false;
text_pause = false;
pause = false;

closing = false;
closing_delay = max_input_delay;
#endregion
#region // TEXTBOX FUNCTIONS //

function next_page(){
    if (page <  array_length(dialogue) - 1){
        text_progress = 0;
        page_end = false;
        paused_index = -1;
        page++;
    }
}

function end_dialogue(){
    closing = true;
    close_delay = max_input_delay - 4;
    show_debug_message("HI");
}

function skip_text(){
    text_progress = text_length;
}
#endregion

obj_game.change_pause(true);