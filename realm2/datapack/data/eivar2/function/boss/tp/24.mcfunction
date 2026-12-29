execute in eivar2:realm2 positioned -281 200 -291 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -281 200 -291 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
execute in eivar2:realm2 run tp @s -281 202 -291 0 0
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 12 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned -281 200 -291 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Сумеречный Владыка Чащи","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Сумеречный Владыка Чащи","color":"red","bold":true},{"text":"  ур.48 · 15,647 HP · регион 2","color":"gray"}]
tellraw @s ["",{"text":"Брось «Печать» (огненный шар), чтобы призвать босса.","color":"yellow"}]
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
