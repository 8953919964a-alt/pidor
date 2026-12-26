scoreboard players add @s bsk 1
execute if score @s bsk matches 12 run title @a[distance=..16,gamemode=!spectator,gamemode=!creative] actionbar [{"text":"⚠ Зеркальная подмена: меняется с тобой местами","color":"light_purple","italic":false}]
execute if score @s bsk matches 12 run tellraw @a[distance=..16,gamemode=!spectator,gamemode=!creative] [{"text":"⚠ Зеркальная подмена: меняется с тобой местами","color":"light_purple","italic":false}]
execute if score @s bsk matches 15.. run function eivar:bs/mirror_do
