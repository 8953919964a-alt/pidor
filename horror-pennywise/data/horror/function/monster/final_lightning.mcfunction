execute store result score #finaltimer horror_var run random value 100..180
execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^10 run summon minecraft:lightning_bolt ~ ~ ~
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1 1
