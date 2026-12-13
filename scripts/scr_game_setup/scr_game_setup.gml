#macro RIGHT 0
#macro UP 1
#macro LEFT 2
#macro DOWN 3  

function scr_game_setup(){
    randomise();
    global.pause = false;
    
    global.game_width = 320;
    global.game_height = 240;
    
    global.pause = false;
    
    global.collision = [obj_wall, obj_enemy];
    
    global.hitstop = 0;
    global.game_over = false;
    global.player_freeze = false;
    global.in_combat = false;
    global.rank = 0;
    
    global.damage = 0;
    global.damage_needed = ceil(1.5 * sqr(global.rank));
    global.reduce_rank = true;
    global.total_damage = 0;
    
    global.current_music = -1;
    global.current_music_asset = -1;
    global.next_music = -1;
    global.fade_in_time = 0;
    
    reset_stats();
    
    
    window_set_size(640, 480);
    
    view_enabled = true;
    view_set_visible(0, true);
    camera_set_view_size(view_camera[0], 320, 240);
    
    display_set_gui_size(640, 480);
    surface_resize(application_surface, 640, 480);
    
    if (os_browser != browser_not_a_browser) {
        window_set_size(1280, 960);
    }
    
    window_center();
}