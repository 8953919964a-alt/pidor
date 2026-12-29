bossbar set eivar2:b88 visible false
execute at @e[tag=r2bc88] run function eivar2:boss/88/reward
execute at @e[tag=r2bc88] run tellraw @a ["",{"text":"Пустотный Тиран повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc88]
scoreboard players set #b88 r2state 0
