if (!is_open) exit;

var _s = instance_find(obj_settings_ui, 0);
if (_s != noone && _s.is_open) exit;

var _count = array_length(choice_options);
if (_count == 0) exit;

// --- клавиатура ---
if (keyboard_check_pressed(vk_down)) selected_choice = (selected_choice + 1) mod _count;
if (keyboard_check_pressed(vk_up))   selected_choice = (selected_choice - 1 + _count) mod _count;

if (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter)) {
    global.choice_result = selected_choice;
    is_open = false;
    exit;
}

// --- мышь ---
if (mouse_check_button_pressed(mb_left)) {
    var _cx  = display_get_gui_width() / 2;
    var _top = display_get_gui_height() / 2 - 100;
    for (var i = 0; i < _count; i++) {
        var _y1 = _top + 85 + i * 60;
        if (ui_hit(_cx - 230, _y1, _cx + 230, _y1 + 48)) {
            global.choice_result = i;
            is_open = false;
            break;
        }
    }
}