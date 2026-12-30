execute unless score #loadn e2_state matches 1.. run function eiv2:main_load
execute unless score #loopn e2_state matches 1.. run schedule function eiv2:loop_fast 1t
scoreboard players add #hb_tick e2_state 1
scoreboard players add #tickn e2_state 1
scoreboard players add #gt e2_state 1
execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0
execute as @e[type=minecraft:text_display,tag=e2_pop] at @s run function eiv2:combat_pop_float
execute as @a at @s run function eiv2:player_tick
execute as @a at @s if items entity @s player.cursor *[custom_data~{e2_gui:1b}] run function eiv2:gui_click
execute as @a at @s if items entity @s container.* *[custom_data~{e2_gui:1b}] run function eiv2:gui_click
execute as @a at @s if items entity @s armor.* *[custom_data~{e2_gui:1b}] run function eiv2:gui_click
execute as @a at @s if items entity @s weapon.offhand *[custom_data~{e2_gui:1b}] run function eiv2:gui_click
execute as @e[tag=e2_npc] run data merge entity @s {Fire:0}
execute as @e[tag=e2_mob] run data merge entity @s {Fire:0}
execute if score #gt e2_state matches 0 as @e[tag=e2_npc] run data merge entity @s {CustomNameVisible:0b}
execute if score #gt e2_state matches 0 as @e[type=minecraft:chest_minecart,tag=e2_gui] run data merge entity @s {CustomNameVisible:0b}
execute if score #gt e2_state matches 0 as @e[tag=e2_mob] run attribute @s minecraft:knockback_resistance base set 1
execute if score #gt e2_state matches 0 as @e[tag=e2_mob] run attribute @s minecraft:follow_range base set 32
execute if score #gt e2_state matches 0 run function eiv2:npc_ensure
function eiv2:boss_labels
function eiv2:boss_tick_all
execute if score #gt e2_state matches 0 run function eiv2:spawner_tick
execute if score #gt e2_state matches 0 run function eiv2:gather_tick
execute if score #gt e2_state matches 0 run kill @e[type=#minecraft:monsters,tag=!e2_mob,tag=!e2_npc]
execute if score #gt e2_state matches 0 run function eiv2:npc_tick20
