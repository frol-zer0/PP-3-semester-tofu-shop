if (quest_active("open_shop")) { scenario_cash_opened(); exit; }

if (quest_active("give_order")) {
    if (global.held_item == "Готовое блюдо") {
        var _c = instance_find(obj_client, 0);
        if (_c != noone) {
            show_dialogue(["Ваш заказ."]);
            _c.state  = "walk_out";
            _c.wp_i   = 0;
            _c.served = true;
            global.held_item  = "";
            global.cook_step  = 0;
            scenario_order_given();
            scenario_client_left();
        }
    } else {
        show_dialogue(["Сначала приготовь заказ."]);
    }
    exit;
}

show_dialogue(["Касса закрыта."]);