if (global.pause) exit;
    
if (place_meeting(x, y, obj_player) && global.keybinds.confirm_press){
    create_textbox(textbox_position, dialogue);
}