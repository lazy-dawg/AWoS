//Things will spawn as long as spawn budget > 0

wave_buffer--;
if (wave_buffer <= 0) {
    var wave_strength_increase = 2;
    
    spawn_budget = wave_number * wave_strength_increase;
    wave_number++;
    wave_buffer = 600;
    
}

if (spawn_budget > 0) {
    
    var enemy = choose(enemies.drone, enemies.gunship, enemies.helicopter);
    
    do {
        enemy = choose(enemies.drone, enemies.gunship, enemies.helicopter);
    } until enemy[1] <= spawn_budget;
    
    if (wave_number == 10)
        enemy = enemies.gunship;
        
    var _xx = irandom_range(-buffer, room_width + buffer)
    var _yy = irandom_range(-buffer, room_height + buffer)
    
    do {
        _xx = irandom_range(-buffer, room_width + buffer)
        _yy = irandom_range(-buffer, room_height + buffer)
    } until (_xx > room_width || _xx < 0) || (_yy > room_height || _yy < 0)
    
    spawn_timer++;
    if (spawn_timer > spawn_cooldown) {
        
        instance_create_depth(_xx,_yy,depth,enemy[0]);
        spawn_timer = 0;
        spawn_budget -= enemy[1];
        
        spawn_cooldown--;
        
    }
    
}