function shoot(x,y,dir,accuracy = 0, sprite = spr_Bullet, type = obj_Player_Bullet){
    with(instance_create_depth(x,y,depth,type)) {
        self.dir = dir + irandom_range(-accuracy,accuracy);
        sprite_index = sprite;
    }
}