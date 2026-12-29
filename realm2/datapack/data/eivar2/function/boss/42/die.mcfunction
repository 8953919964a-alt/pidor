bossbar set eivar2:b42 visible false
execute at @e[tag=r2bc42] run function eivar2:boss/42/reward
execute at @e[tag=r2bc42] run tellraw @a ["",{"text":"Кристальный Хранитель Вершины повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc42]
scoreboard players set #b42 r2state 0
