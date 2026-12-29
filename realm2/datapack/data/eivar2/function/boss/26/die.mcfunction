bossbar set eivar2:b26 visible false
execute at @e[tag=r2bc26] run function eivar2:boss/26/reward
execute at @e[tag=r2bc26] run tellraw @a ["",{"text":"Сумеречный Мать Стаи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc26]
scoreboard players set #b26 r2state 0
