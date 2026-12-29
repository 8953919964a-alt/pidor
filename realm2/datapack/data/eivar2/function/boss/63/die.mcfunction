bossbar set eivar2:b63 visible false
execute at @e[tag=r2bc63] run function eivar2:boss/63/reward
execute at @e[tag=r2bc63] run tellraw @a ["",{"text":"Коралловый Владыка Глубин повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc63]
scoreboard players set #b63 r2state 0
