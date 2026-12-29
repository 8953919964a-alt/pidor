bossbar set eivar2:b29 visible false
execute at @e[tag=r2bc29] run function eivar2:boss/29/reward
execute at @e[tag=r2bc29] run tellraw @a ["",{"text":"Сумеречный Шёпот повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc29]
scoreboard players set #b29 r2state 0
