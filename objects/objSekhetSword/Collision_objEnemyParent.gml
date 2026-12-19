// FIXME placeholder, implement contact w ground and AOE effect 
	if other.freezeFrames == 0
	{
		startRicochet()
	}
with other
	{
		damageTaken = 50;
		knockbackTaken = 0;
		event_perform(ev_other, ev_user0);
	}