bossbar set eivar2:b45 visible false
execute at @e[tag=r2bc45] run function eivar2:boss/45/reward
execute at @e[tag=r2bc45] run tellraw @a ["",{"text":"Кристальный Голос Мороза повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc45]
scoreboard players set #b45 r2state 0
