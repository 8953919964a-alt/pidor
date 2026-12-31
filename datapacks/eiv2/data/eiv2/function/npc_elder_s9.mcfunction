advancement revoke @s only eiv2:npc_elder_s9
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Граница кипит: восток, север, юг, запад за кольцом дорог. Убей 15 обычных тварей — белых имён.","color":"white"}]
tellraw @s [{"text":"✔ Завершить границу","color":"gold","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q7turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
