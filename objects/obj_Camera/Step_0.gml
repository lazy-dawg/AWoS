///@desc Run targeting and screenshake

if !audio_is_playing(snd_Music_Nether_Glacier)
    audio_play_sound(snd_Music_Nether_Glacier, 10, true, 0.2);

//Set audio
audio_master_gain(real(!global.mute));

#region Targeting

    if (target != noone) {
        
        target_x = target.x - camera_width / 2;
        target_y = target.y - camera_height / 2;
        
    }

#endregion

#region Camera

    var current_camera_x = camera_get_view_x(CAMERA);
    var current_camera_y = camera_get_view_y(CAMERA);
    var wish_camera_x = clamp(target_x, 0, room_width - camera_width);
    var wish_camera_y = clamp(target_y, 0, room_height - camera_height);
    
    var screen_shake_x = 0;
    var screen_shake_y = 0;
    var screen_shake_rotation = 0;

    if (screen_shake_duration > 0 && global.screenshake) {
        
        //Randomness
        var rand_magnitude = irandom_range(screen_shake_magnitude[0], screen_shake_magnitude[1]);
        var rand_direction = irandom_range(screen_shake_direction[0], screen_shake_direction[1]);
        screen_shake_rotation = irandom_range(screen_shake_angle[0], screen_shake_angle[1]);
        
        screen_shake_x = lengthdir_x(rand_magnitude, rand_direction);
        screen_shake_y = lengthdir_y(rand_magnitude, rand_direction);
        
        screen_shake_duration--;
        
    }

    camera_set_view_pos(CAMERA, lerp(current_camera_x, wish_camera_x, 0.1) + screen_shake_x, lerp(current_camera_y, wish_camera_y, 0.1) + screen_shake_y);
    camera_set_view_angle(CAMERA, screen_shake_rotation);

#endregion

#region Tutorial

if instance_exists(inst_Tutorial) {
    inst_Tutorial.x = current_camera_x + 10;
    inst_Tutorial.y = current_camera_y + 30;
}

#endregion