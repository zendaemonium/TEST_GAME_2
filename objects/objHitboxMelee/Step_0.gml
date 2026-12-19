if global.characterIndex == 0 // tamzi hitbox, reach 110
{
	
	if objPLAYER.dir == 1
	{
	scrSetBounds(objPLAYER.bbox_right, objPLAYER.bbox_top, objPLAYER.bbox_right+110, objPLAYER.bbox_bottom)
	}
	else
	{
	scrSetBounds(objPLAYER.bbox_left-110, objPLAYER.bbox_top, objPLAYER.bbox_left, objPLAYER.bbox_bottom)
	}

}
else if global.characterIndex == 1 //sekhet hitbox, reach 75
{
	
	if objPLAYER.dir == 1
	{
	scrSetBounds(objPLAYER.bbox_right, objPLAYER.bbox_top+20, objPLAYER.bbox_right+75, objPLAYER.bbox_bottom)
	}
	else
	{
	scrSetBounds(objPLAYER.bbox_left-75, objPLAYER.bbox_top+20, objPLAYER.bbox_left, objPLAYER.bbox_bottom)
	}
	
}
else if global.characterIndex == 2 //dayan hitbox, reach 90
{
	
	if objPLAYER.dir == 1
	{
	scrSetBounds(objPLAYER.bbox_right, objPLAYER.bbox_top+10, objPLAYER.bbox_right+90, objPLAYER.bbox_bottom)
	}
	else
	{
	scrSetBounds(objPLAYER.bbox_left-90, objPLAYER.bbox_top+10, objPLAYER.bbox_left, objPLAYER.bbox_bottom)
	}
	
}
else if global.characterIndex == 3 //mallaidh hitbox, reach 50
{
	
	if objPLAYER.dir == 1
	{
	scrSetBounds(objPLAYER.bbox_right, objPLAYER.bbox_top+40, objPLAYER.bbox_right+50, objPLAYER.bbox_bottom)
	}
	else
	{
	scrSetBounds(objPLAYER.bbox_left-50, objPLAYER.bbox_top+40, objPLAYER.bbox_left, objPLAYER.bbox_bottom)
	}
	
}
		
if active 
{
	activeFrames-=1;
	if activeFrames == 0
	{
		active= false;
	}
}

visible = active;

if not active
{
	imageIndex=0
}
else
{
	imageIndex += 0.2	
}

imageIndex = clamp(imageIndex,0,2)