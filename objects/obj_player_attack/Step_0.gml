if (global.hitstop > 0) {
    exit;
}

life--;

if (life <= 0){
    instance_destroy();
    exit;
}

var _hit = instance_place(x,  y, obj_enemy);
if (_hit != noone && _hit != owner && _hit.dying == false){
    if (!array_contains(already_hit, _hit)){
        array_push(already_hit, _hit);
        damage *= random_range(0.9, 1.1);
        _hit.hp -= damage;
        global.player_stats.hp += damage * 0.75;
        global.player_stats.hp = clamp(global.player_stats.hp, 0, global.player_stats.max_hp);
        _hit.take_damage(knockback, damage, hitstop);
        global.damage += damage;
        global.total_damage += damage;
    }
    
    
}