bossbar set eivar2:b66 visible false
execute at @e[tag=r2bc66] run function eivar2:boss/66/reward
execute at @e[tag=r2bc66] run tellraw @a ["",{"text":"Коралловый Жрец Прилива повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc66]
scoreboard players set #b66 r2state 0
