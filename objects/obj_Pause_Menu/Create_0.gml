title = instance_create_depth(x,y,depth-1,obj_Button)
with(title)
    text = "<Playback Paused>"


button1 = instance_create_depth(x,y,depth-1,obj_Button)
with(button1) {
    text = "Resume Playback"
    
    action = function(hover) {
        if hover && mouse_check_button_released(mb_any)
            global.paused = !global.paused
    }
}

button2 = instance_create_depth(x,y,depth-1,obj_Button)
with(button2) {
    text = "Exit Playback"
    
    action = function(hover) {
        if hover && mouse_check_button_released(mb_any)
            room_goto(rm_Menu);
    }
}
