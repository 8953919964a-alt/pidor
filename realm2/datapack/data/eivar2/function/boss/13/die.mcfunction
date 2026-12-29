bossbar set eivar2:b13 visible false
execute at @e[tag=r2bc13] run function eivar2:boss/13/reward
execute at @e[tag=r2bc13] run tellraw @a ["",{"text":"Тлеющий Хранитель Пепла повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc13]
scoreboard players set #b13 r2state 0
