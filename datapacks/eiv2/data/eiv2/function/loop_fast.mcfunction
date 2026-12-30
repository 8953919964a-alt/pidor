schedule function eiv2:loop_fast 10t replace
scoreboard players add #loopn e2_state 1
scoreboard players add #hb_loop e2_state 1
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_quest
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_elder,distance=..64] 988 70.85 178
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_merchant,distance=..64] 996 70.85 174
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,distance=..64] 991 70.85 186
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_smith,distance=..64] 984 70.85 171
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_crafter,distance=..64] 1000 70.85 182
execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_archivist,distance=..64] 984 70.85 189
execute positioned 992 70 180 run tp @e[tag=e2_elder,type=minecraft:zombie_villager,distance=..64] 988 70 178
execute positioned 992 70 180 run tp @e[tag=e2_merchant,type=minecraft:zombie_villager,distance=..64] 996 70 174
execute positioned 992 70 180 run tp @e[tag=e2_trainer,type=minecraft:zombie_villager,distance=..64] 991 70 186
execute positioned 992 70 180 run tp @e[tag=e2_smith,type=minecraft:zombie_villager,distance=..64] 984 70 171
execute positioned 992 70 180 run tp @e[tag=e2_crafter,type=minecraft:zombie_villager,distance=..64] 1000 70 182
execute positioned 992 70 180 run tp @e[tag=e2_archivist,type=minecraft:zombie_villager,distance=..64] 984 70 189
