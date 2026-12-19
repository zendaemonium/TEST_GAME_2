var _color = c_white

if state == PlayerState.STATEHURT{
	_color = c_red
}

draw_sprite_ext(sprite_index, image_index, x, y, dir, 1, 0, _color, image_alpha);

//DEV VISUAL STUFF 
if global.developerModeActive{
    //draw hitbox and parry box
    draw_set_alpha(0.5);
    draw_set_colour(c_purple);
    draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_bottom,0);
    
    if state == PlayerState.STATEPARRY{
        draw_set_alpha(0.8);
        draw_set_colour(c_white);
        draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_bottom,0);
    }
}

draw_set_alpha(1); //default
draw_set_color(c_white); //default