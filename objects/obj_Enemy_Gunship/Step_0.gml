///@desc Choose what weapon to shoot

if (global.paused)
    exit;

if !instance_exists(obj_Player)
    exit;

aim_dir = point_direction(x,y,obj_Player.x,obj_Player.y);

was_hit = damage_step(false);

if (hit_points <= 0) {
    is_dying = true;
    path_end();
}

if !is_dying
    shoot_timer++;

if (shots_fired < firing[2] && shoot_timer > firing[4]) {
    
    burst_timer++;
    if (burst_timer >= firing[3]) {
        
        with(shoot(x, y, aim_dir + irandom_range(-5, 5), firing[6], obj_Enemy_Bullet))
            attack_damage = other.firing[0];
        
        audio_play_sound(snd_Shoot,0,false,random_range(0.3, 0.5), 0, random_range(0.9, 1.1))
        
        burst_timer = 0;
        shots_fired ++;
        
    }
    
    if (shots_fired >= firing[2]) {
        shoot_timer = 0;
        shots_fired = 0;
        
        var choose_weapon = random(1);

        if (choose_weapon < weapons.howitzer[5])
            firing = weapons.howitzer;
        else if (choose_weapon < weapons.autocannon[5])
            firing = weapons.autocannon;
        else
            firing = weapons.machinegun;
        
    }
    
}
