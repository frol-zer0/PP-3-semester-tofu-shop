var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _cx = _gw / 2;
var _cy = _gh / 2;

draw_set_color(make_color_rgb(22, 20, 31));
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_font(fnt_ui);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_cx, _cy - 125, global.ending_title);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text_ext(_cx - 240, _cy - 55, global.ending_text, 28, 480);
ui_button(_cx - 170, _cy + 120, _cx + 170, _cy + 172, "В ГЛАВНОЕ МЕНЮ");