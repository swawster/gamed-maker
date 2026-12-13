x=global.px
y=(global.py)-(4*global.pscale)
depth=-4
if global.invin=1
{
	image_alpha=0.5
}
else
{
	image_alpha=1
}
if (global.choice="attack" or global.choice="heal") and keyboard_check(vk_up)
{
	sprite_index=sPlayer_attack
	if place_meeting(x, y, oPoisonbutterfly)
	{
		global.player_state="hit2"
		show_debug_message("hit2")
	}
	else if global.player_state="hit2" global.player_state=""
}
else sprite_index=sPlayer

image_speed=global.scrllspd

image_xscale=global.pscale
image_yscale=global.pscale
