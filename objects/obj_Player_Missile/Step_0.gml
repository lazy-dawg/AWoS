if point_distance(x,y,obj_Player.x,obj_Player.y) < point_distance(mouse_x,mouse_y,obj_Player.x,obj_Player.y)
    dir = angle_lerp(dir, point_direction(x,y,mouse_x,mouse_y), 0.4);

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_angle = dir;

if point_distance(0, 0, x, y) > range {
    instance_destroy();
}

var instance = instance_place(x,y,obj_Enemy_Parent);
if (instance) {
    array_push(instance.damage, 10);
    
    repeat(irandom(6)) {
        var _part_dir = dir + 180 + irandom_range(-45,45);
        
        spawn_particle(x,y,dir+180,spr_Part_Dust,0.1,dir+180);
    }
    
    instance_destroy();
}