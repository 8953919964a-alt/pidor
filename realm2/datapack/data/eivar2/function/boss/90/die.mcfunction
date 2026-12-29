bossbar set eivar2:b90 visible false
execute at @e[tag=r2bc90] run function eivar2:boss/90/reward
execute at @e[tag=r2bc90] run tellraw @a ["",{"text":"Пустотный Последний Владыка повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc90]
scoreboard players set #b90 r2state 0
