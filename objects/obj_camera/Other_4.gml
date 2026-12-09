view_enabled = true;
view_set_visible(0, true);
view_set_camera(0, camera);

target = new cam_target(0, 0, obj_player);

// Exit if the player doesn't exist
//if (!instance_exists(target)) exit;
    
// Get camera size
var cam_width = camera_get_view_width(camera);
var cam_height = camera_get_view_height(camera);

// Get target coordinates
var _camx = target.pos_x - cam_width / 2;
var _camy = target.pos_y - cam_height / 2;

// Constrain camera to room borders
_camx = clamp(_camx, 0, room_width - cam_width);
_camy = clamp(_camy, 0, room_height - cam_height);

// Set camera coordinates att he start of the room
final_camx = _camx;
final_camy = _camy;