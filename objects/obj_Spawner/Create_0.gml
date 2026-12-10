randomize();

buffer = 32
spawn_timer = 0;
spawn_cooldown = 60;

wave_number = 0;
wave_buffer = 600;

spawn_budget = 0;

///Gunship cost 30 budget
///Helicopter cost 10 Budget
///Drones cost 1

enemies = {
    drone : [obj_Enemy_Drone, 1],
    gunship : [obj_Enemy_Gunship, 30],
    helicopter : [obj_Enemy_Helicopter, 10]
}