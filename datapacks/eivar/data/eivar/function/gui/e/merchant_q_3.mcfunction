scoreboard players add @s gn 1
execute if score @s gtab matches 0 if score @s gn matches 1..18 run function eivar:gui/e/merchant_q_3_0
execute if score @s gtab matches 1 if score @s gn matches 19..36 run function eivar:gui/e/merchant_q_3_1
execute if score @s gtab matches 2 if score @s gn matches 37..54 run function eivar:gui/e/merchant_q_3_2
execute if score @s gtab matches 3 if score @s gn matches 55..72 run function eivar:gui/e/merchant_q_3_3
