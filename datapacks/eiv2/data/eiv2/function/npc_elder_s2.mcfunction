advancement revoke @s only eiv2:npc_elder_s2
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Цветы залива — не букеты. Ремиус варит из них эссенцию: она идёт в зелья лечения, живое злато и ремонт снаряжения. Собери 8 Цветков залива.","color":"white"}]
tellraw @s [{"text":"▶ Взять квест «Руки из озера»","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q2a"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
