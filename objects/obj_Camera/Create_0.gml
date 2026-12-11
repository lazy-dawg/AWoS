///@desc Setup Variables

#macro CAMERA view_camera[0] 
depth = -1;
window_set_cursor(cr_none);

draw_set_font(fnt_Main);

#region General

    view_enabled = true;
    view_visible[0] = true;
    
    camera_width = 240;
    camera_height = 135;
    
    camera_set_view_size(CAMERA, camera_width, camera_height);
    
    window_max_scale = 10
    window_scale = 6;
    window_width = display_get_width()/window_max_scale * window_scale;
    window_height = display_get_height()/window_max_scale * window_scale;
    
    window_set_size(window_width, window_height);
    surface_resize(application_surface, window_width, window_height);
    
    alarm[0] = 1;

#endregion 

#region Targeting

    target = noone;
    target_x = 0;
    target_y = 0;
    
    ///@desc Set camera target to an instance
    /// 
    ///@param {ID.Instance} instance Instance to target
    /// 
    target_instance = function(instance) {
        
        target = instance;
        
    }
    
    ///@desc Set camera target to a position
    /// 
    ///@param {real} x Horizontal position to target
    ///@param {real} y Vertical position to target
    /// 
    target_position = function(x, y) {
        
        target_x = x;
        target_y = y;
        
    }

#endregion

#region Screen shake

    screen_shake_duration = 0;
    screen_shake_magnitude = [0,0];
    screen_shake_angle = [0,0];
    screen_shake_direction = [0,0]; 
    
    ///@desc Start screen shake for camera
    ///
    ///@param {real}        duration    Time (in seconds) for the screen shake to last
    ///@param {Array<real>} magnitude   Maximum strength (in pixels) for the screen shake to move
    ///@param {Array<real>} [angle]       Maximum strength (in degrees) for the screen shake to rotate
    ///@param {Array<real>} [direction]   The direction (in degrees) for the screen shake to move
    /// 
    ///@context obj_Debug_Camera
    /// 
    start_screen_shake = function(duration, magnitude, angle = [-15, 15], direction = [0, 359]) {
        
        screen_shake_duration = duration * game_get_speed(gamespeed_fps);
        screen_shake_direction = direction;
        screen_shake_angle = angle;
        screen_shake_magnitude = magnitude;
        
    }

#endregion 

#region Horri-fi Setup

//Enable for future use
horrifi_enable(true);

//Set parameters
horrifi_bloom_set(true, 20, 0.8, 0.8)
horrifi_chromaticab_set(true, 0.1)
horrifi_scanlines_set(true, 0.1)
horrifi_vhs_set(false, 0)
horrifi_vignette_set(false, 0, 0)
horrifi_crt_set(true, 3)
horrifi_noise_set(true, 0.05)

#endregion

//Move camera to center of room by default
camera_set_view_pos(CAMERA, room_width / 2 - camera_width / 2, room_height / 2 - camera_height / 2);