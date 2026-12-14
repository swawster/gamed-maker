if place_meeting(x, y, ending_player)
{instance_create_depth(x, y, -10, oKaboom)
	audio_play_sound(kaboom, 3, false)}
if global.castle_destroy=1
{instance_destroy()}