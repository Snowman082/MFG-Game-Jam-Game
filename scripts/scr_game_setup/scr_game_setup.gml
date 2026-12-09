#macro RIGHT 0
#macro UP 1
#macro LEFT 2
#macro DOWN 3  

function scr_game_setup(){
    randomise();
    global.pause = false;
    
    global.game_width = 320;
    global.game_height = 240
    
    window_set_size(640, 480);
    
    view_enabled = true;
    view_set_visible(0, true);
    camera_set_view_size(view_camera[0], 320, 240);
    
    display_set_gui_size(640, 480);
    surface_resize(application_surface, 640, 480);
    
    window_center();
}