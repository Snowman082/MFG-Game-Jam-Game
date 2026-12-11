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
    
    if (dying){
        x += knockback_x;
        y += knockback_y;
        alarm[1] = death_time;
    }
    
    pause = true;
    global.hitstop = _hitstop;
}

function chase_player(){
    xspd = lengthdir_x(move_spd, player_direction);
    yspd = lengthdir_y(move_spd, player_direction);
}

global.in_combat = true;