if (!is_visible) { was_visible = false; exit; }
if (!was_visible) { was_visible = true; exit; }   // глотаем кадр открытия

if (keyboard_check_pressed(ord("E")) ||
    keyboard_check_pressed(vk_space) ||
    keyboard_check_pressed(vk_enter))
{
    if (line_i < array_length(lines) - 1) {
        line_i += 1;
        text = lines[line_i];
    } else {
        // --- закрытие ---
        is_visible  = false;
        was_visible = false;
        lines       = [];
        line_i      = 0;
        text        = "";
        global.dialogue_open  = false;
        global.dialogue_block = 2;   

        var _cb = callback;
        callback = undefined;
        if (_cb != undefined) _cb();    
    }
}