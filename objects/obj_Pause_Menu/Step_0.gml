var current_camera_x = camera_get_view_x(CAMERA);
var current_camera_y = camera_get_view_y(CAMERA);

var _x = 16;
var _y = 96;

title.x = current_camera_x + _x
title.y = current_camera_y + _y - 16

button1.x = current_camera_x + _x
button1.y = current_camera_y + _y

button2.x = current_camera_x + _x
button2.y = current_camera_y + _y + 8