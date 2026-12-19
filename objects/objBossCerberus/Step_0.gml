event_inherited(); //use parent step event

//COPIED FROM WALKER
switch(state) {
    case EnemyState.DEFAULT:
		stateTransition(EnemyState.PATROL)
	break;
        
	case EnemyState.PATROL:
        if !aggro and distance_to_object(objPLAYER) < 400
        {
            aggro = true;
		}
        if aggro 
        {
            stateTransition(EnemyState.ALERT)
        }
		
    break;
        
	case EnemyState.ALERT:
  
		image_xscale = playerDirection;
		
		if aggro
		{
			xsp = playerDirection * 4;
		}
		scrMoveEnemy(objPLAYER.collidables, true);
        
    break;
		
	//These states (STUNNED AND DAMAGED) are covered by parent
    case EnemyState.STUNNED:
        
    break;
        
    case EnemyState.DAMAGED:
        
    break;    
}