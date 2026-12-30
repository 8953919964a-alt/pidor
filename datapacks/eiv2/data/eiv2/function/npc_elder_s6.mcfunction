advancement revoke @s only eiv2:npc_elder_s6
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Левиафан-молодняк — крутая элитка четвёртого ранга. Стережёт южные перевалы. Проверь себя перед вратами.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q6turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
