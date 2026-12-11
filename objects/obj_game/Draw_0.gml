

if (global.player_freeze) {
    draw_sprite(obj_player.frozen_face, obj_player.face_index, obj_player.freeze_start_x, obj_player.freeze_start_y);
    var _layers = layer_get_all();
    
    for (var _i = 0; _i < array_length(_layers); _i++){
        if (layer_get_name(_layers[_i]) != "Player"){
            layer_shader(_layers[_i], shd_greyscale);
        }
    }
} else {
    var _layers = layer_get_all();
    
    for (var _i = 0; _i < array_length(_layers); _i++){
        layer_shader(_layers[_i], -1);
    }
}