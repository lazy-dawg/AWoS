damage_step(false);

if (hit_points <= 0) {
    instance_destroy();
}

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_angle = dir - 90;

if point_distance(0, 0, x, y) > range {
    instance_destroy();
}

if place_meeting(x,y,obj_Player) {
    array_push(obj_Player.damage, 1);
    instance_destroy();
}