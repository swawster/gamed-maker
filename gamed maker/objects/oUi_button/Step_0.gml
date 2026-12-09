if sprite_index=sExplode_button and place_meeting(x, y, oPlayer)
{
	show_debug_message("explode")
}
if sprite_index=sFight_button and place_meeting(x, y, oPlayer)
{
	show_debug_message("attack")
}
if sprite_index=sFlee_button and place_meeting(x, y, oPlayer)
{
	show_debug_message("flee")
}
if sprite_index=sGambling_button and place_meeting(x, y, oPlayer)
{
	show_debug_message("gamble")
}
if sprite_index=sHeal_button and place_meeting(x, y, oPlayer)
{
	show_debug_message("Heal")
}
if purpose="centre"
{
	x=global.px
	y=global.py
	purpose=""
}