depth = -bbox_bottom;

xspd = 0;
yspd = 0;

x_velocity = xspd + knockback_x;
y_velocity = yspd + knockback_y;

//collide();

knockback_x = lerp(knockback_x, 0, 0.2);
knockback_y = lerp(knockback_y, 0, 0.2);

if (!place_meeting(x + x_velocity, y, collision)) x += x_velocity;
if (!place_meeting(x, y + y_velocity, collision)) y += y_velocity;
