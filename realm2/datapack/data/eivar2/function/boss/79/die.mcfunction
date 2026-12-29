bossbar set eivar2:b79 visible false
execute at @e[tag=r2bc79] run function eivar2:boss/79/reward
execute at @e[tag=r2bc79] run tellraw @a ["",{"text":"Бездонный Немой Судья повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc79]
scoreboard players set #b79 r2state 0
