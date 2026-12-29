bossbar set eivar2:b3 visible false
execute at @e[tag=r2bc3] run function eivar2:boss/3/reward
execute at @e[tag=r2bc3] run tellraw @a ["",{"text":"Стужная Сельга повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc3]
scoreboard players set #b3 r2state 0
