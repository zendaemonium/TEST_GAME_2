//STATE
state = EnemyState.DEFAULT

//HP AND DAMAGE
hp=100;
damageTaken = 100;


//FLAGS
alive=true;
aggro=false;
onGround = false; 

//PHYSICS
xsp=0;
ysp=0;
grav = 0.1;
dir=1;

//player relative direction
playerDirection = -1;

//Frame counters and their max/default values
immuneFrameMax = 30;
immuneFrames = 0;

poisonCooldownMaxFrames = 36;
poisonCooldownFrame = 0;

freezeFrames = 0;


enum EnemyState {
	DEFAULT,
	PATROL,
	ALERT,
	DAMAGED,
	STUNNED
}


function stateTransition(_state)
{
	if _state == EnemyState.DAMAGED {
		freezeFrames = 20;
	}
	
	if _state == EnemyState.STUNNED
	{
		xsp = -2*playerDirection;
		ysp = -2;
		onGround = false;
	}
	state = _state;
	return state;
}



