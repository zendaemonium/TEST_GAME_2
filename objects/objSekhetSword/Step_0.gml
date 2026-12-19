// Inherit the parent event
event_inherited();

//checks if there have been at least 5 frames since last ricochet,
//if so, ricochet now
if place_meeting(x,y,collidables) and (framesSinceRicochet > ricochetCooldown) and (isReturning == false)
{
	startRicochet()
}
else
{
	framesSinceRicochet +=1
}

if ricochets >= maxRicochets
{
	isReturning = true
}

if scrOnScreen(500) == false 
{
	isReturning = true
}

if isReturning = true
{
	var _playerAngle = point_direction(x, y, objPLAYER.x-30, objPLAYER.y-30);
	xsp = lengthdir_x (maxSpeed, _playerAngle)
	ysp = lengthdir_y (maxSpeed, _playerAngle)
	
	if distance_to_object(objPLAYER) < 10
	{
		instance_destroy()
	}
}