/* 
 * Spawns
 * Moves to area in the camera view
 * Shoots a few rockets 
 * Moves to new area in the camera view
 * shoots a few rockets
 * repeat
 */

damage_create(20);

wish_x = 0;
wish_y = 0;
wish_timer = 120;

accel = 0.1;
max_spd = 1;
ext_dist = 5.5; //Accomodating distance for accel and decel

spd = 0;
move_dir = 0;
aim_dir = 0;

shoot_timer = 0;
shots_fired = 0;
shoot_cooldown = 180;

burst_timer = 0;
burst_cooldown = 10;

was_hit = false;

is_dying = false;
dying_timer = 30;

alarm[0] = wish_timer;