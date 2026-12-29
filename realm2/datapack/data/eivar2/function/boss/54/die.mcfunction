bossbar set eivar2:b54 visible false
execute at @e[tag=r2bc54] run function eivar2:boss/54/reward
execute at @e[tag=r2bc54] run tellraw @a ["",{"text":"Кварцевый Хранитель Вершины повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc54]
scoreboard players set #b54 r2state 0
