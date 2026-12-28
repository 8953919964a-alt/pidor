schedule function eivar:loop/fast 10t replace
function eivar:player/deathwatch
execute as @a[scores={init=1}] run function eivar:hud/bar
execute as @a[scores={init=1}] run function eivar:hud/track
execute as @a[scores={init=1}] if score @s xp >= @s need if score @s lvl matches ..29 at @s run function eivar:player/levelup
execute as @a[scores={init=1}] at @s as @e[type=chest_minecart,tag=gui,distance=..7] run function eivar:gui/draw
execute at @a as @e[tag=mob,distance=32.01..64] at @s run function eivar:hp/check
execute at @e[type=marker,tag=safe] run particle minecraft:happy_villager ~ ~0.3 ~ 1.4 0.1 1.4 0 8 force
tp @e[type=chest_minecart,tag=g_bram] 4.5 0.75 126.5
tp @e[type=chest_minecart,tag=g_ilva] -12.5 0.75 134.5
tp @e[type=chest_minecart,tag=g_gordey] 14.5 0.75 138.5
tp @e[type=chest_minecart,tag=g_sava] -6.5 0.75 112.5
tp @e[type=chest_minecart,tag=g_lira] -16.5 0.75 120.5
tp @e[type=chest_minecart,tag=g_captain] 0.5 0.75 30.5
tp @e[type=chest_minecart,tag=g_merchant] -18.5 0.75 8.5
tp @e[type=chest_minecart,tag=g_smith2] 18.5 0.75 8.5
tp @e[type=chest_minecart,tag=g_alch] -18.5 0.75 -12.5
tp @e[type=chest_minecart,tag=g_buyer] 18.5 0.75 -12.5
tp @e[type=chest_minecart,tag=g_sage] 0.5 0.75 -18.5
tp @e[type=chest_minecart,tag=g_fisher] -90.5 0.75 -25.5
tp @e[type=chest_minecart,tag=g_miner] 90.5 0.75 -5.5
tp @e[type=chest_minecart,tag=g_ranger] -62.5 0.75 -105.5
tp @e[type=chest_minecart,tag=g_exile] 70.5 0.75 -100.5
tp @e[type=chest_minecart,tag=g_marta] -60.5 0.75 146.5
tp @e[type=chest_minecart,tag=g_rik] 40.5 0.75 146.5
tp @e[type=chest_minecart,tag=g_zhdan] -132.5 0.75 30.5
tp @e[type=chest_minecart,tag=g_sidor] 132.5 0.75 82.5
tp @e[type=chest_minecart,tag=g_oswald] 133.5 0.75 -62.5
tp @e[type=chest_minecart,tag=g_korv] 60.5 0.75 -49.5
kill @e[type=minecraft:experience_orb]
tp @e[type=chest_minecart,tag=g_drops] 7.5 0.75 133.5
