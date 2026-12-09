// BACKGROUND //
draw_sprite(spr_textbox, 0, textbox_x, textbox_y);

// TEXT //
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(global.fonts.main_font);

draw_set_colour(c_white);

type(text_x, text_y, text, text_progress, text_width);