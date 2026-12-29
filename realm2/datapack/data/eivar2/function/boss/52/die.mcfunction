bossbar set eivar2:b52 visible false
execute at @e[tag=r2bc52] run function eivar2:boss/52/reward
execute at @e[tag=r2bc52] run tellraw @a ["",{"text":"Ледяной Стражник Пиков повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc52]
scoreboard players set #b52 r2state 0
