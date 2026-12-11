///@desc "Typing" messages

var message = messages[line];

var _len = string_length(message);
if (char_count < _len) {
    char_count += type_speed;
} else if line < array_length(messages) - 1 {
    line_timer+=type_speed;
    if (line_timer >= line_pause) {//Continue line
        line++;
        char_count = 0;
        line_timer = 0;
    }
}

if (line == array_length(messages) - 1)
    finish();

if mouse_check_button(mb_any)
    type_speed = 2;
else
    type_speed = reg_type_speed;
