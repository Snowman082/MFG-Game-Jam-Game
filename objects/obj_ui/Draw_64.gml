// BOTTOM BAR //

// Background //
draw_sprite_stretched(spr_menu, 0, bottom_bar.x, bottom_bar.y, bottom_bar.width, bottom_bar.height);

draw_set_font(global.fonts.main_font);
draw_set_colour(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Draw the HP label
draw_text(health_text.x, health_text.y, health_text.text);

// Draw the health bar
draw_set_colour(health_bar.empty.color);
draw_rectangle(health_bar.x, health_bar.y, health_bar.x + health_bar.empty.width, health_bar.y + health_bar.empty.height, false);
draw_set_colour(health_bar.full.color);
draw_rectangle(health_bar.x, health_bar.y, health_bar.x + health_bar.full.width, health_bar.y + health_bar.full.height, false);

draw_set_colour(c_white);

// Draw time stop label
draw_text(time_stop_text.x, time_stop_text.y, time_stop_text.text);

if (!obj_player.can_freeze) {
    // Draw the time stop cooldown bar
    draw_set_colour(time_stop_cooldown_bar.empty.color);
    draw_rectangle(time_stop_cooldown_bar.x, time_stop_cooldown_bar.y, time_stop_cooldown_bar.x + time_stop_cooldown_bar.empty.width, time_stop_cooldown_bar.y + time_stop_cooldown_bar.empty.height, false);
    draw_set_colour(time_stop_cooldown_bar.full.color);
    draw_rectangle(time_stop_cooldown_bar.x, time_stop_cooldown_bar.y, time_stop_cooldown_bar.x + time_stop_cooldown_bar.full.width, time_stop_cooldown_bar.y + time_stop_cooldown_bar.full.height, false);
} else {
    draw_set_colour(time_stop_cooldown_bar.full.color);
    draw_text(time_stop_cooldown_bar.x, time_stop_cooldown_bar.y - 3, "READY");
}

// Rank
draw_set_colour(c_aqua);
draw_text(rank_text.x, rank_text.y, rank_text.text);

draw_set_colour(rank_bar.empty.color);
draw_rectangle(rank_bar.x, rank_bar.y, rank_bar.x + rank_bar.empty.width, rank_bar.y + rank_bar.empty.height, false);
draw_set_colour(rank_bar.full.color);
draw_rectangle(rank_bar.x, rank_bar.y, rank_bar.x + rank_bar.full.width, rank_bar.y + rank_bar.full.height, false);
draw_set_colour(c_white);