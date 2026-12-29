scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/summon {radius:6,dmg:195.7}
execute if score @s r2ait matches 12 run function eivar2:ability/drain {radius:8,dmg:156.6}
execute if score @s r2ait matches 18 run function eivar2:ability/dash {radius:10,dmg:117.4}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
