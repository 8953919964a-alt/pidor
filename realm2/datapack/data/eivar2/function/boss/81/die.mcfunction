bossbar set eivar2:b81 visible false
execute at @e[tag=r2bc81] run function eivar2:boss/81/reward
execute at @e[tag=r2bc81] run tellraw @a ["",{"text":"Багровый Голос Бездны повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc81]
scoreboard players set #b81 r2state 0
