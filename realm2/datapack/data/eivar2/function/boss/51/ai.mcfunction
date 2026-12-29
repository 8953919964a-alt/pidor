scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/summon {radius:6,dmg:123.9}
execute if score @s r2ait matches 12 run function eivar2:ability/drain {radius:8,dmg:99.1}
execute if score @s r2ait matches 18 run function eivar2:ability/dash {radius:10,dmg:74.3}
execute if score @s r2ait matches 24 run function eivar2:ability/warcry {radius:12,dmg:62.0}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
