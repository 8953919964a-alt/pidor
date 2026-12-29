bossbar set eivar2:b16 visible false
execute at @e[tag=r2bc16] run function eivar2:boss/16/reward
execute at @e[tag=r2bc16] run tellraw @a ["",{"text":"Тлеющий Мясник повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc16]
scoreboard players set #b16 r2state 0
