bossbar set eivar2:b4 visible false
execute at @e[tag=r2bc4] run function eivar2:boss/4/reward
execute at @e[tag=r2bc4] run tellraw @a ["",{"text":"Шаман Костров повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc4]
scoreboard players set #b4 r2state 0
