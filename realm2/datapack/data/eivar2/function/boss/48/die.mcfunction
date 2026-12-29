bossbar set eivar2:b48 visible false
execute at @e[tag=r2bc48] run function eivar2:boss/48/reward
execute at @e[tag=r2bc48] run tellraw @a ["",{"text":"Ледяной Хранитель Вершины повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc48]
scoreboard players set #b48 r2state 0
