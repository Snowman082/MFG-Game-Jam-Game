life--;

if (life <= 0){
    instance_destroy();
    exit;
}

var _hit = instance_place(x,  y, obj_enemy);
if (_hit != noone && _hit != owner){
    if (!array_contains(already_hit, _hit)){
        _hit.hp -= damage;
    }
    var _direction = point_direction(x, y, _hit.x, _hit.y);
    _hit.knockback_x += lengthdir_x(knockback, _direction);
    _hit.knockback_y += lengthdir_y(knockback, _direction);
}