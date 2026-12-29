advancement revoke @s only eiv2:npc/elder_s21
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Собери 8 Цветков залива и принеси мне.","color":"white"}]
tellraw @s [{"text":"✔ Сдать цветы (8)","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest/q2turn"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
