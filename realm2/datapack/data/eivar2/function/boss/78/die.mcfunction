bossbar set eivar2:b78 visible false
execute at @e[tag=r2bc78] run function eivar2:boss/78/reward
execute at @e[tag=r2bc78] run tellraw @a ["",{"text":"Бездонный Последний Владыка повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc78]
scoreboard players set #b78 r2state 0
