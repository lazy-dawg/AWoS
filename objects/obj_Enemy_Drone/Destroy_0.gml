///@desc Spawn particles

spawn_particle(x,y,dir,spr_Part_Destroy, spd, dir);
    
repeat(3)
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);

global.stats.damages_done++;
global.stats.targets_destroyed++;
