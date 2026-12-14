// ================= СОСТОЯНИЕ =================
function game_state_init() {
    global.inventory      = [];
    global.quests         = [];
    global.quest_lookup   = {};
    global.held_item      = "";
    global.cook_step      = 0;
    global.dialogue_open  = false;
    global.pointer_target = noone;
    global.interact_target= noone;
    global.shop_open      = false;
    global.clients_served = 0;
    global.special_client = false;
    global.choice_result  = -1;
    global.spawn_x        = -1;
    global.spawn_y        = -1;
    global.tick           = 0;
    global.ending_title   = "КОНЕЦ ИСТОРИИ";
    global.ending_text    = "";
}

// ================= БЛОКИРОВКА ВВОДА =================
function ui_blocked() {
    var _s = instance_find(obj_settings_ui, 0);
    var _c = instance_find(obj_choice_ui, 0);
    var _d = instance_find(obj_dialogue, 0);
    var _i = instance_find(obj_inventory_ui, 0);
    if (_s != noone && _s.is_open)    return true;
    if (_c != noone && _c.is_open)    return true;
    if (_d != noone && _d.is_visible) return true;
    if (_i != noone && _i.is_open)    return true;
    return false;
}

// ================= КВЕСТЫ =================
function quest_add(_id, _text) {
    // активный квест повторно не плодим, а завершённый — создаём заново
    if (variable_struct_exists(global.quest_lookup, _id)
        && !global.quest_lookup[$ _id].done) return;

    var _q = { id: _id, text: _text, done: false };
    array_push(global.quests, _q);
    global.quest_lookup[$ _id] = _q;
}

function quest_done(_id) {
    if (!variable_struct_exists(global.quest_lookup, _id)) return;

    var _q = global.quest_lookup[$ _id];
    if (_q.done) return;
    _q.done = true;

    for (var i = array_length(global.quests) - 1; i >= 0; i--) {
        if (global.quests[i].id == _id) {
            array_delete(global.quests, i, 1);
            break;
        }
    }

    variable_struct_remove(global.quest_lookup, _id);   // ← главная строка
}

function quest_active(_id) {
    if (!variable_struct_exists(global.quest_lookup, _id)) return false;
    return !global.quest_lookup[$ _id].done;
}

// ================= ГОТОВКА =================
function cook_names() {
    return ["", "Тарелка", "Тарелка с тофу",
            "Тарелка с тофу и топпингом", "Готовое блюдо"];
}

// сколько станций нужно этому клиенту
function cook_total() {
    if (global.special_client && inv_has("СЕКРЕТНЫЙ РЕЦЕПТ")) return 2;
    return 4;
}
function scenario_serve_order() {
    quest_done("serve_order");
    cook_step_reset();
    global.clients_served += 1;
    global.special_client = false;      // если ставился под клиента
    global.pointer_target = noone;
}
function cook_station_active(_i) {
    return (quest_active("make_order") && global.cook_step == _i);
}

function cook_take_station(_i) {
    if (!cook_station_active(_i)) return false;
    global.cook_step += 1;
    global.held_item = cook_names()[global.cook_step];
    show_dialogue(["Взято: " + global.held_item]);
    if (global.cook_step >= cook_total()) scenario_cooking_done();
    return true;
}

// указатель на текущую активную станцию
function cook_update_pointer() {
    global.pointer_target = noone;
    if (!quest_active("make_order")) return;
    with (obj_cook_station) {
        if (active && stage == global.cook_step) global.pointer_target = id;
    }
}

function dir_to_face(_a) {
    if (_a >= 45 && _a < 135)  return "up";
    if (_a >= 135 && _a < 225) return "left";
    if (_a >= 225 && _a < 315) return "down";
    return "right";
}

function client_reset() {
    global.special_client = false;
    global.cook_step      = 0;
    global.held_item      = "";
    global.pointer_target = noone;
}