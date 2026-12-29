bossbar set eivar2:b82 visible false
execute at @e[tag=r2bc82] run function eivar2:boss/82/reward
execute at @e[tag=r2bc82] run tellraw @a ["",{"text":"Багровый Тиран повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc82]
scoreboard players set #b82 r2state 0
