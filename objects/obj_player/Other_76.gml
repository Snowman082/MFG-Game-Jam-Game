var _msg = event_data[? "message"];

if (current_state == PlayerState.Attack && _msg == "attack_hit"){
    var _damage = combo >= 3 ? global.player_stats.weapon.damage * 1.5 : global.player_stats.weapon.damage;
    var _hitstop = combo >= 3 ? 8 : 5;
    combo++;
    alarm[3] = combo_time;
    
    if (combo > 3){
        combo = 0;
        attack_on_cooldown = true;
        if (alarm[2] == -1) alarm[2] = combo_time;
    }
    spawn_hitbox(1, _damage, 4, _hitstop);
}