depth = -bbox_bottom;

xspd = 0;
yspd = 0;

knockback_x = sign(knockback_x) * max(abs(knockback_x) - 1, 0);
knockback_y = sign(knockback_y) * max(abs(knockback_y) - 1, 0);

x += xspd + knockback_x;
y += yspd + knockback_y;
