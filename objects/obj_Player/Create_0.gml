aim_dir = 0;
shoot_timer = 0;

over_heat_timer = 0;
over_heat_max = 180;
is_over_heated = false;

rotation_speed = 0.2;
aim_x = mouse_x;
aim_y = mouse_y;

was_hit = false;

damage_create(50);

///Make it shoot guided rockets w/ r-click