execute if score #chapter horror_var matches ..2 at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
execute if score #chapter horror_var matches 3 at @e[tag=hden2,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
execute if score #chapter horror_var matches 4.. at @e[tag=hden3,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
