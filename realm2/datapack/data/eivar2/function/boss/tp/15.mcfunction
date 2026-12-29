execute in eivar2:realm2 run tp @s -135 202 -180 0 0
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -135 200 -180 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned -135 200 -180 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Тлеющий Дозорный","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Тлеющий Дозорный","color":"red","bold":true},{"text":"  ур.41 · 13,297 HP · регион 1","color":"gray"}]
execute if score #b15 r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1
execute if score #b15 r2state matches 1 run tellraw @s ["",{"text":"Босс уже здесь — Тлеющий Дозорный ждёт на арене.","color":"red"}]
execute unless score #b15 r2state matches 1 in eivar2:realm2 positioned -135 202 -180 rotated 0 0 run function eivar2:boss/15/spawn
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
