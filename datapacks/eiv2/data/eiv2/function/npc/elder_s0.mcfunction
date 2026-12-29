advancement revoke @s only eiv2:npc/elder_s0
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Залив кишит тварями, а подгород молчит о Хозяйке. Нам нужны сильные руки.","color":"white"}]
tellraw @s [{"text":"▶ Взять квест «Первые шаги»","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest/q1a"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
