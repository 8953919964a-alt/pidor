bossbar set eivar2:b25 visible false
execute at @e[tag=r2bc25] run function eivar2:boss/25/reward
execute at @e[tag=r2bc25] run tellraw @a ["",{"text":"Сумеречный Прядильщик повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc25]
scoreboard players set #b25 r2state 0
