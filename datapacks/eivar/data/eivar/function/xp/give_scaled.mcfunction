$scoreboard players set #xpml tmp $(mlvl)
scoreboard players set #25 mx 25
execute store result score #xpd tmp run scoreboard players get @s lvl
scoreboard players operation #xpd tmp -= #xpml tmp
scoreboard players operation #xpd tmp *= #25 mx
scoreboard players set #xpp tmp 100
scoreboard players operation #xpp tmp -= #xpd tmp
execute if score #xpp tmp matches ..0 run return 0
$scoreboard players set #xpa tmp $(amt)
scoreboard players operation #xpa tmp *= #xpp tmp
scoreboard players operation #xpa tmp /= #100 mx
execute if score #xpa tmp matches ..0 run return 0
execute store result storage eivar:tmp xpa int 1 run scoreboard players get #xpa tmp
function eivar:xp/give_one with storage eivar:tmp
