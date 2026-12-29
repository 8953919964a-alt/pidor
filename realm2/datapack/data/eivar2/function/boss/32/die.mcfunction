bossbar set eivar2:b32 visible false
execute at @e[tag=r2bc32] run function eivar2:boss/32/reward
execute at @e[tag=r2bc32] run tellraw @a ["",{"text":"Мшистый Мать Стаи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc32]
scoreboard players set #b32 r2state 0
