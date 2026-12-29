scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/cleave {radius:6,dmg:144.2}
execute if score @s r2ait matches 12 run function eivar2:ability/shockwave {radius:8,dmg:115.4}
execute if score @s r2ait matches 18 run function eivar2:ability/arrow_rain {radius:10,dmg:86.5}
execute if score @s r2ait matches 24 run function eivar2:ability/flame_burst {radius:12,dmg:72.1}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
