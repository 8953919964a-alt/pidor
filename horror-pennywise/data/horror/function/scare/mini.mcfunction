execute store result score #r horror_var run random value 1..6
execute if score #r horror_var matches 1 run effect give @a[limit=1] minecraft:darkness 1 0 true
execute if score #r horror_var matches 2 run function horror:monster/approach
execute if score #r horror_var matches 3 run function horror:scare/whisper
execute if score #r horror_var matches 4 run function horror:scare/footsteps
execute if score #r horror_var matches 5 run function horror:scare/balloonpop
execute if score #r horror_var matches 6 run function horror:scare/silhouette
execute as @a[limit=1] at @s run summon minecraft:lightning_bolt ~7 ~1 ~3
