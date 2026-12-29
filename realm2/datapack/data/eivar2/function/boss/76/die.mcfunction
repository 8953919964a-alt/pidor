bossbar set eivar2:b76 visible false
execute at @e[tag=r2bc76] run function eivar2:boss/76/reward
execute at @e[tag=r2bc76] run tellraw @a ["",{"text":"Бездонный Тиран повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc76]
scoreboard players set #b76 r2state 0
