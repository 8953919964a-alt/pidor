bossbar set eivar2:b11 visible false
execute at @e[tag=r2bc11] run function eivar2:boss/11/reward
execute at @e[tag=r2bc11] run tellraw @a ["",{"text":"Тлеющий Палач повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc11]
scoreboard players set #b11 r2state 0
