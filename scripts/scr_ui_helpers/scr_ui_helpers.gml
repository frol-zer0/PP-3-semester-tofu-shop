function ui_hit(_x1, _y1, _x2, _y2)
{
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    return (_mx >= _x1 && _mx <= _x2 &&
            _my >= _y1 && _my <= _y2);
}

function ui_button(_x1, _y1, _x2, _y2, _label)
{
    if (ui_hit(_x1, _y1, _x2, _y2))
        draw_set_color(make_color_rgb(108, 75, 135));
    else
        draw_set_color(make_color_rgb(58, 52, 73));

    draw_rectangle(_x1, _y1, _x2, _y2, false);

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text((_x1 + _x2) / 2, (_y1 + _y2) / 2, _label);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}