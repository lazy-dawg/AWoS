///@desc Move to next room

if (layer_sequence_is_finished(layer_sequence)) {
    room_goto(next_room);
}