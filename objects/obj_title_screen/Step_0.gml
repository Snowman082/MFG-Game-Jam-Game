camera_y = camera_get_view_y(view_camera[0]);
if (camera_y > 0) {
    camera_y = lerp(camera_y, 0, 0.025);
}
camera_set_view_pos(view_camera[0], 0, camera_y);

if (global.keybinds.confirm_press){
    room_goto_next();
}