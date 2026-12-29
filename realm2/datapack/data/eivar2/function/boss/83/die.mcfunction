bossbar set eivar2:b83 visible false
execute at @e[tag=r2bc83] run function eivar2:boss/83/reward
execute at @e[tag=r2bc83] run tellraw @a ["",{"text":"Багровый Жнец Осколков повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc83]
scoreboard players set #b83 r2state 0
