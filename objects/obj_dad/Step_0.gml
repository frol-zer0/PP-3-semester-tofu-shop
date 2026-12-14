if (state == "leave") {
    var _spd = 1.5;
    if (x != exit_x) x += sign(exit_x - x) * _spd;
    if (abs(x - exit_x) <= _spd) { instance_destroy(); exit; }
    sprite_index = asset_get_index("spr_dad_" + ((exit_x > x) ? "right" : "left"));
}