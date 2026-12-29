bossbar set eivar2:b67 visible false
execute at @e[tag=r2bc67] run function eivar2:boss/67/reward
execute at @e[tag=r2bc67] run tellraw @a ["",{"text":"Коралловый Страж Чертогов повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc67]
scoreboard players set #b67 r2state 0
