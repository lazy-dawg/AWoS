x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

image_angle = dir - 90;

if point_distance(0, 0, x, y) > range {
    instance_destroy();
}

if place_meeting(x,y,obj_Player_Bullet) {
    instance_destroy()
    
    spawn_particle(x,y,dir,spr_Part_Destroy, spd, dir);
    
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
}

if place_meeting(x,y,obj_Player){
    array_push(obj_Player.damage,1)
    instance_destroy();
    
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);
}