/// @param {Real} _x
/// @param {Real} _y
/// @param {Asset.GMObject} _obj*
function cam_target(_x, _y, _obj = -1) constructor 
{
    if (_obj = -1)
    {
        pos_x = _x;
        pos_y = _y;
    }
    else
    {
        pos_x = _obj.x;
        pos_y = _obj.y;    
    }
    
}

function camx() {
    return obj_camera.final_camx;
}

function camy() {
    return obj_camera.final_camy;
}