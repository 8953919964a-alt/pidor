scoreboard players set #built horror_var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["horror_origin"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
execute store result score #ox horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[0] 1
execute store result score #oy horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[1] 1
execute store result score #oz horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[2] 1
schedule function horror:build/prep 1t
