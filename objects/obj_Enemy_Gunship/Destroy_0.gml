///@desc Spawn particles

spawn_particle(x,y,image_angle,spr_Part_Destroy, 1, image_angle);
spawn_particle(x,y,image_angle+45,spr_Part_Destroy, 1, image_angle+45);
spawn_particle(x,y,image_angle-45,spr_Part_Destroy, 1, image_angle-45);
  
repeat(12)
    spawn_particle(x+irandom_range(-12,12),y+irandom_range(-12,12),image_angle,spr_Part_Dust, 2, image_angle);

audio_play_sound(snd_Explosion,0,false,random_range(0.6, 0.8), 0, random_range(0.8, 1.2))

global.stats.damages_done += 20;
global.stats.targets_destroyed++;
