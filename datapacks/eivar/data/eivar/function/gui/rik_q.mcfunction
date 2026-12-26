scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/rik_q_0
execute if score @p cls matches 0 run function eivar:gui/e/rik_q_1
execute if score @p cls matches 0 run function eivar:gui/e/rik_q_2
execute if score @p q307 matches 1 if score @p p307 matches 8.. run function eivar:gui/e/rik_q_3
execute if score @p q308 matches 1 if score @p p308 matches 6.. run function eivar:gui/e/rik_q_4
execute if score @p q309 matches 1 if score @p p309 matches 8.. run function eivar:gui/e/rik_q_5
execute if score @p q310 matches 1 if score @p p310 matches 6.. run function eivar:gui/e/rik_q_6
execute if score @p q311 matches 1 if score @p p311 matches 1.. run function eivar:gui/e/rik_q_7
execute if score @p q312 matches 1 if score @p p312 matches 10.. run function eivar:gui/e/rik_q_8
execute if score @p cls matches 1.. if score @p q307 matches 0 if score @p lvl matches 5.. run function eivar:gui/e/rik_q_9
execute if score @p cls matches 1.. if score @p q308 matches 0 if score @p lvl matches 5.. if score @p q307 matches 2 run function eivar:gui/e/rik_q_10
execute if score @p cls matches 1.. if score @p q309 matches 0 if score @p lvl matches 6.. if score @p q308 matches 2 run function eivar:gui/e/rik_q_11
execute if score @p cls matches 1.. if score @p q310 matches 0 if score @p lvl matches 6.. if score @p q309 matches 2 run function eivar:gui/e/rik_q_12
execute if score @p cls matches 1.. if score @p q311 matches 0 if score @p lvl matches 7.. if score @p q310 matches 2 run function eivar:gui/e/rik_q_13
execute if score @p cls matches 1.. if score @p q312 matches 0 if score @p lvl matches 5..6 run function eivar:gui/e/rik_q_14
execute if score @p q307 matches 1 unless score @p p307 matches 8.. run function eivar:gui/e/rik_q_15
execute if score @p q308 matches 1 unless score @p p308 matches 6.. run function eivar:gui/e/rik_q_16
execute if score @p q309 matches 1 unless score @p p309 matches 8.. run function eivar:gui/e/rik_q_17
execute if score @p q310 matches 1 unless score @p p310 matches 6.. run function eivar:gui/e/rik_q_18
execute if score @p q311 matches 1 unless score @p p311 matches 1.. run function eivar:gui/e/rik_q_19
execute if score @p q312 matches 1 unless score @p p312 matches 10.. run function eivar:gui/e/rik_q_20
execute if score @p cls matches 1.. if score @p q307 matches 0 unless score @p lvl matches 5.. run function eivar:gui/e/rik_q_21
execute if score @p cls matches 1.. if score @p q308 matches 0 unless score @p lvl matches 5.. if score @p q307 matches 2 run function eivar:gui/e/rik_q_22
execute if score @p cls matches 1.. if score @p q309 matches 0 unless score @p lvl matches 6.. if score @p q308 matches 2 run function eivar:gui/e/rik_q_23
execute if score @p cls matches 1.. if score @p q310 matches 0 unless score @p lvl matches 6.. if score @p q309 matches 2 run function eivar:gui/e/rik_q_24
execute if score @p cls matches 1.. if score @p q311 matches 0 unless score @p lvl matches 7.. if score @p q310 matches 2 run function eivar:gui/e/rik_q_25
execute if score @p cls matches 1.. if score @p q312 matches 0 unless score @p lvl matches 5.. run function eivar:gui/e/rik_q_26
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
