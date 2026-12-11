messages = [ "",
@"PILOT USER OVERRIDE
> launch tutorial.exe",
@"Welcome to the
ANTI-WEAPON DEFENSE SYSTEM
AW-DS for short.",
@"> Use the cursor to aim the cannon",
@"> Use left click to fire autocannon.
    *BEWARE OF OVERHEAT",
@"> Use right click to fire rockets.
    *KEEP AMMO IN MIND",
@"> Targets will be highlighted in red
  and will show up as arrows around 
  the cursor",
@"END TUTORIAL",
""
]

reg_type_speed = 0.5;
line_pause = 120;

finish = function() {
    instance_create_depth(-16,-16,-10,obj_Spawner);
    instance_deactivate_object(id);
}