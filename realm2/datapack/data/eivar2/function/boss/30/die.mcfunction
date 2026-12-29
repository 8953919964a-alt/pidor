bossbar set eivar2:b30 visible false
execute at @e[tag=r2bc30] run function eivar2:boss/30/reward
execute at @e[tag=r2bc30] run tellraw @a ["",{"text":"Мшистый Владыка Чащи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc30]
scoreboard players set #b30 r2state 0
