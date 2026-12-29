bossbar set eivar2:b21 visible false
execute at @e[tag=r2bc21] run function eivar2:boss/21/reward
execute at @e[tag=r2bc21] run tellraw @a ["",{"text":"Каменный Дозорный повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc21]
scoreboard players set #b21 r2state 0
