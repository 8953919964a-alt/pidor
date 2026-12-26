execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^8 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
execute at @e[tag=horror_penny,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @a[limit=1]
playsound minecraft:entity.enderman.scream player @a ~ ~ ~ 1 0.8
effect give @a[limit=1] minecraft:darkness 1 0 true
schedule function horror:monster/vanish 15t
