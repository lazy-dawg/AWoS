text = "exit";

action = function(hovering) {
    if hovering && mouse_check_button_released(mb_any)
        game_end();
}