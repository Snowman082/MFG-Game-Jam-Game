// Fullscreen toggle
if (keyboard_check_pressed(vk_f4)) {
    window_set_fullscreen(!window_get_fullscreen());
}

target = new cam_target(0, 0, obj_player);

// Get camera size
var _cam_width = camera_get_view_width(camera);
var _cam_height = camera_get_view_height(camera);

// Get target position
var _camx = obj_player.x - _cam_width / 2;
var _camy = obj_player.y - _cam_height / 2;

// Constrain camera to room borders
_camx = clamp(_camx, 0, room_width - _cam_width);
_camy = clamp(_camy, 0, room_height - _cam_height);

final_camx += (_camx - final_camx) * trail_spd;
final_camy += (_camy - final_camy) * trail_spd;

// Set camera position
camera_set_view_pos(camera, final_camx, final_camy);