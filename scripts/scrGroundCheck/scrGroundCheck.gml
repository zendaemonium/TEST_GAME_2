/// @description This scrips allows its holder to check what sort of ground they're standing on.

function scrGroundCheck(){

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
        
		
    }
}
else
{
	xspMultiplier = 1	
	jumpHeightMultiplier = 1
}

}