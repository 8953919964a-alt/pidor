bossbar set eivar2:b36 visible false
execute at @e[tag=r2bc36] run function eivar2:boss/36/reward
execute at @e[tag=r2bc36] run tellraw @a ["",{"text":"Смолистый Владыка Чащи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc36]
scoreboard players set #b36 r2state 0
