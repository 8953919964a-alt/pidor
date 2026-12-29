kill @e[type=minecraft:chest_minecart,tag=e2_gui]
kill @e[type=minecraft:interaction,tag=e2_hit_elder]
execute at @e[tag=e2_elder,type=minecraft:villager] run summon minecraft:chest_minecart ~ ~0.85 ~ {Tags:["e2_gui","e2_gui_elder"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Старейшина Бран","color":"gold"}',CustomNameVisible:1b}
execute as @e[type=minecraft:chest_minecart,tag=e2_gui_elder] run function eiv2:gui_draw
playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.6 1.1
