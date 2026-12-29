advancement revoke @s only eiv2:npc_elder_s3
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Берег зачисти: убей 10 обычных тварей у воды и в полях.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest_q3turn"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
