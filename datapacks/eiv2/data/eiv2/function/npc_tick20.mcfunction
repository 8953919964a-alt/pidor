scoreboard players add #t20n e2_state 1
execute as @e[tag=e2_npc] at @s facing entity @a[sort=nearest,limit=1,distance=..14] feet run tp @s ~ ~ ~
execute as @e[tag=e2_npc] run effect give @s minecraft:fire_resistance 600 0 true
weather clear 1000000
execute as @e[tag=e2_mob] unless score @s e2_mlvl matches 1.. run kill @s
execute as @e[tag=e2_mob] run function eiv2:combat_nameplate_prep
effect give @e[tag=e2_npc] minecraft:fire_resistance 25 0 true
execute as @e[tag=e2_mob] unless data entity @s ActiveEffects[{id:"minecraft:fire_resistance"}] run effect give @s minecraft:fire_resistance 600 0 true
function eiv2:combat_leash
