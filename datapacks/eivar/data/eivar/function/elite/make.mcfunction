tag @s add elite
attribute @s minecraft:max_health modifier add eivar:elite 2 add_multiplied_base
execute if entity @s[tag=early] run attribute @s minecraft:attack_damage modifier add eivar:elite 0.8 add_multiplied_base
execute unless entity @s[tag=early] run attribute @s minecraft:attack_damage modifier add eivar:elite 0.98 add_multiplied_base
attribute @s minecraft:scale modifier add eivar:elite 0.35 add_multiplied_base
attribute @s minecraft:armor modifier add eivar:elite 6 add_value
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
effect give @s speed infinite 0 true
execute store result score @s cur run data get entity @s Health 10
scoreboard players operation @s mhp = @s cur
function eivar:hp/name
