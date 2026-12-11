///@desc Draw text

draw_set_color(make_colour_rgb(255,241,232));
var message = messages[line];

var _shown = string_copy(message, 1, ceil(char_count));
draw_text(x, y, _shown);

draw_set_color(c_white);