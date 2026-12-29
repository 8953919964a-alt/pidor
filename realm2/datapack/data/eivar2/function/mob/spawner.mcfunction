execute as @a[tag=r2_zone_1] at @s unless entity @e[tag=r2m,distance=..56,limit=12] run function eivar2:mob/pick/1
execute as @a[tag=r2_zone_2] at @s unless entity @e[tag=r2m,distance=..56,limit=12] run function eivar2:mob/pick/2
execute as @a[tag=r2_zone_3] at @s unless entity @e[tag=r2m,distance=..56,limit=12] run function eivar2:mob/pick/3
execute as @a[tag=r2_zone_4] at @s unless entity @e[tag=r2m,distance=..56,limit=12] run function eivar2:mob/pick/4
execute as @a[tag=r2_zone_5] at @s unless entity @e[tag=r2m,distance=..56,limit=12] run function eivar2:mob/pick/5
execute as @e[tag=r2m] at @s unless entity @a[distance=..96] run kill @s
