if (state != "wait") exit;

if (!order_taken) {
    if (is_special && inv_has("СЕКРЕТНЫЙ РЕЦЕПТ")) {
        show_dialogue([
            "Мне секретный заказ.",
            "Только тарелка и тофу — как в записке."
        ]);
    } else {
        show_dialogue(["Мне, пожалуйста, тофу с топпингом и соусом."]);
    }
    order_taken = true;
    scenario_order_taken();
} else {
    show_dialogue(["Где мой заказ?"]);
}