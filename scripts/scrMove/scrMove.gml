/// @function scrMove(_xsp,_ysp,_collidables)
/// @description Moves an instance by _xsp and _ysp, checking for collisions with _collidables
/// @param {Real} _xsp Instance horizontal velocity
/// @param {Real} _ysp Instance vertical velocity
/// @param {ID.TileMapElement|Asset.GMObject|Array} _collidables Object(s) or tilemap(s) to collide with
/// @return {Struct} 
function scrMove(_xsp,_ysp,_collidables){

#region HORIZONTAL CHECK LOOP===================================================
	var _xCollision = false; //flag
	
	var _xspMagnitude =  abs(_xsp);
	var _xspSign =  sign(_xsp);

	var _xDelta= 1; //distance to check each loop
	
	//Loop, checking for walls, until we reach out intended x position
	for (var i = 0; i <= ceil(_xspMagnitude); i += _xDelta) {
		//check x +/- i depending on direction
		var _xChecked = (x + (i*_xspSign));
		if place_meeting(_xChecked,y,_collidables){
			//Collision x position found
			//x position to go to is back one position 
			_xCollision = true;	
			var  _destinationX = (_xChecked -(_xDelta*_xspSign)); 
			_xsp = _destinationX - x;
			break;
		}
	}
	
	x +=_xsp;
	//round when colliding
	if _xCollision {
		x = round(x);
		_xsp = 0;
	}
	
#endregion =========================================================================
	
	//Check if touching ground
	var _grounded = place_meeting(x,y+2,_collidables);

#region VERTICAL CHECK LOOP===================================================	
	var _yCollision = false;  //flag
	
	var _yspMagnitude =  abs(_ysp);
	var _yspSign =  sign(_ysp);
	
	var _yDelta = 1; //distance to check each frame
	
	//Loop, checking for walls, until we reach our intended y position
	for (var i = 0; i <= ceil(_yspMagnitude); i += _yDelta) {
		//check y +/- i depending on direction
		var _yChecked = y + (i*_yspSign);
		if place_meeting(x,_yChecked,_collidables){
			//Collision y position found
			//y position to go to is back one position 
			_yCollision = true;	
			var  _destinationY = (_yChecked -(_yDelta*_yspSign)); 
			_ysp = _destinationY - y;
			
			//if going down, we are now grounded
			if _yspSign == 1 {
				_grounded = true;
			}
			break;
		}
	}
	
    y+=_ysp;

	if _ysp<0 and !_yCollision{
		_grounded = false;
	}
	
	//round when colliding
	if _yCollision {
		y = round(y);
	}
	
#endregion//===================================================
	
	//return struct with results
	return {
		grounded:_grounded,
		xsp:_xsp,
		ysp:_ysp,
		xCollision:_xCollision,
		yCollision:_yCollision
	}
}

/// @function scrMovePlayer()
/// @description Adds acceleration, moves player, then updates to new xsp and ysp. Returns if on ground(true or false)
/// @param {Bool} [_setGravity] Whether to automatically set yacc based on grav (default is false)
/// @return {Bool} grounded
function scrMovePlayer(_setGravity = false){
	//Get Velocity and add acceleration
	var _xsp = xsp;
	var _ysp = ysp;
	_xsp += xacc;
	_ysp += yacc;
	
	//store return struct 
	var _movementInfo = scrMove(_xsp,_ysp,collidables);
	
	//update velocity
	xsp = _movementInfo.xsp;
	ysp = _movementInfo.ysp;
	
    if _setGravity {
        if _movementInfo.grounded{
            yacc = 0;
        } else {
            yacc = grav
        }
    }
	return _movementInfo.grounded;
}



/// @function scrMoveEnemy({_collidables})
/// @description Moves enemy and adds acceleration if applicable
/// @return {Bool} grounded
function scrMoveEnemy(_collidables = objPLAYER.collidables, _useGravity = true){
	
	if !variable_instance_exists(id,"xacc") {
		xacc = 0;
	}
	if !variable_instance_exists(id,"yacc") {
		yacc = 0;
	}
	if !variable_instance_exists(id,"grav")  {
		grav = 0.2;
	}
	
	var _xsp = xsp;
	var _ysp = ysp;
	_xsp += xacc;
	_ysp += yacc;
	
	var _movementInfo = scrMove(_xsp,_ysp,_collidables);
    
    xsp = _movementInfo.xsp;
	ysp = _movementInfo.ysp;
	
	if _useGravity {
		if _movementInfo.grounded == false {
			yacc = grav
		} else {
			ysp = 0;	
			yacc = 0;
		}
	}

	return _movementInfo.grounded;
}

