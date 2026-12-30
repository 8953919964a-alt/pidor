tellraw @a [{"text":"[EIV2] мир сброшен: NPC, мобы и персонаж — с чистого листа","color":"gold"}]
execute as @e[tag=e2_npc] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_npc] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_npc] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_npc] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_npc] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_npc] run item replace entity @s armor.feet with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.head with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.chest with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.legs with minecraft:air
execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.feet with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.0 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.1 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.2 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.3 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.4 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.5 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.6 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.7 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.8 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.9 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.10 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.11 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.12 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.13 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.14 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.15 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.16 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.17 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.18 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.19 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.20 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.21 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.22 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.23 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.24 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.25 with minecraft:air
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.26 with minecraft:air
kill @e[tag=e2_mob]
kill @e[type=minecraft:chest_minecart,tag=e2_gui]
kill @e[tag=e2_npc]
kill @e[type=minecraft:text_display,tag=e2_npc_text]
kill @e[type=minecraft:text_display,x=975,y=65,z=165,dx=35,dy=15,dz=35]
kill @e[type=minecraft:item,x=850,dx=320,y=0,dy=140,z=-300,dz=720]
kill @e[type=minecraft:villager,x=900,dx=200,y=40,dy=70,z=120,dz=140]
kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]
kill @e[tag=e2_hit_elder]
kill @e[tag=e2_hit_merchant]
kill @e[tag=e2_hit_trainer]
kill @e[tag=e2_hit_smith]
kill @e[tag=e2_hit_crafter]
kill @e[tag=e2_hit_archivist]
kill @e[tag=e2_drop_vor]
kill @e[tag=e2_drop_toplyak]
kill @e[tag=e2_drop_reed]
kill @e[tag=e2_drop_slime]
kill @e[tag=e2_drop_boar]
kill @e[tag=e2_drop_drowner]
kill @e[tag=e2_drop_overseer]
kill @e[tag=e2_drop_keeper]
kill @e[tag=e2_drop_shadow]
kill @e[tag=e2_drop_captain]
kill @e[tag=e2_drop_leviathan]
kill @e[tag=e2_drop_mage]
kill @e[tag=e2_drop_hybrid]
kill @e[tag=e2_drop_phys]
kill @e[tag=e2_drop_baron]
kill @e[tag=e2_drop_raid]
function eiv2:boss_missing_mage
function eiv2:boss_missing_hybrid
function eiv2:boss_missing_phys
function eiv2:boss_missing_baron
function eiv2:boss_missing_raid
scoreboard players set #t_mage e2_state 0
scoreboard players set #alive_mage e2_state 0
scoreboard players set #t_hybrid e2_state 0
scoreboard players set #alive_hybrid e2_state 0
scoreboard players set #t_phys e2_state 0
scoreboard players set #alive_phys e2_state 0
scoreboard players set #t_baron e2_state 0
scoreboard players set #alive_baron e2_state 0
scoreboard players set #t_raid e2_state 0
scoreboard players set #alive_raid e2_state 0
kill @e[tag=e2_dropmark]
kill @e[type=minecraft:text_display,tag=e2_boss_lbl]
kill @e[type=minecraft:text_display,tag=e2_npc_text]
function eiv2:npc_ensure

advancement revoke @a only eiv2:npc/elder
advancement revoke @a only eiv2:npc/merchant
advancement revoke @a only eiv2:npc/trainer
advancement revoke @a only eiv2:npc/smith
advancement revoke @a only eiv2:npc/crafter