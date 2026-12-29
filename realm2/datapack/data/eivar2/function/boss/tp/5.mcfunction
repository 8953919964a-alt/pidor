execute in eivar2:realm2 positioned -104 200 13 run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 minecraft:polished_blackstone_bricks replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 minecraft:stone replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~-7 ~ ~-7 ~7 ~2 ~-7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~-7 ~ ~7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~-7 ~ ~-7 ~-7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~7 ~ ~-7 ~7 ~2 ~7 minecraft:polished_blackstone_brick_wall replace
execute in eivar2:realm2 positioned -104 200 13 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:gilded_blackstone replace
execute in eivar2:realm2 run tp @s -104 202 13 0 0
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 12 0 true
function eivar2:realm/give_book
execute in eivar2:realm2 positioned -104 200 13 run summon minecraft:armor_stand ~ ~5 ~ {"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{"text":"Пепельный Палач","color":"red"}}
tellraw @s ["",{"text":"Арена: ","color":"dark_gray"},{"text":"Пепельный Палач","color":"red","bold":true},{"text":"  ур.33 · 9,739 HP · регион 1","color":"gray"}]
tellraw @s ["",{"text":"Брось «Печать» (огненный шар), чтобы призвать босса.","color":"yellow"}]
playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1
