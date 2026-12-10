///@desc   Spawns a bullet from any type
///
///@param {real} x      The horizontal position to spawn the bullet
///@param {real} y      The vertical position to spawn the bullet
///@param {real} direction  The direction the bullet moves in after being spawned
///@param {Asset.GMSprite} sprite   The sprite to assign to the bullet
///@param {Asset.GMObject, ID.Instance}   

function shoot(x,y,dir, sprite = spr_Bullet, type = obj_Player_Bullet){
    with(instance_create_depth(x,y,depth,type)) {
        self.dir = dir;
        sprite_index = sprite;
    }
}