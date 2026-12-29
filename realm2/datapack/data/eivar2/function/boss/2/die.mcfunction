bossbar set eivar2:b2 visible false
execute at @e[tag=r2bc2] run function eivar2:boss/2/reward
execute at @e[tag=r2bc2] run tellraw @a ["",{"text":"Прядильщица Морра повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc2]
scoreboard players set #b2 r2state 0
