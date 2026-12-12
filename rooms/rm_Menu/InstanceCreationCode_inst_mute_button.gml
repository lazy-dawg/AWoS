text = "mute";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any) {
        global.mute = !global.mute;
        audio_play_sound(snd_Button_Press, 0, false, random_range(0.2,0.4), 0, random_range(0.9, 1.1));
    }
    
    text = "mute: " + ((global.mute) ? "on" : "off");
}