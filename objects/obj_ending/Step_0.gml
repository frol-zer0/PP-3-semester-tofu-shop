var _cx = display_get_gui_width() / 2;
var _cy = display_get_gui_height() / 2;

if (mouse_check_button_pressed(mb_left) &&
    ui_hit(_cx - 170, _cy + 120, _cx + 170, _cy + 172))
{
    room_goto(rm_menu);
}