global.weapons = {
    sword : {damage : 3}    
}

global.armors = {
    literally_your_clothes : {defense : 1}
}

global.player_stats = {
    name : "Prota",
    weapon : global.weapons.sword,
    armor : global.armors.literally_your_clothes,
    max_hp : 20,
    hp : 20,
    level: 1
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
    }
}