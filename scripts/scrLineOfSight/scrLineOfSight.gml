/// @description This function defines set player state to PlayerState.STATEHURT, and defines how much damage and knockback they take.
/// @param {Id.Instance} [target] Set the target instance
/// @param {Real} [_viewX] X to start line from (default is  this.x)
/// @param {Real} [_viewY] Y to start line from (default is  this.y)
/// @param {Real} [_targetX] X to start line from (default is _target.x)
/// @param {Real} [_targetY] Y to start line from (default is _target.y)
function scrLineOfSight(_target=objPLAYER, _viewX = x, _viewY = y, _targetX = undefined, _targetY = undefined)
{
    //VARIABLES ===============================================================================================================
    //fail if target does not exist
    if instance_exists(_target) == false{
        show_debug_message("scrLineOfSight() failed, target instance does not exist.")
        return false;
    }
    
    //default for target is origin point 
    if is_undefined(_targetX) {
        _targetX = _target.x;
    }
    if is_undefined(_targetY) {
        _targetY = _target.y;
    }
    
        
	var _distance = point_distance(_viewX,_viewY,_targetX,_targetY);
	var _angle = point_direction(_viewX,_viewY,_targetX ,_targetY);

    
    //START CHECK ==============================================================================================================
     //true until proven false (false when line hits solid)
    var _canSeeTarget = true; 
    var _pixelsPerLoop = 2;
	//loop 1 pixel at a time
	for(var i = 0; i < _distance; i = i +_pixelsPerLoop)
    {
		var _x = lengthdir_x(i, _angle) + _viewX;
		var _y = lengthdir_y(i, _angle) + _viewY;
		
		//checks if a thing is in the way
		var _collision = collision_point(_x, _y, objPLAYER.collidables, false, true);
		
		if _collision != noone
		{
			_canSeeTarget = false;
			i = _distance+1; //break loop
		}
		
		if global.developerModeActive {
			draw_point_colour(_x,_y,c_red);
		}
	}
	return _canSeeTarget;
}