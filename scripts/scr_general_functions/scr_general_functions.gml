function draw_application_surface(){
    var _application_position = application_get_position();
    
    draw_surface_stretched(application_surface, _application_position[0], 
        _application_position[1], 
        _application_position[2] - _application_position[0],
        _application_position[3] - _application_position[1]);
}