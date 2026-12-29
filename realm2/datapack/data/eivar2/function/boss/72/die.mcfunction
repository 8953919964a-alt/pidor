bossbar set eivar2:b72 visible false
execute at @e[tag=r2bc72] run function eivar2:boss/72/reward
execute at @e[tag=r2bc72] run tellraw @a ["",{"text":"Глубинный Жрец Прилива повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc72]
scoreboard players set #b72 r2state 0
