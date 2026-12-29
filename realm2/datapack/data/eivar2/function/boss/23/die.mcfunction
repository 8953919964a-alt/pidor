bossbar set eivar2:b23 visible false
execute at @e[tag=r2bc23] run function eivar2:boss/23/reward
execute at @e[tag=r2bc23] run tellraw @a ["",{"text":"Лунная Волчица Рэна повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc23]
scoreboard players set #b23 r2state 0
