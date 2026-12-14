if (place_meeting(x, y, oAttack_hitbox)) or 
(place_meeting(x, y, oPlayersprite) and y<96)
{ehealth-=5
	show_debug_message("kill")
	show_debug_message("kill")
	show_debug_message("kill")
	show_debug_message("kill")
	image_alpha=0.5
	alarm_set(4, 20)}

if ehealth=0
{
	instance_destroy()
	audio_play_sound(hurt9, 4, false)
	global.scrllspd+=0.1
}