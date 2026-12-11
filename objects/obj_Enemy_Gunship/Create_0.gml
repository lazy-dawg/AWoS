///Spawn on path, but outside of camera
///Follow path
///Shoot at Player with random weapon

path_start(path_Gunship, 1, path_action_continue, true);

weapons = { 
  //name : [damage, bullet_speed, burst_count, fire_rate, fire_cooldown, chance_of_firing, bullet_index]
    howitzer : [5, 1, 1, -1, 600, 0.05, 2],
    autocannon : [2, 2, 3, 20, 180, 0.20, 1],
    machinegun : [1, 3, 5, 5, 30, 0.75, 0]
}
firing = weapons.machinegun;

shoot_timer = 0;
shots_fired = 0;

burst_timer = 0;

aim_dir = 0;

was_hit = false;

is_dying = false;
dying_timer = 120;

damage_create(150);

alarm[0] = 1;