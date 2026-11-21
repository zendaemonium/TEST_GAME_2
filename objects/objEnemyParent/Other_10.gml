/// @description take damage


if immuneFrames == 0
{
	stateTransition(EnemyState.DAMAGED)
	hp -= damageTaken
	immuneFrames = immuneFrameMax
	if hp <= 0 
	{
		 instance_destroy() //die instantly, may want to replace later
	}
}

// stumble