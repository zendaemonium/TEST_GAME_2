event_inherited()

maxRicochets = 3
ricochets = 0
framesSinceRicochet = 0
ricochetCooldown = 5
isEnemy = false

isReturning = false
maxSpeed = 15

collidables = [];
array_copy(collidables,0,objPLAYER.collidables,0,array_length(objPLAYER.collidables));

array_push(collidables, objArrow) //TO DO: might not want it to collide with arrow


startRicochet = function () 
{
	ricochets += 1
	var _ceiling = false;
	if place_meeting(x-xsp, y, collidables)
	{
		 _ceiling = true
	}
	if _ceiling
	{
		//is hit ceiling
		ysp = -ysp
	}
	else 
	{
		//is no hit ceiling
		xsp = -xsp
	}
	//step once
	x += xsp
	y += ysp	
}