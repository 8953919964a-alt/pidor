tag @s add p2
effect clear @s resistance
effect give @s resistance infinite 3 true
effect give @s speed infinite 1 true
effect give @s strength infinite 0 true
attribute @s minecraft:scale base set 3.2
scoreboard players set #p2 bcd 0
title @a[distance=..30] title {"text":"Стадия 2","color":"dark_red","italic":false,"bold":true}
title @a[distance=..30] subtitle {"text":"Аркх, Пожиратель Венца","color":"red","italic":false}
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.5
