advancement revoke @s only eiv2:npc_elder_s3
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Теперь серьёзнее: слабые элитки третьего ранга — Портовый надзиратель и Страж маяка. Красные имена. Убей одну, любую.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q3turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
