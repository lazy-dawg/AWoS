///@desc Draw self

draw_self()

if (was_hit)
    sprite_index = spr_Player_Flash;
else
    sprite_index = spr_Player;

draw_sprite(spr_Cursor, 1, aim_x, aim_y);