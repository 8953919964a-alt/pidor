bossbar set eivar2:b7 visible false
execute at @e[tag=r2bc7] run function eivar2:boss/7/reward
execute at @e[tag=r2bc7] run tellraw @a ["",{"text":"Пепельный Хранитель Пепла повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc7]
scoreboard players set #b7 r2state 0
