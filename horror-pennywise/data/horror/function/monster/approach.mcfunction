execute as @a[limit=1] rotated ~ ~ positioned ^ ^ ^-12 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.2
scoreboard players set #mstate horror_var 1
scoreboard players set #mtimer horror_var 40
playsound minecraft:entity.creeper.prime player @a[limit=1] ~ ~ ~ 1.5 0.8
tellraw @a {"text":"За спиной что-то шуршит. Не оборачивайся сразу...","color":"dark_purple","italic":true}
