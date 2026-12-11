if random(11)<0.01
{
	instance_create_layer(x, random_range(58, 100), "instances", oPoisonbutterfly)
}
if global.choice="heal" and prev_choice!="heal"
{
	repeat(5)
	{
		instance_create_layer(random_range(0, 304), random_range(48, 112), "instances", oLifeseed)
	}
}
prev_choice=global.choice