function add_item(_item_name) {
    if (!variable_global_exists("inventory")) global.inventory = [];

    // защита от дублей: шкаф нельзя обыскать дважды
    for (var i = 0; i < array_length(global.inventory); i++)
        if (global.inventory[i] == _item_name) return false;

    array_push(global.inventory, _item_name);

    var _n = instance_find(obj_notification_ui, 0);
    if (_n != noone) {
        _n.notice_text   = "Получен предмет: " + string(_item_name);
        _n.notice_timer  = _n.notice_duration;
    }
    return true;
}

function inv_has(_item) {
    for (var i = 0; i < array_length(global.inventory); i++)
        if (global.inventory[i] == _item) return true;
    return false;
}