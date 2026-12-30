execute positioned 992 70 180 run kill @e[type=minecraft:villager,tag=e2_npc,distance=..64]
kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]
kill @e[type=minecraft:villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:chest_minecart,tag=e2_gui,tag=!e2_v14,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:text_display,tag=e2_npc_text,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:zombie_villager,tag=e2_npc,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_elder,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_merchant,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_trainer,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_smith,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_crafter,distance=..64]
execute positioned 992 70 180 run kill @e[type=minecraft:interaction,tag=e2_hit_archivist,distance=..64]
execute positioned 988 70 178 as @e[type=minecraft:chest_minecart,tag=e2_gui_elder,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_elder,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=986,dx=4,y=69,dy=5,z=176,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder,distance=..64] run summon minecraft:chest_minecart 988 70.85 178 {Tags:["e2_gui","e2_gui_elder","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Старейшина Ульрик","color":"gold","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute positioned 996 70 174 as @e[type=minecraft:chest_minecart,tag=e2_gui_merchant,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_merchant,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=994,dx=4,y=69,dy=5,z=172,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_merchant,distance=..64] run summon minecraft:chest_minecart 996 70.85 174 {Tags:["e2_gui","e2_gui_merchant","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Торговка Ярина","color":"aqua","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute positioned 991 70 186 as @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=989,dx=4,y=69,dy=5,z=184,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,distance=..64] run summon minecraft:chest_minecart 991 70.85 186 {Tags:["e2_gui","e2_gui_trainer","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Наставник Олаф","color":"green","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute positioned 984 70 171 as @e[type=minecraft:chest_minecart,tag=e2_gui_smith,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_smith,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=982,dx=4,y=69,dy=5,z=169,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_smith,distance=..64] run summon minecraft:chest_minecart 984 70.85 171 {Tags:["e2_gui","e2_gui_smith","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Кузнец Дурин","color":"red","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute positioned 1000 70 182 as @e[type=minecraft:chest_minecart,tag=e2_gui_crafter,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_crafter,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=998,dx=4,y=69,dy=5,z=180,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_crafter,distance=..64] run summon minecraft:chest_minecart 1000 70.85 182 {Tags:["e2_gui","e2_gui_crafter","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Алхимик Ремиус","color":"light_purple","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute positioned 984 70 189 as @e[type=minecraft:chest_minecart,tag=e2_gui_archivist,sort=nearest,limit=1,distance=..6] run tag @s add e2_keepcart
kill @e[type=minecraft:chest_minecart,tag=e2_gui_archivist,tag=!e2_keepcart,x=900,dx=200,y=40,dy=70,z=120,dz=140]
execute positioned 992 70 180 run kill @e[type=minecraft:item,x=982,dx=4,y=69,dy=5,z=187,dz=4,distance=..64]
execute positioned 992 70 180 run tag @e[type=minecraft:chest_minecart,tag=e2_keepcart,distance=..64] remove e2_keepcart
execute positioned 992 70 180 unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_archivist,distance=..64] run summon minecraft:chest_minecart 984 70.85 189 {Tags:["e2_gui","e2_gui_archivist","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Архивариус Таль","color":"yellow","bold":true}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
