var failure = (global.stats.quality == 0);
var unit_quality = "Pristine";

if (global.stats.quality <= 0)
    unit_quality = "Destroyed"
else if (global.stats.quality <= 0.25)
    unit_quality = "Major Damage"
else if (global.stats.quality <= 0.5)
    unit_quality = "Damaged"
else if (global.stats.quality <= 0.75)
    unit_quality = "Minor Damage"

messages = [ 
@"read MSRP_20XX07XX_01XX.txt",
$"> Mission Status: {(failure ? "FAILURE" : "SUCCESS")}\n|\n|-Targets Destroyed: {global.stats.targets_destroyed}\n|-Est. Damages Done: ${global.stats.damages_done * 10}M\n|-Bullets Fired: {global.stats.bullets_fired}\n|-Ret. Unit Quality: {unit_quality}",
@"> Press [MOUSE] to continue."
]

if (!failure) {
    array_insert(messages,2,
@"> Credits: 
|
|-Programming: Lazy Dawg
|-Music: Cinnebula
|-Sprites: Lazy Dawg
|-Effects: Gizmo199
|
|-Special shout out to playtesters!
|
> Thanks for playing!");
}

reg_type_speed = 0.5;
line_pause = 30;

finish = function() {
    if mouse_check_button_released(mb_any)
        room_transition(rm_Menu);
}