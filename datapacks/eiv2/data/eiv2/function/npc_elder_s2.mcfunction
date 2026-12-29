advancement revoke @s only eiv2:npc_elder_s2
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Хорошо. Теперь дело простое: цветы залива нужны для зелий и крафта. Собери 8 Цветков залива (ломаются красные маки у города).","color":"white"}]
tellraw @s [{"text":"▶ Взять квест «Руки из озера»","color":"yellow","clickEvent":{"action":"run_command","command":"/function eiv2:quest_q2a"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
