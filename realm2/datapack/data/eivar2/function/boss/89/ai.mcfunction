scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/cleave {radius:6,dmg:258.9}
execute if score @s r2ait matches 12 run function eivar2:ability/shockwave {radius:8,dmg:207.1}
execute if score @s r2ait matches 18 run function eivar2:ability/arrow_rain {radius:10,dmg:155.3}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
