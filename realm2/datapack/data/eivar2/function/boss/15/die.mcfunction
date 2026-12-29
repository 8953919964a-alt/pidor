bossbar set eivar2:b15 visible false
execute at @e[tag=r2bc15] run function eivar2:boss/15/reward
execute at @e[tag=r2bc15] run tellraw @a ["",{"text":"Тлеющий Дозорный повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc15]
scoreboard players set #b15 r2state 0
