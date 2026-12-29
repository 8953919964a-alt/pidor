bossbar set eivar2:b62 visible false
execute at @e[tag=r2bc62] run function eivar2:boss/62/reward
execute at @e[tag=r2bc62] run tellraw @a ["",{"text":"Затонувший Молчащий повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc62]
scoreboard players set #b62 r2state 0
