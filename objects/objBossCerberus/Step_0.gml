event_inherited(); //use parent step event

//COPIED FROM WALKER
switch(state) {
    case EnemyState.DEFAULT:
		stateTransition(EnemyState.PATROL)
	break;
        
	case EnemyState.PATROL:
		
		image_xscale = dir;
		
		if patrolState = 2 //thinking/preparing next move
			{
				xsp = 0
				random_set_seed(randomise());
				patrolTimer = irandom_range(30, 180);
				dir = choose(-1, 1);
				patrolState = choose(0, 1)
				
			}
			else if patrolState = 0 //loitering
			{
				patrolTimer -=1
				if patrolTimer <= 0
				{
					patrolState = 2
				}
			}
			else if patrolState = 1 //wandering
			{
				patrolTimer -=1
				if patrolTimer <= 0 and onGround
				{
					patrolState = 2
				}
				xsp = 2*dir
				onGround = scrEnemyMove()
				if scrEdgeDetection() == true
				{
					patrolState = 1
					dir = -dir 
					xsp = 2*dir
					patroltimer = irandom_range(20, 60)
				}
			}
	
		if xsp == 0
		{
			image_index = 0
		}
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
			xsp = playerDirection * 4;
		}
		scrEnemyMove();
        
    break;
		
	//These states (STUNNED AND DAMAGED) are covered by parent
    case EnemyState.STUNNED:
        
		
        
    break;
        
    case EnemyState.DAMAGED:
        
		
        
    break;    
}