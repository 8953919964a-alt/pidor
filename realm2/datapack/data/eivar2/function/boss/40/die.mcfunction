bossbar set eivar2:b40 visible false
execute at @e[tag=r2bc40] run function eivar2:boss/40/reward
execute at @e[tag=r2bc40] run tellraw @a ["",{"text":"Королевский Палач повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc40]
scoreboard players set #b40 r2state 0
