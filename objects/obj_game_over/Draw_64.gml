draw_set_alpha(fade_timer / fade_time);
draw_set_colour(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1.0);
draw_set_colour(c_white);

if (fade_timer == fade_time) {
    draw_sprite_ext(game_over_text.sprite, 0, game_over_text.x, game_over_text.y, 1, 1, 0, c_white, text_fade_timer / text_fade_time);
    draw_text(total_damage_text.x, total_damage_text.y, total_damage_text.text);
    for (var _i = 0; _i < array_length(options); _i++) {
        var _color = _i == selected_option ? c_yellow : c_white;
        
        var _sep = 32;
        
        draw_set_colour(_color);
        draw_text(display_get_gui_width() / 2 - string_width(options[_i]) / 2, 240 + _sep * _i, options[_i]);
        draw_set_colour(c_white);
    }
}