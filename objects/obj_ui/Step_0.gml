if (global.in_combat){
    if (bottom_bar.y != bottom_bar.combat_position.y ) {
        bottom_bar.y = approach(bottom_bar.y, bottom_bar.combat_position.y, 2);
    }
}