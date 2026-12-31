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
kill @e[tag=e2_mob]
kill @e[type=minecraft:chest_minecart,tag=e2_gui]
kill @e[type=minecraft:villager,tag=e2_npc]
kill @e[type=minecraft:zombie_villager,tag=e2_npc]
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
kill @e[tag=e2_drop_hoglin]
kill @e[tag=e2_drop_roadspider]
kill @e[tag=e2_drop_bonesentry]
kill @e[tag=e2_drop_frostskel]
kill @e[tag=e2_drop_magma]
kill @e[tag=e2_drop_bogman]
kill @e[tag=e2_drop_zogchief]
kill @e[tag=e2_drop_frostpriest]
kill @e[tag=e2_drop_bogmother]
kill @e[tag=e2_drop_executioner]
kill @e[tag=e2_drop_abyssguard]
kill @e[tag=e2_drop_mage]
kill @e[tag=e2_drop_hybrid]
kill @e[tag=e2_drop_phys]
kill @e[tag=e2_drop_baron]
kill @e[tag=e2_drop_raid]
kill @e[tag=e2_drop_storm]
kill @e[tag=e2_drop_colossus]
kill @e[tag=e2_drop_broodmother]
kill @e[tag=e2_drop_nightlord]
kill @e[tag=e2_drop_abyss]
kill @e[tag=e2_dropmark]
kill @e[type=minecraft:text_display,tag=e2_boss_lbl]
kill @e[type=minecraft:text_display,tag=e2_npc_text]
function eiv2:npc_ensure
