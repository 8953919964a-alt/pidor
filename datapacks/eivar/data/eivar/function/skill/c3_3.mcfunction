execute unless entity @e[tag=mob,distance=..24] run scoreboard players add @s mana 70
execute unless entity @e[tag=mob,distance=..24] run return run scoreboard players set @s cd3 0
execute at @e[tag=mob,distance=..24,sort=nearest,limit=1] run function eivar:skill/meteor_hit
