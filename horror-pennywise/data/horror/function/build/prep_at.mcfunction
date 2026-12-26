fill ~-70 ~-3 ~-45 ~160 ~-2 ~75 minecraft:stone_bricks
fill ~-70 ~-1 ~-45 ~160 ~-1 ~75 minecraft:dirt
fill ~-70 ~0 ~-45 ~160 ~25 ~75 minecraft:air
execute at @e[tag=horror_origin,limit=1] run function horror:build/path
fill ~-68 ~1 ~-43 ~158 ~3 ~-43 minecraft:spruce_fence
fill ~-68 ~1 ~73 ~158 ~3 ~73 minecraft:spruce_fence
fill ~-68 ~1 ~-43 ~-68 ~3 ~73 minecraft:spruce_fence
fill ~158 ~1 ~-43 ~158 ~3 ~73 minecraft:spruce_fence
worldborder center ~ ~
worldborder set 240
kill @e[type=minecraft:cow]
kill @e[type=minecraft:pig]
kill @e[type=minecraft:sheep]
kill @e[type=minecraft:chicken]
kill @e[type=minecraft:rabbit]
kill @e[type=minecraft:goat]
kill @e[type=minecraft:horse]
kill @e[type=minecraft:donkey]
kill @e[type=minecraft:bat]
kill @e[type=minecraft:slime]
kill @e[type=minecraft:spider]
kill @e[type=minecraft:cave_spider]
kill @e[type=minecraft:skeleton]
kill @e[type=minecraft:zombie]
kill @e[type=minecraft:creeper]
kill @e[type=minecraft:enderman]
kill @e[type=minecraft:witch]
kill @e[type=minecraft:phantom]
kill @e[type=minecraft:drowned]
kill @e[type=minecraft:husk]
kill @e[type=minecraft:stray]
summon minecraft:zombie ~60 ~8 ~0 {Tags:["horror_penny"],CustomName:'{"text":"Пеннивайз","color":"red"}',CustomNameVisible:1b,PersistenceRequired:1b,Invulnerable:1b}
item replace entity @e[tag=horror_penny,limit=1] armor.head with minecraft:white_wool
item replace entity @e[tag=horror_penny,limit=1] armor.chest with minecraft:white_wool
item replace entity @e[tag=horror_penny,limit=1] armor.legs with minecraft:white_wool
item replace entity @e[tag=horror_penny,limit=1] armor.feet with minecraft:black_wool
item replace entity @e[tag=horror_penny,limit=1] weapon.mainhand with minecraft:red_wool
attribute @e[tag=horror_penny,limit=1] minecraft:max_health base set 100
attribute @e[tag=horror_penny,limit=1] minecraft:attack_damage base set 7
attribute @e[tag=horror_penny,limit=1] minecraft:follow_range base set 64
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
summon minecraft:armor_stand ~60 ~7 ~0 {Tags:["hden1"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
schedule function horror:build/camp 1t
