///@desc Spawn Particles

spawn_particle(x,y,move_dir,spr_Part_Destroy, spd, move_dir);
    
repeat(8)
    spawn_particle(x+irandom_range(-12,12),y+irandom_range(-12,12),move_dir,spr_Part_Dust, 2, move_dir);

global.stats.damages_done += 10;
global.stats.targets_destroyed++;
