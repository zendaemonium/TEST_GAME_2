mask_index = defaultMask; //only use starting collision box, disregrd current sprite

#region PRE-STATE ======================================================================================================
//make a grace on spawn, if not touching one
//can delete this later?
if currentGrace == noone {
    if place_meeting(x,y,objGrace) == false
    {
       with instance_create_layer(x,y,layer,objGrace){
           y -= (bbox_bottom-y)
       }
    }
}

//check ground type
if onGround
{
	scrGroundTypeCheck();
}


//when falling off of reality
if bbox_top > room_height {
	//TODO: wait a second here, possibly using onscreen script?
	x = currentGrace.x;
	y = currentGrace.bbox_bottom;
	xsp=0;
	ysp=0;
    xacc = 0;
    yacc = 0;
	global.hp-=1;
    stateTransition(PlayerState.STATEFREE);
}
	

//ITERATE COUNTERS
stateFrames++;
if comboLengthCurrent > 0 {
    framesSinceLastAttack += 1
    framesSinceFirstAttack += 1
}

//reset combo if frames > combo length
if framesSinceFirstAttack > comboCooldown
{
	comboLengthCurrent = 0	
}

//set max player speed
var _maxSpeed = maxspeed*xspMultiplier;

#endregion PRE-STATE  ==================================================================================================

#region STATE MACHINE (PLAYER) =========================================================================================
switch(state){
	case PlayerState.STATEFREE:
        #region MOVEMENT ============================================================================
        
        var _xInput = keyboard_check(vk_right) - keyboard_check(vk_left); //equal to input direction, or 0
        if _xInput != 0 
        { 
            xacc = _xInput * accInput;
            //if xacc would go over max speed, set xsp to maxspeed and xacc to 0
            if abs(xsp + xacc) > _maxSpeed {
                if abs(xsp) < _maxSpeed 
                {
                    xsp = _maxSpeed * sign(xsp);
                }
                xacc = 0;
            }
        }
        
        //FRICTION (apply if no input or over max speed)
		if _xInput == 0 or xsp > _maxSpeed
        {
            //set xsp to 0 if slow enough, else apply friction in opposite directon
            if abs(xsp) < fric 
            {
                xsp = 0;
                xacc = 0;
            }
            else
            {
                xacc = -sign(xsp)*fric;
            }
        }
        
        //GRAVITY (apply if not on ground)
        if onGround == false {
            yacc = grav;
        }else {
            yacc = 0;
        }
        
		//move player and store if they are on the ground
        //acceleration is applied
		onGround = scrMovePlayer();
        if onGround {
            ysp = 0;
            yacc = 0;
        }
        
        //point in xsp direction
        if xsp != 0 {
        	dir=sign(xsp);
        	image_xscale = dir;
        }
        
		#endregion END MOVEMENT =====================================================================
        
        #region INPUTS (jump, attack, special) ======================================================
	
		if onGround and keyboard_check(vk_up) 	//if on the ground, player can jump
		{
			ysp=jumpspeed*jumpHeightMultiplier;
		} 
		
        //only allow attack OR special (if-else) (attack prioritized)
		if keyboard_check_pressed(ord("Z")) // attack!
		{
			attackPressed()
		} 
        else if keyboard_check_pressed(ord("C")) // special!
		{
			scrPlayerSpecial();
		}
		#endregion END INPUTS ======================================================================
        
        #region ANIMATION ===========================================================================
		//TODO: set sprites to be used for free movement
		if abs(xsp)>0
		{
   		//sprite_index = walkingSprite
		}
		else if xsp==0
		{
		//sprite_index = idleSprite
		}
        #endregion END ANIMATION ===================================================================
	break;
	
	
	case PlayerState.STATEHURT:
		
		//move player and store if they are on the ground
		onGround = scrMovePlayer(true);
	
        //switch state if stun > stunduration or if on ground
		if stateFrames > stunDuration or onGround == true
        {
			stateTransition(PlayerState.STATEFREE);
		}
	break;
	
	
	case PlayerState.STATELEAVE:
	  
		xacc = dir * acceleration_x_player_default;
        if abs(xsp+xacc) > _maxSpeed {
           xsp =  dir * _maxSpeed;
        }
        
		onGround = scrMovePlayer(true);
        
		if distance_to_object(objLevelEndPathfindLocation) < 20
		{
			room_goto_next();
		}
		
	break;
	
	
	case PlayerState.STATESELECT:
        xsp = 0;
        xacc = 0;
		scrMovePlayer(true);
	break;
	
	case PlayerState.STATETAMSLAM:
       // ysp = tam_slam_speed;
        xsp = 0;
		onGround = scrMovePlayer();
        
		if onGround //if on ground, make projectiles and go back to free state
		{
			var _crookX = x + dir*40;
			instance_create_layer(_crookX, y, layer, objTamziShockwave);
			with instance_create_layer(_crookX, y, layer, objTamziShockwave)
			{
				dir = -1;
				xsp = STARTSPEED * dir;
				image_xscale = -1
			}
			stateTransition(PlayerState.STATEFREE);
		}
	break;
	
	case PlayerState.STATEAIM:
		 //FRICTION 
        if abs(xsp) < fric 
        {
            xsp = 0;
            xacc = 0;
        }
        else
        {
            xacc = -sign(xsp)*(fric/3); //low air resistance? TODO: do we want this?
        }
        
        //GRAVITY
        if !onGround 
        {
            yacc = grav/2; //low gravity while aiming
        } else {
            yacc = 0;
        }
        
        onGround = scrMovePlayer()
		
		//launch projectile on release
		if keyboard_check_released(ord("C")){
			var _objIndex = noone;
			if global.characterIndex == 1 {
			    _objIndex = objSekhetSword;
			} else if global.characterIndex == 3{
			    _objIndex = objMallaidhBomb;
			}
			var _projectileX = x
			var _projectileY = objAimingReticle.yOffset + y;
			var _speed = 15;
			var _xSpeed = lengthdir_x(_speed, objAimingReticle.angle)
			var _ySpeed = lengthdir_y(_speed, objAimingReticle.angle)
			
            //create projectile
			with instance_create_layer(_projectileX, _projectileY,layer,_objIndex)
			{
				xsp = _xSpeed;
				ysp = _ySpeed;
			}
			stateTransition(PlayerState.STATEFREE);
		}
	break;
	
	case PlayerState.STATEPARRY:
	if stateFrames > parryDuration
	{
		stateTransition(PlayerState.STATEFREE)
	}
	
	break;
	
}

#endregion END STATE MACHINE (PLAYER) =========================================================================================