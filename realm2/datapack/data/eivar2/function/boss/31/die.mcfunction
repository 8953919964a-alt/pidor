bossbar set eivar2:b31 visible false
execute at @e[tag=r2bc31] run function eivar2:boss/31/reward
execute at @e[tag=r2bc31] run tellraw @a ["",{"text":"Мшистый Прядильщик повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc31]
scoreboard players set #b31 r2state 0
