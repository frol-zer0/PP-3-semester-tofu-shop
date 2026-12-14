var _s = instance_find(obj_settings_ui, 0);
if (_s != noone && _s.is_open) exit;

var _d = instance_find(obj_dialogue, 0);
if (_d != noone && _d.is_visible) exit;

if (keyboard_check_pressed(ord("F"))) is_open = !is_open;
if (!is_open) exit;

// п.41–43: "Посмотреть в карман"
if (quest_active("check_pocket")) {
    add_item("ЗАГАДОЧНЫЙ КЛЮЧ");
    quest_done("check_pocket");
    quest_add("go_backyard", "Сходить на задний двор");
    global.pointer_target = instance_find(obj_back_door, 0);
}

var _max = max(0, array_length(global.inventory) - 8);
if (keyboard_check_pressed(vk_down)) scroll = min(_max, scroll + 1);
if (keyboard_check_pressed(vk_up))   scroll = max(0, scroll - 1);
scroll = clamp(scroll, 0, _max);