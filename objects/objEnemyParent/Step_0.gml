playerDirection = sign(objPLAYER.x-x);

if immuneFrames >0
{
	immuneFrames --;	//subtract 1
}

switch (state) {
    case EnemyState.DEFAULT:
        //Default State
		
        
    break;
        
    case EnemyState.STUNNED:
	    var _onGround  = false;
        if freezeFrames <= 0
		{
			_onGround = scrEnemyMove()
		}
		else 
		{
			freezeframes -= 1
		}
		if _onGround = true
			{
				stateTransition(EnemyState.DEFAULT)
			}
        
    break;
        
    case EnemyState.DAMAGED:
		
        stateTransition(EnemyState.STUNNED)
		
		
    break;    
}