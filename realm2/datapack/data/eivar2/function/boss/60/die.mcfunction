bossbar set eivar2:b60 visible false
execute at @e[tag=r2bc60] run function eivar2:boss/60/reward
execute at @e[tag=r2bc60] run tellraw @a ["",{"text":"Затонувший Жрец Прилива повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc60]
scoreboard players set #b60 r2state 0
