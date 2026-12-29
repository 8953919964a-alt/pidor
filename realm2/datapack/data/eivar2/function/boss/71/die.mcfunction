bossbar set eivar2:b71 visible false
execute at @e[tag=r2bc71] run function eivar2:boss/71/reward
execute at @e[tag=r2bc71] run tellraw @a ["",{"text":"Глубинный Левиафан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc71]
scoreboard players set #b71 r2state 0
