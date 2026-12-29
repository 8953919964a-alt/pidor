execute in eivar2:realm2 run tp @s -28 202 -404 0 0
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -28 200 -404 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned -28 200 -404 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Сумеречный Прядильщик","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Сумеречный Прядильщик","color":"red","bold":true},{"text":"  ур.48 · 16,198 HP · регион 2","color":"gray"}]
execute if score #b25 r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1
execute if score #b25 r2state matches 1 run tellraw @s ["",{"text":"Босс уже здесь — Сумеречный Прядильщик ждёт на арене.","color":"red"}]
execute unless score #b25 r2state matches 1 in eivar2:realm2 positioned -28 202 -404 rotated 0 0 run function eivar2:boss/25/spawn
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
