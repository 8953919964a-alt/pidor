bossbar set eivar2:b35 visible false
execute at @e[tag=r2bc35] run function eivar2:boss/35/reward
execute at @e[tag=r2bc35] run tellraw @a ["",{"text":"Мшистый Шёпот повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc35]
scoreboard players set #b35 r2state 0
