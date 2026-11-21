function scrEnemyMove(){
	ysp+=grav;; //gravity
	move_and_collide(xsp, ysp, objSolid);

	// this checks if the enemy is on the ground
	if place_meeting(x, y+1, objSolid) and ysp >=0 //check if on ground, set ysp to 0
	{
	    ysp=0;
		return true 
	} 

	return false
}