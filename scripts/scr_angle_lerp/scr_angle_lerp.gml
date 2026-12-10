/// @desc With this function you can find the angle that equates to the angle between two other angles for a given percentage.
/// 
/// @param {real} angle1 Starting angle in degrees
/// @param {real} angle2 Target angle in degrees
/// @param {real} amount Interpolation factor (0 to 1)
/// 
function angle_lerp(_a, _b, _amt) {
    var _diff = angle_difference(_b, _a);
    return _a + _diff * _amt; 
}
