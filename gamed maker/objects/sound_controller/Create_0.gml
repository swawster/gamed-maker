if os_browser = browser_not_a_browser
{
	audio_stop_all();
	audio_play_sound(ever_higher, 10, true, +0.05);
	isbrowser = false;
	inputgot = 0;
}
else
{
	isbrowser = true;
	inputgot = 0;
}