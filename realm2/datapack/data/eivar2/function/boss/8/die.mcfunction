bossbar set eivar2:b8 visible false
execute at @e[tag=r2bc8] run function eivar2:boss/8/reward
execute at @e[tag=r2bc8] run tellraw @a ["",{"text":"Пепельный Иерарх повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc8]
scoreboard players set #b8 r2state 0
