if random(150-(global.scrllspd*10))<=0.05
{instance_create_layer(x, random_range(58, 100), "instances", oPoisonbutterfly)}
if random(150-(global.scrllspd*10))<=0.05
{instance_create_layer(x, random_range(58, 100), "instances", oMoth)}

if global.choice="heal" and prev_choice!="heal"
{
	repeat(5)
	{
		instance_create_layer(random_range(0, 304), random_range(48, 112), "instances", oLifeseed)
	}
}
prev_choice=global.choice
if global.choice="gamble" and gamblespawned=0 {instance_create_layer(320/2, 180/2, "instances", oSlots)
	gamblespawned=1}
if (global.turn=1 and global.choice="gamble" and gamblespawned=0)
{gamblespawned=0 global.choice="" show_debug_message("changed")}
show_debug_message(random(150-global.scrllspd))