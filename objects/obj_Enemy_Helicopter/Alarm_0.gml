///@desc Choose where to move

if !instance_exists(obj_Player)
    exit;

var cam_x = camera_get_view_x(CAMERA)
var cam_y = camera_get_view_y(CAMERA)

//Must be near new position to start
if (point_in_circle(x,y,wish_x,wish_y,2)) {
    
    //Prevent infinite loop
    var _breaker = 0;
    
    do {
        
        //Choose position within camera space
        wish_x = irandom_range(cam_x, cam_x + obj_Camera.camera_width);
        wish_y = irandom_range(cam_y, cam_y + obj_Camera.camera_height);
        
        _breaker++;
        
    } until (_breaker > 30) || (!point_in_circle(obj_Player.x,obj_Player.y,wish_x,wish_y,16) && 
                                !collision_line(x,y,wish_x,wish_y,obj_Player,false,false) && 
                                point_distance(x,y,wish_x,wish_y) > ext_dist * 4);
    
} 

//Restart
alarm[0] = wish_timer;