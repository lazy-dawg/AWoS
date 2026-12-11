///@desc Setup Variables

transition_in = seq_Room_Transition_In;
transition_out = seq_Room_Transition_Out;
next_room = -1;

alarm[0] = 1;

layer_main = layer_create(-100, "Sequence");
layer_sequence = layer_sequence_create(layer_main, 0, 0, transition_out);

next_layer_main = -1
next_layer_sequence = -1