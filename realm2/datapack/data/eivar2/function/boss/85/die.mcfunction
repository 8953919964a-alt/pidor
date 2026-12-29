bossbar set eivar2:b85 visible false
execute at @e[tag=r2bc85] run function eivar2:boss/85/reward
execute at @e[tag=r2bc85] run tellraw @a ["",{"text":"Багровый Немой Судья повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc85]
scoreboard players set #b85 r2state 0
