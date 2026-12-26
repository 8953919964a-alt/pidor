scoreboard players operation #g tmp = @s mlvl
scoreboard players operation #g tmp -= @a[tag=hitter,limit=1] lvl
scoreboard players remove #g tmp 3
execute if score #g tmp matches ..0 run return 0
scoreboard players operation #g tmp *= #12 mx
execute if score #g tmp matches 90.. run scoreboard players set #g tmp 90
scoreboard players set #k tmp 100
scoreboard players operation #k tmp -= #g tmp
scoreboard players operation #r tmp = #d tmp
scoreboard players operation #r tmp *= #k tmp
scoreboard players operation #r tmp /= #100 mx
scoreboard players operation @s cur += #d tmp
scoreboard players operation @s cur -= #r tmp
scoreboard players operation #d tmp = #r tmp
title @a[tag=hitter,limit=1] actionbar {"text":"Враг выше тебя по уровню: урон снижен","color":"red"}
