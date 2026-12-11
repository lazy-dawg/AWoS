///@desc Draw sprite and dying animation

draw_self();

if (is_dying) {
    if (random(1) < 0.25) 
        spawn_particle(x+irandom_range(-2,2),y+irandom_range(-2,2),0,spr_Part_Dust,0,0);
    
    image_xscale -= 0.005;
    image_yscale -= 0.005;
    var _spd = 1;
    
    x += lengthdir_x(_spd, image_angle);
    y += lengthdir_y(_spd, image_angle);
    
    if (image_xscale <= 0.7)   
        instance_destroy();
} else {
    var _px = path_get_x(path_index, path_positionprevious);
    var _py = path_get_y(path_index, path_positionprevious);
    
    image_angle = angle_lerp(image_angle, point_direction(_px, _py, x, y), 0.05);
}

if (was_hit)
    sprite_index = spr_Gunship_Flash;
else
    sprite_index = spr_Gunship;

draw_sprite(spr_Targeting, 0, x, y);