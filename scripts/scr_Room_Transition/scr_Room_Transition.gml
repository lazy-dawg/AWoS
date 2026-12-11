/// @desc A simple way to use obj_Room_Transition
///
/// @param {Asset.GMRoom} room The room to goto
///
function room_transition(room){
    with(instance_create_depth(-16,-16,-1,obj_Room_Transition)) {
        next_room = room;
    }
}