if (quest_active("go_backyard")) {
    scenario_backyard();
} else {
    show_dialogue(["На задний двор."]);
}