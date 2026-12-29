bossbar set eivar2:b1 visible false
execute at @e[tag=r2bc1] run function eivar2:boss/1/reward
execute at @e[tag=r2bc1] run tellraw @a ["",{"text":"Хозяин Топи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc1]
scoreboard players set #b1 r2state 0
