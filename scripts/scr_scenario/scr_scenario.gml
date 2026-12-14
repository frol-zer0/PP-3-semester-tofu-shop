// ---------- СПАЛЬНЯ ----------
function scenario_start() {
    quest_add("go_down", "Спуститься на первый этаж");
}

// ---------- ПЕРВЫЙ ЭТАЖ ----------
function scenario_enter_shop() {
    quest_done("go_down");
	quest_add("talk_dad", "Поговорите с отцом")
    if (quest_active("talk_dad"))
        global.pointer_target = instance_find(obj_dad, 0);
}

function scenario_dad_talk() {
    quest_done("talk_dad");
    quest_add("open_shop", "Открыть лавку");

    show_dialogue([
        "Доброе утро, сын.",
        "Лавку оставляю на тебя: открой кассу и обслужи покупателей.",
        "Мне пора, дела."
    ], function() {
        var _d = instance_find(obj_dad, 0);
        if (_d != noone) { _d.active = false; _d.state = "leave"; }
        global.pointer_target = instance_find(obj_cash_desk, 0);
    });
}
function scenario_cash_opened() {
    quest_done("open_shop");
    quest_add("wait_client", "Дождаться покупателя");
    global.shop_open      = true;
    global.pointer_target = noone;
    var _c = instance_find(obj_cash_desk, 0);
    if (_c != noone) _c.active = false;
    show_dialogue(["Касса открыта. Ждём покупателей."]);
}
function scenario_order_taken() {
    quest_done("take_order");
    quest_add("make_order", "Сделать заказ");
    global.pointer_target = noone;
    cook_update_pointer();
}

function scenario_cooking_done() {
    quest_done("make_order");
    quest_add("give_order", "Отдать заказ");
    var _c = instance_find(obj_cash_desk, 0);
    if (_c != noone) _c.active = true;           // касса снова активна
    global.pointer_target = instance_find(obj_cash_desk, 0);
}

function scenario_order_given() {
    quest_done("give_order");
    global.pointer_target = noone;
    var _c = instance_find(obj_cash_desk, 0);
    if (_c != noone) _c.active = false;
}

function scenario_client_left() {
    global.clients_served += 1;
    if (global.clients_served < 3) return;
	quest_done("wait_client")
    if (inv_has("СЕКРЕТНЫЙ РЕЦЕПТ")) {
        quest_add("check_pocket", "Посмотреть в карман");
    } else {
        quest_add("go_sleep", "Пора идти спать");
    }
    global.pointer_target = noone;
}

// ---------- ФИНАЛЫ ----------
function scenario_sleep() {
    finish_story("КОНЕЦ ИСТОРИИ", "День закончен. Завтра будет новый.");
}

function scenario_backyard() {
    finish_story("ТАЙНАЯ КОНЦОВКА",
        "Ключ подошёл. За дверью было то, о чём не говорили вслух.");
}