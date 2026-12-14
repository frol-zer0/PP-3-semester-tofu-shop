if (quest_active("wait_client") && clients_spawned < 3) {
    
    // Считаем, сколько клиентов СЕЙЧАС находится в комнате
    var _current_clients = instance_number(obj_client);
    
    // Если в комнате НЕТ клиентов (0 штук), только тогда запускаем таймер
    if (_current_clients == 0) {
        spawn_timer -= 1;
        
        if (spawn_timer <= 0) {
            // Спавним клиента
            var _sp = instance_find(obj_marker_entrance, 0);
            
            if (_sp != noone) {
                instance_create_layer(_sp.x, _sp.y, "Instances", obj_client);
            }
            
            clients_spawned += 1;
            spawn_timer = room_speed * 5; // Ждем 5 секунд перед следующим (если этот уйдет)
        }
    }
}
