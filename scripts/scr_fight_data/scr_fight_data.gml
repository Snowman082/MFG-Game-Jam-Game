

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
    hp : 20
}


global.enemies = {
    snowman : {name : "Snowman", max_hp : 10, hp : 10, sprite_idle : spr_snowman, sprite_attack : spr_snowman},
    bread : {name : "Snowman", max_hp : 10, hp : 10, sprite_idle : spr_snowman, sprite_attack : spr_snowman}
}

global.enemy_groups = {
    snowman : [global.enemies.snowman],
    snowman_bread : [global.enemies.snowman, global.enemies.bread]
}

function get_room_battle_data(_room) {
    var _room_data = -1;
    switch (_room){
        case rm_grass_1:
        case rm_grass_2:
            _room_data = {minimum_steps : 160, rand_steps : 80, kill_limit : 20, groups : global.enemy_groups.snowman}
            break;
    }
    return _room_data;
}

