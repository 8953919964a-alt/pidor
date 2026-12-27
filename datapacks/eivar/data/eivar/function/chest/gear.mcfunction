execute store result score #cg tmp run random value 1..100
execute unless score #cg tmp matches ..8 run return 0
function eivar:chest/freeslots
execute if score #free tmp matches 0 run return run tellraw @s ["",{"text":"✦ В сундуке было снаряжение, но в инвентаре нет места!","color":"red","italic":false}]
tellraw @s {"text":"✦ В сундуке лежало снаряжение!","color":"light_purple","italic":false}
scoreboard players set #rmode tmp 0
execute if score @s lvl matches ..4 run function eivar:drop/t1
execute if score @s lvl matches 5..9 run function eivar:drop/t2
execute if score @s lvl matches 10..14 run function eivar:drop/t3
execute if score @s lvl matches 15..19 run function eivar:drop/t4
execute if score @s lvl matches 20.. run function eivar:drop/t5
