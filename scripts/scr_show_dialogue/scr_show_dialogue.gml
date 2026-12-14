function show_dialogue(_lines, _on_done = undefined) {
    with (obj_dialogue) {
        is_visible  = true;
        was_visible = false;
        lines       = _lines;
        line_i      = 0;
        text        = _lines[0];
        callback    = _on_done;
    }
    global.dialogue_open   = true;
    global.dialogue_block  = 2;      // см. ниже — чтобы E не переоткрыл окно
}