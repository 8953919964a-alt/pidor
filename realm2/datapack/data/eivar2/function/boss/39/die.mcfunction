bossbar set eivar2:b39 visible false
execute at @e[tag=r2bc39] run function eivar2:boss/39/reward
execute at @e[tag=r2bc39] run tellraw @a ["",{"text":"Громовой Жрец повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc39]
scoreboard players set #b39 r2state 0
