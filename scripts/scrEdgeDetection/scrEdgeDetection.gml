
/// @function		characterTransition()
/// @description	change player variables to fit global.characterIndex
function scrEdgeDetection(){
	var _edgeDetected = false;
	if xsp >= 0 // moving right
    {
        _edgeDetected = (collision_point(bbox_right+1, bbox_bottom+1, objPLAYER.collidables, 0, 0) == noone)
    }
	else if xsp < 0 //moving left
    {
        _edgeDetected = (collision_point(bbox_left-1, bbox_bottom+1, objPLAYER.collidables, 0, 0) == noone)
    }
	return _edgeDetected;
}