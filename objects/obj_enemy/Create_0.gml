if (preset != -1){
    bullet_delay_time =     preset.bullet_delay_time;
    move_spd =              preset.move_spd;
    chase_distance =        preset.chase_distance;
    attack_distance =       preset.attack_distance;
    attack_exit_distance =  preset.attack_exit_distance;
    stun_time =             preset.stun_time;
    bullet_speed =          preset.bullet_speed;
    bullet_damage =         preset.bullet_damage;
    bullet_pattern =        preset.bullet_pattern;
    bullet_sprite =         preset.bullet_sprite;
    hp =                    preset.hp
}

knockback_x = 0;
knockback_y = 0;

bullet_delay_timer = bullet_delay_time;
dying = false;
death_time = 30;

move_spd = 2;

xspd = 0;
yspd = 0;
collision = [obj_player, obj_wall, obj_enemy];

player_direction = -1;
player_distance = -1;

pause = false;

enum EnemyState {
    Idle,
    Chase,
    Attack
}
current_state = EnemyState.Idle;

function take_damage(_knockback, _damage, _hitstop){
    var _direction = point_direction(obj_player.x, obj_player.y, x, y);
    hp -= _damage;
    dying = hp <= 0 ? true : false;
    knockback_x = !dying? lengthdir_x(_knockback, _direction) * _knockback : lengthdir_x(_knockback * 5, _direction);
    knockback_y = !dying? lengthdir_y(_knockback, _direction) * _knockback : lengthdir_y(_knockback * 5, _direction);
    var _inst = instance_create_depth(x, y - sprite_height / 2, -9999, obj_floating_text);
    _inst.text = _damage;
    _inst.font = global.fonts.main_font;
    _inst.color = c_white;
    
    obj_player.reduce_freeze_coldown(100);
    if (dying){
        x += knockback_x;
        y += knockback_y;
        alarm[1] = death_time;
        obj_player.reduce_freeze_coldown(999);
    }
    
    pause = true;
    global.hitstop = _hitstop;
}

function chase_player(){
    xspd = lengthdir_x(move_spd, player_direction);
    yspd = lengthdir_y(move_spd, player_direction);
}

global.in_combat = true;