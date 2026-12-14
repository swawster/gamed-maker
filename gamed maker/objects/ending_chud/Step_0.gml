global.px=x
global.py=y
if alarmdone=1
{
	x+=64
	if place_meeting(x, y, ending_setup)
	{
		instance_create_depth(x, y, -10, oKaboom)
		hits+=1
		audio_play_sound(kaboom, 3, false)
	}
}
if hits=2
{global.castle_destroy=1}