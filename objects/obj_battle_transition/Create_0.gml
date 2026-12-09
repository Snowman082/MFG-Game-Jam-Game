u_color = [1.0, 1.0, 1.0]
u_alpha = 0.0;

u_color_handle = shader_get_uniform(shd_color, "color");
u_alpha_handle = shader_get_uniform(shd_color, "alpha");

fade_in_time = 30;
fade_in_timer = 0

fade_out_time = 60;
fade_out_timer = fade_out_time;
enemies = -1;

state = 0;

application_surface_draw_enable(false);
obj_game.change_pause(true);