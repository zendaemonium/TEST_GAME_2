event_inherited(); //use parent create event

hp=300;
patrolState = 2 //0 for standstill, 1 for walk, 2 for considering
patrolTimer = 0

stateTransition = function(_state)
{
	//Damaged and stun are handled in parent
	stateTransitionDefault(_state);
	
	if _state == EnemyState.DAMAGED
	{
		freezeFrames = 5; //freeze frames on enemy when being hit
	}
	
	if _state == EnemyState.PATROL
	{
		patrolstate = 2
		//set territory below
		// territory = yadda yadda;
	}
}

