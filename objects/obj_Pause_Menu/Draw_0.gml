var current_camera_x = camera_get_view_x(CAMERA);
var current_camera_y = camera_get_view_y(CAMERA);

var _x = 16;
var _y = 96;

draw_rectangle_color(current_camera_x, current_camera_y + _y - 17, current_camera_x + obj_Camera.camera_width, current_camera_y + _y + 15, c_black, c_black, c_black, c_black, false);