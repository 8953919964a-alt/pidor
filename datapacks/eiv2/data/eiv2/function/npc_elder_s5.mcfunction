advancement revoke @s only eiv2:npc_elder_s5
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Теперь настоящая работа: Хранитель Маяка, Страж Карьера и Громила Залива. Нужна фиолетовая броня и оружие шторма (крафт у Рема).","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest_q5turn"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
