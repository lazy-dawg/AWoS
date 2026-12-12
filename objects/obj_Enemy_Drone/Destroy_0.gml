///@desc Spawn particles

if (global.paused)
    exit;

spawn_particle(x,y,dir,spr_Part_Destroy, spd, dir);
    
repeat(3)
    spawn_particle(x+irandom_range(-4,4),y+irandom_range(-4,4),dir,spr_Part_Dust, spd, dir);

audio_play_sound(snd_Explosion,0,false,random_range(0.2, 0.4), 0, random_range(0.8, 1.2))

global.stats.damages_done++;
global.stats.targets_destroyed++;
