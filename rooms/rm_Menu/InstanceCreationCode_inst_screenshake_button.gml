text = "screenshake";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any)
        global.screenshake = !global.screenshake;
    
    text = "screenshake: " + ((global.screenshake) ? "on" : "off");
}