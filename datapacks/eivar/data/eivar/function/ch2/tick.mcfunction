execute unless score #ch2 built matches 1 if loaded ~ ~ ~ run function eivar:ch2/build
execute as @a[x=-156,y=1,z=-144,distance=..2] at @s if entity @s[tag=got_baroness] run function eivar:ch2/gatecheck
execute as @a[x=2586,y=1,z=2304,distance=..2] at @s run function eivar:ch2/leave
