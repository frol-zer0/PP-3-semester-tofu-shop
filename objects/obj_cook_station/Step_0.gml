if (quest_active("make_order") && stage == global.cook_step) {
    if (!instance_exists(global.pointer_target) || global.pointer_target != id) {
        global.pointer_target = id;
    }
}