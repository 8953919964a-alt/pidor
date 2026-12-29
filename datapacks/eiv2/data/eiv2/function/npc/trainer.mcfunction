advancement revoke @s only eiv2:npc/trainer
tellraw @s [{"text":"Тренер Олаф: ","color":"green","bold":true},{"text":"Выбери путь. Стартовый комплект — сразу в руки.","color":"white"}]
tellraw @s [{"text":"⚔ Мечник (крит)","color":"red","clickEvent":{"action":"run_command","command":"/function eiv2:class/choose_1"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"🔮 Маг","color":"light_purple","clickEvent":{"action":"run_command","command":"/function eiv2:class/choose_2"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"🪓 Танк с топором (вампиризм)","color":"gold","clickEvent":{"action":"run_command","command":"/function eiv2:class/choose_3"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
