advancement revoke @s only eiv2:npc_elder_s8
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Врата открыты — Архаэль ждёт на юго-западной арене. А когда он падёт, возвращайся: из Бездны уже выползает новая граница тварей.","color":"white"}]
tellraw @s [{"text":"▶ Взять квест «Новая граница»","color":"gold","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q7a"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
