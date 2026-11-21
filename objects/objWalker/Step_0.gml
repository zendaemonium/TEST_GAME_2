event_inherited(); //use parent step event

ysp+=0.1; //gravity

//walking behavior

//FIXME: Enemy movement code is janky. Can get stuck in wall


switch(state) {
    case EnemyState.DEFAULT:
	stateTransition(EnemyState.PATROL)
	break;
        
	case EnemyState.PATROL:
		
		//TO DO: make em wander around like little creatures
		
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
		scrEnemyMove()
        
    break;
		
    case EnemyState.STUNNED:
        
		
        
    break;
        
    case EnemyState.DAMAGED:
        
		
        
    break;    
}