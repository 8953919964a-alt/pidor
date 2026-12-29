bossbar set eivar2:b44 visible false
execute at @e[tag=r2bc44] run function eivar2:boss/44/reward
execute at @e[tag=r2bc44] run tellraw @a ["",{"text":"Кристальный Архонт повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc44]
scoreboard players set #b44 r2state 0
