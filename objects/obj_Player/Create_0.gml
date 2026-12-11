aim_dir = 0;

MG_shoot_timer = 0;
over_heat_timer = 0;
over_heat_max = 180;
is_over_heated = false;

RC_shoot_timer = 0;
rocket_capacity = 7;
rockets_fired = 0;
is_reloading = false;
loading_length = 300;
reloading_timer = 0;

rotation_speed = 0.2;
aim_x = mouse_x;
aim_y = mouse_y;

was_hit = false;

damage_create(20);