if (!is_open) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _cx = _gw / 2;
var _top = _gh / 2 - 100;

var _count = array_length(choice_options);

draw_set_color(c_black);
draw_set_alpha(0.65);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(1);

draw_set_color(make_color_rgb(34, 31, 46));

draw_rectangle(
    _cx - 270,
    _top - 45,
    _cx + 270,
    _top + 85 + _count * 60,
    false
);

draw_set_font(fnt_ui);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(_cx, _top + 20, question);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

for (var i = 0; i < _count; i++) {
    var _y1 = _top + 85 + i * 60;
    if (i == selected_choice)
        draw_set_color(make_color_rgb(108, 75, 135));
    else
        draw_set_color(make_color_rgb(58, 52, 73));
    draw_rectangle(_cx - 230, _y1, _cx + 230, _y1 + 48, false);

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_cx, _y1 + 24, choice_options[i]);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
