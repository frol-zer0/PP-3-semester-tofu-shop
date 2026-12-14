event_inherited();
interact_range = 40;
is_special     = false;
state          = "walk_in";
wp_i           = 0;
spd            = 4;
face           = "up";
order_taken    = false;
served         = false;
prefix         = "spr_client_";
route          = [];
wait_point = instance_find(obj_marker_counter, 0);
exit_point = instance_find(obj_marker_entrance, 0);

var _e = instance_find(obj_marker_entrance, 0);
var _c = instance_find(obj_marker_counter, 0);
if (is_special) prefix = "spr_client_special_";
var _name = prefix + face;
var _idx  = asset_get_index(_name);
if (_idx == -1) show_debug_message("BAD SPRITE: name='" + _name + "' prefix='" + string(prefix) + "' face='" + string(face) + "'");
sprite_index = _idx;

