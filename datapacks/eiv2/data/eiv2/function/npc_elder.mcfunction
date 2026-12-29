advancement revoke @s only eiv2:npc_elder
execute if score @s e2_qstage matches 0 run function eiv2:npc_elder_s0
execute if score @s e2_qstage matches 1 run tellraw @s [{"text":"Старейшина Бран: ","color":"gold","bold":true},{"text":"Тренер Олаф ждёт у южного края площади. Выбери класс — без класса меч не поднимешься.","color":"white"}]
execute if score @s e2_qstage matches 2 run function eiv2:npc_elder_s2
execute if score @s e2_qstage matches 21 run function eiv2:npc_elder_s21
execute if score @s e2_qstage matches 3 run function eiv2:npc_elder_s3
execute if score @s e2_qstage matches 4 run function eiv2:npc_elder_s4
execute if score @s e2_qstage matches 5 run function eiv2:npc_elder_s5
execute if score @s e2_qstage matches 6 run function eiv2:npc_elder_s6
execute if score @s e2_qstage matches 7 run function eiv2:npc_elder_s7
