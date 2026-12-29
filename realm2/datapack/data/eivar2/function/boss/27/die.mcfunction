bossbar set eivar2:b27 visible false
execute at @e[tag=r2bc27] run function eivar2:boss/27/reward
execute at @e[tag=r2bc27] run tellraw @a ["",{"text":"Сумеречный Древень повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc27]
scoreboard players set #b27 r2state 0
