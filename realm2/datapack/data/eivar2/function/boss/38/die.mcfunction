bossbar set eivar2:b38 visible false
execute at @e[tag=r2bc38] run function eivar2:boss/38/reward
execute at @e[tag=r2bc38] run tellraw @a ["",{"text":"Чумной Алхимик повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc38]
scoreboard players set #b38 r2state 0
