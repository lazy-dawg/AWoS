///@desc Draw sprite, and dying animation

draw_self();

if (is_dying) {
    image_xscale -= 0.01;
    image_yscale -= 0.01;
    image_angle+=2;
    spd = 1;
    
    if (image_xscale <= 0.7)   
        instance_destroy();
} else
    image_angle = aim_dir;

if (was_hit)
    sprite_index = spr_Helicopter_Flash;
else
    sprite_index = spr_Helicopter;

draw_sprite(spr_Targeting, 0, x, y);