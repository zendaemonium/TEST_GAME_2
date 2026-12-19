var _color = c_white

if state == PlayerState.STATEHURT{
	_color = c_red
}

draw_sprite_ext(sprite_index, image_index, x, y, dir, 1, 0, _color, image_alpha);

draw_set_color(c_white); //default

if global.developerModeActive and state == PlayerState.STATEPARRY{
    draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_bottom,0);
}