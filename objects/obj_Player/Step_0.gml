was_hit = damage_step(false);

if (hit_points <= 0) {
    instance_destroy();
}

aim_x = lerp(aim_x, mouse_x, rotation_speed);
aim_y = lerp(aim_y, mouse_y, rotation_speed);

aim_dir = point_direction(x, y, aim_x, aim_y);

var camera_x = lerp(x, mouse_x, 0.5) - 120;
var camera_y = lerp(y, mouse_y, 0.5) - 68;

obj_Camera.target_position(camera_x, camera_y);

image_angle = aim_dir;

shoot_timer++;
if (!is_over_heated && shoot_timer > 2 && mouse_check_button(mb_left)) {
    shoot(x,y,aim_dir+irandom_range(-2,2));
    shoot_timer = 0;
    over_heat_timer+=6;
    
    spawn_particle(x+lengthdir_x(12,aim_dir),y+lengthdir_y(12,aim_dir),aim_dir,spr_Part_Dust,1+irandom(2),aim_dir+irandom_range(-45,45));
    obj_Camera.start_screen_shake(0.01, [1, 2], [0, 0], [aim_dir + 135, aim_dir + 225]);
}
if (over_heat_timer > over_heat_max)
    is_over_heated = true
if (is_over_heated && over_heat_timer <= 0)
    is_over_heated = false
if (over_heat_timer > 0)
    over_heat_timer-=1