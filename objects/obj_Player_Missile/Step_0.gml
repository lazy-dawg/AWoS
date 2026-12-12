///@desc Move, track, and explode

if (global.paused)
    exit;

if !instance_exists(obj_Player)
    exit;

//Track Mouse
if point_distance(x,y,obj_Player.x,obj_Player.y) < point_distance(mouse_x,mouse_y,obj_Player.x,obj_Player.y)
    dir = angle_lerp(dir, point_direction(x,y,mouse_x,mouse_y), 0.4);

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

spd += accel;

image_angle = dir;

//Out-of-bounds
if point_distance(0, 0, x, y) > range {
    instance_destroy();
}

//Particle Trail
if random(1) < 0.25
    spawn_particle(x,y,0,spr_Part_Dust,0,0);


///@desc Setup Variables
var instance = instance_place(x,y,obj_Enemy_Parent);
if (instance) {
    //Explosion
    var _list = ds_list_create();
    collision_circle_list(x,y,16,obj_Enemy_Parent,false,false,_list,false);
    
    for (var i = 0; i < ds_list_size(_list); i++) {
        var _inst = _list[| i];
        
        array_push(instance.damage, 5);
    }
    
    ds_list_destroy(_list);
    
    //Deal extra direct damage
    array_push(instance.damage, 5);
    
    //Spawn Particles
    var _particles = irandom_range(6, 12);
    for (var i = 0 ; i < _particles; i++) {
        var _part_dir = dir + (360 / _particles) * i;
        
        spawn_particle(x,y,_part_dir,spr_Part_Dust,random_range(1,2),_part_dir);
    }
    
    instance_destroy();
}