//STATE
state = EnemyState.DEFAULT

//CORE STATS
hp=100;
damageTaken = 100;
knockbackTaken = -1; //this number leads to the "default" knockback value, see below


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


function stateTransitionDefault(_state)
{
	if _state == EnemyState.DAMAGED {
		freezeFrames = 20; //freeze frames on enemy when being hit
	}
	
	if _state == EnemyState.STUNNED
	{
		if knockbackTaken == -1
		// how extreme the knockback is
		{
			xsp = -3*playerDirection;
			ysp = -1.5;
		}
		else
		{
			xsp = -knockbackTaken*playerDirection;
			ysp = -knockbackTaken;
		}
		onGround = false;
	}
	state = _state;
	return state;
}

stateTransition = stateTransitionDefault;
