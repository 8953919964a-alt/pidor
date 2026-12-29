scoreboard players set #qpc e2_tmp 0
execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp = @s e2_qprog
execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp *= #c100 e2_tmp
execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp /= @s e2_qneed
execute store result bossbar eiv2:quest value run scoreboard players get #qpc e2_tmp
execute if score @s e2_qstage matches 0..8 run bossbar set eiv2:quest players @s
execute if score @s e2_qstage matches 0..8 run bossbar set eiv2:quest visible true
execute unless score @s e2_qstage matches 0..8 run bossbar set eiv2:quest visible false
execute if score @s e2_qstage matches 0 run bossbar set eiv2:quest name ["",{"text":"Первые шаги","color":"yellow","italic":false},{"text":": возьми квест у Брана","color":"white","italic":false}]
execute if score @s e2_qstage matches 1 run bossbar set eiv2:quest name ["",{"text":"Выбор класса","color":"yellow","italic":false},{"text":": Тренер Олаф на площади","color":"white","italic":false}]
execute if score @s e2_qstage matches 2 run bossbar set eiv2:quest name ["",{"text":"Руки из озера","color":"yellow","italic":false},{"text":": возьми у Брана","color":"white","italic":false}]
execute if score @s e2_qstage matches 3 run bossbar set eiv2:quest name ["",{"text":"Руки из озера","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  Цветок залива","color":"gray","italic":false}]
execute if score @s e2_qstage matches 4 run bossbar set eiv2:quest name ["",{"text":"Берег зачисти","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  обычных тварей","color":"gray","italic":false}]
execute if score @s e2_qstage matches 5 run bossbar set eiv2:quest name ["",{"text":"Охотник на элиту","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  элитных тварей","color":"gray","italic":false}]
execute if score @s e2_qstage matches 6 run bossbar set eiv2:quest name ["",{"text":"Сила шторма","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  боссов","color":"gray","italic":false}]
execute if score @s e2_qstage matches 7 run bossbar set eiv2:quest name ["",{"text":"Хозяйка Глубин","color":"yellow","italic":false},{"text":": убей босса на южном берегу","color":"white","italic":false}]
execute if score @s e2_qstage matches 8 run bossbar set eiv2:quest name ["",{"text":"Врата в Бездну","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/3  осколка","color":"green","italic":false}]
