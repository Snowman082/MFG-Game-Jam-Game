 global.weapons = {
    sword : {damage : 3}    
}

global.armors = {
    literally_your_clothes : {defense : 1}
}

function reset_stats(){
    global.player_stats = {
    name : "Prota",
    weapon : global.weapons.sword,
    armor : global.armors.literally_your_clothes,
    max_hp : 40,
    hp : 40,
    freeze_distance : 15,
    life_steal : 1.5,
    }
}

function enemy(_hp, _bullet_pattern, _bullet_delay_time = 15, _move_spd = 2, _chase_distance = 500, _attack_distance = 100, _attack_exit_distance = 150, _bullet_sprite = spr_bullet, _bullet_damage = 2, _bullet_speed = 2) constructor {
    hp = _hp;
    bullet_pattern = _bullet_pattern;
    bullet_delay_time = _bullet_delay_time;
    move_spd = _move_spd;
    chase_distance = _chase_distance;
    attack_distance = _attack_distance;
    attack_exit_distance = _attack_exit_distance;
    bullet_sprite = _bullet_sprite;
    bullet_damage = _bullet_damage;
    bullet_speed = _bullet_speed;
}


global.bullet_patterns = {
    shoot_at_player: function(_self){
        with (_self) {
            var _inst = instance_create_depth(x, y - sprite_height / 2, -999, obj_bullet);
            _inst.move_direction = player_direction;
            _inst.move_spd = bullet_speed;
            _inst.damage = bullet_damage;
            _inst.sprite_index = bullet_sprite;
        }
    },
    circle: function(_self){
        with (_self){
            for (var _i = 0; _i < 360; _i+= 30){
                var _bullet_x = x + lengthdir_x(16, _i);
                var _bullet_y = (y - sprite_height / 2) + lengthdir_y(16, _i);
                var _inst = instance_create_depth(_bullet_x, _bullet_y, -999, obj_bullet)
                _inst.move_direction = point_direction(x, y - sprite_height / 2, _bullet_x, _bullet_y);
                _inst.move_spd = bullet_speed;
                _inst.damage = bullet_damage;
                _inst.sprite_index = bullet_sprite;
            }
        }
    }
}

global.enemy_presets = {
    
    big_snowman : {
        normal : new enemy(70, global.bullet_patterns.circle, 48, 0.5, 999, 200, 250, spr_snowball, 5),
        eleven : new enemy(100, global.bullet_patterns.circle, 15, 2, 999, 150, 200, spr_snowball, 15),
    },
    
    small_snowman : {
        normal : new enemy(20, global.bullet_patterns.shoot_at_player, 30, 3, 999, 100, 150, spr_snowball, 3, 2),
        eleven : new enemy(50, global.bullet_patterns.shoot_at_player, 10, 5, 999, 50, 100, spr_snowball, 10, 5)
    }
}