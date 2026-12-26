scoreboard players remove @e[type=interaction,tag=node,tag=!ready,scores={timer=1..}] timer 1
execute as @e[type=interaction,tag=n_sunleaf,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ dandelion
execute as @e[type=interaction,tag=n_moonbell,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ blue_orchid
execute as @e[type=interaction,tag=n_ashroot,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ warped_fungus
execute as @e[type=interaction,tag=n_copper,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ copper_ore
execute as @e[type=interaction,tag=n_iron,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ iron_ore
execute as @e[type=interaction,tag=n_mithril,tag=!ready] unless score @s timer matches 1.. at @s run setblock ~ ~ ~ diamond_ore
tag @e[type=interaction,tag=node,tag=!ready,scores={timer=..0}] add ready
