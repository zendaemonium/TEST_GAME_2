//STATE
state = EnemyState.DEFAULT

//CORE STATS
hp=100;
damageTaken = 100;

#macro knockback_enemy_default 3 //constant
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
		freezeFrames = 5; //freeze frames on enemy when being hit
	}
	
	if _state == EnemyState.STUNNED
	{
		var _knockbackMultiplier = 1;
		if knockbackTaken != -1
		{
			_knockbackMultiplier = knockbackTaken;
		}
		
		xsp = knockback_enemy_default * -playerDirection * _knockbackMultiplier
		ysp = -1.5 * _knockbackMultiplier;
	}
	state = _state;
	return state;
}

stateTransition = stateTransitionDefault;
