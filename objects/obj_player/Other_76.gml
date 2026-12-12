var _msg = event_data[? "message"];

if (current_state == PlayerState.Attack && _msg == "attack_hit"){
    var _damage = combo >= 3 ? global.player_stats.weapon.damage * 3 : global.player_stats.weapon.damage;
    var _hitstop = combo >= 3 ? 15 : 5;
    var _knockback = combo >= 3 ? 5 : 2;
    combo++;
    alarm[3] = combo_time;
    
    if (combo > 3){
        combo = 0;
        attack_on_cooldown = true;
        if (alarm[2] == -1) alarm[2] = combo_time;
    }
    spawn_hitbox(_knockback, _damage, 4, _hitstop);
}