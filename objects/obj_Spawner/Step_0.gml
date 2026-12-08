var _xx = irandom_range(-buffer, room_width + buffer)
var _yy = irandom_range(-buffer, room_height + buffer)

do {
    _xx = irandom_range(-buffer, room_width + buffer)
    _yy = irandom_range(-buffer, room_height + buffer)
} until (_xx > room_width || _xx < 0) || (_yy > room_height || _yy < 0)

var _target_direction = point_direction(_xx, _yy, obj_Player.x, obj_Player.y);

fire_timer++;
if (fire_timer > fire_cooldown) {
    
    shoot(_xx, _yy, _target_direction, 0, spr_Drone, obj_Enemy_Bullet);
    fire_timer = 0
    
    fire_cooldown--
    
}