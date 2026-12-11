///@desc Move

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

if spd > 0
    spd += accel;