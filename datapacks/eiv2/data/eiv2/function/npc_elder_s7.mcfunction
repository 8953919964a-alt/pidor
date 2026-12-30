advancement revoke @s only eiv2:npc_elder_s7
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Врата в Бездну — на юго-западной арене. Нужны 3 осколка врат: падают с боссов и сильных элиток. Архаэль, утопший бог, — пятый ранг. Без живого злата туда не ходи.","color":"white"}]
tellraw @s [{"text":"▶ Открыть врата (3 осколка)","color":"light_purple","clickEvent":{"action":"run_command","value":"/function eiv2:quest_raid_gate"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
