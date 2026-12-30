advancement revoke @s only eiv2:npc_elder_s0
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Лощины — мой дом тридцать лет. Залив кишит тварями, дорога к маяку мертва, а в глубине кто-то большой не спит. Начнём с простого: убей 10 обычных тварей за городом.","color":"white"}]
tellraw @s [{"text":"▶ Взять квест «Первые мобы»","color":"yellow","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q1a"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
