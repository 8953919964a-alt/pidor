bossbar set eivar2:b50 visible false
execute at @e[tag=r2bc50] run function eivar2:boss/50/reward
execute at @e[tag=r2bc50] run tellraw @a ["",{"text":"Ледяной Архонт повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc50]
scoreboard players set #b50 r2state 0
