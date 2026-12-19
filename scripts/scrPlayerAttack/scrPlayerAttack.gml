function scrPlayerAttack(){

	var _attackValid = true;
	if objHitboxMelee.active == true
	{		
		_attackValid = false
	}	
	if comboLengthCurrent > comboLengthMax
	{
		_attackValid = false
	}

	if global.characterIndex == 0 and (comboLengthCurrent =1 and framesSinceLastAttack >30) 
	{
		_attackValid = true
	}
	
	if global.characterIndex == 1
	{
			var _num = instance_number(objSekhetSword);
	    if _num > 1
	    {
	        return false;
		}
	}
	
return _attackValid

}