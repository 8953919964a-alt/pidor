kill @e[tag=drops_npc]
kill @e[type=chest_minecart,tag=g_drops]
summon minecraft:villager 7.5 0 133.5 {Tags:["drops_npc"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[90f,0f],VillagerData:{profession:"minecraft:librarian",level:5,type:"minecraft:plains"},Offers:{Recipes:[]},CustomName:'{"text":"Архивариус: добыча","color":"gold"}',CustomNameVisible:1b}
summon minecraft:chest_minecart 7.5 0.75 133.5 {Tags:["gui","g_drops"],NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"Добыча: наведи на значок","color":"gold"}',CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
scoreboard players set #dnpc bcd 2
