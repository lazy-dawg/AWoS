///@desc Spawn Particles

spawn_particle(x,y,move_dir,spr_Part_Destroy, spd, move_dir);
    
repeat(8)
    spawn_particle(x+irandom_range(-12,12),y+irandom_range(-12,12),move_dir,spr_Part_Dust, 2, move_dir);

audio_play_sound(snd_Explosion,0,false,random_range(0.4, 0.6), 0, random_range(0.8, 1.2))

global.stats.damages_done += 10;
global.stats.targets_destroyed++;
