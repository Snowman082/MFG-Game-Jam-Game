minimum_steps = get_room_battle_data(room).minimum_steps;
rand_steps = get_room_battle_data(room).rand_steps;
kill_limit = get_room_battle_data(room).kill_limit;

groups = get_room_battle_data(room).groups



monsters_left = kill_limit - global.kills;
factor = (monsters_left > 0) ? min(kill_limit / monsters_left, 8) : 1;

steps = 0;
target = (minimum_steps + irandom(rand_steps)) * factor;