if random(1)<0.01
{
	instance_create_layer(x, y, "instances", oSpike)
}
if random(10)<0.01
{
	instance_create_layer(x, random_range(48, 90), "instances", oPoisonbutterfly)
}