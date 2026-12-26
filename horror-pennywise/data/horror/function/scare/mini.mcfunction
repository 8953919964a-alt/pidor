execute store result score #r horror_var run random value 1..3
execute if score #r horror_var matches 1 run effect give @a[limit=1] minecraft:darkness 1 0 true
execute if score #r horror_var matches 2 run function horror:monster/approach
execute if score #r horror_var matches 3 run function horror:scare/whisper
execute as @a[limit=1] at @s run summon minecraft:lightning_bolt ~7 ~1 ~3
