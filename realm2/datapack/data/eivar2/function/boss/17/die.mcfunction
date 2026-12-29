bossbar set eivar2:b17 visible false
execute at @e[tag=r2bc17] run function eivar2:boss/17/reward
execute at @e[tag=r2bc17] run tellraw @a ["",{"text":"Шлаковый Палач повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc17]
scoreboard players set #b17 r2state 0
