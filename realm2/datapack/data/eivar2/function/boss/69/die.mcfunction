bossbar set eivar2:b69 visible false
execute at @e[tag=r2bc69] run function eivar2:boss/69/reward
execute at @e[tag=r2bc69] run tellraw @a ["",{"text":"Глубинный Владыка Глубин повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc69]
scoreboard players set #b69 r2state 0
