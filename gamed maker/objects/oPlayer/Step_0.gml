if ysp < 5//gravity
{
	ysp += 0.1
}

//wraps the player around the screen
move_wrap(true, true, 14)

//both this and the next if slow down the player
if xsp > 0
{
	xsp-=dacc
}
if xsp < 0
{
	xsp+=dacc
}

//moves player left, checking for top speed
if keyboard_check(vk_left) and xsp > -topsp
{
	xsp -= acc
}

//moves player right, checking for top speed
if keyboard_check(vk_right) and xsp < +topsp
{
	xsp += acc
}

//checks for collision and cuts vertical momentum
if place_meeting(x, y+1, oSolid)
{
	ysp = 0
	
	//allows player to jump
	if keyboard_check(vk_up)
	{
		ysp = -2.5
	}
}

//also cuts momentum, but this time on ceilings
if place_meeting(x, y-1, oSolid)
{
	y-=2
	show_debug_message(ysp)
}

//applys all of the changes to the player's position
move_and_collide(xsp, ysp, oSolid)

//death
if ((place_meeting(x, y, oSpike)) or (place_meeting(x, y, oAcid_spit) or (place_meeting(x, y, oMoth)) 
and global.player_state="") or keyboard_check(vk_lcontrol)) and global.invin=0
{
	global.scrllspd-=0.01
	global.phealth-=10
	global.invin=1
	alarm_set(0, 100)
	image_alpha=0.5
	audio_play_sound(hurt1, 1, false)
}

if global.choice="attack" and (keyboard_check(ord("Z")))
{
	sprite_index=sChudlife_attack
	instance_create_layer(x, y, "Instances", oAttack_hitbox)
}

if sprite_index=sChudlife_attack and image_index<1 and place_meeting(x ,y, oPoisonbutterfly)
{
	show_debug_message("hit")
	global.player_state="hit"
}
else if global.player_state="hit"
{
	global.player_state=""
}

if global.choice="heal" and (keyboard_check(ord("Z")))
{
	sprite_index=sChudlife_attack
}

if sprite_index=sChudlife_attack and image_index<1 and place_meeting(x ,y, oLifeseed)
{
	show_debug_message("hit")
	global.player_state="hit"
}
else if global.player_state="hit"
{
	global.player_state=""
}

image_xscale=global.pscale
image_yscale=global.pscale
depth=-3
global.topsp=3*global.pscale

global.px=x
global.py=y

if global.scrllspd>11.5
{room_goto_next()}