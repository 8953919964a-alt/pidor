bossbar set eivar2:b80 visible false
execute at @e[tag=r2bc80] run function eivar2:boss/80/reward
execute at @e[tag=r2bc80] run tellraw @a ["",{"text":"Бездонный Эхо Эйвара повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc80]
scoreboard players set #b80 r2state 0
