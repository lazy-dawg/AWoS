///@desc Add transitions to next room

layer_set_target_room(next_room)

next_layer_main = layer_create(-100, "Sequence");
next_layer_sequence = layer_sequence_create(next_layer_main, 0, 0, transition_in);

layer_reset_target_room();