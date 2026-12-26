scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/sava_q_0
execute if score @p cls matches 0 run function eivar:gui/e/sava_q_1
execute if score @p cls matches 0 run function eivar:gui/e/sava_q_2
execute if score @p q101 matches 1 if score @p p101 matches 6.. run function eivar:gui/e/sava_q_3
execute if score @p q105 matches 1 if score @p p105 matches 5.. run function eivar:gui/e/sava_q_4
execute if score @p q201 matches 1 if score @p p201 matches 10.. run function eivar:gui/e/sava_q_5
execute if score @p cls matches 1.. if score @p q101 matches 0 if score @p lvl matches 1.. run function eivar:gui/e/sava_q_6
execute if score @p cls matches 1.. if score @p q105 matches 0 if score @p lvl matches 6.. if score @p q101 matches 2 run function eivar:gui/e/sava_q_7
execute if score @p cls matches 1.. if score @p q201 matches 0 if score @p lvl matches 1..2 run function eivar:gui/e/sava_q_8
execute if score @p q101 matches 1 unless score @p p101 matches 6.. run function eivar:gui/e/sava_q_9
execute if score @p q105 matches 1 unless score @p p105 matches 5.. run function eivar:gui/e/sava_q_10
execute if score @p q201 matches 1 unless score @p p201 matches 10.. run function eivar:gui/e/sava_q_11
execute if score @p cls matches 1.. if score @p q105 matches 0 unless score @p lvl matches 6.. if score @p q101 matches 2 run function eivar:gui/e/sava_q_12
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
