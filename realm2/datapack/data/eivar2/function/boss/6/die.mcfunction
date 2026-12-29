bossbar set eivar2:b6 visible false
execute at @e[tag=r2bc6] run function eivar2:boss/6/reward
execute at @e[tag=r2bc6] run tellraw @a ["",{"text":"Пепельный Куратор повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc6]
scoreboard players set #b6 r2state 0
