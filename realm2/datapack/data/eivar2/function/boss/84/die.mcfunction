bossbar set eivar2:b84 visible false
execute at @e[tag=r2bc84] run function eivar2:boss/84/reward
execute at @e[tag=r2bc84] run tellraw @a ["",{"text":"Багровый Последний Владыка повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc84]
scoreboard players set #b84 r2state 0
