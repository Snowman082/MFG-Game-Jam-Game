function change_music(_music, _fade_out, _fade_in){
    if (_music == global.next_music){
        return;
    }
    
    global.next_music = _music;
    global.fade_in_time = _fade_in;
    
    if (global.current_music != -1) {
        if (_music == global.current_music_asset){
            audio_sound_gain(global.current_music, 1, _fade_in);
        } else {
            audio_sound_gain(global.current_music, 0, _fade_out);
        }
    }
}

function music_update(){
    if (global.next_music == global.current_music_asset) return;
   
    if (global.current_music != -1) {
        if (audio_sound_get_gain(global.current_music) > 0) return;
        audio_stop_sound(global.current_music);
        global.current_music = -1;
    }
    
    global.current_music_asset  = global.next_music;
    
    if (global.current_music_asset != -1) {
        global.current_music = audio_play_sound(global.current_music_asset, 100, true);
        audio_sound_gain(global.current_music, 0, 0);
        audio_sound_gain(global.current_music, 1, global.fade_in_time);
    }
}