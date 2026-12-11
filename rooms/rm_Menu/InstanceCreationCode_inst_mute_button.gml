text = "mute";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any) {
        global.mute = !global.mute;
        audio_play_sound(snd_ButtonPress, 0, false, random_range(0.9, 1.1), 0, random_range(0.9, 1.1));
    }
    
    text = "mute: " + ((global.mute) ? "on" : "off");
}