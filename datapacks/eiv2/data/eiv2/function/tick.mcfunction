execute unless score #tick_seen e2_state matches 1 run tellraw @a [{"text":"[EIV2] TICK OK v4","color":"green"}]
execute unless score #tick_seen e2_state matches 1 run scoreboard players set #tick_seen e2_state 1
scoreboard players add #gt e2_state 1
execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0
execute as @a at @s run function eiv2:player_tick
kill @e[tag=e2_npc,type=minecraft:zombie_villager]
kill @e[type=minecraft:text_display,tag=e2_npc_text,tag=!e2_text_elder,tag=!e2_text_merchant,tag=!e2_text_trainer,tag=!e2_text_smith,tag=!e2_text_crafter]
execute unless entity @e[tag=e2_elder,type=minecraft:villager] run summon minecraft:villager 988 70 178 {Tags:["e2_npc","e2_elder"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=e2_elder,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Старейшина Бран","color":"gold","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]}}
execute unless entity @e[tag=e2_hit_elder] run summon minecraft:interaction 988 70.35 178 {Tags:["e2_npc_hit","e2_hit_elder"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:1.0f,responsive:1b}
execute unless entity @e[tag=e2_text_elder] run summon minecraft:text_display 988 72.10 178 {Tags:["e2_npc_text","e2_text_elder"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_elder] run data merge entity @s {text:'{"text":"Старейшина Бран","color":"gold","bold":true,"extra":[{"text":"\nПКМ — квесты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_merchant,type=minecraft:villager] run summon minecraft:villager 996 70 174 {Tags:["e2_npc","e2_merchant"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=e2_merchant,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Торговка Мира","color":"aqua","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:5},Offers:{Recipes:[]}}
execute unless entity @e[tag=e2_hit_merchant] run summon minecraft:interaction 996 70.35 174 {Tags:["e2_npc_hit","e2_hit_merchant"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:1.0f,responsive:1b}
execute unless entity @e[tag=e2_text_merchant] run summon minecraft:text_display 996 72.10 174 {Tags:["e2_npc_text","e2_text_merchant"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_merchant] run data merge entity @s {text:'{"text":"Торговка Мира","color":"aqua","bold":true,"extra":[{"text":"\nПКМ — лавка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_trainer,type=minecraft:villager] run summon minecraft:villager 991 70 186 {Tags:["e2_npc","e2_trainer"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=e2_trainer,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Тренер Олаф","color":"green","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[]}}
execute unless entity @e[tag=e2_hit_trainer] run summon minecraft:interaction 991 70.35 186 {Tags:["e2_npc_hit","e2_hit_trainer"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:1.0f,responsive:1b}
execute unless entity @e[tag=e2_text_trainer] run summon minecraft:text_display 991 72.10 186 {Tags:["e2_npc_text","e2_text_trainer"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_trainer] run data merge entity @s {text:'{"text":"Тренер Олаф","color":"green","bold":true,"extra":[{"text":"\nПКМ — класс","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_smith,type=minecraft:villager] run summon minecraft:villager 984 70 171 {Tags:["e2_npc","e2_smith"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=e2_smith,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Кузнец Гром","color":"red","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:armorer",level:5},Offers:{Recipes:[]}}
execute unless entity @e[tag=e2_hit_smith] run summon minecraft:interaction 984 70.35 171 {Tags:["e2_npc_hit","e2_hit_smith"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:1.0f,responsive:1b}
execute unless entity @e[tag=e2_text_smith] run summon minecraft:text_display 984 72.10 171 {Tags:["e2_npc_text","e2_text_smith"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_smith] run data merge entity @s {text:'{"text":"Кузнец Гром","color":"red","bold":true,"extra":[{"text":"\nПКМ — заточка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_crafter,type=minecraft:villager] run summon minecraft:villager 1000 70 182 {Tags:["e2_npc","e2_crafter"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=e2_crafter,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Алхимик Рем","color":"light_purple","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
execute unless entity @e[tag=e2_hit_crafter] run summon minecraft:interaction 1000 70.35 182 {Tags:["e2_npc_hit","e2_hit_crafter"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:1.0f,responsive:1b}
execute unless entity @e[tag=e2_text_crafter] run summon minecraft:text_display 1000 72.10 182 {Tags:["e2_npc_text","e2_text_crafter"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_crafter] run data merge entity @s {text:'{"text":"Алхимик Рем","color":"light_purple","bold":true,"extra":[{"text":"\nПКМ — крафты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
function eiv2:boss_tick_all
execute if score #gt e2_state matches 0 run function eiv2:spawner_tick
execute if score #gt e2_state matches 0 run function eiv2:gather_tick
execute if score #gt e2_state matches 0 run function eiv2:npc_tick20
