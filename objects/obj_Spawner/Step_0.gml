///@desc Spawn enemies, choose enemies

#region Wave System

    wave_buffer--;
    if (wave_buffer <= 0 && !game_over) {
        //Natural threat increase
        var wave_strength_increase = 2;
        
        spawn_budget = wave_number * wave_strength_increase;
        wave_number++;
        wave_buffer = 300;
        
        //Tell player about new wave
        instance_activate_object(inst_Tutorial);
        with(inst_Tutorial) {
            messages = [
                "New Blips Detected On Radar \n Enemy Threat Level:" + string(1 + other.wave_number),
                ""
            ]
            line = 0;
            
            finish = function() {
                instance_deactivate_object(id);
            }
        }
        
    }

#endregion

if (wave_number == 11) {
    game_over = true;
}

if (game_over && !instance_exists(obj_Enemy_Parent)) {
    global.stats.quality = obj_Player.hit_points / obj_Player.max_hit_points;
    room_goto_next();
}

#region Spawning

    if (spawn_budget > 0) {
        
        //Choosing Enemy
        var enemy = choose(enemies.drone, enemies.gunship, enemies.helicopter);
        
        do {
            enemy = choose(enemies.drone, enemies.gunship, enemies.helicopter);
        } until enemy[1] <= spawn_budget;
        
        if (wave_number == 10)
            enemy = enemies.gunship;
            
        //Choosing spawn location
        var _xx = irandom_range(-buffer, room_width + buffer)
        var _yy = irandom_range(-buffer, room_height + buffer)
        
        do {
            _xx = irandom_range(-buffer, room_width + buffer)
            _yy = irandom_range(-buffer, room_height + buffer)
        } until (_xx > room_width || _xx < 0) || (_yy > room_height || _yy < 0)
        
        //Spawning
        spawn_timer++;
        if (spawn_timer > spawn_cooldown) {
            
            instance_create_depth(_xx,_yy,depth,enemy[0]);
            spawn_timer = 0;
            spawn_budget -= enemy[1];
            
            spawn_cooldown--;
            
        }
        
    }

#endregion