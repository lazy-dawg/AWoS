function spawn_particle(x, y, angle, sprite, spd, dir){
    with(instance_create_depth(x,y,100,obj_Particle,{sprite_index:sprite,image_angle:angle})) {
        self.spd = spd
        self.dir = dir
    }
}