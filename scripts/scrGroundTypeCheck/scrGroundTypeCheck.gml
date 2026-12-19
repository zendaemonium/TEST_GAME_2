/// @function   scrGroundTypeCheck()
/// @description Allows player to check what sort of ground they're standing on and set xspMultiplier and jumpMultiplier
function scrGroundTypeCheck(){
    
    var _list = ds_list_create();
    var _ground = bbox_bottom + 1
    var _numInstances = instance_place_list(x, y+1, objGroundType, _list, false);
    
    if (_numInstances > 0)
    {
        for (var i = 0; i < _numInstances; ++i)
        {
    		//for each ground
    		var _this = _list[| i];
    		if _this.object_index == objGluttonySludge
    		{
    			xspMultiplier = 0.5	
    			jumpHeightMultiplier = 0.5
            }
            else if _this.object_index == objGroundTypeIce
            {
                fric = friction_player_default * friction_ice_multiplier;
                accInput = acceleration_x_player_default * friction_ice_multiplier;
            }
        }
    }
    else
    {
        //ground is normal
    	xspMultiplier = 1;
    	jumpHeightMultiplier = 1;
        fric = friction_player_default;
        accInput = acceleration_x_player_default;
    }

}