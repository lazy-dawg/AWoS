///@desc Move, attack, and take damage

damage_step(false);

if (hit_points <= 0) {
    instance_destroy();
}

//Motion
x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_angle = dir - 90;

//Hit Player
if place_meeting(x,y,obj_Player) {
    array_push(obj_Player.damage, 1);
    instance_destroy();
}