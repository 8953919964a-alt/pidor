bossbar set eivar2:b18 visible false
execute at @e[tag=r2bc18] run function eivar2:boss/18/reward
execute at @e[tag=r2bc18] run tellraw @a ["",{"text":"Шлаковый Куратор повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc18]
scoreboard players set #b18 r2state 0
