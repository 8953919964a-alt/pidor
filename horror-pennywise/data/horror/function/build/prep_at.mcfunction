fill ~-70 ~-3 ~-45 ~160 ~-2 ~14 minecraft:stone_bricks
fill ~-70 ~-3 ~15 ~160 ~-2 ~74 minecraft:stone_bricks
fill ~-70 ~-3 ~75 ~160 ~-2 ~75 minecraft:stone_bricks
fill ~-70 ~-1 ~-45 ~160 ~-1 ~75 minecraft:dirt
fill ~-70 ~0 ~-45 ~160 ~25 ~-41 minecraft:air
fill ~-70 ~0 ~-40 ~160 ~25 ~-36 minecraft:air
fill ~-70 ~0 ~-35 ~160 ~25 ~-31 minecraft:air
fill ~-70 ~0 ~-30 ~160 ~25 ~-26 minecraft:air
fill ~-70 ~0 ~-25 ~160 ~25 ~-21 minecraft:air
fill ~-70 ~0 ~-20 ~160 ~25 ~-16 minecraft:air
fill ~-70 ~0 ~-15 ~160 ~25 ~-11 minecraft:air
fill ~-70 ~0 ~-10 ~160 ~25 ~-6 minecraft:air
fill ~-70 ~0 ~-5 ~160 ~25 ~-1 minecraft:air
fill ~-70 ~0 ~0 ~160 ~25 ~4 minecraft:air
fill ~-70 ~0 ~5 ~160 ~25 ~9 minecraft:air
fill ~-70 ~0 ~10 ~160 ~25 ~14 minecraft:air
fill ~-70 ~0 ~15 ~160 ~25 ~19 minecraft:air
fill ~-70 ~0 ~20 ~160 ~25 ~24 minecraft:air
fill ~-70 ~0 ~25 ~160 ~25 ~29 minecraft:air
fill ~-70 ~0 ~30 ~160 ~25 ~34 minecraft:air
fill ~-70 ~0 ~35 ~160 ~25 ~39 minecraft:air
fill ~-70 ~0 ~40 ~160 ~25 ~44 minecraft:air
fill ~-70 ~0 ~45 ~160 ~25 ~49 minecraft:air
fill ~-70 ~0 ~50 ~160 ~25 ~54 minecraft:air
fill ~-70 ~0 ~55 ~160 ~25 ~59 minecraft:air
fill ~-70 ~0 ~60 ~160 ~25 ~64 minecraft:air
fill ~-70 ~0 ~65 ~160 ~25 ~69 minecraft:air
fill ~-70 ~0 ~70 ~160 ~25 ~74 minecraft:air
fill ~-70 ~0 ~75 ~160 ~25 ~75 minecraft:air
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
