kill @e[type=minecraft:villager,tag=e2_npc]
kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]
kill @e[type=minecraft:villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]
kill @e[type=minecraft:chest_minecart,tag=e2_gui,tag=!e2_v14]
kill @e[type=minecraft:text_display,tag=e2_npc_text,tag=!e2_text_elder,tag=!e2_text_merchant,tag=!e2_text_trainer,tag=!e2_text_smith,tag=!e2_text_crafter,tag=!e2_text_archivist]
execute positioned 988 70 178 as @e[tag=e2_elder,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_elder,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_elder,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 988 70 178 {Tags:["e2_npc","e2_elder","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_elder,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Старейшина Ульрик","color":"gold","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] run summon minecraft:chest_minecart 988 70.85 178 {Tags:["e2_gui","e2_gui_elder","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Старейшина Ульрик","color":"gold","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_elder] run summon minecraft:interaction 988 70 178 {Tags:["e2_hit_elder","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_elder] run summon minecraft:text_display 988 72.10 178 {Tags:["e2_npc_text","e2_text_elder"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Старейшина Ульрик","color":"gold","bold":true,"extra":[{"text":" — ПКМ: квесты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_elder] run data merge entity @s {text:'{"text":"Старейшина Ульрик","color":"gold","bold":true,"extra":[{"text":" — ПКМ: квесты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute positioned 996 70 174 as @e[tag=e2_merchant,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_merchant,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_merchant,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 996 70 174 {Tags:["e2_npc","e2_merchant","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_merchant,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Торговка Ярина","color":"aqua","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_merchant] run summon minecraft:chest_minecart 996 70.85 174 {Tags:["e2_gui","e2_gui_merchant","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Торговка Ярина","color":"aqua","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_merchant] run summon minecraft:interaction 996 70 174 {Tags:["e2_hit_merchant","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_merchant] run summon minecraft:text_display 996 72.10 174 {Tags:["e2_npc_text","e2_text_merchant"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Торговка Ярина","color":"aqua","bold":true,"extra":[{"text":" — ПКМ: лавка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_merchant] run data merge entity @s {text:'{"text":"Торговка Ярина","color":"aqua","bold":true,"extra":[{"text":" — ПКМ: лавка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute positioned 991 70 186 as @e[tag=e2_trainer,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_trainer,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_trainer,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 991 70 186 {Tags:["e2_npc","e2_trainer","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_trainer,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Наставник Олаф","color":"green","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer] run summon minecraft:chest_minecart 991 70.85 186 {Tags:["e2_gui","e2_gui_trainer","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Наставник Олаф","color":"green","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_trainer] run summon minecraft:interaction 991 70 186 {Tags:["e2_hit_trainer","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_trainer] run summon minecraft:text_display 991 72.10 186 {Tags:["e2_npc_text","e2_text_trainer"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Наставник Олаф","color":"green","bold":true,"extra":[{"text":" — ПКМ: класс","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_trainer] run data merge entity @s {text:'{"text":"Наставник Олаф","color":"green","bold":true,"extra":[{"text":" — ПКМ: класс","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute positioned 984 70 171 as @e[tag=e2_smith,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_smith,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_smith,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 984 70 171 {Tags:["e2_npc","e2_smith","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:armorer",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_smith,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Кузнец Дурин","color":"red","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:armorer",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_smith] run summon minecraft:chest_minecart 984 70.85 171 {Tags:["e2_gui","e2_gui_smith","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Кузнец Дурин","color":"red","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_smith] run summon minecraft:interaction 984 70 171 {Tags:["e2_hit_smith","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_smith] run summon minecraft:text_display 984 72.10 171 {Tags:["e2_npc_text","e2_text_smith"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Кузнец Дурин","color":"red","bold":true,"extra":[{"text":" — ПКМ: заточка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_smith] run data merge entity @s {text:'{"text":"Кузнец Дурин","color":"red","bold":true,"extra":[{"text":" — ПКМ: заточка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute positioned 1000 70 182 as @e[tag=e2_crafter,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_crafter,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_crafter,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 1000 70 182 {Tags:["e2_npc","e2_crafter","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_crafter,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Алхимик Ремиус","color":"light_purple","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_crafter] run summon minecraft:chest_minecart 1000 70.85 182 {Tags:["e2_gui","e2_gui_crafter","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Алхимик Ремиус","color":"light_purple","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_crafter] run summon minecraft:interaction 1000 70 182 {Tags:["e2_hit_crafter","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_crafter] run summon minecraft:text_display 1000 72.10 182 {Tags:["e2_npc_text","e2_text_crafter"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Алхимик Ремиус","color":"light_purple","bold":true,"extra":[{"text":" — ПКМ: крафты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_crafter] run data merge entity @s {text:'{"text":"Алхимик Ремиус","color":"light_purple","bold":true,"extra":[{"text":" — ПКМ: крафты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute positioned 984 70 189 as @e[tag=e2_archivist,type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air
kill @e[tag=e2_archivist,type=minecraft:zombie_villager,tag=!e2_keep]
tag @e[tag=e2_keep] remove e2_keep
execute unless entity @e[tag=e2_archivist,type=minecraft:zombie_villager] run summon minecraft:zombie_villager 984 70 189 {Tags:["e2_npc","e2_archivist","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b}]}
execute as @e[tag=e2_archivist,type=minecraft:zombie_villager] at @s run data merge entity @s {CustomName:'{"text":"Архивариус Таль","color":"yellow","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]}}
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_archivist] run summon minecraft:chest_minecart 984 70.85 189 {Tags:["e2_gui","e2_gui_archivist","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Архивариус Таль","color":"yellow","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute unless entity @e[tag=e2_hit_archivist] run summon minecraft:interaction 984 70 189 {Tags:["e2_hit_archivist","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_archivist] run summon minecraft:text_display 984 72.10 189 {Tags:["e2_npc_text","e2_text_archivist"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:'{"text":"Архивариус Таль","color":"yellow","bold":true,"extra":[{"text":" — ПКМ: база мобов и боссов","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute as @e[tag=e2_text_archivist] run data merge entity @s {text:'{"text":"Архивариус Таль","color":"yellow","bold":true,"extra":[{"text":" — ПКМ: база мобов и боссов","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
