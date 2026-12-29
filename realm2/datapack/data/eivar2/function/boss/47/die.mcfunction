bossbar set eivar2:b47 visible false
execute at @e[tag=r2bc47] run function eivar2:boss/47/reward
execute at @e[tag=r2bc47] run tellraw @a ["",{"text":"Ледяной Титан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc47]
scoreboard players set #b47 r2state 0
