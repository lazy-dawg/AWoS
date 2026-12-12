///@desc Shoot, take damage, move camera, slow turn, handle player input 

if mouse_check_button_pressed(mb_middle)
    global.paused = !global.paused

if (global.paused && !instance_exists(obj_Pause_Menu))
    instance_create_depth(-32,-32,-100,obj_Pause_Menu);
if (!global.paused && instance_exists(obj_Pause_Menu))
    instance_destroy(obj_Pause_Menu);

if (global.paused)
    exit;

was_hit = damage_step(false);

//When ded
if (hit_points <= 0) {
    instance_destroy();
    global.stats.quality = 0;
    room_goto_next();
}

//Slow turn
aim_x = lerp(aim_x, mouse_x, rotation_speed);
aim_y = lerp(aim_y, mouse_y, rotation_speed);

aim_dir = point_direction(x, y, aim_x, aim_y);

var camera_x = lerp(x, mouse_x, 0.5) - 120;
var camera_y = lerp(y, mouse_y, 0.5) - 68;

obj_Camera.target_position(camera_x, camera_y);

image_angle = aim_dir;

#region Machine Gun Fire

    MG_shoot_timer++;
    if (!is_over_heated && MG_shoot_timer > 2 && mouse_check_button(mb_left)) {
        shoot(x,y,aim_dir+irandom_range(-2,2));
        MG_shoot_timer = 0;
        over_heat_timer+=6;
        
        spawn_particle(x+lengthdir_x(12,aim_dir),y+lengthdir_y(12,aim_dir),aim_dir,spr_Part_Dust,1+irandom(2),aim_dir+irandom_range(-45,45));
        obj_Camera.start_screen_shake(0.01, [1, 2], [0, 0], [aim_dir + 135, aim_dir + 225]);
        
        audio_play_sound(snd_Shoot, 0, false, random_range(0.6,0.8), 0, random_range(0.9, 1.1));
        
        global.stats.bullets_fired++;
    }
    if (over_heat_timer > over_heat_max)
        is_over_heated = true
    if (is_over_heated && over_heat_timer <= 0)
        is_over_heated = false
    if (over_heat_timer > 0)
        over_heat_timer-=1

#endregion

#region Rocket Fire

    RC_shoot_timer++;
    if !is_reloading && RC_shoot_timer > 10 && mouse_check_button_pressed(mb_right) {
        shoot(x,y,aim_dir + irandom_range(-6,6),1,obj_Player_Missile);
        RC_shoot_timer = 0;
        rockets_fired++;
        
        spawn_particle(x+lengthdir_x(12,aim_dir),y+lengthdir_y(12,aim_dir),aim_dir,spr_Part_Dust,1+irandom(2),aim_dir+irandom_range(-45,45));
        obj_Camera.start_screen_shake(0.01, [5, 9], [0, 0], [aim_dir + 135, aim_dir + 225]);
        
        audio_play_sound(snd_Shoot, 0, false, random_range(0.8,1), 0, random_range(0.9, 1.1));
        
        global.stats.bullets_fired++;
    }
    if (rockets_fired >= rocket_capacity)
        is_reloading = true;
    if (is_reloading)
        reloading_timer++;
    if (reloading_timer > loading_length) {
        rockets_fired = 0;
        is_reloading = false;
        reloading_timer = 0;
    }

#endregion

if keyboard_check(vk_anykey) {
    game_set_speed(240, gamespeed_fps);
} else game_set_speed(60, gamespeed_fps);