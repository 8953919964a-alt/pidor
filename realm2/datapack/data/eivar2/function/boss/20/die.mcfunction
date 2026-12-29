bossbar set eivar2:b20 visible false
execute at @e[tag=r2bc20] run function eivar2:boss/20/reward
execute at @e[tag=r2bc20] run tellraw @a ["",{"text":"Зеркальный Рыцарь повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc20]
scoreboard players set #b20 r2state 0
