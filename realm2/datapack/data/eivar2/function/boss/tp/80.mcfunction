execute in eivar2:realm2 run tp @s 1261 202 -338 0 0
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1261 200 -338 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned 1261 200 -338 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Бездонный Эхо Эйвара","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Бездонный Эхо Эйвара","color":"red","bold":true},{"text":"  ур.91 · 62,374 HP · регион 5","color":"gray"}]
execute if score #b80 r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1
execute if score #b80 r2state matches 1 run tellraw @s ["",{"text":"Босс уже здесь — Бездонный Эхо Эйвара ждёт на арене.","color":"red"}]
execute unless score #b80 r2state matches 1 in eivar2:realm2 positioned 1261 202 -338 rotated 0 0 run function eivar2:boss/80/spawn
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
