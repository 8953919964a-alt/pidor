bossbar set eivar2:b24 visible false
execute at @e[tag=r2bc24] run function eivar2:boss/24/reward
execute at @e[tag=r2bc24] run tellraw @a ["",{"text":"Сумеречный Владыка Чащи повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc24]
scoreboard players set #b24 r2state 0
