var white = make_colour_rgb(255,241,232)
if (is_hovering) {
    draw_rectangle_colour(0,y,room_width,y+string_height(text),white,white,white,white,false);
    draw_text_color(x,y,"> " + text,c_black,c_black,c_black,c_black,1);
}
else {
    draw_rectangle_colour(0,y,room_width,y+string_height(text),c_black,c_black,c_black,c_black,false);
    draw_text_color(x,y,text,white,white,white,white,1);
}
