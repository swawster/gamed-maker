if isbrowser = true and inputgot = 0
{
	if keyboard_check(vk_anykey)
	{
		audio_play_sound(marioland2, 10, true);
		inputgot = 1
	}
}