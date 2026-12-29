advancement revoke @s only eiv2:npc/elder_s6
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Осталась Хозяйка Глубин на южном берегу (1091, 322). Без эпик+ сета туда лучше не соваться.","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest/q6turn"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
