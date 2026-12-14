if random(75-((global.scrllspd*5)/2))<=0.1
{instance_create_layer(x, random_range(58, 100), "instances", oPoisonbutterfly)}
if random(75-((global.scrllspd*5)/2))<=0.1
{instance_create_layer(x, random_range(58, 100), "instances", oMoth)}

if global.choice="heal" and prev_choice!="heal"
{
	repeat(5)
	{
		instance_create_layer(random_range(0, 304), random_range(48, 112), "instances", oLifeseed)
	}
}
prev_choice=global.choice
if global.choice="gamble" and global.gamblespawned=0 {instance_create_layer(320/2, 180/2, "instances", oSlots)
	global.gamblespawned=1}


show_debug_message(global.gamblespawned)
if prev_turn=0
{}
prev_turn=global.turn