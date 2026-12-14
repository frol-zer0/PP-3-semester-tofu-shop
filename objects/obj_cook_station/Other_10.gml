if (cook_station_active(stage)) {
    cook_take_station(stage);
} else {
    if (!quest_active("make_order"))
        show_dialogue(["Сейчас сюда рано."]);
    else if (global.cook_step < stage)
        show_dialogue(["Сначала нужно предыдущее действие."]);
    else
        show_dialogue(["Это уже готово."]);
}