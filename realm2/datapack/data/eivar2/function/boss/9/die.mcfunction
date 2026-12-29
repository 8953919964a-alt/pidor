bossbar set eivar2:b9 visible false
execute at @e[tag=r2bc9] run function eivar2:boss/9/reward
execute at @e[tag=r2bc9] run tellraw @a ["",{"text":"Пепельный Дозорный повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc9]
scoreboard players set #b9 r2state 0
