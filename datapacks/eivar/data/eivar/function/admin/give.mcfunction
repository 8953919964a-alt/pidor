scoreboard players set #rmode tmp 4
execute if score @s agive matches 1 run function eivar:drop/t1
execute if score @s agive matches 2 run function eivar:drop/t2
execute if score @s agive matches 3 run function eivar:drop/t3
execute if score @s agive matches 4 run function eivar:drop/t4
execute if score @s agive matches 5 run function eivar:drop/t5
scoreboard players set @s agive 0
tellraw @s ["",{"text":"✦ Выдана вещь комплекта — смотри инвентарь","color":"gold","italic":false}]
