execute as @a[distance=..28] at @s run particle minecraft:electric_spark ~ ~2 ~ 0.3 2 0.3 0.2 120 force
execute as @a[distance=..28] at @s unless entity @e[type=marker,tag=safe,distance=..3] run damage @s 20 minecraft:magic
playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 1 1
kill @e[type=marker,tag=safe]
