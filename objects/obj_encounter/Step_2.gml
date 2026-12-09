if (!instance_exists(obj_player)) exit;
with (obj_player){
    if (x != xprevious || y != yprevious) other.steps++;
}

if (steps >= target){
    show_debug_message("Fight");
    var _inst = instance_create_depth(0, 0, -999, obj_battle_transition);
    _inst.enemies = groups;
}