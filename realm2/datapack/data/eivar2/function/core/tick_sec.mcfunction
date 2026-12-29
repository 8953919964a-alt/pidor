execute in eivar2:realm2 as @a run function eivar2:realm/zone
execute as @a[tag=r2_in] run function eivar2:realm/border
execute as @a[tag=r2_in] run function eivar2:xp/kill_award
execute as @a[tag=r2_in] run function eivar2:realm/items
execute as @a run function eivar2:use/check
execute as @a if score @s lvl matches 30..99 if score @s xp >= @s need run function eivar2:level/up
execute in eivar2:realm2 as @a[tag=r2_in] run function eivar2:mob/spawner
execute in eivar2:realm2 run function eivar2:boss/tick
execute as @a[tag=r2_in] run function eivar2:quest/check_all
execute in eivar2:realm2 as @a[tag=r2_in,y=..-56] at @s if block ~ ~-1 ~ minecraft:air run function eivar2:realm/hub_tp
