bossbar set eivar2:b64 visible false
execute at @e[tag=r2bc64] run function eivar2:boss/64/reward
execute at @e[tag=r2bc64] run tellraw @a ["",{"text":"Коралловый Хор Сирен повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc64]
scoreboard players set #b64 r2state 0
