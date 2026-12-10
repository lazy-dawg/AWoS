damage_step(false);

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_angle = dir - 90;

if point_distance(0, 0, x, y) > range {
    instance_destroy();
}