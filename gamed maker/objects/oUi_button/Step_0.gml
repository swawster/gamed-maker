if sprite_index=sExplode_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("explode")
	}
	x = instCentre.x-lengthdir_x(60,rotate);
	y = instCentre.y-lengthdir_y(60,rotate);
	rotate += 4; 
}
if sprite_index=sFight_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("attack")
	}
	x = instCentre.x+lengthdir_x(60,rotate);
	y = instCentre.y+lengthdir_y(60,rotate);
	rotate += 4; 
}
if sprite_index=sFlee_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("flee")
	}
	x = instCentre.x+lengthdir_x(60,rotate);
	y = instCentre.y+lengthdir_y(60,rotate);
	rotate += 4; 
}
if sprite_index=sGambling_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("gamble")
	}
	x = instCentre.x+lengthdir_x(60,rotate);
	y = instCentre.y+lengthdir_y(60,rotate);
	rotate += 4; 
}
if sprite_index=sHeal_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("Heal")
	}
	x = instCentre.x+lengthdir_x(60,rotate);
	y = instCentre.y+lengthdir_y(60,rotate);
	rotate += 4; 
}
if purpose="centre"
{
	x=global.px
	y=global.py
	purpose=""
}