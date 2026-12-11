flash = false;
flash_counter++;

if (flash_counter < flash_frames){
    alarm[1] = flash_duration;
} else {
    flash_counter = 0;
    invincible = false;
}