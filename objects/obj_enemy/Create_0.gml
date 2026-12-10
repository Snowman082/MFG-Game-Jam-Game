knockback_x = 0;
knockback_y = 0;

bullet_delay_time = 30;
bullet_delay_timer = 30;

move_spd = 2;

xspd = 0;
yspd = 0;
collision = [obj_player, obj_wall];

player_direction = -1;
player_distance = -1;
chase_distance = 225;
attack_distance = 75;
attack_exit_distance = attack_distance + 25;

hp = 5;

enum EnemyState {
    Idle,
    Chase,
    Attack
}
current_state = EnemyState.Idle;

function take_damage(_knockback, _damage){
    var _direction = point_direction(obj_player.x, obj_player.y, x, y);
    knockback_x += sign(lengthdir_x(_knockback, _direction)) * _knockback;
    knockback_y += sign(lengthdir_y(_knockback, _direction)) * _knockback;
    
    hp -= _damage;
}

function chase_player(){
    xspd = lengthdir_x(move_spd, player_direction);
    yspd = lengthdir_y(move_spd, player_direction);
}