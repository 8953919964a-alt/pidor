scoreboard players set @s gn 0
execute if score @p cls matches 0 run function eivar:gui/e/sage_q_0
execute if score @p cls matches 0 run function eivar:gui/e/sage_q_1
execute if score @p cls matches 0 run function eivar:gui/e/sage_q_2
execute if score @p q9 matches 1 run function eivar:gui/e/sage_q_3
execute if score @p q22 matches 1 if score @p p22 matches 1.. run function eivar:gui/e/sage_q_4
execute if score @p q23 matches 1 if score @p p23 matches 1.. run function eivar:gui/e/sage_q_5
execute if score @p q115 matches 1 if score @p p115 matches 7.. run function eivar:gui/e/sage_q_6
execute if score @p q41 matches 1 if score @p p41 matches 1.. run function eivar:gui/e/sage_q_7
execute if score @p q42 matches 1 if score @p p42 matches 1.. run function eivar:gui/e/sage_q_8
execute if score @p q43 matches 1 if score @p p43 matches 1.. run function eivar:gui/e/sage_q_9
execute if score @p q44 matches 1 if score @p p44 matches 1.. run function eivar:gui/e/sage_q_10
execute if score @p cls matches 1.. if score @p q10 matches 0 if score @p lvl matches 8.. if score @p q9 matches 2 run function eivar:gui/e/sage_q_11
execute if score @p cls matches 1.. if score @p q13 matches 0 if score @p lvl matches 11.. if score @p q12 matches 2 run function eivar:gui/e/sage_q_12
execute if score @p cls matches 1.. if score @p q16 matches 0 if score @p lvl matches 15.. if score @p q15 matches 2 run function eivar:gui/e/sage_q_13
execute if score @p cls matches 1.. if score @p q19 matches 0 if score @p lvl matches 19.. if score @p q18 matches 2 run function eivar:gui/e/sage_q_14
execute if score @p cls matches 1.. if score @p q22 matches 0 if score @p lvl matches 22.. if score @p q21 matches 2 run function eivar:gui/e/sage_q_15
execute if score @p cls matches 1.. if score @p q23 matches 0 if score @p lvl matches 23.. if score @p q22 matches 2 run function eivar:gui/e/sage_q_16
execute if score @p cls matches 1.. if score @p q115 matches 0 if score @p lvl matches 2.. run function eivar:gui/e/sage_q_17
execute if score @p cls matches 1.. if score @p q41 matches 0 if score @p lvl matches 9.. run function eivar:gui/e/sage_q_18
execute if score @p cls matches 1.. if score @p q42 matches 0 if score @p lvl matches 13.. run function eivar:gui/e/sage_q_19
execute if score @p cls matches 1.. if score @p q43 matches 0 if score @p lvl matches 17.. run function eivar:gui/e/sage_q_20
execute if score @p cls matches 1.. if score @p q44 matches 0 if score @p lvl matches 21.. run function eivar:gui/e/sage_q_21
execute if score @p q10 matches 1 run function eivar:gui/e/sage_q_22
execute if score @p q13 matches 1 run function eivar:gui/e/sage_q_23
execute if score @p q16 matches 1 run function eivar:gui/e/sage_q_24
execute if score @p q19 matches 1 run function eivar:gui/e/sage_q_25
execute if score @p q22 matches 1 unless score @p p22 matches 1.. run function eivar:gui/e/sage_q_26
execute if score @p q23 matches 1 unless score @p p23 matches 1.. run function eivar:gui/e/sage_q_27
execute if score @p q115 matches 1 unless score @p p115 matches 7.. run function eivar:gui/e/sage_q_28
execute if score @p q41 matches 1 unless score @p p41 matches 1.. run function eivar:gui/e/sage_q_29
execute if score @p q42 matches 1 unless score @p p42 matches 1.. run function eivar:gui/e/sage_q_30
execute if score @p q43 matches 1 unless score @p p43 matches 1.. run function eivar:gui/e/sage_q_31
execute if score @p q44 matches 1 unless score @p p44 matches 1.. run function eivar:gui/e/sage_q_32
execute if score @p cls matches 1.. if score @p q10 matches 0 unless score @p lvl matches 8.. if score @p q9 matches 2 run function eivar:gui/e/sage_q_33
execute if score @p cls matches 1.. if score @p q13 matches 0 unless score @p lvl matches 11.. if score @p q12 matches 2 run function eivar:gui/e/sage_q_34
execute if score @p cls matches 1.. if score @p q16 matches 0 unless score @p lvl matches 15.. if score @p q15 matches 2 run function eivar:gui/e/sage_q_35
execute if score @p cls matches 1.. if score @p q19 matches 0 unless score @p lvl matches 19.. if score @p q18 matches 2 run function eivar:gui/e/sage_q_36
execute if score @p cls matches 1.. if score @p q22 matches 0 unless score @p lvl matches 22.. if score @p q21 matches 2 run function eivar:gui/e/sage_q_37
execute if score @p cls matches 1.. if score @p q23 matches 0 unless score @p lvl matches 23.. if score @p q22 matches 2 run function eivar:gui/e/sage_q_38
execute if score @p cls matches 1.. if score @p q115 matches 0 unless score @p lvl matches 2.. run function eivar:gui/e/sage_q_39
execute if score @p cls matches 1.. if score @p q41 matches 0 unless score @p lvl matches 9.. run function eivar:gui/e/sage_q_40
execute if score @p cls matches 1.. if score @p q42 matches 0 unless score @p lvl matches 13.. run function eivar:gui/e/sage_q_41
execute if score @p cls matches 1.. if score @p q43 matches 0 unless score @p lvl matches 17.. run function eivar:gui/e/sage_q_42
execute if score @p cls matches 1.. if score @p q44 matches 0 unless score @p lvl matches 21.. run function eivar:gui/e/sage_q_43
execute if score @s gtab matches 0 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 1 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
execute if score @s gtab matches 1 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:260},max_stack_size=1]
execute if score @s gtab matches 2 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:263},max_stack_size=1]
execute if score @s gtab matches 2 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:261},max_stack_size=1]
execute if score @s gtab matches 3 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 3 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:262},max_stack_size=1]
