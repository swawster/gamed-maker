x-=2*global.scrllspd
if random(2)<0.01
{
	sprite_index=sPoison_attack
	audio_play_sound(poison_charge, 1, false)
	alarm_set(3, 50)
}
if (place_meeting(x, y, oPlayer) and global.player_state="hit") or 
(place_meeting(x, y, oPlayersprite) and global.player_state="hit2") and global.choice!="heal"
{
	if global.pscale>1
	{ehealth-=5}
	else ehealth-=1
	image_alpha=0.5
	alarm_set(2, 20)
	show_debug_message(global.scrllspd)
}

if ehealth=0
{
	instance_destroy()
	audio_play_sound(hurt8, 4, false)
	global.scrllspd+=0.1
}