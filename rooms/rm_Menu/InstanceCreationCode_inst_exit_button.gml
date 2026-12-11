text = "exit";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any) {
        game_end();
        audio_play_sound(snd_ButtonPress, 0, false, random_range(0.9, 1.1), 0, random_range(0.9, 1.1));
    }
}