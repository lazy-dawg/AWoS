text = "start";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any)
        room_transition(room_next(room));
}