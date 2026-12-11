function draw_application_surface(){
    var _application_position = application_get_position();
    
    draw_surface_stretched(application_surface, _application_position[0], 
        _application_position[1], 
        _application_position[2] - _application_position[0],
        _application_position[3] - _application_position[1]);
}

function approach(_current, _target, _amount){
    if (_current < _target){
        return min(_current + _amount, _target);
    } else {
        return max(_current - _amount, _target);
    }
}

function shd_flash_alpha(_alpha){
    var _handle = shader_get_uniform(shd_flash, "alpha");
    shader_set_uniform_f(_handle, _alpha);
}

function shader_outline(_texel_size, _color){
    var _texel_size_handle = shader_get_uniform(shd_outline, "u_texel_size");
    var _color_handle = shader_get_uniform(shd_outline, "u_outline_color");
    
    shader_set_uniform_f(_texel_size_handle, _texel_size);
    shader_set_uniform_f_array(_color_handle, _color);
}