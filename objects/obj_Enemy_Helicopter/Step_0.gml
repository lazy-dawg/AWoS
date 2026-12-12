///@desc Move, shoot, and take damage

if (global.paused)
    exit;

if !instance_exists(obj_Player)
    exit;

was_hit = damage_step(false);

if (hit_points <= 0) {
    is_dying = true;
}

//Dying code
if !is_dying
    move_dir = point_direction(x,y,wish_x,wish_y);

#region Acceleration

    //Accel and decel before and after moving
    if (point_in_circle(x,y,wish_x,wish_y,ext_dist)) {
        
        spd -= accel;
        
    } else {
        
        spd += accel;
        
    }

#endregion

var cam_x = camera_get_view_x(CAMERA)
var cam_y = camera_get_view_y(CAMERA)

aim_dir = point_direction(x,y,obj_Player.x,obj_Player.y);

if collision_rectangle(cam_x, cam_y, cam_x + obj_Camera.camera_width, cam_y + obj_Camera.camera_height, id, false, false)
    shoot_timer++;

//Shoot in bursts
if (shots_fired < 2 && shoot_timer > shoot_cooldown) {
    
    burst_timer++;
    if (burst_timer >= burst_cooldown) {
        
        #region Shooting pattern (2 shots from different cannons on either side of the sprite)
        
            var left_pod_x = x + lengthdir_x(5, aim_dir + 90);
            var left_pod_y = y + lengthdir_y(5, aim_dir + 90);
            
            var right_pod_x = x + lengthdir_x(5, aim_dir - 90);
            var right_pod_y = y + lengthdir_y(5, aim_dir - 90);
            
            var left_aim = point_direction(left_pod_x, left_pod_y, obj_Player.x, obj_Player.y);
            var right_aim = point_direction(right_pod_x, right_pod_y, obj_Player.x, obj_Player.y);
            audio_play_sound(snd_Shoot,0,false,random_range(0.2, 0.4), 0, random_range(0.9, 1.1))
            
        #endregion
        
        with(shoot(left_pod_x, left_pod_y, left_aim + irandom_range(-5, 5), 1, obj_Enemy_Bullet))
            attack_damage = 1;
        with(shoot(right_pod_x, right_pod_y, right_aim + irandom_range(-5, 5), 1, obj_Enemy_Bullet))
            attack_damage = 1;
        
        burst_timer = 0;
        shots_fired ++;
        
    }
    
    if (shots_fired >= 2) {
        shoot_timer = 0;
        shots_fired = 0;
    }
    
}

spd = clamp(spd, 0, max_spd);

x += lengthdir_x(spd, move_dir);
y += lengthdir_y(spd, move_dir);