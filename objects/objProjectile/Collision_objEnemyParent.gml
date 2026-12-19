if isEnemy == false 
{
	with other
	{
		damageTaken = 50;
		knockbackTaken = 0;
		event_perform(ev_other, ev_user0);
	}
	instance_destroy();
}