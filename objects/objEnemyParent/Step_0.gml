playerDirection = sign(objPLAYER.x-x);

if immuneFrames > 0
{
	immuneFrames --;	//subtract 1
}
if freezeFrames > 0
{
	freezeFrames --; //subtract 1
}


switch (state) {
    case EnemyState.DEFAULT:
        //Default State is defined by children
    break;
        
    case EnemyState.STUNNED:
		//move until touching ground, then transition to DEFAULT state
		onGround = scrMoveEnemy();
		if onGround == true
		{
			stateTransition(EnemyState.DEFAULT);
		}
    break;
        
    case EnemyState.DAMAGED:
		//transition to STUNNED state when freezeFrames hits 0
		if freezeFrames <= 0
		{
			stateTransition(EnemyState.STUNNED);
		}
    break;    
}