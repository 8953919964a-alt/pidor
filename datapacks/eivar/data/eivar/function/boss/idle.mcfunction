execute if entity @s[tag=seal,tag=!p2] run return run scoreboard players set @s idle 0
scoreboard players add @s idle 1
execute if score @s idle matches 10.. run function eivar:boss/restore
