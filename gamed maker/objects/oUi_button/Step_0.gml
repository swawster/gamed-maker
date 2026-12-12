if sprite_index=sFight_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("attack")
		global.choice="attack"
	}
	if global.turn=1 and y<distance_fallen
	{
		y+=2
	}
	if global.turn=0 and y>-32
	{
		y-=2
	}
}
if sprite_index=sFlee_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("flee")
		global.choice="flee"
	}
		if global.turn=1 and y<distance_fallen
	{
		y+=2
	}
	if global.turn=0 and y>-32
	{
		y-=2
	}
}
if sprite_index=sGambling_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("gamble")
		global.choice="gamble"
	}
		if global.turn=1 and y<distance_fallen
	{
		y+=2
	}
	if global.turn=0 and y>-32
	{
		y-=2
	}
}
if sprite_index=sHeal_button
{
	if place_meeting(x, y, oPlayer)
	{
		show_debug_message("Heal")
		global.choice="heal"
	}
		if global.turn=1 and y<distance_fallen
	{
		y+=2
	}
	if global.turn=0 and y>-32
	{
		y-=2
	}
}
if purpose="centre"
{
	x=global.px
	y=global.py
	purpose=""
}