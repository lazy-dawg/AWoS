///@desc Spawn a single particle instance with given parameters.
/// 
///@param {real} x          The horizontal position in the room to spawn the instance
///@param {real} y          The vertical position in the room to spawn the instances
///@param {real} angle      The rotation of the sprite when spawned
///@param {Asset.GMSprite} sprite   The sprite to assign to the particle
///@param {real} speed      The pixels per second the object moves
///@param {real} direction  The direction the object moves in.
/// 
///@returns {ID.Instance}
/// 
function spawn_particle(x, y, angle, sprite, spd, dir){
    var instance = instance_create_depth(x,y,100,obj_Particle,{sprite_index:sprite,image_angle:angle});
    
    with(instance) {
        self.spd = spd
        self.dir = dir
    }
    
    return instance;
}