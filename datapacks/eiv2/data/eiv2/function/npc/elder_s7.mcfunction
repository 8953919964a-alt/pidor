advancement revoke @s only eiv2:npc/elder_s7
tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Врата в Бездну на Кольцевой арене (1010, 265). Нужны 3 Осколка врат — падают с боссов. Утопающий Бог не прощает слабых.","color":"white"}]
tellraw @s [{"text":"▶ Открыть врата (3 осколка)","color":"light_purple","clickEvent":{"action":"run_command","command":"/function eiv2:quest/raid_gate"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
