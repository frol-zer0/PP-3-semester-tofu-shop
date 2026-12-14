function show_choice(_question, _options) {
    var _ui = instance_find(obj_choice_ui, 0);
    if (_ui == noone) return false;
    _ui.question        = _question;
    _ui.choice_options  = _options;
    _ui.selected_choice = 0;
    _ui.is_open         = true;
    global.choice_result = -1;
    return true;
}