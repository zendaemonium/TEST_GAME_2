//CONSTANTS, these can NOT be changed in code once declared!
//Change here as necessary to adjust physics
#macro acceleration_x_player_default 2
#macro friction_player_default 1
#macro gravity_player_default 0.2
#macro max_x_speed_player_default 6
#macro jump_speed_player_default -7
#macro stun_duration_player_default 60
#macro parry_duration_dayan_default 10
#macro friction_ice_multiplier 0.1 
#macro tam_slam_speed 10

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

#region VARIABLES =====================================================================

onGround=true;
dir=1;

//Physics and movement 
xsp=0;
ysp=0;
xacc = 0;
yacc = 0;
accInput = acceleration_x_player_default; //acceleration speed, max speed currently reached in 3 frames 
fric = friction_player_default; //friction
grav = gravity_player_default; //gravity

//default speeds
maxspeed=  max_x_speed_player_default;
jumpspeed=-7;


//ground type multipliers
jumpHeightMultiplier = 1; //effected by ground type
additionalXSpeed = 0; //effected by ground type (conveyor belts)
xspMultiplier = 1; //effected by ground type 

//States and statuses
state=PlayerState.STATEFREE;
inControl=true;

//durations (these should not change much)
stunDuration= stun_duration_player_default;
parryDuration = parry_duration_dayan_default;

stateFrames = 0;//Reset by stateTransition(), incremented by step event.

//attack frames
framesSinceLastAttack = 0;
framesSinceFirstAttack = 0;

//combo
comboLengthCurrent = 0;
comboLengthMax = 1;
comboCooldown = 60;

//collision mask is based on starting sprite
defaultMask = mask_index;

//grace instance (fall respawn)
currentGrace=noone;

//collidables
collisionMapID = layer_tilemap_get_id(layer_get_id("Terrain"))
collidables = [objSolid, collisionMapID]
#endregion

#region COMPONENTS (other objects we create to help player) ===========================

myAimingReticle = instance_create_layer(0,0,layer,objAimingReticle);
myHitbox = instance_create_layer(0, 0,layer, objHitboxMelee);

#endregion

characterTransition(); //transition to correct character upon spawn

#region FUNCTIONS =====================================================================

/// @function		stateTransition(_stateTo)
/// @description	this function is used to transition to a new state :D
/// @param {Enum.PlayerState}	_stateTo The state to transition to
function stateTransition(_stateTo)
{
	var _stateFrom = state; //previous state
    
     //if same state, exit function
	if _stateFrom == _stateTo {
        return false;
    }
    
	//stateTo specific transitions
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
        
        case PlayerState.STATESELECT:
            xacc = 0;
    		xsp=0;
        break;
    
        case PlayerState.STATELEAVE:
            dir = sign(objLevelEndPathfindLocation.x - x);
            image_xscale = dir;
        break;    
    
        case PlayerState.STATETAMSLAM:
            xsp = 0;
            ysp = tam_slam_speed;
            xacc = 0;
            yacc = grav;
        break;    
    
	}
	
	
	//switch state variable to new state
	state=_stateTo;
	return true;
}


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
#endregion