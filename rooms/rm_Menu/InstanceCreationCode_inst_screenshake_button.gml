text = "screenshake";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any) {
        global.screenshake = !global.screenshake;
        audio_play_sound(snd_ButtonPress, 0, false, random_range(0.9, 1.1), 0, random_range(0.9, 1.1));
    }
    
    text = "screenshake: " + ((global.screenshake) ? "on" : "off");
}