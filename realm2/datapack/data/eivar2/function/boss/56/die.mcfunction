bossbar set eivar2:b56 visible false
execute at @e[tag=r2bc56] run function eivar2:boss/56/reward
execute at @e[tag=r2bc56] run tellraw @a ["",{"text":"Соломенный Король повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc56]
scoreboard players set #b56 r2state 0
