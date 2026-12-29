bossbar set eivar2:b10 visible false
execute at @e[tag=r2bc10] run function eivar2:boss/10/reward
execute at @e[tag=r2bc10] run tellraw @a ["",{"text":"Пепельный Мясник повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc10]
scoreboard players set #b10 r2state 0
