///@desc Setup Variables

damage_create(10);

wish_x = irandom(room_width);
wish_y = irandom(room_height);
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