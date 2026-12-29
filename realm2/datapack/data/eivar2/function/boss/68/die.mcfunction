bossbar set eivar2:b68 visible false
execute at @e[tag=r2bc68] run function eivar2:boss/68/reward
execute at @e[tag=r2bc68] run tellraw @a ["",{"text":"Коралловый Молчащий повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc68]
scoreboard players set #b68 r2state 0
