bossbar set eivar2:b70 visible false
execute at @e[tag=r2bc70] run function eivar2:boss/70/reward
execute at @e[tag=r2bc70] run tellraw @a ["",{"text":"Глубинный Хор Сирен повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc70]
scoreboard players set #b70 r2state 0
