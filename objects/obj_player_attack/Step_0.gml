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
    
    _hit.take_damage(0.15, global.player_stats.weapon.damage);
    
    global.hitstop = 3;
}