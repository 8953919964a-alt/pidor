advancement revoke @s only eiv2:npc_elder_s4
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Хранитель Маяка — босс третьего ранга на северной арене у воды. Сета со слабых элиток хватит. Он держит маяк и северную дорогу.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q4turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
