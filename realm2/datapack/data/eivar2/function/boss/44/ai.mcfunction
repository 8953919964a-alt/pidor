scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/warcry {radius:6,dmg:108.2}
execute if score @s r2ait matches 12 run function eivar2:ability/meteor {radius:8,dmg:86.6}
execute if score @s r2ait matches 18 run function eivar2:ability/curse {radius:10,dmg:64.9}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
