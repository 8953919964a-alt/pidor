bossbar set eivar2:b59 visible false
execute at @e[tag=r2bc59] run function eivar2:boss/59/reward
execute at @e[tag=r2bc59] run tellraw @a ["",{"text":"Затонувший Левиафан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc59]
scoreboard players set #b59 r2state 0
