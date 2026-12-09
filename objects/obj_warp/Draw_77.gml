shader_set(shd_color);

shader_set_uniform_f_array(u_color_handle, u_color);
shader_set_uniform_f(u_alpha_handle, u_alpha);
draw_application_surface();
shader_reset();