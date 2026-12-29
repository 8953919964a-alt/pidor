execute in eivar2:realm2 run tp @s 369 202 -1376 0 0
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 369 200 -1376 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned 369 200 -1376 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Пустотный Голос Бездны","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Пустотный Голос Бездны","color":"red","bold":true},{"text":"  ур.97 · 76,749 HP · регион 5","color":"gray"}]
execute if score #b87 r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1
execute if score #b87 r2state matches 1 run tellraw @s ["",{"text":"Босс уже здесь — Пустотный Голос Бездны ждёт на арене.","color":"red"}]
execute unless score #b87 r2state matches 1 in eivar2:realm2 positioned 369 202 -1376 rotated 0 0 run function eivar2:boss/87/spawn
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
