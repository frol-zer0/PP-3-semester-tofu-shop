if (!is_open) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _cx = _gw / 2;
var _cy = _gh / 2;
var _left = _cx - 270;
var _top = _cy - 205;

draw_set_color(c_black);
draw_set_alpha(0.65);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(1);

draw_set_color(make_color_rgb(34, 31, 46));
draw_rectangle(_left, _top, _left + 540, _top + 410, false);

draw_set_font(fnt_ui);
draw_set_color(c_white);
draw_text(_left + 25, _top + 20, "ИНВЕНТАРЬ");
draw_text(_left + 25, _top + 55, "Нажми I, чтобы закрыть");

var _count = array_length(global.inventory);
if (_count == 0)
{
    draw_text(_left + 25, _top + 100, "Пока пусто...");
}
else
{
    for (var i = scroll; i < min(_count, scroll + 8); i++)
    {
        var _item_y = _top + 105 + (i - scroll) * 31;
        draw_text(_left + 25, _item_y, "- " + string(global.inventory[i]));
    }
    if (_count > 8)
        draw_text(_left + 25, _top + 365, "Вверх/вниз - прокрутка");
}