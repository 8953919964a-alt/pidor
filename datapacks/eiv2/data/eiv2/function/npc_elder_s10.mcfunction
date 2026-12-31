advancement revoke @s only eiv2:npc_elder_s10
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Теперь красные имена границы. Двух любых элиток хватит — Вождя Стада на востоке, Жреца на севере, Матерь Топи на юге, Палача на западе, Стража Бездны на дальнем юго-востоке.","color":"white"}]
tellraw @s [{"text":"✔ Завершить элиток","color":"gold","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q8turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
