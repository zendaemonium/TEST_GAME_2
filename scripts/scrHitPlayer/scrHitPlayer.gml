///@description This function defines set player state to PlayerState.STATEHURT, and defines how much damage and knockback they take.
///@param damage How much damage is subtracted from global.hp. Default = 1
///@param knockback How much knockback the player takes. default = 1
function scrHitPlayer(_damage = 1, _knockback = 1){
    stateTransition(PlayerState.STATEHURT);
	
	var _enemyDirection = sign(other.x-x);
	xsp=-5*_enemyDirection*_knockback;
	ysp=-4*_knockback;
	
	global.hp -= _damage;
}