bossbar set eivar2:b58 visible false
execute at @e[tag=r2bc58] run function eivar2:boss/58/reward
execute at @e[tag=r2bc58] run tellraw @a ["",{"text":"Затонувший Хор Сирен повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc58]
scoreboard players set #b58 r2state 0
