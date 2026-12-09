target_x = 0;
target_y = 0;
target_rm = 0;

target_face = 0;
state = 0;
fade = 0;
fade_time = 15;

u_color = [0.0, 0.0, 0.0]
u_alpha = 0.0;

u_color_handle = shader_get_uniform(shd_color, "color");
u_alpha_handle = shader_get_uniform(shd_color, "alpha");

application_surface_draw_enable(false);
obj_game.change_pause(true);