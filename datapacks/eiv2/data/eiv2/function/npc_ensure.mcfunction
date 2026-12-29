kill @e[tag=e2_npc,type=minecraft:zombie_villager]
kill @e[type=minecraft:text_display,tag=e2_npc_text,tag=!e2_text_elder,tag=!e2_text_merchant,tag=!e2_text_trainer,tag=!e2_text_smith,tag=!e2_text_crafter]
execute unless entity @e[tag=e2_elder,type=minecraft:villager] run summon minecraft:villager 988 70 178 {Tags:["e2_npc","e2_elder"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b}
execute as @e[tag=e2_elder,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Старейшина Бран","color":"gold","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]}}
kill @e[tag=e2_hit_elder]
summon minecraft:interaction 988 70 178 {Tags:["e2_hit_elder"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_elder] run summon minecraft:text_display 988 72.10 178 {Tags:["e2_npc_text","e2_text_elder"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_elder] run data merge entity @s {text:'{"text":"Старейшина Бран","color":"gold","bold":true,"extra":[{"text":" — ПКМ: квесты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_merchant,type=minecraft:villager] run summon minecraft:villager 996 70 174 {Tags:["e2_npc","e2_merchant"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b}
execute as @e[tag=e2_merchant,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Торговка Мира","color":"aqua","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:5},Offers:{Recipes:[]}}
kill @e[tag=e2_hit_merchant]
summon minecraft:interaction 996 70 174 {Tags:["e2_hit_merchant"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_merchant] run summon minecraft:text_display 996 72.10 174 {Tags:["e2_npc_text","e2_text_merchant"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_merchant] run data merge entity @s {text:'{"text":"Торговка Мира","color":"aqua","bold":true,"extra":[{"text":" — ПКМ: лавка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_trainer,type=minecraft:villager] run summon minecraft:villager 991 70 186 {Tags:["e2_npc","e2_trainer"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b}
execute as @e[tag=e2_trainer,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Тренер Олаф","color":"green","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[]}}
kill @e[tag=e2_hit_trainer]
summon minecraft:interaction 991 70 186 {Tags:["e2_hit_trainer"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_trainer] run summon minecraft:text_display 991 72.10 186 {Tags:["e2_npc_text","e2_text_trainer"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_trainer] run data merge entity @s {text:'{"text":"Тренер Олаф","color":"green","bold":true,"extra":[{"text":" — ПКМ: класс","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_smith,type=minecraft:villager] run summon minecraft:villager 984 70 171 {Tags:["e2_npc","e2_smith"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:armorer",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b}
execute as @e[tag=e2_smith,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Кузнец Гром","color":"red","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:armorer",level:5},Offers:{Recipes:[]}}
kill @e[tag=e2_hit_smith]
summon minecraft:interaction 984 70 171 {Tags:["e2_hit_smith"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_smith] run summon minecraft:text_display 984 72.10 171 {Tags:["e2_npc_text","e2_text_smith"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_smith] run data merge entity @s {text:'{"text":"Кузнец Гром","color":"red","bold":true,"extra":[{"text":" — ПКМ: заточка","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
execute unless entity @e[tag=e2_crafter,type=minecraft:villager] run summon minecraft:villager 1000 70 182 {Tags:["e2_npc","e2_crafter"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f],VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]},CanPickUpLoot:0b}
execute as @e[tag=e2_crafter,type=minecraft:villager] at @s run data merge entity @s {CustomName:'{"text":"Алхимик Рем","color":"light_purple","bold":true}',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
kill @e[tag=e2_hit_crafter]
summon minecraft:interaction 1000 70 182 {Tags:["e2_hit_crafter"],Invulnerable:1b,PersistenceRequired:1b,width:1.0f,height:2.0f,responsive:1b}
execute unless entity @e[tag=e2_text_crafter] run summon minecraft:text_display 1000 72.10 182 {Tags:["e2_npc_text","e2_text_crafter"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b}
execute as @e[tag=e2_text_crafter] run data merge entity @s {text:'{"text":"Алхимик Рем","color":"light_purple","bold":true,"extra":[{"text":" — ПКМ: крафты","color":"gray","bold":false}]}',background:0,line_width:220,alignment:"center"}
