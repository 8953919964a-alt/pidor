bossbar set eivar2:b19 visible false
execute at @e[tag=r2bc19] run function eivar2:boss/19/reward
execute at @e[tag=r2bc19] run tellraw @a ["",{"text":"Костяной Пастырь повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc19]
scoreboard players set #b19 r2state 0
