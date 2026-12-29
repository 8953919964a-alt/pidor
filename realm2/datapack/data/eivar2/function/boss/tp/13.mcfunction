execute in eivar2:realm2 run tp @s -200 202 102 0 0
execute in eivar2:realm2 positioned -200 200 102 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -200 200 102 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned -200 200 102 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Тлеющий Хранитель Пепла","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Тлеющий Хранитель Пепла","color":"red","bold":true},{"text":"  ур.39 · 12,585 HP · регион 1","color":"gray"}]
execute if score #b13 r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1
execute if score #b13 r2state matches 1 run tellraw @s ["",{"text":"Босс уже здесь — Тлеющий Хранитель Пепла ждёт на арене.","color":"red"}]
execute unless score #b13 r2state matches 1 in eivar2:realm2 positioned -200 202 102 rotated 0 0 run function eivar2:boss/13/spawn
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
