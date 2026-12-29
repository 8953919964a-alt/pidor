bossbar set eivar2:b43 visible false
execute at @e[tag=r2bc43] run function eivar2:boss/43/reward
execute at @e[tag=r2bc43] run tellraw @a ["",{"text":"Кристальный Ревун повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc43]
scoreboard players set #b43 r2state 0
