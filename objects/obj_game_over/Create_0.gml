game_over_text = {
    sprite : spr_game_over_text,
    
    x : display_get_gui_width() / 2 - sprite_get_width(spr_game_over_text) / 2,
    y : 32,
}

total_damage_text = {
    x : display_get_gui_width() / 2 - string_width($"Total damage: {global.total_damage}") / 2,
    y : game_over_text.y + sprite_get_height(game_over_text.sprite) + 32,
    
    text : $"Total damage: {global.total_damage}"
}

options = [
    "Retry",
    "Give Up",
]

selected_option = 0;

fade_time = 30;
fade_timer = 0;

delay = 30;

text_fade_time = 120;
text_fade_timer = 0;