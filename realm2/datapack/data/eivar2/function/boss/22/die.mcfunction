bossbar set eivar2:b22 visible false
execute at @e[tag=r2bc22] run function eivar2:boss/22/reward
execute at @e[tag=r2bc22] run tellraw @a ["",{"text":"Атаман Грач повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc22]
scoreboard players set #b22 r2state 0
