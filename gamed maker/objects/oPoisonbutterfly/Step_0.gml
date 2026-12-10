x-=2*global.scrllspd
if random(2)<0.01
{
	instance_create_layer(x, y, "instances", oAcid_spit)
}
if place_meeting(x, y, oPlayer) and global.player_state="hit"
{
	ehealth-=1
	image_alpha=0.5
	alarm_set(2, 20)
}

if ehealth=0
{
	instance_destroy()
}