execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned 1008 200 1008 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
execute in eivar2:realm2 run tp @s 1008 202 1008 0 0
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 12 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned 1008 200 1008 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Пустотный Последний Владыка","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Пустотный Последний Владыка","color":"red","bold":true},{"text":"  ур.100 · 82,909 HP · регион 5","color":"gray"}]
tellraw @s ["",{"text":"Брось «Печать» (огненный шар), чтобы призвать босса.","color":"yellow"}]
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
