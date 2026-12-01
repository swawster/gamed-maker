if isbrowser = true and inputgot = 0
{
	if keyboard_check(vk_anykey)
	{
		audio_play_sound(ever_higher, 10, true, +0.05);
		inputgot = 1
	}
}