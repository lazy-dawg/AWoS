if (global.paused)
    exit;

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_alpha = 1;

image_angle = dir;

//Out of bounds
if point_distance(0, 0, x, y) > range {
    instance_destroy();
}

//Damage enemy
var instance = instance_place(x,y,obj_Enemy_Parent);
if (instance) {
    array_push(instance.damage, 1);
    
    //Spawn particles
    repeat(irandom(2)) {
        var _part_dir = dir + 180 + irandom_range(-45,45)
        
        spawn_particle(x,y,_part_dir,spr_Part_Sparks,1.5,_part_dir);
    }
    spawn_particle(x,y,dir+180,spr_Part_Dust,0.1,dir+180);
    
    instance_destroy();
}