bossbar set eivar2:b28 visible false
execute at @e[tag=r2bc28] run function eivar2:boss/28/reward
execute at @e[tag=r2bc28] run tellraw @a ["",{"text":"Сумеречный Ловчий повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc28]
scoreboard players set #b28 r2state 0
