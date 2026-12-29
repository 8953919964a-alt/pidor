bossbar set eivar2:b87 visible false
execute at @e[tag=r2bc87] run function eivar2:boss/87/reward
execute at @e[tag=r2bc87] run tellraw @a ["",{"text":"Пустотный Голос Бездны повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc87]
scoreboard players set #b87 r2state 0
