if global.clients_served < 3 {
	scenario_start();
	global.pointer_target = instance_find(obj_stairs, 0);
}