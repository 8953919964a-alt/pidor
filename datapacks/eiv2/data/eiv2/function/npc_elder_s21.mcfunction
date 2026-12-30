advancement revoke @s only eiv2:npc_elder_s21
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Неси цветы — Ремиус ждёт эссенцию для своей лавки.","color":"white"}]
tellraw @s [{"text":"✔ Сдать цветы (8)","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q2turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
