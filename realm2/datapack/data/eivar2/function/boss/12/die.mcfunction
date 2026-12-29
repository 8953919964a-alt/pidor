bossbar set eivar2:b12 visible false
execute at @e[tag=r2bc12] run function eivar2:boss/12/reward
execute at @e[tag=r2bc12] run tellraw @a ["",{"text":"Тлеющий Куратор повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc12]
scoreboard players set #b12 r2state 0
