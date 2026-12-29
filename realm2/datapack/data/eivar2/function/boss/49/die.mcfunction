bossbar set eivar2:b49 visible false
execute at @e[tag=r2bc49] run function eivar2:boss/49/reward
execute at @e[tag=r2bc49] run tellraw @a ["",{"text":"Ледяной Ревун повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc49]
scoreboard players set #b49 r2state 0
