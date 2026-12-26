fill ~-70 ~-3 ~-45 ~160 ~-2 ~75 minecraft:stone_bricks
fill ~-70 ~-1 ~-45 ~160 ~-1 ~75 minecraft:dirt
fill ~-70 ~0 ~-45 ~160 ~25 ~75 minecraft:air
execute at @e[tag=horror_origin,limit=1] run function horror:build/path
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
schedule function horror:build/house 1t
