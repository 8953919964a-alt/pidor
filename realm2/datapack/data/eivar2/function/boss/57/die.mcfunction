bossbar set eivar2:b57 visible false
execute at @e[tag=r2bc57] run function eivar2:boss/57/reward
execute at @e[tag=r2bc57] run tellraw @a ["",{"text":"Затонувший Владыка Глубин повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc57]
scoreboard players set #b57 r2state 0
