bossbar set eivar2:b74 visible false
execute at @e[tag=r2bc74] run function eivar2:boss/74/reward
execute at @e[tag=r2bc74] run tellraw @a ["",{"text":"Аркх, Голос Бездны повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc74]
scoreboard players set #b74 r2state 0
