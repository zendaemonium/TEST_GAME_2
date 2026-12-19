if state == PlayerState.STATEPARRY
{
	with other
	{
		xsp = -xsp
		ysp = -ysp
		isEnemy = false
	}
}

else if other.isEnemy == true
{
	scrHitPlayer()
	instance_destroy(other)
}