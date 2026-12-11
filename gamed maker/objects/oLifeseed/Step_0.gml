if (place_meeting(x, y, oPlayer) and global.player_state="hit") or 
(place_meeting(x, y, oPlayersprite) and global.player_state="hit2") and global.choice="heal"
{
	global.phealth+=10
	if global.phealth>100 global.phealth=100
	instance_destroy()
}