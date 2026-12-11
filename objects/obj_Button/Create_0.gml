///@desc Setup Variables

text = "";
is_hovering = false;
action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any)
        audio_play_sound(snd_Invalid, 0, false, random_range(0.4, 0.6), 0, random_range(0.9, 1.1));
}