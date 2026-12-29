bossbar set eivar2:b14 visible false
execute at @e[tag=r2bc14] run function eivar2:boss/14/reward
execute at @e[tag=r2bc14] run tellraw @a ["",{"text":"Тлеющий Иерарх повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc14]
scoreboard players set #b14 r2state 0
