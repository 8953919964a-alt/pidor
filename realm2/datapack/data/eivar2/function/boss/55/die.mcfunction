bossbar set eivar2:b55 visible false
execute at @e[tag=r2bc55] run function eivar2:boss/55/reward
execute at @e[tag=r2bc55] run tellraw @a ["",{"text":"Забытый Король Эйвар повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc55]
scoreboard players set #b55 r2state 0
