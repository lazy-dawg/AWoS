///@desc Setup Variables

aim_dir = 0;

//Machine Gun
MG_shoot_timer = 0;
over_heat_timer = 0;
over_heat_max = 180;
is_over_heated = false;

//Rockets
RC_shoot_timer = 0;
rocket_capacity = 7;
rockets_fired = 0;
is_reloading = false;
loading_length = 300;
reloading_timer = 0;

//Turning
rotation_speed = 0.2;
aim_x = mouse_x;
aim_y = mouse_y;

was_hit = false;

damage_create(40);