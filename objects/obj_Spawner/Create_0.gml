///@desc Setup Variables

randomize();

buffer = 32
spawn_timer = 0;
spawn_cooldown = 60;

wave_number = 1;
wave_buffer = 0;

spawn_budget = 0;

//Enemy Types
enemies = {
    drone : [obj_Enemy_Drone, 1],
    gunship : [obj_Enemy_Gunship, 20],
    helicopter : [obj_Enemy_Helicopter, 5]
}

//Reset Stats
global.stats = {
    damages_done : 0,
    targets_destroyed : 0,
    bullets_fired : 0,
    quality : 0
}

game_over = false;