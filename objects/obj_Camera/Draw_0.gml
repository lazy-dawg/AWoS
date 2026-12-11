///@desc Draw cursor and UI

//Draw Menu Cursor
if (room == rm_Menu) 
    draw_sprite(spr_Cursor, 2, mouse_x,mouse_y);

#region HUD

    if !instance_exists(obj_Player)
        exit;
    
    var current_camera_x = camera_get_view_x(CAMERA);
    var current_camera_y = camera_get_view_y(CAMERA);
    
    draw_sprite(spr_Camera, 0, current_camera_x, current_camera_y);
    
    draw_sprite(spr_Cursor, 0, mouse_x, mouse_y);
    
    //Health Display
    draw_sprite_part(spr_Camera_Bars, 0, 0, 0, 
                    obj_Player.hit_points/obj_Player.max_hit_points * sprite_get_width(spr_Camera_Bars), 
                    sprite_get_height(spr_Camera_Bars), 
                    current_camera_x + 8,
                    current_camera_y + 122)
    
    //Overheated display
    if obj_Player.is_over_heated
        draw_sprite(spr_Camera_Bars, 1, current_camera_x + 187, current_camera_y + 122)
    
    //Cooldown display
    draw_sprite_part(spr_Camera_Bars, 0, 0, 0, 
                    obj_Player.over_heat_timer/obj_Player.over_heat_max * sprite_get_width(spr_Camera_Bars), 
                    sprite_get_height(spr_Camera_Bars), 
                    current_camera_x + 187,
                    current_camera_y + 122)
    
    //Missile Capacity display
    draw_sprite_part(spr_Camera_Missiles, 0, 0, 0, 
                    (obj_Player.rockets_fired / obj_Player.rocket_capacity) * sprite_get_width(spr_Camera_Missiles), 
                    sprite_get_height(spr_Camera_Missiles), 
                    current_camera_x + 183,
                    current_camera_y + 8)
    
    //Reloading display
    draw_sprite_part(spr_Camera_Missiles_Reloading, 0, 0, 0, 
                    (obj_Player.reloading_timer / 300) * sprite_get_width(spr_Camera_Missiles_Reloading), 
                    sprite_get_height(spr_Camera_Missiles_Reloading), 
                    current_camera_x + 183,
                    current_camera_y + 8)
    
    //Radar Display
    for (var i = 0; i < instance_number(obj_Enemy_Parent); i++) {
        
        var instance = instance_find(obj_Enemy_Parent, i);
        
        var _dir = point_direction(mouse_x, mouse_y, instance.x, instance.y);
        var _len = 9;
        var _xoffset = lengthdir_x(_len, _dir);
        var _yoffset = lengthdir_y(_len, _dir);
        
        draw_sprite_ext(spr_Warning, 0, mouse_x + _xoffset, mouse_y + _yoffset, 1, 1, _dir, c_white, 1);
        
    }

#endregion