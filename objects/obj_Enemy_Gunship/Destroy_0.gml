///@desc Spawn particles

spawn_particle(x,y,image_angle,spr_Part_Destroy, 1, image_angle);
spawn_particle(x,y,image_angle+45,spr_Part_Destroy, 1, image_angle+45);
spawn_particle(x,y,image_angle-45,spr_Part_Destroy, 1, image_angle-45);
  
repeat(12)
    spawn_particle(x+irandom_range(-12,12),y+irandom_range(-12,12),image_angle,spr_Part_Dust, 2, image_angle);

global.stats.damages_done += 20;
global.stats.targets_destroyed++;
