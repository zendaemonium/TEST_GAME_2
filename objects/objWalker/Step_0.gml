event_inherited(); //use parent step event

switch(state) {
    case EnemyState.DEFAULT:
		stateTransition(EnemyState.PATROL)
	break;
        
	case EnemyState.PATROL:
	
		//TO DO: make em wander around like little creature
        if !aggro
		{
			if distance_to_object(objPLAYER) < 400
			{
				aggro = true;
				
			}
		}
		if aggro{
			stateTransition(EnemyState.ALERT)
		}
		
    break;
        
	case EnemyState.ALERT:
  
		image_xscale = playerDirection;
		
		if aggro
		{
			xsp = playerDirection * 2.5;
		}
		scrEnemyMove();
        
    break;
		
	//These states (STUNNED AND DAMAGED) are covered by parent
    case EnemyState.STUNNED:
        
		
        
    break;
        
    case EnemyState.DAMAGED:
        
		
        
    break;    
}