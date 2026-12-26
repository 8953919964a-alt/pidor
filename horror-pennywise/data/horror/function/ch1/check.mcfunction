execute if score #scareflag horror_var matches 0 if score #chapter horror_var matches 1 run scoreboard players set #scareflag horror_var 1
execute at @e[tag=hkey,limit=1] if entity @s[distance=..2.2] run function horror:ch2/key_take
