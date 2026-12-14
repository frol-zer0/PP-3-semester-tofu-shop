if (!variable_global_exists("pointer_target")) game_state_init();
global.tick = 0;
if (!variable_global_exists("dialogue_open"))  global.dialogue_open  = false;
if (!variable_global_exists("dialogue_block")) global.dialogue_block = 0;