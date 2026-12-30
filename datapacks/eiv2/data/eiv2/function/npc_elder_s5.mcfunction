advancement revoke @s only eiv2:npc_elder_s5
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Три босса четвёртого ранга: Страж Карьера, Громила Залива и Хозяйка Глубин. Иди по одному, с вещами Хранителя.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q5turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
