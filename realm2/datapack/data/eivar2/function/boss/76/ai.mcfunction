scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/warcry {radius:6,dmg:200.2}
execute if score @s r2ait matches 12 run function eivar2:ability/meteor {radius:8,dmg:160.2}
execute if score @s r2ait matches 18 run function eivar2:ability/curse {radius:10,dmg:120.1}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
