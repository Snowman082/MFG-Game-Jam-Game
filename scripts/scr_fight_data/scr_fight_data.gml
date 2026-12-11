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
    max_hp : 20,
    hp : 20,
    freeze_distance : 120,
    level: 1
    }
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
        hp : 25,
        bullet_delay_time : 48,
        move_spd : 1,
        chase_distance : 300,
        attack_distance : 150,
        attack_exit_distance : 200,
        stun_time : 5,
        bullet_speed : 1.5,
        bullet_damage : 5,
        bullet_pattern : global.bullet_patterns.circle,
        bullet_sprite : spr_snowball,
    }
}