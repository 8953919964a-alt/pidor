bossbar set eivar2:b51 visible false
execute at @e[tag=r2bc51] run function eivar2:boss/51/reward
execute at @e[tag=r2bc51] run tellraw @a ["",{"text":"Ледяной Голос Мороза повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc51]
scoreboard players set #b51 r2state 0
