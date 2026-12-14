switch (state) {

case "walk_in":
    if (exit_point != noone) {
		sprite_index = spr_client_right_walking
        move_towards_point(wait_point.x, wait_point.y, spd);
		
	if (point_distance(x, y, wait_point.x, wait_point.y) < 4) {
        speed = 0;
		sprite_index = spr_client_right
        x = wait_point.x;
        y = wait_point.y;
        state = "wait";
        quest_add("take_order", "Принять заказ");
        global.pointer_target = id;
        break;
    }
}
case "wait":
    var _p = instance_find(obj_player, 0);
    if (_p != noone)
        face = dir_to_face(point_direction(x, y, _p.x, _p.y));
    break;

case "walk_out":
    if (wp_i >= array_length(route)) { instance_destroy(); exit; }
    var _w2   = route[array_length(route) - 1 - wp_i];
    var _d2   = point_distance(x, y, _w2[0], _w2[1]);
    if (_d2 <= 2) { wp_i += 1; break; }
    var _dir2 = point_direction(x, y, _w2[0], _w2[1]);
    x += lengthdir_x(min(spd, _d2), _dir2);
    y += lengthdir_y(min(spd, _d2), _dir2);
    face = dir_to_face(_dir2);
    break;
}

if (is_special) prefix = "spr_client_special_";
sprite_index = asset_get_index(prefix + face);



