messages = [ 
@"Made By Lazy Dawg with <3
for the MFG Gambler's Jam",
@"Please Enter Credentials
> Username: Admin
> Password: ***********
Authenticating~
Please wait a moment...", 
@">-Systems Check:
|
|-RAM: Good 
|-CPU: Good
|-GPU: Good
|-Cooling: Good
|
>-Storage Check:
|
|-disk 1: Corrupted
|-disk 2: Good
|
>-Peripheral Check:
|
|-Audio: Good
|-Visual: Good
|
",
@"|
|
|
>-Ready to Start ~ Press [MOUSE]
"
]

reg_type_speed = 0.2;
line_pause = 40;

finish = function() {
    if mouse_check_button_released(mb_any)
        room_transition(room_next(room));
}