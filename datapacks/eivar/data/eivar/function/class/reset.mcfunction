execute unless entity @e[tag=npc_sage,distance=..8] run return 0
execute unless score @s money matches 500.. run return run tellraw @s ["",{"text":"Нужно 500 монет.","color":"red","italic":false}]
scoreboard players remove @s money 500
scoreboard players set @s cls 0
clear @s *[custom_data~{skill:1b}]
function eivar:player/choose
