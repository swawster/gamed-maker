if wheel<=1
{sprite_index=slotlose
	global.pscale=0.5
	show_debug_message("lose triggered")}//lose
if wheel>1
{sprite_index=slotwin
	global.pscale=2
	global.choice="attack"}//win
alarm_set(7, 60)