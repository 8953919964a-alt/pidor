advancement revoke @s only eiv2:npc/elder_s4
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Элитные твари — красные по имени. Убей Стража маяка на севере (28, -210).","color":"white"}]
tellraw @s [{"text":"✔ Завершить","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest/q4turn"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
