if (quest_active("go_sleep")) {
    show_dialogue(["Наконец-то спать..."]);
    scenario_sleep();
    exit;
}
if (quest_active("go_down")) {
    show_dialogue(["Это моя кровать."]);
    exit;
}
show_dialogue(["Это моя кровать."]);