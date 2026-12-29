bossbar set eivar2:b37 visible false
execute at @e[tag=r2bc37] run function eivar2:boss/37/reward
execute at @e[tag=r2bc37] run tellraw @a ["",{"text":"Капитан Солёный Клык повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc37]
scoreboard players set #b37 r2state 0
