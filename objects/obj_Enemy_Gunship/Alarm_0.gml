///@desc Choosing spawn location outside of camera

var _pos = 0;
var _steps = 50;

var _x = path_get_x(path_index, _pos);
var _y = path_get_y(path_index, _pos);

var current_camera_x = camera_get_view_x(CAMERA);
var current_camera_y = camera_get_view_y(CAMERA);

do {
    _pos += 1/_steps;
    
    _x = path_get_x(path_index, _pos);
    _y = path_get_y(path_index, _pos);
    
} until (collision_rectangle(current_camera_x, current_camera_y, 
                            current_camera_x + obj_Camera.camera_width, current_camera_y + obj_Camera.camera_height,
                            id, false, false) ||
         _pos >= 1)