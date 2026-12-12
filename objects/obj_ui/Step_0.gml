if (global.in_combat){
    if (bottom_bar.y != bottom_bar.combat_position.y ) {
        bottom_bar.y = approach(bottom_bar.y, bottom_bar.combat_position.y, 4);
        
        health_text.x = bottom_bar.x + seperation;
        health_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        health_bar.x = health_text.x + string_width(health_text.text) + seperation / 4;
        health_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
        
        time_stop_text.x = health_bar.x + health_bar.empty.width + seperation;
        time_stop_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        time_stop_cooldown_bar.x = time_stop_text.x + string_width(time_stop_text.text) + seperation / 4;
        time_stop_cooldown_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
        
        rank_text.x = time_stop_cooldown_bar.x + time_stop_cooldown_bar.empty.width + seperation;
        rank_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        rank_bar.x = rank_text.x + string_width("A") +  seperation;
        rank_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
    }
    health_bar.full.width = (global.player_stats.hp / global.player_stats.max_hp) * health_bar.empty.width;
    time_stop_cooldown_bar.full.width = (obj_player.alarm[4] / obj_player.freeze_cooldown) * time_stop_cooldown_bar.empty.width;
    rank_bar.full.width = min((global.damage / global.damage_needed) * rank_bar.empty.width, global.damage_needed);
    rank_text.text = string(global.rank);
} else {
    if (bottom_bar.y != bottom_bar.initial_position.y ) {
        bottom_bar.y = approach(bottom_bar.y, bottom_bar.initial_position.y, 4);
        
        health_text.x = bottom_bar.x + seperation;
        health_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        health_bar.x = health_text.x + string_width(health_text.text) + seperation / 4;
        health_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
        
        time_stop_text.x = health_bar.x + health_bar.empty.width + seperation;
        time_stop_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        time_stop_cooldown_bar.x = time_stop_text.x + string_width(time_stop_text.text) + seperation / 4;
        time_stop_cooldown_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
        
        rank_text.x = time_stop_cooldown_bar.x + time_stop_cooldown_bar.empty.width + seperation;
        rank_text.y = bottom_bar.y + bottom_bar.height / 2 - string_height("A") / 2;
        
        rank_bar.x = rank_text.x + string_width("A") +  seperation;
        rank_bar.y = bottom_bar.y + bottom_bar.height / 2 - 14 / 2;
    }
}