bossbar set eivar2:b89 visible false
execute at @e[tag=r2bc89] run function eivar2:boss/89/reward
execute at @e[tag=r2bc89] run tellraw @a ["",{"text":"Пустотный Жнец Осколков повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc89]
scoreboard players set #b89 r2state 0
