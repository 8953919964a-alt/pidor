execute at @e[tag=horror_origin,limit=1] run tp @e[tag=horror_penny,limit=1] ~10 ~1 ~0
execute at @e[tag=horror_penny,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @a[limit=1]
playsound minecraft:entity.witch.ambient player @a ~ ~ ~ 1.5 0.8
tellraw @a {"text":"Между деревьями стоит ОН. Красный шарик в руке. Он просто смотрит.","color":"dark_purple","italic":true}
schedule function horror:intro/step3 60t
