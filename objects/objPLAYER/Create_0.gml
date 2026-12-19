onGround=true
xsp=0;
ysp=0;
inControl=true;
stunDuration=60;
dir=1;
maxspeed=6;
jumpspeed=-7;
grav=0.2;
currentGrace=noone;
additionalXSpeed = 0;
xspMultiplier = 1;
jumpHeightMultiplier = 1;
framesSinceLastAttack = 0;
framesSinceFirstAttack = 0;
comboLengthCurrent = 0;
comboLengthMax = 1;
comboCooldown = 60;
stateFrames = 0;
parryDuration = 10;

defaultMask = mask_index;

//Player states
enum PlayerState
{
	STATEFREE,
	STATEATTACK,
	STATEHURT,
	STATEDEATH,
	STATECUTSCENE,
	STATECLIMB,
	STATEDANCE,
	STATELEAVE,
	STATESELECT,
	STATETAMSLAM,
	STATEAIM,
	STATEPARRY,

}

instance_create_layer(0,0,layer,objAimingReticle)

state=PlayerState.STATEFREE;
instance_create_layer(0, 0,layer, objHitboxMelee);

collisionMapID = layer_tilemap_get_id(layer_get_id("Terrain"))
collidables = [objSolid, collisionMapID]

/// @function		stateTransition(_stateTo)
/// @description	this function is used to transition to a new state :D
/// @param {Enum.PlayerState}	_stateTo The integer index state to transition to
function stateTransition(_stateTo)
{
	var _stateFrom = state; //previous state
	
	//state specific variable changes
	switch(_stateTo){
		case PlayerState.STATEFREE:
			inControl=true
		break;
		
		case PlayerState.STATEHURT:
			xsp=0;
			ysp=0;
			inControl=false;
			stunDuration=30;
		break;	
	}
	
	stateFrames = 0
	
	//switch state variable to new state
	state=_stateTo;
	return	1;
}

characterTransition(); //transition to correct character upon spawn

attackPressed = function()
{
	
	var _canAttack = scrPlayerAttack()
	
	// NOW WE ARE ATTACKING!!
	if _canAttack == true
	{
		framesSinceLastAttack = 0;
		if comboLengthCurrent == 0
		{
			framesSinceFirstAttack = 0;
		}
		comboLengthCurrent +=1;
		with (objHitboxMelee)
		{
			active = true;
			activeFrames = ATTACKDURATION;
		}	
	}

}