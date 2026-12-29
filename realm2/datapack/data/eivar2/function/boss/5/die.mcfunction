bossbar set eivar2:b5 visible false
execute at @e[tag=r2bc5] run function eivar2:boss/5/reward
execute at @e[tag=r2bc5] run tellraw @a ["",{"text":"Пепельный Палач повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc5]
scoreboard players set #b5 r2state 0
