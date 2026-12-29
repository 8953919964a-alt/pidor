bossbar set eivar2:b46 visible false
execute at @e[tag=r2bc46] run function eivar2:boss/46/reward
execute at @e[tag=r2bc46] run tellraw @a ["",{"text":"Кристальный Стражник Пиков повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc46]
scoreboard players set #b46 r2state 0
