bossbar set eivar2:b65 visible false
execute at @e[tag=r2bc65] run function eivar2:boss/65/reward
execute at @e[tag=r2bc65] run tellraw @a ["",{"text":"Коралловый Левиафан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc65]
scoreboard players set #b65 r2state 0
