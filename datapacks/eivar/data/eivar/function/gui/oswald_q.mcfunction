scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/oswald_q_0
execute if score @p cls matches 0 run function eivar:gui/e/oswald_q_1
execute if score @p cls matches 0 run function eivar:gui/e/oswald_q_2
execute if score @p q325 matches 1 if score @p p325 matches 8.. run function eivar:gui/e/oswald_q_3
execute if score @p q326 matches 1 if score @p p326 matches 6.. run function eivar:gui/e/oswald_q_4
execute if score @p q327 matches 1 if score @p p327 matches 8.. run function eivar:gui/e/oswald_q_5
execute if score @p q328 matches 1 if score @p p328 matches 6.. run function eivar:gui/e/oswald_q_6
execute if score @p q329 matches 1 if score @p p329 matches 1.. run function eivar:gui/e/oswald_q_7
execute if score @p q330 matches 1 if score @p p330 matches 10.. run function eivar:gui/e/oswald_q_8
execute if score @p cls matches 1.. if score @p q325 matches 0 if score @p lvl matches 25.. run function eivar:gui/e/oswald_q_9
execute if score @p cls matches 1.. if score @p q326 matches 0 if score @p lvl matches 25.. if score @p q325 matches 2 run function eivar:gui/e/oswald_q_10
execute if score @p cls matches 1.. if score @p q327 matches 0 if score @p lvl matches 26.. if score @p q326 matches 2 run function eivar:gui/e/oswald_q_11
execute if score @p cls matches 1.. if score @p q328 matches 0 if score @p lvl matches 26.. if score @p q327 matches 2 run function eivar:gui/e/oswald_q_12
execute if score @p cls matches 1.. if score @p q329 matches 0 if score @p lvl matches 27.. if score @p q328 matches 2 run function eivar:gui/e/oswald_q_13
execute if score @p cls matches 1.. if score @p q330 matches 0 if score @p lvl matches 25..29 run function eivar:gui/e/oswald_q_14
execute if score @p q325 matches 1 unless score @p p325 matches 8.. run function eivar:gui/e/oswald_q_15
execute if score @p q326 matches 1 unless score @p p326 matches 6.. run function eivar:gui/e/oswald_q_16
execute if score @p q327 matches 1 unless score @p p327 matches 8.. run function eivar:gui/e/oswald_q_17
execute if score @p q328 matches 1 unless score @p p328 matches 6.. run function eivar:gui/e/oswald_q_18
execute if score @p q329 matches 1 unless score @p p329 matches 1.. run function eivar:gui/e/oswald_q_19
execute if score @p q330 matches 1 unless score @p p330 matches 10.. run function eivar:gui/e/oswald_q_20
execute if score @p cls matches 1.. if score @p q325 matches 0 unless score @p lvl matches 25.. run function eivar:gui/e/oswald_q_21
execute if score @p cls matches 1.. if score @p q326 matches 0 unless score @p lvl matches 25.. if score @p q325 matches 2 run function eivar:gui/e/oswald_q_22
execute if score @p cls matches 1.. if score @p q327 matches 0 unless score @p lvl matches 26.. if score @p q326 matches 2 run function eivar:gui/e/oswald_q_23
execute if score @p cls matches 1.. if score @p q328 matches 0 unless score @p lvl matches 26.. if score @p q327 matches 2 run function eivar:gui/e/oswald_q_24
execute if score @p cls matches 1.. if score @p q329 matches 0 unless score @p lvl matches 27.. if score @p q328 matches 2 run function eivar:gui/e/oswald_q_25
execute if score @p cls matches 1.. if score @p q330 matches 0 unless score @p lvl matches 25.. run function eivar:gui/e/oswald_q_26
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
