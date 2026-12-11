///@desc   Spawns a bullet from any type
///
///@param {real} x      The horizontal position to spawn the bullet
///@param {real} y      The vertical position to spawn the bullet
///@param {real} direction  The direction the bullet moves in after being spawned
///@param {real} index   The image_index to assign to the bullet
///@param {Asset.GMObject, ID.Instance} type    Type of bullet object to use
/// 
///@return {ID.Instance} the bullet instance
/// 
function shoot(x,y,dir, index = 0, type = obj_Player_Bullet){
    var _instance = instance_create_depth(x,y,depth,type);
    
    with(_instance) {
        self.dir = dir;
        image_index = index;
    }
    
    return _instance;
}