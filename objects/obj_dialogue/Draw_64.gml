if (!is_visible) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _left = 35;
var _top = _gh - 200;
var _right = _gw - 35;
var _bottom = _gh - 25;

draw_set_color(make_color_rgb(29, 26, 41));
draw_set_alpha(0.96);
draw_rectangle(_left, _top, _right, _bottom, false);
draw_set_alpha(1);

draw_set_font(fnt_ui);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(_left + 24, _top + 20, text, 28, _right - _left - 48);
draw_text(_left + 24, _bottom - 34, "E / Enter / Пробел - продолжить");