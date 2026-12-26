scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/marta_q_0
execute if score @p cls matches 0 run function eivar:gui/e/marta_q_1
execute if score @p cls matches 0 run function eivar:gui/e/marta_q_2
execute if score @p q301 matches 1 if score @p p301 matches 8.. run function eivar:gui/e/marta_q_3
execute if score @p q302 matches 1 if score @p p302 matches 6.. run function eivar:gui/e/marta_q_4
execute if score @p q303 matches 1 if score @p p303 matches 8.. run function eivar:gui/e/marta_q_5
execute if score @p q304 matches 1 if score @p p304 matches 6.. run function eivar:gui/e/marta_q_6
execute if score @p q305 matches 1 if score @p p305 matches 1.. run function eivar:gui/e/marta_q_7
execute if score @p q306 matches 1 if score @p p306 matches 10.. run function eivar:gui/e/marta_q_8
execute if score @p cls matches 1.. if score @p q301 matches 0 if score @p lvl matches 2.. run function eivar:gui/e/marta_q_9
execute if score @p cls matches 1.. if score @p q302 matches 0 if score @p lvl matches 2.. if score @p q301 matches 2 run function eivar:gui/e/marta_q_10
execute if score @p cls matches 1.. if score @p q303 matches 0 if score @p lvl matches 3.. if score @p q302 matches 2 run function eivar:gui/e/marta_q_11
execute if score @p cls matches 1.. if score @p q304 matches 0 if score @p lvl matches 3.. if score @p q303 matches 2 run function eivar:gui/e/marta_q_12
execute if score @p cls matches 1.. if score @p q305 matches 0 if score @p lvl matches 4.. if score @p q304 matches 2 run function eivar:gui/e/marta_q_13
execute if score @p cls matches 1.. if score @p q306 matches 0 if score @p lvl matches 2..4 run function eivar:gui/e/marta_q_14
execute if score @p q301 matches 1 unless score @p p301 matches 8.. run function eivar:gui/e/marta_q_15
execute if score @p q302 matches 1 unless score @p p302 matches 6.. run function eivar:gui/e/marta_q_16
execute if score @p q303 matches 1 unless score @p p303 matches 8.. run function eivar:gui/e/marta_q_17
execute if score @p q304 matches 1 unless score @p p304 matches 6.. run function eivar:gui/e/marta_q_18
execute if score @p q305 matches 1 unless score @p p305 matches 1.. run function eivar:gui/e/marta_q_19
execute if score @p q306 matches 1 unless score @p p306 matches 10.. run function eivar:gui/e/marta_q_20
execute if score @p cls matches 1.. if score @p q301 matches 0 unless score @p lvl matches 2.. run function eivar:gui/e/marta_q_21
execute if score @p cls matches 1.. if score @p q302 matches 0 unless score @p lvl matches 2.. if score @p q301 matches 2 run function eivar:gui/e/marta_q_22
execute if score @p cls matches 1.. if score @p q303 matches 0 unless score @p lvl matches 3.. if score @p q302 matches 2 run function eivar:gui/e/marta_q_23
execute if score @p cls matches 1.. if score @p q304 matches 0 unless score @p lvl matches 3.. if score @p q303 matches 2 run function eivar:gui/e/marta_q_24
execute if score @p cls matches 1.. if score @p q305 matches 0 unless score @p lvl matches 4.. if score @p q304 matches 2 run function eivar:gui/e/marta_q_25
execute if score @p cls matches 1.. if score @p q306 matches 0 unless score @p lvl matches 2.. run function eivar:gui/e/marta_q_26
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
