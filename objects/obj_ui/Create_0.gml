seperation = 32;

bottom_bar  = {
    width : display_get_gui_width(),
    height : 32,

    x : 0,
    y : display_get_gui_height(),
    
    initial_position : {
        x : 0,
        y : display_get_gui_height(),  
    },
    
    combat_position : {
        x : 0,
        y : display_get_gui_height() - 32,
    },
}

health_text = {
    x : bottom_bar.x + seperation,
    y : bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2,
    
    text : "HP"
}

health_bar = {
    
    empty : {
        width : 64,
        height : 14,
        color : c_red,
    },
    
    full : {
        width : 64,
        height : 14,
        color : c_yellow,
    },
    
    x : health_text.x + string_width(health_text.text) + seperation / 4,
    y : bottom_bar.y + bottom_bar.height / 2 - 14 / 2,
}

time_stop_text = {
    x : health_bar.x + health_bar.empty.width + seperation,
    y : bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2,
    
    text : "Time Stop"
}

time_stop_cooldown_bar = {
    empty : {
        width : 64,
        height : 14,
        color : #FF00FF
    },
    
    full : {
        width : 64,
        height : 14,
        color : c_yellow,
    },
    
    x : time_stop_text.x + string_width(time_stop_text.text) + seperation / 4,
    y : bottom_bar.y + bottom_bar.height / 2 - 14 / 2,
}

rank_text = {
    x : time_stop_cooldown_bar.x + time_stop_cooldown_bar.empty.width + seperation,
    y : bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2,
    text : 0,
}

rank_bar = {
    empty : {
        width : 64,
        height : 14,
        color : #990000
    },
    
    full : {
        width : 64,
        height : 14,
        color :  c_aqua
    },
    
    x : rank_text.x + string_width("A") +  seperation,
    y : bottom_bar.y + bottom_bar.height / 2 - 14 / 2,
}

draw_set_font(global.fonts.main_font);
