scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/gordey_q_0
execute if score @p cls matches 0 run function eivar:gui/e/gordey_q_1
execute if score @p cls matches 0 run function eivar:gui/e/gordey_q_2
execute if score @p q1 matches 1 run function eivar:gui/e/gordey_q_3
execute if score @p q2 matches 1 if score @p p2 matches 4.. run function eivar:gui/e/gordey_q_4
execute if score @p q3 matches 1 if score @p p3 matches 6.. run function eivar:gui/e/gordey_q_5
execute if score @p cls matches 1.. if score @p q2 matches 0 if score @p lvl matches 1.. if score @p q1 matches 2 run function eivar:gui/e/gordey_q_6
execute if score @p cls matches 1.. if score @p q3 matches 0 if score @p lvl matches 2.. if score @p q2 matches 2 run function eivar:gui/e/gordey_q_7
execute if score @p cls matches 1.. if score @p q4 matches 0 if score @p lvl matches 3.. if score @p q3 matches 2 run function eivar:gui/e/gordey_q_8
execute if score @p q2 matches 1 unless score @p p2 matches 4.. run function eivar:gui/e/gordey_q_9
execute if score @p q3 matches 1 unless score @p p3 matches 6.. run function eivar:gui/e/gordey_q_10
execute if score @p q4 matches 1 run function eivar:gui/e/gordey_q_11
execute if score @p cls matches 1.. if score @p q3 matches 0 unless score @p lvl matches 2.. if score @p q2 matches 2 run function eivar:gui/e/gordey_q_12
execute if score @p cls matches 1.. if score @p q4 matches 0 unless score @p lvl matches 3.. if score @p q3 matches 2 run function eivar:gui/e/gordey_q_13
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
