target = new cam_target(0, 0, obj_player);
final_camx = 0;
final_camy = 0;
trail_spd = 0.25;

var _w = global.game_width;
var _h = global.game_height;

camera = camera_create_view(0, 0, _w, _h, 0, -1, -1, -1, 0, 0);

view_enabled = true;
view_set_visible(0, true);
view_set_camera(0, camera);