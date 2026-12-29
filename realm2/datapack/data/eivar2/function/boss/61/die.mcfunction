bossbar set eivar2:b61 visible false
execute at @e[tag=r2bc61] run function eivar2:boss/61/reward
execute at @e[tag=r2bc61] run tellraw @a ["",{"text":"Затонувший Страж Чертогов повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc61]
scoreboard players set #b61 r2state 0
