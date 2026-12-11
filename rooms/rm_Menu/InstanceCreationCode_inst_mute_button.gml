text = "mute";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any)
        global.mute = !global.mute;
    
    text = "mute: " + ((global.mute) ? "on" : "off");
}