bossbar set eivar2:b41 visible false
execute at @e[tag=r2bc41] run function eivar2:boss/41/reward
execute at @e[tag=r2bc41] run tellraw @a ["",{"text":"Кристальный Титан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc41]
scoreboard players set #b41 r2state 0
