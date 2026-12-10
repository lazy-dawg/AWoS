
///@desc    This function intializes the damage system, *intended to be used
///         before damage_step function.
/// 
///@param {real} HP Amount of hit points assigned to the entity.
/// 
function damage_create(HP){
    hit_points = HP;
    max_hit_points = hit_points;
    temp_hit_points = 0;
    
    damage = [];
}

///@desc    This function runs the damage system, *prior to using this function 
///         damage_create must be run in the create event
/// 
///@param {bool} invulnerable  Whether or not the instance is invulnerable to damage in this step
/// 
///@return {bool} if damage was dealt to the instance in this step
/// 
function damage_step(invulnerable) {
    if (!is_array(damage))
        throw ("OUT_OF_TURN_EXCEPTION");
    
    if (hit_points <= 0) {
        instance_destroy();
    }
    
    if (invulnerable)
        return false;
    
    var return_case = false;
    
    for(var i = 0; i < array_length(damage); i++) {
        var _dmg = damage[i];
        
        if (temp_hit_points > 0) {
            var _dmg_reduction = temp_hit_points;
            temp_hit_points -= _dmg;
            _dmg -= _dmg_reduction;
            
            temp_hit_points = max(temp_hit_points, 0);
            _dmg = max(_dmg, 0);
        }
        
        hit_points -= _dmg;
    }
    
    if (array_length(damage) > 0)
        return_case = true;
    
    damage = [];
    
    return return_case;
}